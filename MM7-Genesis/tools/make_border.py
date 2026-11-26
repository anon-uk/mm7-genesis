#!/usr/bin/env python3
"""Build a stage's side border from a strip of that stage's own scenery.

make_border.py <stage> <outdir>      build Genesis data for one stage
make_border.py --sheet <out.png>     close-up preview of every stage's left border

Art comes from scenery captures of the real game (ref/scen/*.png, BG1+BG2 only):
  ("col", capture, x, y, period)          32px column that repeats every <period> rows
  ("rot", capture, x, y, height, period)  horizontally repeating band, turned 90 degrees
The art fills x 0-27, gets a soft inset shadow and slight dimming so it reads as
frame rather than playfield, and x 28-31 is a bevel built from the art's own colors.
Everything is cut to 15 Genesis colors (9-bit) with k-means.
"""
import math, os, sys
sys.path.insert(0, os.path.dirname(__file__))
from find_columns import load
from mm7gfx import write_png

REF = os.path.join(os.path.dirname(__file__), "../ref")
STAGES = {
    # name      source                                   notes
    "intro":  ("col", "scen2/0.L1.600.png", 8, 6, 96),  # pink pillar, blue bands (user pick B)
    "freeze": ("rot", "scen/1.0.png", 0, 189, 28, 64),  # ice-crystal floor
    "cloud":  ("col", "scen/2.6.png", 80, 157, 16),     # green tower, yellow rungs
    "junk":   ("rot", "scen/3.0.png", 64, 199, 21, 32), # ornamental pink rail
    "turbo":  ("col", "scen/4.3.png", 210, 111, 32),    # stacked tires
    "slash":  ("col", "scen/5.1.png", 192, 158, 32),    # bark + waterfall
    "shade":  ("col", "scen/6.3.png", 192, 0, 64),      # stone tower, gold bands
    "burst":  ("col", "scen/7.4.png", 188, 24, 64),     # orb capsule, copper clamps (seam-matched)
    "spring": ("col", "scen/8.0.png", 224, 0, 96),      # pink diamond lattice
    "museum": ("col", "scen2/9.L1.600.png", 28, 120, 96),   # green cylinder, blue gems (user pick B)
    "wily1":  ("col", "scen2/a.L1.2200.png", 90, 23, 32),   # purple lattice girder (user pick B)
    "wily2":  ("col", "scen2/b.L1.2200.png", 12, 56, 96),   # steel slot column, orange lights (user pick B)
    "wily3":  ("col", "scen2/c.L1.1000.png", 0, 35, 16),    # white/pink spiked column (user pick C)
    "wily4":  ("col", "scen2/d.L1.1000.png", 82, 7, 16),    # dark sawtooth column (user pick C)
    "select": ("col", "menus/m.select.png", -2, 0, 32), # stage select studded panels; also title/menus
    "password": ("col", "menus/m.password.png", 16, 158, 16),  # password tower column
}
ART_W = 28

def source_art(spec):
    kind, f = spec[0], os.path.join(REF, spec[1])
    w, h, px = load(f)
    if kind == "col":
        _, _, x, y, period = spec
        x = min(max(x + 2, 0), w - ART_W)
        return [px[y + r][x:x + ART_W] for r in range(period)], period
    _, _, x, y, hgt, period = spec           # rotate band: rows become columns
    art = [[px[y + c][x + r] for c in range(hgt)] for r in range(period)]
    pad = ART_W - hgt
    l = pad // 2
    return [[row[0]] * l + row + [row[-1]] * (pad - l) for row in art], period

def lum(c): return 0.3 * c[0] + 0.59 * c[1] + 0.11 * c[2]

def kmeans(colors, k):
    """colors: {rgb: count}. Returns k centroids."""
    pts = list(colors.items())
    if len(pts) <= k: return [p for p, _ in pts]
    pts.sort(key=lambda p: -p[1])
    cent = [pts[0][0]]
    while len(cent) < k:   # farthest-point init weighted by count
        best = max(pts, key=lambda p: min(sum((a - b) ** 2 for a, b in zip(p[0], c)) for c in cent) * math.sqrt(p[1]))
        cent.append(best[0])
    for _ in range(20):
        acc = [[0, 0, 0, 0] for _ in cent]
        for p, n in pts:
            i = min(range(len(cent)), key=lambda j: sum((a - b) ** 2 for a, b in zip(p, cent[j])))
            for d in range(3): acc[i][d] += p[d] * n
            acc[i][3] += n
        cent = [tuple(a[d] / a[3] for d in range(3)) if a[3] else cent[i] for i, a in enumerate(acc)]
    return cent

def to9(c): return tuple(max(0, min(7, round(v * 7 / 255))) for v in c)
def from9(c): return tuple(v * 255 // 7 for v in c)

def build(name):
    art, period = source_art(STAGES[name])
    # dim and add an inset shadow toward the playfield edge
    shade = [0.88] * (ART_W - 4) + [0.82, 0.72, 0.6, 0.5]
    img = [[tuple(v * shade[x] for v in row[x]) for x in range(ART_W)] for row in art]
    counts = {}
    for row in img:
        for c in row: counts[c] = counts.get(c, 0) + 1
    pal9 = []
    k = 15
    while True:   # rounding to 9-bit can merge colors; retry with more clusters
        cent = kmeans(counts, k)
        pal9 = sorted({to9(c) for c in cent}, key=lambda c: lum(c))
        if len(pal9) >= 15 or k > 40: break
        k += 2
    pal9 = pal9[:15] if len(pal9) <= 15 else pal9
    while len(pal9) > 15:   # drop the closest pair
        best = None
        for i in range(len(pal9)):
            for j in range(i + 1, len(pal9)):
                d = sum((a - b) ** 2 for a, b in zip(pal9[i], pal9[j]))
                if not best or d < best[0]: best = (d, j)
        del pal9[best[1]]
    palrgb = [from9(c) for c in pal9]
    def idx(c): return 1 + min(range(len(palrgb)), key=lambda j: sum((a - b) ** 2 for a, b in zip(c, palrgb[j])))
    # bevel from the art's own colors: darkest, a mid tone, lightest, then black
    order = sorted(range(len(pal9)), key=lambda j: lum(pal9[j]))
    dark, mid, light = 1 + order[0], 1 + order[len(order) * 3 // 5], 1 + order[-1]
    # height: repeat to a multiple of 32 (sprite cells), up to the full 224
    tall = period * 32 // math.gcd(period, 32)
    tall = min(tall, 224)
    strip = []
    for y in range(tall):
        row = [idx(c) for c in img[y % period]]
        strip.append(row + [mid, light, dark, order[0] + 1 if False else 1 + order[0]])
    # final column: pure black edge if the palette has one, else darkest
    black = min(range(len(pal9)), key=lambda j: sum(pal9[j]))
    for row in strip: row[31] = 1 + black
    return pal9, strip, tall

def word(c):
    r, g, b = c
    return (b << 9) | (g << 5) | (r << 1)

def write_genesis(name, out):
    pal9, strip, tall = build(name)
    ncells = (tall + 31) // 32
    os.makedirs(out, exist_ok=True)
    pal = [(0, 0, 0)] + pal9 + [(0, 0, 0)] * (15 - len(pal9))
    grid = [(0, 0, 0), (0, 0, 1), (1, 1, 2)] + [(0, 0, 0)] * 13
    with open(os.path.join(out, "border_pal.bin"), "wb") as f:
        for c in pal + grid: f.write(word(c).to_bytes(2, "big"))
    with open(os.path.join(out, "border_tiles.bin"), "wb") as f:
        f.write(bytes(32))
        f.write(bytes([0x22] * 4 + [0x21, 0x11, 0x11, 0x11] * 7))
        for cell in range(ncells):
            for tx in range(4):
                for ty in range(4):
                    for r in range(8):
                        y = cell * 32 + ty * 8 + r
                        row = strip[y % tall][tx * 8:tx * 8 + 8]
                        f.write(bytes((row[i] << 4) | row[i + 1] for i in range(0, 8, 2)))
    with open(os.path.join(out, "border_map.bin"), "wb") as f:
        for _ in range(64 * 32): f.write((1 | 1 << 13).to_bytes(2, "big"))
    # animation: every frame's cells, back to back; DMA'd to VRAM $0040 every RATE vblanks
    from border_anim import animate
    frames, seq, rate = animate(name, pal9, strip, tall)
    with open(os.path.join(out, "border_seq.bin"), "wb") as f:
        f.write(bytes(seq) + (b"\0" if len(seq) % 2 else b""))
    with open(os.path.join(out, "border_anim.bin"), "wb") as f:
        for fr in frames:
            for cell in range(ncells):
                for tx in range(4):
                    for ty in range(4):
                        for r in range(8):
                            row = fr[(cell * 32 + ty * 8 + r) % tall][tx * 8:tx * 8 + 8]
                            f.write(bytes((row[i] << 4) | row[i + 1] for i in range(0, 8, 2)))
    with open(os.path.join(out, "border_anim.inc"), "w") as f:
        f.write(f"ANIM_FRAMES\tequ\t{len(frames)}\nANIM_STEPS\tequ\t{len(seq)}\n"
                f"ANIM_RATE\tequ\t{rate}\nANIM_BYTES\tequ\t{ncells * 16 * 32}\n")
    with open(os.path.join(out, "border_sprites.bin"), "wb") as f:
        n = 0
        for side in (0, 1):
            for k in range(7):
                n += 1
                attr = 0x8000 | (0x800 if side else 0) | (2 + (k % ncells) * 16)
                for wv in (128 + 32 * k, 0x0F00 | (n if n < 14 else 0), attr, 128 + (288 if side else 0)):
                    f.write(wv.to_bytes(2, "big"))
    return ncells * 16

def sheet(path):
    S, G, H = 4, 12, 128
    names = list(STAGES)
    W = len(names) * (32 * S + G) + G
    rows = [bytearray([24, 24, 28] * W) for _ in range(H * S + 2 * G)]
    for k, n in enumerate(names):
        pal9, strip, tall = build(n)
        rgb = [(0, 0, 0)] + [from9(c) for c in pal9]
        for y in range(H * S):
            line = b"".join(bytes(rgb[strip[(y // S) % tall][x // S]]) for x in range(32 * S))
            ox = (G + k * (32 * S + G)) * 3
            rows[G + y][ox:ox + len(line)] = line
    write_png(path, W, len(rows), rows)

if __name__ == "__main__":
    if sys.argv[1] == "--sheet": sheet(sys.argv[2])
    elif sys.argv[1] == "all": print(" ".join(STAGES))
    else: print(sys.argv[1], write_genesis(sys.argv[1], sys.argv[2]), "tiles")
