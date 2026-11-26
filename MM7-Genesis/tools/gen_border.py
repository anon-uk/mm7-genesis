#!/usr/bin/env python3
"""Generate the H40 side-border art (32 px each side) as Genesis tiles.

Outputs into the given directory:
  border_pal.bin    16 Genesis colors (palette line 0)
  border_tiles.bin  4bpp packed tiles; tile 0 is blank
  border_map.bin    64x28 plane name table (words), H-flipped on the right side
The center 256 px is filled with a placeholder grid (palette line 1).
"""
import os, sys

# 3-bit-per-channel colors (0-7), stored as Genesis 0000BBB0GGG0RRR0
PAL = [
    (0, 0, 0),  # 0 transparent
    (0, 0, 0),  # 1 black
    (0, 0, 2),  # 2 deep navy
    (1, 1, 3),  # 3 navy plate
    (2, 3, 5),  # 4 steel blue
    (4, 5, 6),  # 5 light steel
    (7, 7, 7),  # 6 white highlight
    (2, 6, 7),  # 7 cyan
    (0, 3, 5),  # 8 dark cyan
    (7, 6, 1),  # 9 yellow
    (5, 3, 0),  # 10 dark yellow
    (1, 2, 4),  # 11 plate shadow
    (6, 1, 1),  # 12 red light
    (3, 0, 0),  # 13 dark red
    (0, 0, 0), (0, 0, 0),
]
GRID_PAL = [(0, 0, 0), (0, 0, 1), (1, 1, 2)] + [(0, 0, 0)] * 13

# Per-stage recolors of palette indices 2-13 (same order as PAL above):
# deep, plate, steel, light, white, accent, dark accent, rivet, dark rivet, shadow, light, dark light
THEMES = {
    "default": None,
    "freeze":  [(0,1,2),(1,2,4),(3,5,6),(5,6,7),(7,7,7),(5,7,7),(2,4,6),(7,7,7),(4,5,6),(1,2,3),(2,5,7),(0,2,4)],
    "burst":   [(1,0,2),(3,1,4),(5,3,6),(6,5,7),(7,7,7),(7,3,6),(4,1,4),(2,7,5),(0,4,3),(2,0,3),(2,7,6),(0,3,3)],
    "junk":    [(1,1,0),(3,2,1),(5,4,2),(6,5,4),(7,7,6),(7,4,1),(4,2,0),(6,6,5),(3,3,2),(2,1,0),(7,2,0),(3,1,0)],
    "slash":   [(0,1,0),(1,3,1),(3,5,2),(5,6,3),(7,7,5),(4,7,2),(1,4,1),(7,5,2),(4,2,1),(0,2,0),(7,6,1),(3,3,0)],
    "shade":   [(1,0,1),(2,1,3),(4,2,5),(5,4,6),(7,6,7),(7,6,2),(4,3,1),(5,7,5),(2,4,2),(1,0,2),(7,1,1),(3,0,0)],
}
THEME = sys.argv[2] if len(sys.argv) > 2 else "default"
if THEMES.get(THEME):
    PAL[2:14] = THEMES[THEME]

def gen_word(c):
    r, g, b = c
    return (b << 9) | (g << 5) | (r << 1)

W, H = 32, 224
strip = [[1] * W for _ in range(H)]

for y in range(H):
    py = y % 32
    for x in range(W):
        c = 1
        if x < 2:
            c = 1 if x == 0 else 2
        elif x < 14:                       # riveted armor plates
            c = 3
            if py == 0: c = 1
            elif py == 1: c = 5
            elif py == 31: c = 11
            elif x == 2: c = 4
            elif x == 13: c = 11
        elif x < 22:                       # coolant pipe, cylinder shading
            c = [2, 8, 7, 7, 6, 7, 8, 2][x - 14]
            if y % 64 in (28, 29, 30, 31, 32, 33):   # pipe clamp band
                c = [1, 4, 5, 5, 6, 5, 4, 1][x - 14]
                if y % 64 in (28, 33): c = 1
        elif x < 28:                       # grooved inner frame
            c = 11 if (x - 22) % 3 == 0 else 3
            if py in (15, 16):             # status light every 32 px
                c = 12 if x in (24, 25) else c
            if py in (14, 17) and x in (24, 25):
                c = 13
        elif x == 28: c = 4
        elif x == 29: c = 5
        elif x == 30: c = 6
        else: c = 1                        # black edge next to playfield
        strip[y][x] = c
    # rivets
    for rx in (5, 10):
        for ry in (6, 25):
            if py in (ry, ry + 1):
                for dx in (0, 1):
                    strip[y][rx + dx] = 9 if (py == ry and dx == 0) else 10

def tile_at(img, tx, ty):
    return tuple(tuple(img[ty * 8 + r][tx * 8 + c] for c in range(8)) for r in range(8))

def hflip(t):
    return tuple(tuple(reversed(r)) for r in t)

tiles = [tuple(tuple(0 for _ in range(8)) for _ in range(8))]
index = {tiles[0]: (0, False)}

def add(t):
    if t in index: return index[t]
    if hflip(t) in index:
        i, f = index[hflip(t)]
        return (i, not f)
    index[t] = (len(tiles), False)
    tiles.append(t)
    return index[t]

# grid placeholder tile for the 256 px playfield (palette line 1)
grid = tuple(tuple(2 if (r == 0 or c == 0) else 1 for c in range(8)) for r in range(8))
grid_id = add(grid)[0]

PLANE_W = 64
nmap = [0] * (PLANE_W * 28)
for ty in range(28):
    for tx in range(4):
        i, f = add(tile_at(strip, tx, ty))
        nmap[ty * PLANE_W + tx] = i | (0x800 if f else 0)
        # right border: mirrored strip
        nmap[ty * PLANE_W + (39 - tx)] = i | (0 if f else 0x800)
    for tx in range(4, 36):
        nmap[ty * PLANE_W + tx] = grid_id | (1 << 13)

out = sys.argv[1] if len(sys.argv) > 1 else "."
os.makedirs(out, exist_ok=True)
with open(os.path.join(out, "border_pal.bin"), "wb") as f:
    for c in PAL + GRID_PAL:
        f.write(gen_word(c).to_bytes(2, "big"))
with open(os.path.join(out, "border_tiles.bin"), "wb") as f:
    for t in tiles:
        for r in t:
            for c in range(0, 8, 2):
                f.write(bytes([(r[c] << 4) | r[c + 1]]))
with open(os.path.join(out, "border_map.bin"), "wb") as f:
    for w in nmap:
        f.write(w.to_bytes(2, "big"))
print(f"{len(tiles)} tiles, {len(tiles) * 32} bytes VRAM")
