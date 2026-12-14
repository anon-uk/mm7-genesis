#!/usr/bin/env python3
"""stagesel_plan.py <snapshot>... : palette plan 9 (Stage Select) from Snes9x snapshots.

Each snapshot is a path prefix with .vram (SNES VRAM) and .ram (WRAM) files, taken on
the Stage Select screen (Wave 1, Wave 2, Wily). The screen is BG2, BG1 on Wave 2 (BG3 and
colour math change no pixel) plus the OBJ palette 0 cursor. BG2 map at VRAM word $5800, BG1
map at $5000, tiles at word $1000 for both; the tiles come from graphics set 26 (loaded at word $1100).

Plan: line 3 slots 1-6 hold the cursor (OBJ palette 0, indices 1-6, exact). Every BG2
tile picks one of the 4 lines and each of its colours the nearest slot there (k-means over
tiles and line colours; a line's colours are SNES CGRAM colours, so a slot's source is a
CGRAM index and fades follow it).

Writes build/plans/plan9.json (tiles: tile -> [line, remap], solid tiles) for
gfxconv.py --variants and build/plans/plan9.asm (the GenPlans record).
"""
import collections, json, os, random, struct, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from planner import c9, dist, tile_px

CURSOR = [0x81, 0x82, 0x83, 0x84, 0x85, 0x86]     # OBJ palette 0, line 3 slots 1-6

def load(prefix):
    v = open(prefix + ".vram", "rb").read(); r = open(prefix + ".ram", "rb").read()
    cg = [struct.unpack_from("<H", r, 0x300 + i * 2)[0] for i in range(256)]
    cells = []
    for base, on in ((0x5800, True), (0x5000, r[0xBA] & 1)):     # BG2; BG1 (Wave 2 portraits) when shown
        if not on: continue
        for row in range(28):
            for col in range(32):
                w = struct.unpack_from("<H", v, (base + row * 32 + col) * 2)[0]
                cells.append((w & 0x3FF, (w >> 10) & 7))
    return v, cg, cells

def main(prefixes, out):
    snaps = [load(p) for p in prefixes]
    cg = snaps[0][1]
    assert all(s[1] == cg for s in snaps), "CGRAM differs between snapshots"
    units = {}            # tile -> (palette, Counter index -> pixels)
    for v, _, cells in snaps:
        for t, p in cells:
            if t not in units: units[t] = (p, collections.Counter(), tile_px(v, t))
            pp, h, px = units[t]
            assert pp == p, f"tile {t} used with palettes {pp} and {p}"
            if t < 16: h[t] += 64       # solid tile: colour index t of palette p
            else:
                for i in px:
                    if i: h[i] += 1
    col = lambda p, i: c9(cg[p * 16 + i])
    # candidate colours and a CGRAM index for each
    src = {}
    for t, (p, h, _) in units.items():
        for i in h: src.setdefault(col(p, i), p * 16 + i)
    for k, s in enumerate(CURSOR): src[c9(cg[s])] = s
    fixed = {3: [c9(cg[s]) for s in CURSOR]}
    tl = {t: collections.Counter({col(p, i): n for i, n in h.items()}) for t, (p, h, _) in units.items()}
    for t in tl:                       # (merge equal colours)
        pass

    def cost(hist, line):
        return sum(n * min(dist(c, x) for x in line) for c, n in hist.items())

    def fit(assigned, L):
        """<= 15 colours (minus fixed) for the pixels of the tiles on line L: weighted k-medoids."""
        h = collections.Counter()
        for t in assigned: h.update(tl[t])
        fx = fixed.get(L, [])
        k = 15 - len(fx)
        cand = list(h)
        if len(set(cand) - set(fx)) <= k: return fx + [c for c in cand if c not in fx]
        cur = fx + sorted((c for c in cand if c not in fx), key=lambda c: -h[c])[:k]
        for _ in range(20):
            groups = collections.defaultdict(collections.Counter)
            for c, n in h.items():
                groups[min(range(len(cur)), key=lambda j: dist(c, cur[j]))][c] += n
            new = list(fx)
            for j in range(len(fx), len(cur)):
                g = groups.get(j)
                if not g: new.append(cur[j]); continue
                new.append(min(g, key=lambda m: sum(n * dist(c, m) for c, n in g.items())))
            # unused slots: worst-served colour
            if new == cur: break
            cur = new
        return cur

    best = None
    tiles = sorted(tl)
    for seed in range(12):
        rnd = random.Random(seed)
        # init: palettes 1, 2 on lines 0/1, portraits spread; random for seeds > 0
        asg = {}
        for t in tiles:
            p = units[t][0]
            asg[t] = {1: 0, 2: 1, 3: 2, 4: 2, 5: 3, 6: 3, 7: 2}.get(p, 0) if seed == 0 else rnd.randrange(4)
        lines = [fit([t for t in tiles if asg[t] == L], L) for L in range(4)]
        for it in range(30):
            ch = 0
            for t in tiles:
                b = min(range(4), key=lambda L: cost(tl[t], lines[L]))
                if b != asg[t]: asg[t] = b; ch += 1
            lines = [fit([t for t in tiles if asg[t] == L], L) for L in range(4)]
            if not ch: break
        err = sum(cost(tl[t], lines[asg[t]]) for t in tiles)
        print(f"seed {seed}: error {err}", file=sys.stderr)
        if best is None or err < best[0]: best = (err, dict(asg), [list(l) for l in lines])
    err, asg, lines = best
    tot = sum(sum(h.values()) for h in tl.values())
    print(f"best error {err} over {tot} px (mean {err / tot:.2f})", file=sys.stderr)
    for L in range(4): lines[L] = lines[L] + [lines[L][0]] * (15 - len(lines[L]))
    # json for gfxconv.py --variants
    tj, solid = {}, {}
    for t in tiles:
        p, h, _ = units[t]; L = asg[t]
        rm = [0] + [1 + min(range(15), key=lambda j: dist(col(p, i), lines[L][j])) for i in range(1, 16)]
        if t < 16: solid[p * 16 + t] = [L, rm[t]]
        else: tj[t] = [L, rm]
    json.dump({"remap": {}, "owner": {}, "tiles": tj, "solid": solid}, open(os.path.join(out, "plan9.json"), "w"))
    with open(os.path.join(out, "plan9.asm"), "w") as f:
        f.write("; generated by tools/stagesel_plan.py: Stage Select, BG2 tiles per tile on 4 lines, cursor on line 3\n")
        f.write("\tdc.b\t0,0,1,0,2,1,2,0, 3,3,3,3,3,3,3,3, 3,3,3,3,3,3,3,3\n")
        for L in range(4):
            f.write("\tdc.b\t$00," + ",".join("$%02X" % src[c] for c in lines[L]) + "\n")
        f.write("\tdc.w\t$0000\n")

if __name__ == "__main__":
    main(sys.argv[1:], os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "build", "plans"))
