#!/usr/bin/env python3
"""Convert an MM7 level screen (SNES VRAM + CGRAM mirror) to Genesis data.

snes2gen.py <vram.bin> <ram.bin> <outdir>

SNES level layout (CODE_C039C7): mode 1, BG1 map $5000, BG2 map $5800 (64x32),
BG1/BG2 tiles at word $1000. Palette mirror is WRAM $0300 (BGR555).
Genesis plan: palette lines 2-3 hold the backgrounds (lines 0-1 are for sprites).

Palette planner: try every split of the SNES BG palettes into two groups, reduce
each group to 15 colors (9-bit, weighted k-means), keep the lowest-error split,
then move individual tiles to whichever line renders them better and refine.

Outputs: bg_tiles.bin (4bpp, tile 0 blank), plane_a.bin / plane_b.bin (64x32
name tables), bg_pal.bin (32 words: lines 2,3), info.txt (scroll, stats).
"""
import itertools, os, struct, sys

def c9(w):
    r, g, b = w & 31, (w >> 5) & 31, (w >> 10) & 31
    return (round(r * 7 / 31), round(g * 7 / 31), round(b * 7 / 31))

def dist(a, b):  # perceptual-ish weights
    return 3 * (a[0] - b[0]) ** 2 + 4 * (a[1] - b[1]) ** 2 + 2 * (a[2] - b[2]) ** 2

def snes_tile(v, off):
    px = []
    for row in range(8):
        r = []
        for b in range(8):
            bit, idx = 7 - b, 0
            for pl in range(4):
                idx |= ((v[off + (pl // 2) * 16 + row * 2 + (pl & 1)] >> bit) & 1) << pl
            r.append(idx)
        px.append(r)
    return px

def reduce_colors(hist, k=15):
    """Weighted k-means over 9-bit colors -> <=k colors."""
    cols = sorted(hist, key=lambda c: -hist[c])
    if len(cols) <= k: return cols
    cent = [cols[0]]
    while len(cent) < k:
        cent.append(max(cols, key=lambda c: min(dist(c, x) for x in cent) * hist[c] ** 0.5))
    for _ in range(12):
        acc = [[0.0, 0.0, 0.0, 0] for _ in cent]
        for c, n in hist.items():
            i = min(range(len(cent)), key=lambda j: dist(c, cent[j]))
            for d in range(3): acc[i][d] += c[d] * n
            acc[i][3] += n
        new = []
        for i, a in enumerate(acc):
            if a[3]:
                m = (a[0] / a[3], a[1] / a[3], a[2] / a[3])
                # snap to the nearest color that is actually used, keeps exact hues
                new.append(min((c for c in hist), key=lambda c: dist(c, m)))
            else:
                new.append(cent[i])
        if new == cent: break
        cent = new
    return list(dict.fromkeys(cent))

def error(hist, pal):
    return sum(n * min(dist(c, p) for p in pal) for c, n in hist.items())

def main():
    vram, ram, out = sys.argv[1:4]
    v = open(vram, "rb").read(); r = open(ram, "rb").read()
    cg = [c9(struct.unpack_from("<H", r, 0x300 + i * 2)[0]) for i in range(256)]
    maps = {}
    pairs = {}        # (tile, pal) -> {color: count}
    cache = {}
    for name, base in (("a", 0x5000), ("b", 0x5800)):
        words = [struct.unpack_from("<H", v, (base + i) * 2)[0] for i in range(0x800)]
        maps[name] = words
        for w in words:
            t, p = w & 0x3FF, (w >> 10) & 7
            if (t, p) in pairs: continue
            px = cache.setdefault(t, snes_tile(v, 0x2000 + t * 32))
            h = {}
            for row in px:
                for i in row:
                    if i: h[cg[p * 16 + i]] = h.get(cg[p * 16 + i], 0) + 1
            pairs[(t, p)] = h
    # pixel weight of each pair = how often it appears in the maps
    uses = {}
    for name in maps:
        for w in maps[name]: uses[(w & 0x3FF, (w >> 10) & 7)] = uses.get((w & 0x3FF, (w >> 10) & 7), 0) + 1
    snes_pals = sorted({p for (_, p), h in pairs.items() if h})
    def hist_of(items):
        H = {}
        for it in items:
            for c, n in pairs[it].items(): H[c] = H.get(c, 0) + n * uses[it]
        return H
    best = None
    for mask in range(1 << len(snes_pals)):
        g = [[], []]
        for i, p in enumerate(snes_pals): g[(mask >> i) & 1].append(p)
        if not g[0] or (not g[1] and len(snes_pals) > 1): continue
        tot, lines = 0, []
        for grp in g:
            H = hist_of([it for it in pairs if it[1] in grp and pairs[it]])
            pal = reduce_colors(H) if H else [(0, 0, 0)]
            tot += error(H, pal); lines.append(pal)
        if best is None or tot < best[0]: best = (tot, lines, g)
    _, lines, groups = best
    assign = {it: (0 if it[1] in groups[0] else 1) for it in pairs}
    for _ in range(3):   # per-tile refinement
        for it, h in pairs.items():
            if h: assign[it] = min((0, 1), key=lambda L: error(h, lines[L]))
        for L in (0, 1):
            H = hist_of([it for it in pairs if assign[it] == L and pairs[it]])
            if H: lines[L] = reduce_colors(H)
    total_err = sum(error(h, lines[assign[it]]) * uses[it] for it, h in pairs.items() if h)
    total_px = sum(sum(h.values()) * uses[it] for it, h in pairs.items() if h)
    exact = sum(n * uses[it] for it, h in pairs.items() for c, n in h.items() if c in lines[assign[it]])
    # build Genesis tiles
    gtiles = [tuple([0] * 64)]
    gindex = {gtiles[0]: (0, 0, 0)}
    def add(px):
        key = tuple(px)
        for hf in (0, 1):
            for vf in (0, 1):
                k = key
                if hf: k = tuple(k[r * 8 + 7 - c] for r in range(8) for c in range(8))
                if vf: k = tuple(k[(7 - r) * 8 + c] for r in range(8) for c in range(8))
                if k in gindex:
                    i, h0, v0 = gindex[k]
                    return i, hf ^ h0, vf ^ v0
        gindex[key] = (len(gtiles), 0, 0); gtiles.append(key)
        return len(gtiles) - 1, 0, 0
    conv = {}
    for it, h in pairs.items():
        t, p = it; L = assign[it]; pal = lines[L]
        px = cache[t]
        g = [0 if i == 0 else 1 + min(range(len(pal)), key=lambda j: dist(cg[p * 16 + i], pal[j])) for row in px for i in row]
        conv[it] = (add(g), L)
    os.makedirs(out, exist_ok=True)
    for name in ("a", "b"):
        with open(os.path.join(out, f"plane_{name}.bin"), "wb") as f:
            for w in maps[name]:
                t, p = w & 0x3FF, (w >> 10) & 7
                (gi, hf, vf), L = conv[(t, p)]
                hf ^= (w >> 14) & 1; vf ^= (w >> 15) & 1
                pri = (w >> 13) & 1
                f.write(((pri << 15) | ((2 + L) << 13) | (vf << 12) | (hf << 11) | (gi + TILE_BASE)).to_bytes(2, "big"))
    with open(os.path.join(out, "bg_tiles.bin"), "wb") as f:
        for t in gtiles:
            for i in range(0, 64, 2): f.write(bytes([(t[i] << 4) | t[i + 1]]))
    with open(os.path.join(out, "bg_pal.bin"), "wb") as f:
        back = cg[0]
        for L in (0, 1):
            pal = [back] + lines[L] + [(0, 0, 0)] * (15 - len(lines[L]))
            for (rr, gg, bb) in pal: f.write(((bb << 9) | (gg << 5) | (rr << 1)).to_bytes(2, "big"))
    bg1h, bg1v, bg2h, bg2v = (struct.unpack_from("<H", r, a)[0] for a in (0xAE, 0xB0, 0xB2, 0xB4))
    with open(os.path.join(out, "info.inc"), "w") as f:
        f.write(f"BG1H\tequ\t{bg1h}\nBG1V\tequ\t{bg1v}\nBG2H\tequ\t{bg2h}\nBG2V\tequ\t{bg2v}\n"
                f"BG_TILES\tequ\t{len(gtiles)}\n")
    print(f"SNES BG palettes {snes_pals} -> line groups {groups}")
    print(f"pairs {len([p for p in pairs if pairs[p]])}, Genesis tiles {len(gtiles)} ({len(gtiles)*32} bytes)")
    print(f"pixels with exact color: {100*exact/total_px:.1f}%   mean sq error/pixel: {total_err/total_px:.3f}")
    print(f"scroll BG1 {bg1h},{bg1v}  BG2 {bg2h},{bg2v}")

TILE_BASE = 0x100   # Genesis VRAM tile index where BG tiles start (after border tiles)

if __name__ == "__main__":
    main()
