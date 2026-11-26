#!/usr/bin/env python3
"""Gallery of alternative border art for the screens being re-picked.
Each row is one screen; A is the current pick, B-D are alternatives.
border_options.py <out.png>"""
import os, sys
sys.path.insert(0, os.path.dirname(__file__))
import make_border as mb
from mm7gfx import write_png

OPTIONS = {
    "intro":  [mb.STAGES["intro"], ("col", "scen2/0.L1.600.png", 8, 6, 96),
               ("col", "scen2/0.L1.600.png", 224, 22, 64), ("col", "scen2/0.L1.1400.png", 116, 74, 64)],
    "museum": [mb.STAGES["museum"], ("col", "scen2/9.L1.600.png", 28, 120, 96),
               ("col", "scen2/9.L1.1400.png", 0, 52, 64), ("col", "scen2/9.L1.600.png", 20, 150, 16)],
    "wily1":  [mb.STAGES["wily1"], ("col", "scen2/a.L1.2200.png", 90, 23, 32),
               ("col", "scen2/a.L1.1800.png", 80, 126, 64), ("col", "scen2/a.L1.1000.png", 100, 86, 96)],
    "wily2":  [mb.STAGES["wily2"], ("col", "scen2/b.L1.2200.png", 12, 56, 96),
               ("col", "scen2/b.L1.1400.png", 186, 46, 16), ("col", "scen2/b.L1.1800.png", 84, 142, 64)],
    "wily3":  [mb.STAGES["wily3"], ("col", "scen2/c.L1.1000.png", 58, 130, 16),
               ("col", "scen2/c.L1.1000.png", 0, 35, 16), ("col", "scen2/c.L1.1000.png", 54, 61, 32)],
    "wily4":  [mb.STAGES["wily4"], ("col", "scen2/d.L1.1000.png", 208, 0, 64),
               ("col", "scen2/d.L1.1000.png", 82, 7, 16), ("col", "scen2/d.L1.1800.png", 22, 1, 64)],
}

FONT = {  # 5x7
    "A": ["01110", "10001", "10001", "11111", "10001", "10001", "10001"],
    "B": ["11110", "10001", "10001", "11110", "10001", "10001", "11110"],
    "C": ["01110", "10001", "10000", "10000", "10000", "10001", "01110"],
    "D": ["11110", "10001", "10001", "10001", "10001", "10001", "11110"],
}

def main(out):
    S, G, H, LBL = 3, 10, 160, 30
    cols, rows = 4, len(OPTIONS)
    cw = 32 * S
    W = G + rows * (cols * (cw + G) + 3 * G)
    Ht = G + H * S + LBL + G
    img = [bytearray([24, 24, 28] * W) for _ in range(Ht)]
    for r, (name, specs) in enumerate(OPTIONS.items()):
        gx = G + r * (cols * (cw + G) + 3 * G)
        for c, spec in enumerate(specs):
            mb.STAGES["_tmp"] = spec
            pal9, strip, tall = mb.build("_tmp")
            rgb = [(0, 0, 0)] + [mb.from9(x) for x in pal9]
            ox = gx + c * (cw + G)
            for y in range(H * S):
                line = b"".join(bytes(rgb[strip[(y // S) % tall][x // S]]) for x in range(cw))
                img[G + y][ox * 3:ox * 3 + len(line)] = line
            glyph = FONT["ABCD"[c]]
            lx, ly = ox + cw // 2 - 7, G + H * S + 6
            for gy, row in enumerate(glyph):
                for gxp, bit in enumerate(row):
                    if bit == "1":
                        for dy in range(3):
                            for dx in range(3):
                                p = (lx + gxp * 3 + dx) * 3
                                img[ly + gy * 3 + dy][p:p + 3] = bytes([230, 230, 230])
    write_png(out, W, Ht, img)

if __name__ == "__main__":
    main(sys.argv[1])
