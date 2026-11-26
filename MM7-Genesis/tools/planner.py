#!/usr/bin/env python3
"""Per-stage palette planner.

planner.py <snapshot dir> <stage> <plan number> <out dir>

Reads Snes9x snapshots (VRAM + WRAM) taken across a stage, and plans how the
stage's SNES palettes map onto the Genesis's 4 lines:
  lines 0-1: sprite palettes (the two most used OBJ palettes, shown exactly)
  lines 2-3: background palettes, split into two groups, each reduced to the
             colors that matter (line 3 keeps slots 1-3 for the BG3 text layer)
Writes:
  out/plan<N>.asm   plan record for GenPlans (line map, slot sources, window)
  out/plan<N>.json  per SNES BG palette remap (index -> slot) and tile -> palette
                    ownership, used by gfxconv.py to bake recolored tiles.
"""
import json, os, struct, sys, glob

def c9(w):
    r, g, b = w & 31, (w >> 5) & 31, (w >> 10) & 31
    return (round(r * 7 / 31), round(g * 7 / 31), round(b * 7 / 31))

def dist(a, b): return 3 * (a[0] - b[0]) ** 2 + 4 * (a[1] - b[1]) ** 2 + 2 * (a[2] - b[2]) ** 2

def tile_px(v, t):
    off = 0x2000 + t * 32; out = []
    for row in range(8):
        for b in range(8):
            bit, i = 7 - b, 0
            for pl in range(4): i |= ((v[off + (pl // 2) * 16 + row * 2 + (pl & 1)] >> bit) & 1) << pl
            out.append(i)
    return out

def reduce(hist, k):
    cols = sorted(hist, key=lambda c: -hist[c])
    if len(cols) <= k: return cols
    cent = [cols[0]]
    while len(cent) < k:
        cent.append(max(cols, key=lambda c: min(dist(c, x) for x in cent) * hist[c] ** 0.5))
    for _ in range(12):
        acc = [[0, 0, 0, 0] for _ in cent]
        for c, n in hist.items():
            i = min(range(len(cent)), key=lambda j: dist(c, cent[j]))
            for d in range(3): acc[i][d] += c[d] * n
            acc[i][3] += n
        new = []
        for i, a in enumerate(acc):
            if not a[3]: new.append(cent[i]); continue
            m = tuple(a[d] / a[3] for d in range(3))
            new.append(min(hist, key=lambda c: dist(c, m)))
        if new == cent: break
        cent = new
    return list(dict.fromkeys(cent))

def main(snapdir, stage, plan_no, out):
    snaps = []
    for vf in sorted(glob.glob(os.path.join(snapdir, "*.vram"))):
        v = open(vf, "rb").read(); r = open(vf[:-5] + ".ram", "rb").read()
        if r[0xDF] == 6 and r[0xB73] == stage and r[0xAD] == 0x0F: snaps.append((v, r))
    print(f"{len(snaps)} usable snapshots")
    cg = {}                      # CGRAM index -> {color: count} over snapshots
    pairs = {}                   # (tile, pal) -> weight
    tilehist = {}                # (tile, pal) -> {color: count}
    objuse = {}
    for v, r in snaps:
        cgram = [struct.unpack_from("<H", r, 0x300 + i * 2)[0] for i in range(256)]
        for i, w in enumerate(cgram): cg.setdefault(i, {}); cg[i][c9(w)] = cg[i].get(c9(w), 0) + 1
        for base in (0x5000, 0x5800):
            for i in range(0x800):
                w = struct.unpack_from("<H", v, (base + i) * 2)[0]
                t, p = w & 0x3FF, (w >> 10) & 7
                pairs[(t, p)] = pairs.get((t, p), 0) + 1
        for i in range(128):
            y, a = r[0x701 + i * 4], r[0x703 + i * 4]
            if not 224 <= y < 240: objuse[(a >> 1) & 7] = objuse.get((a >> 1) & 7, 0) + 1
        for (t, p) in list(pairs):
            if (t, p) in tilehist: continue
            h = {}
            for i in tile_px(v, t):
                if i: h[c9(cgram[p * 16 + i])] = h.get(c9(cgram[p * 16 + i]), 0) + 1
            tilehist[(t, p)] = h
    col = {i: max(h, key=h.get) for i, h in cg.items()}   # usual color of each CGRAM entry
    # BG palettes in use (weight = pixels)
    palw = {}
    for (t, p), n in pairs.items():
        s = sum(tilehist.get((t, p), {}).values())
        if s: palw[p] = palw.get(p, 0) + n * s
    pals = sorted(palw)
    def hist_for(group):
        H = {}
        for (t, p), n in pairs.items():
            if p in group:
                for c, k in tilehist.get((t, p), {}).items(): H[c] = H.get(c, 0) + k * n
        return H
    best = None
    for mask in range(1 << len(pals)):
        g = [[p for i, p in enumerate(pals) if not (mask >> i) & 1], [p for i, p in enumerate(pals) if (mask >> i) & 1]]
        err = 0; lines = []
        for gi, grp in enumerate(g):
            H = hist_for(grp)
            rep = reduce(H, 15 if gi == 0 else 12) if H else []
            err += sum(n * min((dist(c, x) for x in rep), default=99) for c, n in H.items())
            lines.append(rep)
        if best is None or err < best[0]: best = (err, g, lines)
    _, groups, lines = best
    # slot sources: a CGRAM index whose usual color is the representative
    def src_of(colr, allowed):
        cands = [i for i in allowed if col[i] == colr]
        return cands[0] if cands else min(allowed, key=lambda i: dist(col[i], colr))
    linemap = [0] * 24; slots = [0] * 64
    remap = {}
    for gi, grp in enumerate(groups):
        L = 2 + gi
        first = 1 if L == 2 else 4                      # line 3: slots 1-3 = BG3 text
        allowed = [p * 16 + i for p in grp for i in range(1, 16)]
        for k, colr in enumerate(lines[gi]):
            slots[L * 16 + first + k] = src_of(colr, allowed)
        for p in grp:
            linemap[p] = L
            rm = [0]
            for i in range(1, 16):
                c = col[p * 16 + i]
                k = min(range(len(lines[gi])), key=lambda j: dist(c, lines[gi][j])) if lines[gi] else 0
                rm.append(first + k)
            remap[p] = rm
    for p in range(8):
        if p not in remap: linemap[p] = 2; remap[p] = list(range(16))
    # BG3 text: palette 1 (dialogue) colors in line 3 slots 1-3; all BG3 palettes -> line 3
    for q in range(8): linemap[8 + q] = 3
    slots[3 * 16 + 1: 3 * 16 + 4] = [1, 2, 3]        # BG3 palette 0 (dialogue text)
    # sprites: the two most used OBJ palettes on lines 0 and 1, others on line 1
    top = sorted(objuse, key=lambda p: -objuse[p])[:2] + [1, 3]
    o0, o1 = top[0], (top[1] if top[1] != top[0] else top[2])
    for p in range(8): linemap[16 + p] = 1
    linemap[16 + o0] = 0; linemap[16 + o1] = 1
    slots[0:16] = [0] + [128 + o0 * 16 + i for i in range(1, 16)]   # slot 0 = backdrop
    slots[16:32] = [128 + o1 * 16 + i for i in range(16)]
    slots[32] = 0; slots[48] = 0
    # tile ownership: most frequent palette per tile
    own = {}
    for (t, p), n in pairs.items():
        if sum(tilehist.get((t, p), {}).values()) == 0: continue
        if t not in own or n > pairs[(t, own[t])]: own[t] = p
    os.makedirs(out, exist_ok=True)
    with open(os.path.join(out, f"plan{plan_no}.asm"), "w") as f:
        f.write(f"; generated by tools/planner.py (stage {stage})\n")
        f.write("\tdc.b\t" + ",".join(str(x) for x in linemap) + "\n")
        for k in range(0, 64, 16): f.write("\tdc.b\t" + ",".join(f"${x:02X}" for x in slots[k:k + 16]) + "\n")
        f.write("\tdc.w\t$0000\n")   # window only for dialogue boxes (GenWindow)
    json.dump({"stage": stage, "plan": plan_no, "remap": {str(p): remap[p] for p in remap},
               "owner": {str(t): p for t, p in own.items()}}, open(os.path.join(out, f"plan{plan_no}.json"), "w"))
    exact = sum(n for c, n in hist_for(groups[0]).items() if c in lines[0]) + sum(n for c, n in hist_for(groups[1]).items() if c in lines[1])
    total = sum(hist_for(groups[0]).values()) + sum(hist_for(groups[1]).values())
    print(f"BG palettes {pals} -> line 2: {groups[0]}, line 3: {groups[1]}; OBJ palettes {o0}, {o1} on lines 0, 1")
    print(f"background pixels with exact color: {100 * exact / max(total, 1):.1f}%  (tiles owned: {len(own)})")

if __name__ == "__main__":
    main(sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), sys.argv[4])
