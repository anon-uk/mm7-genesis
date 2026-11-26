#!/usr/bin/env python3
"""Compare the port's RAM with the SNES original.

ramcmp.py <genesis_ram.bin> <snes_ram.bin> [start end]   (SNES $7E offsets, hex)
Genesis RAM is the 64 KB work RAM dump (68k byte order, from mdrun -r); SNES
bank $7E offset A lives at Genesis offset (A + $8000) & $FFFF.
Also prints the trap address the port stopped at.
"""
import sys

# Genesis-only RAM and fields that hold 68k values instead of SNES ones
IGNORE = []   # Genesis-only RAM now lives at $7E:BC00 (outside $0000-$1FFF)
IGNORE += [(0x34 + s, 0x35 + s, "task saved SP (68k)") for s in range(0, 0x70, 0x10)]
IGNORE += [(0x0100, 0x02FF, "SNES stack page (port uses 68k stacks)")]

def main():
    g = open(sys.argv[1], "rb").read(); s = open(sys.argv[2], "rb").read()
    lo, hi = (int(sys.argv[3], 16), int(sys.argv[4], 16)) if len(sys.argv) > 4 else (0, 0x1FFF)
    gs = lambda a: g[(a + 0x8000) & 0xFFFF]
    trap = int.from_bytes(g[0x4D90:0x4D94], "big")
    print(f"trap: ${trap:06X}" if trap else "trap: none")
    rd = lambda o: int.from_bytes(g[o:o + 4], "big")
    if trap >> 8 == 0xFFFF:
        print(f"  CPU exception vector {trap & 0xFF}, SP=${rd(0x3CA0):08X}, frame: {g[0x3CB0:0x3CC0].hex()}")
        names = [f"d{i}" for i in range(8)] + [f"a{i}" for i in range(7)]
        print("  " + " ".join(f"{n}={rd(0x3CC0 + 4 * i):08X}" for i, n in enumerate(names)))
    diffs = []
    for a in range(lo, hi + 1):
        if any(x <= a <= y for x, y, _ in IGNORE): continue
        if gs(a) != s[a]: diffs.append(a)
    print(f"${lo:04X}-${hi:04X}: {len(diffs)} differing bytes")
    # group into runs
    runs, start = [], None
    for i, a in enumerate(diffs):
        if start is None: start = prev = a
        elif a != prev + 1: runs.append((start, prev)); start = a
        prev = a
    if start is not None: runs.append((start, prev))
    for a, b in runs[:40]:
        gv = " ".join(f"{gs(x):02X}" for x in range(a, min(b, a + 7) + 1))
        sv = " ".join(f"{s[x]:02X}" for x in range(a, min(b, a + 7) + 1))
        print(f"  ${a:04X}-${b:04X}  port {gv:<23}  snes {sv}")

if __name__ == "__main__":
    main()
