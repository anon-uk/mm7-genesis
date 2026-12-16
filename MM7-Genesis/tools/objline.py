#!/usr/bin/env python3
"""objline.py <snapshot dir> <stage> <plan number> <out dir>

Fixed sprite palette line 1 for a stage plan (owner's choice, 2026-12-13: stable enemy colours instead of the
runtime refit of GenObjSharedL1, which shifted colours as enemies came and went). For each stage section
(SNES $0B7E) it gathers the pixels of every on-screen sprite whose OBJ palette is not Mega Man's (1) or the
HUD's (3), weighted by count, and picks 15 real SNES colours by weighted k-medoids (Genesis 3-bit colour
space, planner.dist). At runtime every other OBJ palette is mapped index by index onto these 15 colours
(GenObjLutLW), so a given enemy always looks the same in a section.
Writes out/objline<N>.asm: ObjLine<N>: dc.w sections, then per section 16 SNES BGR555 words (slot 0 unused).
Sections never seen get the stage-wide set."""
import glob, os, struct, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from planner import c9, dist, tile_px

HUD_PAL = 3
SECTION = 0xB7E

def medoids(hist, k=15):
    cols = sorted(hist, key=lambda c: -hist[c])
    if len(cols) <= k: return cols
    g = {c: c9(c) for c in cols}
    cent = [cols[0]]                              # farthest-point start, weighted
    while len(cent) < k:
        cent.append(max((c for c in cols if c not in cent),
                        key=lambda c: hist[c] * min(dist(g[c], g[m]) for m in cent)))
    for _ in range(12):
        groups = {m: [] for m in cent}
        for c in cols: groups[min(cent, key=lambda m: dist(g[c], g[m]))].append(c)
        new = []
        for m, mem in groups.items():
            if not mem: new.append(m); continue
            new.append(min(mem, key=lambda a: sum(hist[b] * dist(g[a], g[b]) for b in mem)))
        if sorted(new) == sorted(cent): break
        cent = new
    return sorted(cent, key=lambda c: -sum(hist[b] for b in cols if min(cent, key=lambda m: dist(g[b], g[m])) == c))

def order(cs, hi):
    """Slot order for the chosen colours: put each colour at the palette index its pixels use most
    (weighted by pixels mapped to it), so the dominant enemy palette maps index for index onto line 1
    and its tiles need no runtime recolouring (OBJ_LUTDIFF identity)."""
    if not cs: return cs
    g = {c: c9(c) for c in cs}
    W = {}                                        # (chosen colour, slot) -> weight
    for (c, q), n in hi.items():
        cc = c9(c); m = min(cs, key=lambda k: dist(cc, g[k]))
        W[(m, q)] = W.get((m, q), 0) + n * (4 if c == m else 1)   # exact colour at its own index: identity
    slot = {}; used = set()
    for (m, q), n in sorted(W.items(), key=lambda t: -t[1]):
        if m in slot or q in used: continue
        slot[m] = q; used.add(q)
    free = [q for q in range(1, 16) if q not in used]
    for m in cs:
        if m not in slot: slot[m] = free.pop(0)
    out = [0] * 15
    for m, q in slot.items(): out[q - 1] = m
    return out

def main(snapdir, stage, plan_no, out):
    w16 = lambda r, a: struct.unpack_from("<H", r, a)[0]
    per = {}                                      # section -> {snes colour: weight}
    pidx = {}                                     # section -> {(colour, index): weight}
    for vf in sorted(glob.glob(os.path.join(snapdir, "*.vram"))):
        r = open(vf[:-5] + ".ram", "rb").read()
        if r[0xDF] != 6 or r[0xB73] != stage or r[0xAD] != 0x0F: continue
        v = open(vf, "rb").read(); h = per.setdefault(r[SECTION], {}); hi = pidx.setdefault(r[SECTION], {}); cache = {}
        for i in range(128):
            x, y, t, a = r[0x700 + i * 4: 0x704 + i * 4]
            if 224 <= y < 240: continue
            p = (a >> 1) & 7
            if p in (1, HUD_PAL): continue
            tt = t | (a & 1) << 8
            big = (r[0x900 + i // 4] >> ((i & 3) * 2)) & 2
            for dy in range(2 if big else 1):
                for dx in range(2 if big else 1):
                    tn = 0x500 + ((tt + dx + dy * 16) & 0x1FF)
                    if tn not in cache: cache[tn] = tile_px(v, tn)
                    for q in cache[tn]:
                        if q:
                            c = w16(r, 0x300 + (0x80 + p * 16 + q) * 2) & 0x7FFF
                            h[c] = h.get(c, 0) + 1
                            hi[(c, q)] = hi.get((c, q), 0) + 1
    # BGW > 0 (joint plan): the background's visible pixel colours count too, scaled so they weigh
    # BGW times the sprites' in each section; line 1 then also carries colours the BG lines lack
    bgw = float(os.environ.get("BGW", 0))
    if bgw:
        bg = {}
        for vf in sorted(glob.glob(os.path.join(snapdir, "*.vram")))[::3]:
            r = open(vf[:-5] + ".ram", "rb").read()
            if r[0xDF] != 6 or r[0xB73] != stage or r[0xAD] != 0x0F: continue
            v = open(vf, "rb").read(); h = bg.setdefault(r[SECTION], {}); cache = {}
            for base, sx, sy, bit in ((0x5000, 0xAE, 0xB0, 1), (0x5800, 0xB2, 0xB4, 2)):
                if not r[0xBA] & bit: continue
                X, Y = w16(r, sx), w16(r, sy)
                for cy in range(28):
                    for cx in range(32):
                        x = ((X >> 3) + cx) & 63; y = ((Y >> 3) + cy) & 31
                        w = w16(v, (base + (x >> 5) * 1024 + y * 32 + (x & 31)) * 2)
                        t, p = w & 0x3FF, (w >> 10) & 7
                        if t < 16:
                            if t: c = w16(r, 0x300 + (p * 16 + t) * 2) & 0x7FFF; h[c] = h.get(c, 0) + 64
                            continue
                        if t not in cache: cache[t] = tile_px(v, t)
                        for q in cache[t]:
                            if q: c = w16(r, 0x300 + (p * 16 + q) * 2) & 0x7FFF; h[c] = h.get(c, 0) + 1
        for s, h in bg.items():
            sp = sum(per.get(s, {}).values()) or 1; tb = sum(h.values()) or 1
            ps = per.setdefault(s, {})
            for c, n in h.items(): ps[c] = ps.get(c, 0) + n * bgw * sp / tb
    allh = {}
    for h in per.values():
        for c, n in h.items(): allh[c] = allh.get(c, 0) + n
    glob_set = medoids(allh) if allh else []
    nsec = max(per) + 1 if per else 1
    os.makedirs(out, exist_ok=True)
    with open(os.path.join(out, f"objline{plan_no}.asm"), "w") as f:
        f.write(f"; generated by tools/objline.py (stage {stage}): fixed sprite line 1 per section ($0B7E)\n")
        f.write(f"ObjLine{plan_no}:\n\tdc.w\t{nsec}\n")
        for s in range(nsec):
            cs = medoids(per[s]) if per.get(s) else glob_set
            hi = pidx.get(s) or {k: n for d in pidx.values() for k, n in d.items()}
            cs = order(cs[:15], hi)
            f.write("\tdc.w\t$0000," + ",".join(f"${c:04X}" for c in cs) + f"\t; section {s}\n")
    print(f"stage {stage:X}: {nsec} sections, sprite colours seen {len(allh)}")

if __name__ == "__main__":
    main(sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), sys.argv[4])
