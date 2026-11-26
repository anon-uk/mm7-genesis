#!/usr/bin/env python3
"""find_seams.py <sid> <outdir> captures... : 32-wide crops (64/96 tall) whose
wraparound seam is nearly invisible, ranked by detail. Writes <sid>_seam_NN.png."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from find_columns import load
from mm7gfx import write_png
sid, out, files = sys.argv[1], sys.argv[2], sys.argv[3:]
res = []
for f in files:
    w, h, px = load(f)
    for H in (64, 96):
        for x0 in range(0, w - 32 + 1, 4):
            for y0 in range(0, h - H, 2):
                top, bot = px[y0][x0:x0+32], px[y0 + H][x0:x0+32]   # row after crop == first row -> seamless
                seam = sum(a != b for a, b in zip(top, bot))
                if seam > 3: continue
                block = [px[y][x0:x0+32] for y in range(y0, y0 + H)]
                cols = len({c for r in block for c in r})
                edges = sum(r[i] != r[i+1] for r in block for i in range(31)) / H
                res.append((min(cols, 15) * 10 + edges - seam * 5, f, x0, y0, H, block))
res.sort(key=lambda r: -r[0])
kept, seen = [], set()
for r in res:
    k = (r[1], r[2] // 32, r[3] // 48)
    if k in seen: continue
    seen.add(k); kept.append(r)
    if len(kept) >= 12: break
S = 3
for i, (sc, f, x0, y0, H, block) in enumerate(kept):
    print(i, f, x0, y0, H, round(sc, 1))
    rows = [b''.join(bytes(block[(y // S) % H][x // S]) for x in range(32 * S)) for y in range(192 * S)]
    write_png(os.path.join(out, f'{sid}_seam_{i:02d}.png'), 32 * S, 192 * S, rows)
