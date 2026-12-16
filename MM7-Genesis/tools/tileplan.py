#!/usr/bin/env python3
"""Per-tile, per-section palette planner.

tileplan.py <snapshot dir> <stage> <plan number> <out dir>

Genesis lines in a stage plan:
  line 0  SNES OBJ palette 1 (Mega Man), exact. Background tiles may use its slots
          1-3 and 10-15 only: 4-9 change with the weapon and while charging.
  line 1  the plan's fixed sprite colours per section (objline<N>.asm, objfix.asm):
          constant colours shared by enemies and background tiles (the "unified"
          set), so background tiles may use them too (fixed, not live).
  line 2  the HUD's colors (OBJ palette HUD_PAL) pinned at their own indices, so the
          health bar draws exactly on line 2; the other slots are free for the BG.
  line 3  slots 1-3 BG3 text, 14 text-box white, 15 black (margins), 4-13 free.

Every background tile picks the line (0, 2 or 3) that fits it, and each of its
colors a slot on that line (baked into a recolored copy of the tiles). A slot shows
the live color of a SNES CGRAM index (its "source"), and free slots on lines 2-3
may use a different source in each stage section (SNES RAM $0B7E, which changes
where the stage reloads its palettes): GenSection switches them at runtime.

Snapshots (tools/snes.sh ... -every 60 dir) are weighted by distinct camera
position, so places where the reference run idles don't dominate.

Writes out/plan<N>.asm (plan record), out/plan<N>_sec.asm (PlanSections<N>: count,
then per section 32 bytes of line 2-3 slot sources) and out/plan<N>.json (per-tile
line + remap and solid-tile slots for gfxconv.py --variants).
"""
import glob, json, os, struct, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from planner import c9, dist, tile_px

HUD_PAL = 3        # SNES OBJ palette of the health/weapon bars
SECTION = 0xB7E    # SNES RAM byte that selects the stage section's palette set

def main(snapdir, stage, plan_no, out):
    snaps = []
    for vf in sorted(glob.glob(os.path.join(snapdir, "*.vram"))):
        v = open(vf, "rb").read(); r = open(vf[:-5] + ".ram", "rb").read()
        if r[0xDF] == 6 and r[0xB73] == stage and r[0xAD] == 0x0F: snaps.append((v, r))
    w16 = lambda r, a: struct.unpack_from("<H", r, a)[0]
    # weight: 1 / snapshots at the same section + camera position (32 px buckets)
    pos = [(r[SECTION], w16(r, 0xAE) >> 5, w16(r, 0xB0) >> 5, w16(r, 0xB2) >> 5) for _, r in snaps]
    sw = [1.0 / pos.count(p) for p in pos]
    # states: (section, BG CGRAM contents)
    states, skey = [], []
    for _, r in snaps:
        key = (r[SECTION], tuple(c9(w16(r, 0x300 + i * 2)) for i in range(256)))
        if key not in states: states.append(key)
        skey.append(states.index(key))
    secs = sorted({s for s, _ in states})
    ssec = [secs.index(s) for s, _ in states]          # state -> section number
    cgs = [cg for _, cg in states]
    print(f"{len(snaps)} snapshots, {len(set(pos))} distinct positions, {len(states)} states, sections {secs}")

    vis, pairw, objuse, hudidx, pxcache = {}, {}, {}, set(), {}
    for si, (v, r) in enumerate(snaps):
        k = skey[si]; W = sw[si]
        for base, sx, sy in ((0x5000, 0xAE, 0xB0), (0x5800, 0xB2, 0xB4)):
            X, Y = w16(r, sx), w16(r, sy)
            cols = {((X >> 3) + c) & 63 for c in range(33)}
            rows = {((Y >> 3) + c) & 31 for c in range(29)}
            for i in range(0x800):
                w = w16(v, (base + i) * 2)
                t, p = w & 0x3FF, (w >> 10) & 7
                x = (i >> 10) * 32 + (i & 31); y = (i >> 5) & 31
                wt = W * (1.0 if (x in cols and y in rows) else 0.05)
                key = ("s", p, t) if t < 16 else t       # tiles 0-15: solid color t (CODE_C03BDC)
                if t == 0: continue
                if t >= 16: pairw[(t, p)] = pairw.get((t, p), 0) + wt
                vt = vis.setdefault(key, {}); vt[k] = vt.get(k, 0) + wt
        for i in range(128):
            x, y, t, a = r[0x700 + i * 4: 0x704 + i * 4]
            if 224 <= y < 240: continue
            objuse[(a >> 1) & 7] = objuse.get((a >> 1) & 7, 0) + 1
            if (a >> 1) & 7 == HUD_PAL and x < 24:      # the bar at x = 8: which colors it draws
                tt = t | (a & 1) << 8
                big = (r[0x900 + i // 4] >> ((i & 3) * 2)) & 2
                for dy in range(2 if big else 1):
                    for dx in range(2 if big else 1):
                        for q in tile_px(v, 0x500 + ((tt + dx + dy * 16) & 0x1FF)): hudidx.add(q)
        for t in vis:
            if not isinstance(t, tuple) and t not in pxcache: pxcache[t] = tile_px(v, t)
    own = {}
    for (t, p), n in pairw.items():
        if not any(pxcache[t]): continue
        if t not in own or n > pairw[(t, own[t])]: own[t] = p
    hist = {}    # unit (tile or solid) -> {cgram index: {state: weight}}
    for t, p in own.items():
        cnt = {}
        for q in pxcache[t]:
            if q: cnt[p * 16 + q] = cnt.get(p * 16 + q, 0) + 1
        hist[t] = {a: {k: n * w for k, w in vis[t].items()} for a, n in cnt.items()}
    for key in vis:
        if isinstance(key, tuple):
            _, p, n = key
            hist[key] = {p * 16 + n: {k: 64 * w for k, w in vis[key].items()}}
    # palette animation: CGRAM indices that change between states of one section (water, lights,
    # conveyors). They cover few pixels, so unweighted the planner gives them a static nearby colour
    # and the animation never shows; weight them so they get slots that follow their source.
    anim = {}
    for k, cg in enumerate(cgs):
        for k2 in range(k):
            if ssec[k2] == ssec[k]:
                ch = [a for a in range(16, 128) if cg[a] != cgs[k2][a]]
                if len(ch) <= 12:             # a few colours cycling; more = a palette reload or a flash
                    anim.setdefault(ssec[k], set()).update(ch)
    print("animated BG colours per section:", {secs[s]: sorted(v) for s, v in anim.items()})
    # weight so animated pixels carry about ANIM_T of the total (at most x ANIM_CAP): enough for
    # them to get slots that follow their source, without costing the static colours much
    tw = sum(w for h in hist.values() for p in h.values() for w in p.values())
    aw = sum(w for h in hist.values() for a, p in h.items() for k, w in p.items() if a in anim.get(ssec[k], ()))
    ANIM_T = float(os.environ.get("ANIM_T", 0.15)); ANIM_CAP = float(os.environ.get("ANIM_CAP", 12))
    ANIM_W = float(os.environ.get("ANIM_W", 0)) or (max(1.0, min(ANIM_CAP, ANIM_T * (tw - aw) / ((1 - ANIM_T) * aw))) if aw else 1.0)
    for h in hist.values():
        for a, prof in h.items():
            for k in prof:
                if a in anim.get(ssec[k], ()): prof[k] *= ANIM_W
    tw = sum(w for h in hist.values() for p in h.values() for w in p.values())
    aw = sum(w for h in hist.values() for a, p in h.items() for k, w in p.items() if a in anim.get(ssec[k], ()))
    print(f"animated colour weight {aw:.0f} of {tw:.0f} ({100 * aw / max(tw, 1):.1f}%, after x{ANIM_W:.1f})")
    if os.environ.get("TP_DRY"): return
    # line 1: fixed colours per section from build/plans/objline<plan>.asm; source 256 + j = its slot j
    import re
    fx = os.environ.get("OBJLINE") or os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "build", "plans", f"objline{plan_no}.asm")
    FIX = [[c9(int(x[1:], 16)) for x in r.split(",")] for r in
           re.findall(r"dc\.w\t(\$[0-9A-F]{4}(?:,\$[0-9A-F]{4}){15})", open(fx).read())] if os.path.exists(fx) else []
    def fixrow(k):
        s0 = secs[ssec[k]]
        return FIX[s0 if s0 < len(FIX) else 0] if FIX else [(99, 99, 99)] * 16
    DS = [[[dist(cg[a], cg[b]) for b in range(256)] + [dist(cg[a], f) for f in fixrow(k)] for a in range(256)]
          for k, cg in enumerate(cgs)]
    NS = len(secs)

    # ---- lines: each slot = one source per section
    hud = sorted(i for i in hudidx if i)
    print(f"HUD (OBJ palette {HUD_PAL}) colors used: {hud}")
    o1 = max((p for p in objuse if p not in (1, HUD_PAL)), key=lambda p: objuse[p], default=4)
    STABLE0 = [1, 2, 3] + list(range(10, 16))      # Mega Man's slots that no weapon changes
    SLOTS = {0: STABLE0, 1: list(range(1, 16)), 2: hud + [i for i in range(1, 16) if i not in hud], 3: list(range(4, 14))}   # 14 = text-box white, 15 = margin black
    PIN = {0: [0x90 + i for i in STABLE0], 1: ([256 + j for j in range(1, 16)] if FIX else []), 2: [0x80 + HUD_PAL * 16 + i for i in hud], 3: []}
    CAP = {0: len(STABLE0), 1: 15, 2: 15, 3: 10}
    BGLINES = (0, 1, 2, 3) if FIX else (0, 2, 3)
    cand = [a for a in range(16, 128) if a & 15]      # BG CGRAM indices as sources

    def scost(a, prof, src):          # src: tuple of sources per section
        return sum(w * DS[k][a][src[ssec[k]]] for k, w in prof.items())
    def ucost(h, line):               # unit cost on a line: each index to its best slot
        if not line: return 1e18
        return sum(min(scost(a, prof, s) for s in line) for a, prof in h.items())

    def fit(H, L, init=None, lloyd=True):
        """Lloyd iterations: assign indices to slots, then pick each slot's source
        per section (pinned slots fixed). Returns list of per-section source tuples."""
        pins = [tuple([b] * NS) for b in PIN[L]]
        if not H: return pins
        if init is None:              # greedy single-source start (candidates: H's own indices)
            S = list(pins)
            C = {a: {b: scost(a, prof, (b,) * NS) for b in list(H) + PIN[L]} for a, prof in H.items()}
            cur = {a: min((C[a][b] for b in PIN[L]), default=1e18) for a in H}
            while len(S) < CAP[L]:
                left = [b for b in H if (b,) * NS not in S]
                if not left: break
                best = min(left, key=lambda b: sum(min(cur[a], C[a][b]) for a in H))
                S.append((best,) * NS)
                for a in H: cur[a] = min(cur[a], C[a][best])
        else:
            S = list(init)
        for _ in range(8 if lloyd else 0):
            groups = [[] for _ in S]
            for a, prof in H.items():
                groups[min(range(len(S)), key=lambda j: scost(a, prof, S[j]))].append(a)
            new = list(S)
            for j in range(len(pins), len(S)):
                if not groups[j]: continue
                src = []
                for sec in range(NS):
                    items = [(a, k, w) for a in groups[j] for k, w in H[a].items() if ssec[k] == sec]
                    if not items: src.append(S[j][sec]); continue     # unused there: keep
                    def c(b): return sum(w * DS[k][a][b] for a, k, w in items)
                    src.append(min(cand, key=c))
                new[j] = tuple(src)
            if new == S: break
            S = new
        return S

    def pool(units):
        H = {}
        for t in units:
            for a, prof in hist[t].items():
                ha = H.setdefault(a, {})
                for k, w in prof.items(): ha[k] = ha.get(k, 0) + w
        return H

    def run(g2, lloyd):
        lines = {0: fit({}, 0), 1: fit({}, 1)}
        for L, grp in ((2, g2), (3, set(range(8)) - g2)):
            lines[L] = fit(pool(t for t, p in own.items() if p in grp), L, None, lloyd)
        assign = {}
        for it in range(10):
            new = {t: min(BGLINES, key=lambda L: ucost(h, lines[L])) for t, h in hist.items()}
            if new == assign: break
            assign = new
            for L in (2, 3):
                lines[L] = fit(pool(t for t in hist if assign[t] == L), L, lines[L] if lloyd else None, lloyd)
        tot = sum(ucost(h, lines[assign[t]]) for t, h in hist.items())
        return tot, lines, assign

    pals = sorted({p for p in own.values()})
    best = None
    for mask in range(1, 1 << len(pals)):
        g2 = {p for i, p in enumerate(pals) if (mask >> i) & 1}
        r = run(g2, False)
        if best is None or r[0] < best[0]:
            best = r + (g2,); print(f"split {sorted(g2)}: error {r[0]:.0f}")
    # per-section sources: refine the best plan (Lloyd + tile reassignment)
    _, lines, assign, _ = best
    for it in range(6):
        for L in (2, 3):
            lines[L] = fit(pool(t for t in hist if assign[t] == L), L, lines[L], True)
        new = {t: min(BGLINES, key=lambda L: ucost(h, lines[L])) for t, h in hist.items()}
        tot = sum(ucost(h, lines[new[t]]) for t, h in hist.items())
        print(f"per-section refinement {it}: error {tot:.0f}")
        if new == assign: break
        assign = new

    # ---- outputs
    def slot_for(L, a, prof): return SLOTS[L][min(range(len(lines[L])), key=lambda j: scost(a, prof, lines[L][j]))]
    tiles, solid = {}, {}
    for t, L in assign.items():
        if isinstance(t, tuple):
            _, p, n = t
            solid[p * 16 + n] = [L, slot_for(L, p * 16 + n, vis[t])]
            continue
        p = own[t]
        tiles[t] = [L, [0] + [slot_for(L, p * 16 + i, vis[t]) for i in range(1, 16)]]
    linemap = [3] * 24; remap = {}
    allp = {k: 1 for k in range(len(states))}
    for p in range(8):
        votes = {}
        for t, q in own.items():
            if q == p: votes[assign[t]] = votes.get(assign[t], 0) + 1
        L = max(votes, key=votes.get) if votes else 3
        linemap[p] = L
        remap[p] = [0] + [slot_for(L, p * 16 + i, allp) for i in range(1, 16)]
    for q in range(8): linemap[8 + q] = 3
    for p in range(8): linemap[16 + p] = 1
    linemap[16 + 1] = 0; linemap[16 + o1] = 1; linemap[16 + HUD_PAL] = 2
    def slots_for(sec):
        sl = [0] * 64
        for L in (0, 2, 3):
            for j, src in enumerate(lines[L]): sl[L * 16 + SLOTS[L][j]] = src[sec]
        sl[1:16] = [0x90 + i for i in range(1, 16)]   # line 0 = Mega Man's whole palette (4-9 too)
        sl[16:32] = [0x80 + o1 * 16 + i for i in range(16)]
        sl[16] = 0x80 + o1 * 16
        sl[49:52] = [1, 2, 3]
        return sl
    os.makedirs(out, exist_ok=True)
    with open(os.path.join(out, f"plan{plan_no}.asm"), "w") as f:
        f.write(f"; generated by tools/tileplan.py (stage {stage})\n")
        f.write("\tdc.b\t" + ",".join(str(x) for x in linemap) + "\n")
        sl = slots_for(0)
        for k in range(0, 64, 16): f.write("\tdc.b\t" + ",".join(f"${x:02X}" for x in sl[k:k + 16]) + "\n")
        f.write("\tdc.w\t$0000\n")
    with open(os.path.join(out, f"plan{plan_no}_sec.asm"), "w") as f:
        f.write(f"; generated by tools/tileplan.py: line 2-3 slot sources per value of SNES ${SECTION:04X}\n")
        f.write(f"PlanSections{plan_no}:\n\tdc.w\t{max(secs) + 1}\n")
        for s in range(max(secs) + 1):
            sl = slots_for(secs.index(s) if s in secs else 0)
            f.write(f"\tdc.b\t" + ",".join(f"${x:02X}" for x in sl[32:64]) + f"\t; section {s}\n")
    json.dump({"stage": stage, "plan": plan_no, "remap": {str(p): remap[p] for p in remap},
               "owner": {str(t): p for t, p in own.items()},
               "tiles": {str(t): v for t, v in tiles.items()},
               "solid": {str(k): v for k, v in solid.items()}}, open(os.path.join(out, f"plan{plan_no}.json"), "w"))
    ex = tot = 0; st = {False: [0, 0, 0], True: [0, 0, 0]}   # unweighted: exact, total, error
    for t, h in hist.items():
        for a, prof in h.items():
            for k, w in prof.items():
                tot += w
                d = min(DS[k][a][s[ssec[k]]] for s in lines[assign[t]])
                if d == 0: ex += w
                an = a in anim.get(ssec[k], ()); u = w / ANIM_W if an else w
                st[an][1] += u; st[an][2] += u * d
                if d == 0: st[an][0] += u
    for an in (False, True):
        e, n, er = st[an]
        print(f"{'animated' if an else 'static'} BG pixels: exact {100 * e / max(n, 1):.1f}%, mean error {er / max(n, 1):.2f}")
    print(f"OBJ palettes: 1 on line 0, {o1} on line 1, HUD {HUD_PAL} on line 2; BG units per line "
          f"{ {L: sum(1 for t in assign if assign[t] == L) for L in BGLINES} }")
    print(f"background pixels with exact color: {100 * ex / max(tot, 1):.1f}%  (units: {len(hist)})")

if __name__ == "__main__":
    main(sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), sys.argv[4])
