#!/usr/bin/env python3
"""cmpshot.py out.png snes1.png gen1.png [snes2.png gen2.png ...]
Side by side SNES (256 wide) and port (320 wide, playfield x 32-287 cropped), one
pair per row, scaled 2x. Prints the mean per-channel difference per pair."""
import sys, zlib, struct
def load(p):
    d = open(p, 'rb').read(); w, h = struct.unpack('>II', d[16:24]); i = d.index(b'IDAT'); n = struct.unpack('>I', d[i-4:i])[0]
    raw = zlib.decompress(d[i+4:i+4+n]); return w, h, [raw[y*(w*3+1)+1:(y+1)*(w*3+1)] for y in range(h)]
def ch(t, b): return struct.pack('>I', len(b)) + t + b + struct.pack('>I', zlib.crc32(t + b))
out, files = sys.argv[1], sys.argv[2:]
rows = []
for k in range(0, len(files), 2):
    _, h, s = load(files[k]); gw, _, g = load(files[k + 1])
    off = 32 * 3 if gw == 320 else 0
    g = [r[off:off + 256 * 3] for r in g]
    diff = sum(abs(a - b) for y in range(h) for a, b in zip(s[y], g[y])) / (h * 256 * 3)
    print(f"{files[k]}: mean channel difference {diff:.1f}")
    for y in range(h):
        line = bytes(s[y]) + bytes([40] * 24) + bytes(g[y])
        big = b''.join(line[i:i+3] * 2 for i in range(0, len(line), 3))
        rows += [big, big]
    rows += [bytes([40] * len(rows[-1]))] * 8
W = len(rows[0]) // 3
open(out, 'wb').write(b'\x89PNG\r\n\x1a\n' + ch(b'IHDR', struct.pack('>IIBBBBB', W, len(rows), 8, 2, 0, 0, 0)) +
     ch(b'IDAT', zlib.compress(b''.join(b'\0' + r for r in rows))) + ch(b'IEND', b''))
