#!/usr/bin/env python3
"""MM7 graphics helpers: LZ decompressor (port of CODE_C01637), the compressed
graphics table (DATA_80E993), SNES tile decoding and PNG output."""
import re, struct, zlib, os

DISASM = os.path.join(os.path.dirname(__file__), "../../MM7-Disasm/MM7")
ROM_PATH = os.path.join(DISASM, "AsarScripts/MM7.sfc")

def rom():
    return open(ROM_PATH, "rb").read()

def pc(addr):            # HiROM SNES address -> file offset
    return addr & 0x3FFFFF

def decompress(data, size):
    """CODE_C01637: control byte MSB-first; 1 = copy (len = b0>>2, dist = (b0&3)<<8|b1), 0 = literal."""
    out = bytearray(); i = 0
    while True:
        ctrl = data[i]; i += 1
        for _ in range(8):
            if ctrl & 0x80:
                b0, b1 = data[i], data[i + 1]; i += 2
                n = (b0 >> 2) or 256
                src = len(out) - ((b0 & 3) << 8 | b1)
                for k in range(n):
                    out.append(out[src + k])
                size -= b0 >> 2
            else:
                out.append(data[i]); i += 1
                size -= 1
            ctrl = (ctrl << 1) & 0xFF
            if size <= 0:
                return bytes(out), i

def gfx_table():
    """[(snes_addr, size)] from DATA_80E993, in index order."""
    src = open(os.path.join(DISASM, "Routine_Macros_MM7.asm")).read()
    blk = src[src.index("DATA_80E993:"):]
    out = []
    for line in blk.splitlines()[1:]:
        m = re.match(r"\s*dl DATA_([0-9A-F]{6}) : dw \$([0-9A-F]{4})", line)
        if not m: break
        out.append((int(m.group(1), 16), int(m.group(2), 16)))
    return out

def snes_tile(data, off, bpp=4):
    """Decode one SNES planar 8x8 tile -> 8 rows of 8 color indices."""
    rows = []
    for r in range(8):
        row = []
        for c in range(8):
            bit = 7 - c; v = 0
            for p in range(bpp):
                base = off + (p // 2) * 16 + r * 2 + (p & 1)
                v |= ((data[base] >> bit) & 1) << p
            row.append(v)
        rows.append(row)
    return rows

def snes_color(w):       # BGR555 -> 8-bit RGB
    r, g, b = w & 31, (w >> 5) & 31, (w >> 10) & 31
    return (r * 255 // 31, g * 255 // 31, b * 255 // 31)

def write_png(path, w, h, rgb_rows):
    raw = b"".join(b"\0" + bytes(r) for r in rgb_rows)
    ch = lambda t, b: struct.pack(">I", len(b)) + t + b + struct.pack(">I", zlib.crc32(t + b))
    with open(path, "wb") as f:
        f.write(b"\x89PNG\r\n\x1a\n" + ch(b"IHDR", struct.pack(">IIBBBBB", w, h, 8, 2, 0, 0, 0))
                + ch(b"IDAT", zlib.compress(raw, 9)) + ch(b"IEND", b""))

def tilesheet(data, pal, path, cols=16, scale=2, bpp=4):
    """Render all tiles in data with a 16-color RGB palette."""
    tsz = 8 * bpp; n = len(data) // tsz; rows_t = (n + cols - 1) // cols
    W, H = cols * 8 * scale, rows_t * 8 * scale
    img = [bytearray(W * 3) for _ in range(H)]
    for t in range(n):
        tile = snes_tile(data, t * tsz, bpp)
        ox, oy = (t % cols) * 8 * scale, (t // cols) * 8 * scale
        for y in range(8 * scale):
            for x in range(8 * scale):
                c = pal[tile[y // scale][x // scale]]
                img[oy + y][(ox + x) * 3:(ox + x) * 3 + 3] = bytes(c)
    write_png(path, W, H, img)
