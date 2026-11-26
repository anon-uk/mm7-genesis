#!/usr/bin/env python3
"""Per-stage H40 side-border art, drawn as two 32x32 sprite cells (a 32x64 strip
that repeats down the screen). The right border is the same sprites H-flipped.

Usage: gen_borders.py <outdir> <stage>     (or "all" to list stages)
Outputs border_pal.bin (32 colors: line 0 border, line 1 test grid),
border_tiles.bin (32 tiles, sprite column-major order), and a 64x28 plane map
holding the test grid for the scrolling layer behind it.

Colors are stand-ins in 3-bit RGB. In the real build, each role gets mapped to
the nearest color of that stage's own palette so the border costs no palette line.
Index 0 is never used: border sprites must be fully opaque.
"""
import os, random, sys

W, H = 32, 64

class Canvas:
    def __init__(self, fill):
        self.p = [[fill] * W for _ in range(H)]
    def px(self, x, y, c):
        if 0 <= x < W: self.p[y % H][x] = c   # wrap vertically so the strip tiles
    def rect(self, x0, y0, x1, y1, c):
        for y in range(y0, y1 + 1):
            for x in range(x0, x1 + 1): self.px(x, y, c)
    def hline(self, x0, x1, y, c): self.rect(x0, y, x1, y, c)
    def vline(self, x, y0, y1, c): self.rect(x, y0, x, y1, c)
    def disc(self, cx, cy, r, c):
        for y in range(cy - r, cy + r + 1):
            for x in range(cx - r, cx + r + 1):
                if (x - cx) ** 2 + (y - cy) ** 2 <= r * r + r: self.px(x, y, c)
    def ring(self, cx, cy, r, c):
        for y in range(cy - r, cy + r + 1):
            for x in range(cx - r, cx + r + 1):
                d = (x - cx) ** 2 + (y - cy) ** 2
                if r * r - r <= d <= r * r + r: self.px(x, y, c)
    def get(self, x, y): return self.p[y % H][x]

def edge(cv, light, mid, dark):
    """Common inner bevel against the playfield (x 28-31)."""
    cv.vline(28, 0, H - 1, dark); cv.vline(29, 0, H - 1, mid)
    cv.vline(30, 0, H - 1, light); cv.vline(31, 0, H - 1, 1)

# ---------------------------------------------------------------- stages

def default_stage():
    pal = [(0,0,0),(0,0,0),(0,0,2),(1,1,3),(2,3,5),(4,5,6),(7,7,7),(2,6,7),(0,3,5),(7,6,1),(5,3,0),(1,2,4),(6,1,1),(3,0,0),(0,0,0),(0,0,0)]
    cv = Canvas(3)
    for y in range(H):
        py = y % 32
        for x in range(2, 14):
            cv.px(x, y, 1 if py == 0 else 5 if py == 1 else 11 if py == 31 else 4 if x == 2 else 11 if x == 13 else 3)
        for x in range(14, 22):
            band = y % 64 in range(28, 34)
            c = [1,4,5,5,6,5,4,1][x-14] if band else [2,8,7,7,6,7,8,2][x-14]
            if y % 64 in (28, 33): c = 1
            cv.px(x, y, c)
        for x in range(22, 28):
            cv.px(x, y, 11 if (x - 22) % 3 == 0 else 3)
    for by in (0, 32):
        cv.rect(24, by + 15, 25, by + 16, 12); cv.hline(24, 25, by + 14, 13); cv.hline(24, 25, by + 17, 13)
        for rx in (5, 10):
            for ry in (6, 25):
                cv.px(rx, by + ry, 9); cv.px(rx + 1, by + ry, 10); cv.rect(rx, by + ry + 1, rx + 1, by + ry + 1, 10)
    cv.vline(0, 0, H - 1, 1); cv.vline(1, 0, H - 1, 2)
    edge(cv, 6, 5, 4)
    return pal, cv

def freeze():
    # stacked ice blocks, frost cracks, icicles hanging off each block, snowflake emblem
    pal = [(0,0,0),(0,0,1),(1,2,4),(2,4,6),(4,6,7),(6,7,7),(7,7,7),(3,5,7),(1,3,5),(5,6,7),(2,3,4),(0,1,3),(7,7,7),(4,5,6),(0,0,0),(0,0,0)]
    cv = Canvas(3)
    rnd = random.Random(7)
    for by in (0, 32):
        cv.rect(1, by, 27, by + 31, 3)
        cv.hline(1, 27, by, 1); cv.hline(1, 27, by + 1, 5); cv.vline(1, by, by + 31, 4)
        cv.hline(1, 27, by + 31, 8); cv.vline(27, by, by + 31, 8)
        for _ in range(40):  # frost speckle
            cv.px(rnd.randint(3, 25), by + rnd.randint(3, 29), rnd.choice([4, 4, 9, 7]))
        x, y = rnd.randint(4, 10), by + 4          # crack
        for _ in range(14):
            cv.px(x, y, 8); x += rnd.choice([0, 1, 1]); y += 1
        # icicles hanging from block bottom
        for ix, ln in ((5, 5), (11, 3), (17, 6), (23, 4)):
            for k in range(ln):
                w = max(0, 1 - k // 2)
                cv.rect(ix - w, by + 31 + k, ix + w, by + 31 + k, 5 if k < ln - 1 else 6)
                cv.px(ix + w, by + 31 + k, 7)
    # snowflake emblem in the lower block
    cx, cy = 14, 48
    for d in range(-6, 7):
        cv.px(cx + d, cy, 6); cv.px(cx, cy + d, 6)
        if abs(d) <= 4: cv.px(cx + d, cy + d, 5); cv.px(cx + d, cy - d, 5)
    for d in (-4, 4):
        cv.px(cx + d - 1, cy - 1 if d > 0 else cy + 1, 6); cv.px(cx - 1, cy + d, 6)
    cv.vline(0, 0, H - 1, 1)
    edge(cv, 6, 9, 7)
    return pal, cv

def junk():
    # mismatched scrap plates, rust streaks, a hanging chain
    pal = [(0,0,0),(0,0,0),(1,1,0),(3,2,1),(5,3,1),(6,5,3),(7,7,6),(4,4,4),(2,2,2),(6,6,6),(5,1,0),(3,1,0),(7,4,1),(2,1,1),(0,0,0),(0,0,0)]
    cv = Canvas(3)
    rnd = random.Random(3)
    plates = [(1, 0, 13, 20, 4), (1, 21, 13, 40, 7), (1, 41, 13, 63, 3), (20, 0, 27, 26, 7), (20, 27, 27, 50, 4), (20, 51, 27, 63, 3)]
    for x0, y0, x1, y1, c in plates:
        cv.rect(x0, y0, x1, y1, c)
        cv.hline(x0, x1, y0, 5 if c != 7 else 9); cv.vline(x0, y0, y1, 5 if c != 7 else 9)
        cv.hline(x0, x1, y1, 2); cv.vline(x1, y0, y1, 2)
        for rx, ry in ((x0 + 2, y0 + 2), (x1 - 2, y0 + 2), (x0 + 2, y1 - 2), (x1 - 2, y1 - 2)):
            cv.px(rx, ry, 6); cv.px(rx + 1, ry + 1, 2)
        for _ in range(5):  # rust streaks running down
            sx, sy = rnd.randint(x0 + 1, x1 - 1), rnd.randint(y0 + 2, y1 - 6)
            for k in range(rnd.randint(3, 6)): cv.px(sx, sy + k, rnd.choice([10, 11]))
    # chain in the gap (x 14-19)
    cv.rect(14, 0, 19, 63, 2)
    for y in range(0, 64, 8):
        cv.rect(15, y, 18, y + 5, 8); cv.rect(16, y + 1, 17, y + 4, 2)
        cv.vline(15, y, y + 5, 9); cv.hline(15, 18, y, 9)
        cv.rect(16, y + 6, 17, y + 7, 7)
    cv.vline(0, 0, H - 1, 1)
    edge(cv, 12, 4, 10)
    return pal, cv

def burst():
    # glass tube of pink chemical with bubbles, lab-panel housing with gauges
    pal = [(0,0,0),(0,0,0),(1,0,2),(2,1,3),(4,2,5),(6,4,7),(7,7,7),(7,2,5),(5,0,3),(7,5,7),(1,6,5),(0,3,3),(2,7,6),(3,3,4),(0,0,0),(0,0,0)]
    cv = Canvas(3)
    cv.rect(1, 0, 10, 63, 3)
    for y in (0, 32):
        cv.hline(1, 10, y, 1); cv.hline(1, 10, y + 1, 4)
        cv.rect(3, y + 6, 8, y + 13, 2); cv.rect(4, y + 7, 7, y + 12, 11)   # gauge
        cv.vline(5, y + 8, y + 11, 12); cv.px(6, y + 8, 12)
        cv.disc(5, y + 21, 2, 10); cv.px(4, y + 20, 12)                     # indicator lamp
    # glass tube x 11-22
    cv.vline(11, 0, 63, 13); cv.vline(22, 0, 63, 13)
    cv.rect(12, 0, 21, 63, 7)
    cv.vline(12, 0, 63, 8); cv.vline(21, 0, 63, 8); cv.vline(13, 0, 63, 9); cv.vline(14, 0, 63, 6)
    for bx, by, r in ((17, 5, 2), (15, 16, 1), (19, 24, 1), (16, 33, 2), (19, 45, 1), (15, 53, 1), (18, 58, 2)):
        cv.ring(bx, by, r, 9); cv.px(bx - 1, by - 1, 6) if r > 1 else cv.px(bx, by, 6)
    for y in (0, 32):  # tube clamps
        cv.rect(11, y + 28, 22, y + 30, 13); cv.hline(11, 22, y + 28, 5); cv.hline(11, 22, y + 30, 2)
    cv.rect(23, 0, 27, 63, 4)
    for y in range(0, 64, 4): cv.hline(24, 26, y, 3)
    cv.vline(0, 0, H - 1, 1)
    edge(cv, 9, 5, 7)
    return pal, cv

def cloud():
    # sky column: puffy clouds drifting, a lightning bolt, gold weather-vane rail
    pal = [(0,0,0),(1,1,2),(2,3,6),(3,5,7),(4,6,7),(6,7,7),(7,7,7),(5,6,7),(3,4,6),(7,7,2),(6,5,0),(2,2,4),(7,6,1),(4,3,0),(0,0,0),(0,0,0)]
    cv = Canvas(3)
    for y in range(H):
        for x in range(1, 25):
            cv.px(x, y, 3 if (x + y // 2) % 9 else 4)
    for cx, cy in ((8, 8), (17, 18), (7, 38), (16, 50)):
        for dx, dy, r in ((-4, 1, 3), (0, -1, 4), (4, 1, 3), (0, 2, 3)):
            cv.disc(cx + dx, cy + dy, r, 8)
        for dx, dy, r in ((-4, 0, 3), (0, -2, 4), (4, 0, 3)):
            cv.disc(cx + dx, cy + dy, r - 1, 6)
        cv.hline(cx - 6, cx + 6, cy + 3, 7)
    bolt = [(19, 27), (18, 28), (17, 29), (16, 30), (17, 30), (18, 30), (17, 31), (16, 32), (15, 33), (14, 34)]
    for x, y in bolt: cv.px(x, y, 9); cv.px(x + 1, y, 12)
    cv.rect(25, 0, 27, 63, 12); cv.vline(25, 0, 63, 9); cv.vline(27, 0, 63, 13)
    for y in range(0, 64, 16): cv.hline(25, 27, y, 10)
    cv.vline(0, 0, H - 1, 1)
    edge(cv, 6, 5, 8)
    return pal, cv

def spring():
    # toy-box: big coil spring between candy-striped panels
    pal = [(0,0,0),(0,0,0),(2,0,0),(5,1,1),(7,3,2),(7,6,5),(7,7,7),(1,3,6),(0,1,3),(3,5,7),(7,6,0),(4,3,0),(4,4,5),(2,2,3),(0,0,0),(0,0,0)]
    cv = Canvas(3)
    for y in range(H):
        for x in range(1, 9):
            cv.px(x, y, 3 if ((x + y) // 4) % 2 else 6)   # candy stripe
        for x in range(23, 28):
            cv.px(x, y, 7 if (y // 8) % 2 else 9)
    cv.vline(9, 0, 63, 2); cv.vline(22, 0, 63, 8)
    cv.rect(10, 0, 21, 63, 13)
    for y in range(0, 64, 8):  # coil loops
        for x in range(10, 22):
            t = (x - 10) / 11
            yy = y + int(round(t * 5))
            cv.px(x, yy, 12); cv.px(x, yy + 1, 5 if x < 16 else 4); cv.px(x, yy + 2, 2)
    for y in (0, 32):
        cv.disc(5, y + 16, 3, 10); cv.ring(5, y + 16, 3, 11); cv.px(4, y + 15, 6)
    cv.vline(0, 0, H - 1, 1)
    edge(cv, 10, 4, 3)
    return pal, cv

def slash():
    # jungle: bamboo trunk with nodes, wrapping vine with leaves
    pal = [(0,0,0),(0,0,0),(0,1,0),(1,3,1),(2,5,1),(4,6,2),(6,7,4),(3,2,1),(5,4,2),(6,6,3),(7,3,3),(4,1,1),(1,2,0),(2,4,2),(0,0,0),(0,0,0)]
    cv = Canvas(12)
    rnd = random.Random(11)
    for _ in range(60): cv.px(rnd.randint(1, 27), rnd.randint(0, 63), 2)
    # bamboo stalks
    for x0, x1, off in ((3, 11, 0), (17, 25, 20)):
        cv.rect(x0, 0, x1, 63, 4)
        cv.vline(x0, 0, 63, 3); cv.vline(x0 + 1, 0, 63, 5); cv.vline(x0 + 2, 0, 63, 6); cv.vline(x1, 0, 63, 3)
        for ny in (off % 64, (off + 32) % 64):
            cv.hline(x0, x1, ny, 13); cv.hline(x0, x1, ny + 1, 6); cv.hline(x0 - 1, x1 + 1, ny + 2, 3)
    # vine crossing and leaves
    for y in range(64):
        x = 14 + int(round(9 * __import__("math").sin(y / 64 * 6.2832)))
        cv.px(x, y, 7); cv.px(x + 1, y, 8)
    for lx, ly, d in ((8, 6, 1), (21, 22, -1), (6, 38, 1), (20, 54, -1)):
        for k in range(5):
            cv.px(lx + d * k, ly + k // 2, 5); cv.px(lx + d * k, ly + k // 2 + 1, 4)
        cv.px(lx + d * 5, ly + 2, 6)
    cv.disc(14, 30, 1, 10); cv.px(14, 29, 6)   # berry
    cv.vline(0, 0, H - 1, 1)
    edge(cv, 9, 8, 7)
    return pal, cv

def shade():
    # haunted: carved stone column, cobwebs, candle with gold flame
    pal = [(0,0,0),(0,0,0),(1,0,1),(2,1,3),(3,2,4),(5,4,6),(7,7,7),(7,6,2),(6,3,0),(4,4,4),(5,0,1),(2,0,0),(6,6,7),(1,1,2),(0,0,0),(0,0,0)]
    cv = Canvas(2)
    # stone bricks
    for y in range(H):
        row = y // 8
        for x in range(1, 28):
            mortar = (y % 8 == 7) or ((x + (4 if row % 2 else 0)) % 9 == 0)
            cv.px(x, y, 13 if mortar else (4 if (x * 7 + row * 3) % 11 else 3))
        for x in range(1, 28):
            if y % 8 == 0: cv.px(x, y, 5 if cv.get(x, y) != 13 else 13)
    # gothic arch niche with candle
    cv.rect(8, 10, 20, 30, 2); cv.ring(14, 12, 6, 5)
    for y in range(12, 31): cv.px(8, y, 5); cv.px(20, y, 3)
    cv.rect(12, 22, 16, 29, 12); cv.vline(16, 22, 29, 9); cv.hline(11, 17, 30, 9)
    cv.vline(14, 18, 21, 7); cv.px(14, 17, 6); cv.px(13, 20, 8); cv.px(15, 20, 8); cv.px(14, 21, 8)
    # cobweb in corner of lower half
    for k in range(10):
        cv.px(1 + k, 34, 9); cv.px(1, 34 + k, 9); cv.px(1 + k, 34 + k, 12)
    for r in (4, 7):
        for k in range(r + 1): cv.px(1 + k, 34 + r - k, 9)
    # bat
    bx, by = 18, 48
    for dx, dy in ((0,0),(1,0),(-1,1),(2,1),(-3,0),(-4,-1),(4,0),(5,-1),(-2,1),(3,1)): cv.px(bx + dx, by + dy, 1)
    cv.px(bx, by - 1, 1); cv.px(bx + 1, by - 1, 1); cv.px(bx, by, 10); cv.px(bx + 1, by, 10)
    cv.vline(0, 0, H - 1, 1)
    edge(cv, 7, 5, 3)
    return pal, cv

def turbo():
    # racing: tire tread column, checkered flag rail, warning lights
    pal = [(0,0,0),(0,0,0),(1,1,1),(2,2,2),(3,3,3),(5,5,5),(7,7,7),(7,1,0),(4,0,0),(7,6,0),(4,3,0),(2,2,3),(1,1,2),(6,6,6),(0,0,0),(0,0,0)]
    cv = Canvas(3)
    # tire tread
    cv.rect(1, 0, 14, 63, 2)
    for y in range(0, 64, 6):
        for k in range(6):
            cv.px(2 + k, y + k // 2, 4); cv.px(13 - k, y + k // 2, 4)
        cv.hline(3, 12, y + 3, 1)
    cv.vline(1, 0, 63, 3); cv.vline(14, 0, 63, 1)
    # checker rail
    for y in range(H):
        for x in range(15, 21):
            cv.px(x, y, 6 if ((x - 15) // 3 + y // 3) % 2 else 1)
    # pit-wall with warning lights
    cv.rect(21, 0, 27, 63, 11)
    for y in range(0, 64, 4): cv.hline(21, 27, y, 12)
    for y in (6, 22, 38, 54):
        cv.disc(24, y, 2, 7 if y % 32 < 16 else 9); cv.ring(24, y, 2, 8 if y % 32 < 16 else 10); cv.px(23, y - 1, 6)
    cv.vline(0, 0, H - 1, 1)
    edge(cv, 9, 7, 8)
    return pal, cv

def wily():
    # fortress: dark armor, hazard stripes, skull emblem
    pal = [(0,0,0),(0,0,0),(1,0,1),(2,1,2),(3,2,4),(5,4,6),(7,7,7),(7,6,0),(3,2,0),(6,6,6),(4,4,5),(6,0,0),(3,0,0),(2,2,3),(0,0,0),(0,0,0)]
    cv = Canvas(3)
    for y in range(H):
        for x in range(1, 7):
            cv.px(x, y, 7 if ((x + y) // 3) % 2 else 1)   # hazard stripes
        for x in range(22, 28):
            cv.px(x, y, 7 if ((y - x) // 3) % 2 else 1)
    cv.vline(7, 0, 63, 1); cv.vline(21, 0, 63, 1)
    cv.rect(8, 0, 20, 63, 3)
    for y in (0, 32):
        cv.hline(8, 20, y, 5); cv.hline(8, 20, y + 31, 2)
        # skull
        cv.disc(14, y + 13, 5, 9); cv.rect(11, y + 17, 17, y + 21, 9)
        cv.rect(11, y + 12, 12, y + 14, 1); cv.rect(16, y + 12, 17, y + 14, 1)
        cv.px(14, y + 16, 1)
        for tx in (12, 14, 16): cv.vline(tx, y + 19, y + 21, 10)
        cv.px(12, y + 10, 6); cv.px(11, y + 11, 6)
        cv.disc(14, y + 27, 1, 11); cv.px(13, y + 26, 6)
    cv.vline(0, 0, H - 1, 1)
    edge(cv, 9, 4, 12)
    return pal, cv

STAGES = {f.__name__: f for f in (default_stage, freeze, junk, burst, cloud, spring, slash, shade, turbo, wily)}
STAGES["default"] = STAGES.pop("default_stage")

GRID_PAL = [(0,0,0),(0,0,1),(1,1,2)] + [(0,0,0)] * 13

def word(c):
    r, g, b = c
    return (b << 9) | (g << 5) | (r << 1)

def main():
    out, name = sys.argv[1], sys.argv[2]
    if name == "all":
        print(" ".join(STAGES)); return
    pal, cv = STAGES[name]()
    assert all(c != 0 for row in cv.p for c in row), "border art must be opaque"
    os.makedirs(out, exist_ok=True)
    with open(os.path.join(out, "border_pal.bin"), "wb") as f:
        for c in pal + GRID_PAL: f.write(word(c).to_bytes(2, "big"))
    with open(os.path.join(out, "border_tiles.bin"), "wb") as f:
        f.write(bytes(32))                                   # tile 0: grid uses tile 1
        f.write(bytes([0x22] * 4 + [0x21, 0x11, 0x11, 0x11] * 7))  # tile 1: grid cell
        for block in (0, 1):                                  # 32x32 sprite cells
            for tx in range(4):                               # sprite tiles: column-major
                for ty in range(4):
                    for r in range(8):
                        row = cv.p[block * 32 + ty * 8 + r][tx * 8: tx * 8 + 8]
                        f.write(bytes((row[i] << 4) | row[i + 1] for i in range(0, 8, 2)))
    with open(os.path.join(out, "border_map.bin"), "wb") as f:
        for i in range(64 * 32): f.write((1 | 1 << 13).to_bytes(2, "big"))
    # sprite attribute table: 7 cells per side, link order = draw-on-top order
    with open(os.path.join(out, "border_sprites.bin"), "wb") as f:
        n = 0
        for side in (0, 1):
            for k in range(7):
                n += 1
                link = n if n < 14 else 0
                attr = 0x8000 | (0x800 if side else 0) | (2 + (k & 1) * 16)
                x = 128 + (288 if side else 0)
                for wv in (128 + 32 * k, 0x0F00 | link, attr, x):
                    f.write(wv.to_bytes(2, "big"))
    with open(os.path.join(out, "strip.txt"), "w") as f:
        f.write("\n".join("".join("%x" % c for c in row) for row in cv.p))

if __name__ == "__main__":
    main()
