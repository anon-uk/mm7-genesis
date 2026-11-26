#!/usr/bin/env python3
"""find_bands.py captures... : horizontally repeating bands (for rotated borders)."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from find_columns import load
res = []
for f in sys.argv[1:]:
    w, h, px = load(f)
    for H in (32, 28, 24):
        for y0 in range(0, h - H + 1, 2):
            for p in (16, 24, 32, 48, 64, 96, 128):
                for x0 in (0, 32, 64):
                    if x0 + 2 * p > w: continue
                    ok = all(px[y][x] == px[y][x + p] for y in range(y0, y0 + H) for x in range(x0, min(w - p, x0 + p * 2)))
                    if ok:
                        cols = len({px[y][x] for y in range(y0, y0 + H) for x in range(x0, x0 + p)})
                        res.append((cols, f, x0, y0, H, p)); break
                else: continue
                break
res.sort(reverse=True)
seen = set()
for r in res:
    k = (r[1], r[3] // 16)
    if k in seen: continue
    seen.add(k); print(*r)
    if len(seen) > 8: break
