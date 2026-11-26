#!/usr/bin/env python3
"""Minimal animated GIF writer (LZW). frames: list of rows of (r,g,b); <=256 colors total."""
import struct

def _lzw(indices, min_size):
    clear, eoi = 1 << min_size, (1 << min_size) + 1
    size, nxt = min_size + 1, eoi + 1
    table = {(i,): i for i in range(clear)}
    out, bits, nbits = bytearray(), 0, 0
    def emit(code):
        nonlocal bits, nbits
        bits |= code << nbits; nbits += size
        while nbits >= 8:
            out.append(bits & 0xFF); bits >>= 8; nbits -= 8
    emit(clear)
    cur = (indices[0],)
    for px in indices[1:]:
        k = cur + (px,)
        if k in table: cur = k; continue
        emit(table[cur])
        if nxt < 4096:
            table[k] = nxt; nxt += 1
            if nxt > (1 << size) and size < 12: size += 1
        else:
            emit(clear); table = {(i,): i for i in range(clear)}
            size, nxt = min_size + 1, eoi + 1
        cur = (px,)
    emit(table[cur]); emit(eoi)
    if nbits: out.append(bits & 0xFF)
    return bytes(out)

def write_gif(path, frames, delay_cs=4):
    h, w = len(frames[0]), len(frames[0][0])
    pal = {}
    for fr in frames:
        for row in fr:
            for c in row:
                if c not in pal:
                    if len(pal) >= 256: raise ValueError("more than 256 colors")
                    pal[c] = len(pal)
    ncol = 2
    while ncol < len(pal): ncol *= 2
    bitsz = ncol.bit_length() - 1
    gpal = b"".join(bytes(c) for c in pal) + bytes(3 * (ncol - len(pal)))
    with open(path, "wb") as f:
        f.write(b"GIF89a" + struct.pack("<HHBBB", w, h, 0x80 | (bitsz - 1), 0, 0) + gpal)
        f.write(b"\x21\xFF\x0BNETSCAPE2.0\x03\x01\x00\x00\x00")
        for fr in frames:
            f.write(struct.pack("<BBBBHBB", 0x21, 0xF9, 4, 0, delay_cs, 0, 0))
            f.write(struct.pack("<BHHHHB", 0x2C, 0, 0, w, h, 0))
            idx = [pal[c] for row in fr for c in row]
            ms = max(2, bitsz)
            data = _lzw(idx, ms)
            f.write(bytes([ms]))
            for i in range(0, len(data), 255):
                ch = data[i:i + 255]; f.write(bytes([len(ch)]) + ch)
            f.write(b"\x00")
        f.write(b";")
