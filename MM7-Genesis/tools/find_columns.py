#!/usr/bin/env python3
"""Find 32px-wide strips in scenery captures that repeat seamlessly vertically.

find_columns.py <stage_id> <out_dir> <capture.png>...
Writes candidate strips (32 x 2*period, 3x scale) and a contact sheet, plus
candidates.txt with: index file x y period score.
"""
import os, sys, zlib, struct
sys.path.insert(0, os.path.dirname(__file__))

def load(p):
    d = open(p, 'rb').read(); w, h = struct.unpack('>II', d[16:24]); i = d.index(b'IDAT')
    n = struct.unpack('>I', d[i-4:i])[0]; raw = zlib.decompress(d[i+4:i+4+n])
    rows = [raw[y*(w*3+1)+1:(y+1)*(w*3+1)] for y in range(h)]
    return w, h, [[tuple(r[x*3:x*3+3]) for x in range(w)] for r in rows]

def main():
    sid, out, files = sys.argv[1], sys.argv[2], sys.argv[3:]
    os.makedirs(out, exist_ok=True)
    cands = []
    for f in files:
        w, h, px = load(f)
        if len({px[y][x] for y in range(0, h, 7) for x in range(0, w, 7)}) < 4:
            continue                                     # blank capture
        for period in (16, 24, 32, 48, 64, 96):
            for x0 in range(0, w - 32 + 1, 2):
                cols = [tuple(px[y][x0:x0+32]) for y in range(h)]
                best = None
                for y0 in range(0, h - 2 * period + 1):
                    bad = 0
                    for k in range(period):
                        a, b = cols[y0 + k], cols[y0 + period + k]
                        if a != b:
                            bad += sum(1 for i in range(32) if a[i] != b[i])
                            if bad > period: break
                    if bad <= period // 2:   # under ~1.5% of pixels differ
                        block = cols[y0:y0 + period]
                        colors = {c for row in block for c in row}
                        if len(colors) < 5: continue
                        # detail: count horizontal + vertical neighbour changes
                        edges = sum(row[i] != row[i+1] for row in block for i in range(31))
                        edges += sum(block[k][i] != block[(k+1) % period][i] for k in range(period) for i in range(32))
                        score = min(len(colors), 15) * 10 + edges / period
                        if not best or score > best[0]: best = (score, y0)
                if best:
                    cands.append((best[0], f, x0, best[1], period, [list(r) for r in cols[best[1]:best[1]+period]]))
    # keep the best per (file, x-bucket of 16 px) so we don't list near-duplicates
    cands.sort(key=lambda c: -c[0])
    kept, seen = [], set()
    for c in cands:
        key = (c[1], c[2] // 24, c[4])
        blockkey = tuple(tuple(r) for r in c[5][:8])
        if key in seen or blockkey in seen: continue
        seen.add(key); seen.add(blockkey); kept.append(c)
        if len(kept) >= 24: break
    from mm7gfx import write_png
    S, G = 3, 6
    with open(os.path.join(out, f'{sid}_candidates.txt'), 'w') as fo:
        for i, (score, f, x0, y0, period, block) in enumerate(kept):
            fo.write(f"{i} {f} {x0} {y0} {period} {score:.1f}\n")
            rows = []
            for y in range(128 * S):
                r = block[(y // S) % period]
                rows.append(b''.join(bytes(r[x // S]) for x in range(32 * S)))
            write_png(os.path.join(out, f'{sid}_{i:02d}.png'), 32 * S, 128 * S, rows)
    # contact sheet
    if kept:
        W = len(kept) * (32 * S + G); H = 128 * S
        sheet = [bytearray([30] * 3 * W) for _ in range(H)]
        for i, c in enumerate(kept):
            block, period = c[5], c[4]
            for y in range(H):
                r = block[(y // S) % period]
                line = b''.join(bytes(r[x // S]) for x in range(32 * S))
                ox = i * (32 * S + G) * 3
                sheet[y][ox:ox + len(line)] = line
        write_png(os.path.join(out, f'{sid}_sheet.png'), W, H, sheet)
    print(sid, len(kept), 'candidates')

if __name__ == '__main__':
    main()
