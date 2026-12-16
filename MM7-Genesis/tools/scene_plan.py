#!/usr/bin/env python3
"""scene_plan.py [--mm=P] [--prio] [--obj=W] PLAN NAME SNAPSHOT... : stage-style palette plan for a one-screen scene.

For screens that are not stages but show Mega Man and other characters (Auto's shop,
Dr. Light's lab). The plan is laid out like a stage plan (tileplan.py), so the
sprite machinery of the stages runs on it (plans >= 13 get GEN_DYNOBJ):
  line 0  Mega Man's SNES OBJ palette (1, or --mm=P; GEN_MMPAL at runtime), exact.
          BG tiles may use slots 1-3, 10-15.
  line 1  the dynamic sprite line (GenObjSharedL1): no BG tile.
  line 2  free: 15 BG colours.
  line 3  slots 1-3 BG3 palette 0 (text), 14 text-box white, 15 black; 4-13 free.
Every BG1/BG2 tile picks a line and each of its colours a slot (k-medoids over tiles
and line colours). Free slots show the live colour of a SNES CGRAM index, so fades follow.

Snapshots are path prefixes with .ram (SNES WRAM, CGRAM copy at $0300) and .vram.
BG1 map at VRAM word $5000, BG2 at $5800 (each when enabled in TM = $BA), tiles at word $1000.
--obj=W: also fit the other sprite palettes' colours (weight W per pixel) into lines 2-3;
GenObjSceneLine maps a palette to line 1, 2 or 3, whichever fits best.
--exact=P:L[,P:L] (intro_plan.py): SNES BG palette P is line L slot for slot (live colours, so
it may change between the scenes the plan covers); no other tile or sprite uses line L.
--prio: every BG tile high priority (line bit 2), for screens where SNES OBJ priority 0
sprites hide behind BG1 (the plan's GenObjAttrBuild rule then puts priority 1-3 in front).
Writes build/plans/plan<PLAN>.json (for gfxconv.py --variants) and plan<PLAN>.asm.
"""
import collections, json, os, random, struct, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from planner import c9, dist, tile_px

SOL = 1 << 16                               # key of solid tile t of SNES palette p: SOL + p * 16 + t
STABLE0 = [1, 2, 3, 10, 11, 12, 13, 14, 15]
WHITE, BLACK = (31, 31, 31), (0, 0, 0)

def load(prefix, layers=3):
    v = open(prefix + ".vram", "rb").read(); r = open(prefix + ".ram", "rb").read()
    cg = [struct.unpack_from("<H", r, 0x300 + i * 2)[0] for i in range(256)]
    cells = []
    for base, bit in ((0x5000, 1), (0x5800, 2)):
        if not r[0xBA] & bit & layers: continue
        for k in range(1024):
            w = struct.unpack_from("<H", v, (base + k) * 2)[0]
            cells.append((w & 0x3FF, (w >> 10) & 7))
    return v, cg, cells, r

def obj_hist(v, r, cg, skip):
    """OBJ palette -> Counter(colour -> pixels) of the visible sprites (OAM at $0700/$0900,
    OBJ tiles at VRAM word $6000, small 8x8 / large 16x16)."""
    out = collections.defaultdict(collections.Counter)
    for k in range(128):
        x, y, t, a = r[0x700 + k * 4:0x704 + k * 4]
        hi = (r[0x900 + k // 4] >> (2 * (k & 3))) & 3
        if y >= 224 and y < 240: continue
        p = (a >> 1) & 7
        if p == skip: continue
        t |= (a & 1) << 8
        n = 2 if hi & 2 else 1
        for dy in range(n):
            for dx in range(n):
                tt = (t & 0x100) | ((((t >> 4) + dy) & 15) << 4) | ((t + dx) & 15)
                off = 0x6000 * 2 + tt * 32
                for row in range(8):
                    for b in range(8):
                        i = 0
                        for pl in range(4): i |= ((v[off + (pl // 2) * 16 + row * 2 + (pl & 1)] >> (7 - b)) & 1) << pl
                        if i: out[p][c9(cg[0x80 + p * 16 + i])] += 1
    return out

def main(plan, name, prefixes, out, mm=1, prio=False, objw=0, exact=None, window=0, layers=3, textpal=0):
    snaps = [load(p, layers) for p in prefixes]
    cg = snaps[0][1]
    col = lambda p, i: c9(cg[p * 16 + i])
    use = collections.defaultdict(collections.Counter)     # tile -> palette -> cells
    px = {}
    for v, _, cells, _r in snaps:
        for t, p in cells:
            use[t][p] += 1
            if t not in px: px[t] = tile_px(v, t)
    exact = dict(exact or [])               # SNES BG palette -> line, slot for slot
    units = {}; exact_t = {}
    for t, pc in list(use.items()):          # solid tiles 0-15: one unit per palette used
        if t >= 16: continue
        del use[t]
        for p, n in pc.items(): use[SOL + p * 16 + t] = collections.Counter({p: n})
    for t, pc in use.items():
        if pc.most_common(1)[0][0] in exact:
            exact_t[t] = pc.most_common(1)[0][0]; continue
        p = pc.most_common(1)[0][0]
        if len(pc) > 1: print(f"tile {t}: palettes {dict(pc)}, using {p}", file=sys.stderr)
        h = collections.Counter()
        if t >= SOL: h[(t - SOL) % 16] += 64 * sum(pc.values())
        else:
            for i in px[t]:
                if i: h[i] += sum(pc.values())
        if h: units[t] = (p, h)
    tl = {t: collections.Counter() for t in units}
    src = {}
    for t, (p, h) in units.items():
        for i, n in h.items():
            tl[t][col(p, i)] += n; src.setdefault(col(p, i), p * 16 + i)
    # fixed slots per line: slot -> (colour, source)
    MM = 0x80 + 16 * (mm or 0)             # Mega Man's OBJ palette in CGRAM (mm None: no Mega
    fixed = {0: {s: (c9(cg[MM + s]), MM + s) for s in STABLE0} if mm is not None else {},   # sprite, line 0 all BG)
             2: {},
             3: {i: (c9(cg[textpal * 4 + i]), textpal * 4 + i) for i in (1, 2, 3)}}   # BG3 text palette
    fixed[3].update({14: (WHITE, None), 15: (BLACK, None)})
    free = {0: [] if mm is not None else list(range(1, 16)), 2: list(range(1, 16)), 3: list(range(4, 14))}
    LINES = (0, 2, 3)
    for P, XL in exact.items():
        fixed[XL] = {i: (col(P, i), P * 16 + i) for i in range(1, 16)}; free[XL] = []
        LINES = tuple(L for L in LINES if L != XL)
    allowed = {t: LINES for t in tl}
    if objw:                               # sprite colours on lines 2-3 (GenObjSceneLine)
        for v, _, _, r in snaps:
            for p, h in obj_hist(v, r, cg, mm).items():
                key = -1 - p
                tl.setdefault(key, collections.Counter())
                for c, n in h.items():
                    tl[key][c] += n * objw
                    src.setdefault(c, 0x80 + p * 16 + [i for i in range(1, 16) if c9(cg[0x80 + p * 16 + i]) == c][0])
                allowed[key] = tuple(L for L in (2, 3) if L in LINES)

    def palette(L, chosen):                 # slot -> colour for the line
        d = {s: c for s, (c, _) in fixed[L].items()}
        for s, c in zip(free[L], chosen): d[s] = c
        return d

    def cost(hist, pal):
        cs = list(pal.values())
        if not cs: return 10 ** 12           # empty line (no fixed slots, nothing fitted yet)
        return sum(n * min(dist(c, x) for x in cs) for c, n in hist.items())

    def fit(assigned, L):
        h = collections.Counter()
        for t in assigned: h.update(tl[t])
        fx = [c for c, _ in fixed[L].values()]
        k = len(free[L])
        if not k: return []
        cand = [c for c in h if c not in fx]
        if len(cand) <= k: return cand
        # start from the colours worst served by the fixed slots, weighted
        cur = sorted(cand, key=lambda c: -h[c] * (min((dist(c, x) for x in fx), default=10**6) + 1))[:k]
        for _ in range(25):
            allc = fx + cur
            groups = collections.defaultdict(collections.Counter)
            for c, n in h.items():
                groups[min(range(len(allc)), key=lambda j: dist(c, allc[j]))][c] += n
            new = []
            for j in range(len(fx), len(allc)):
                g = groups.get(j)
                new.append(min(g, key=lambda m: sum(n * dist(c, m) for c, n in g.items())) if g else allc[j])
            if new == cur: break
            cur = new
        return cur

    tiles = sorted(tl)
    units_bg = [t for t in tiles if t >= 0]
    best = None
    for seed in range(8):
        rnd = random.Random(seed)
        asg = {t: (2 if seed == 0 else rnd.choice(allowed[t])) for t in tiles}
        ch = {L: fit([t for t in tiles if asg[t] == L], L) for L in LINES}
        for it in range(30):
            pals = {L: palette(L, ch[L]) for L in LINES}
            n = 0
            for t in tiles:
                b = min(allowed[t], key=lambda L: cost(tl[t], pals[L]))
                if b != asg[t]: asg[t] = b; n += 1
            ch = {L: fit([t for t in tiles if asg[t] == L], L) for L in LINES}
            if not n: break
        pals = {L: palette(L, ch[L]) for L in LINES}
        err = sum(cost(tl[t], pals[asg[t]]) for t in tiles)
        print(f"seed {seed}: error {err}", file=sys.stderr)
        if best is None or err < best[0]: best = (err, dict(asg), ch)
    err, asg, ch = best
    pals = {L: palette(L, ch[L]) for L in LINES}
    tot = sum(sum(h.values()) for h in tl.values())
    print(f"plan {plan} ({name}): {len(tiles)} tiles, mean error {err / tot:.2f}", file=sys.stderr)
    tj, solid = {}, {}
    for t in units_bg:
        p, h = units[t]; L = asg[t]; pal = pals[L]
        rm = [0] + [min(pal, key=lambda s: dist(col(p, i), pal[s])) for i in range(1, 16)]
        Lp = L | (4 if prio else 0)          # bit 2: high priority (GenMapWord)
        if t >= SOL: solid[t - SOL] = [Lp, rm[(t - SOL) % 16]]
        else: tj[t] = [Lp, rm]
    for t, p in exact_t.items():
        Lp = exact[p] | (4 if prio else 0)
        if t >= SOL: solid[t - SOL] = [Lp, (t - SOL) % 16]
        else: tj[t] = [Lp, list(range(16))]
    json.dump({"remap": {}, "owner": {}, "tiles": tj, "solid": solid},
              open(os.path.join(out, f"plan{plan}.json"), "w"))
    srcrow = {}
    for L in sorted(set(LINES) | set(exact.values())):
        row = [0] * 16
        for s, (c, sc) in fixed[L].items(): row[s] = sc or 0
        for s, c in zip(free[L], ch.get(L, [])): row[s] = src[c]
        for s in range(1, 16):
            if L == 0 and s not in fixed[0] and mm is not None: row[s] = MM + s
        srcrow[L] = row
    srcrow[1] = [0xD0 + s for s in range(16)]
    srcrow[1][0] = 0xD0
    srcrow[0][0] = 0
    with open(os.path.join(out, f"plan{plan}.asm"), "w") as f:
        f.write(f"; generated by tools/scene_plan.py: {name}\n")
        f.write("\tdc.b\t" + ",".join(["2"] * 8 + ["3"] * 8 + [str(int(p != mm)) for p in range(8)]) + "\n")
        for L in range(4):
            f.write("\tdc.b\t" + ",".join("$%02X" % x for x in srcrow[L]) + "\n")
        f.write("\tdc.w\t$%04X\n" % window)

if __name__ == "__main__":
    a = sys.argv[1:]
    mm, prio, objw, exact = 1, False, 0, None
    while a[0].startswith("--"):
        o = a.pop(0)
        if o.startswith("--mm="): mm = int(o[5:])
        elif o == "--prio": prio = True
        elif o.startswith("--obj="): objw = float(o[6:])
        elif o.startswith("--exact="): exact = [tuple(int(x) for x in e.split(":")) for e in o[8:].split(",")]
    main(int(a[0]), a[1], a[2:], os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "build", "plans"), mm, prio, objw, exact)
