#!/usr/bin/env python3
"""levelsnaps.py <flat snapshot dir> <stage>: add whole-level coverage to a planner snapshot dir.

The palette planner (tileplan.py) only learns the background tiles the recorded bots saw on
screen, and the bots rarely get far past a checkpoint, so later rooms (Cloud Man's indoor
section, for one) were planned blind and drew in wrong colours. This writes synthetic
snapshots (lvl_c<cp>_<sx>_<sy>.vram/.ram) built from the level data the game keeps in RAM
(stagemap.layer_words): one per level screen, with that screen's BG1/BG2 tile words in the
VRAM maps and the camera on it, using the tiles, CGRAM and section of the checkpoint's
first steady snapshot (c<cp>b0_*). A screen goes to the last checkpoint whose start camera
is at or before it (x, then y): the tiles loaded there are the ones the screen is drawn with.
"""
import glob, os, struct, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from stagemap import layer_words, SFC

def first_snap(flat, stage, cp):
    for vf in sorted(glob.glob(f"{flat}/c{cp}b0_*.vram")):
        r = open(vf[:-5] + ".ram", "rb").read()
        if r[0xDF] == 6 and r[0xB73] == stage and r[0xAD] == 0x0F:
            return bytearray(open(vf, "rb").read()), bytearray(r)
    return None

def main(flat, stage):
    rom = open(SFC, "rb").read()
    for f in glob.glob(f"{flat}/lvl_*"): os.remove(f)
    cps = []
    for cp in range(8):
        s = first_snap(flat, stage, cp)
        if s: cps.append((cp,) + s)
    if not cps: print("levelsnaps: no checkpoint snapshot"); return
    w16 = lambda r, a: r[a] | r[a + 1] << 8
    starts = sorted(((w16(r, 0xAE) >> 8, w16(r, 0xB0) >> 8), cp) for cp, v, r in cps)
    n = 0
    for cp, v, r in cps:
        rd = lambda a, r=r: r[a & 0xFFFF]
        L = [layer_words(r, rd, rom, stage, tab, off) for tab, off in ((0x9195, 0x2000), (0x91B1, 0x2400))]
        H, W = L[0].shape[0] // 32, L[0].shape[1] // 32
        for sy in range(H):
            for sx in range(W):
                if not L[0][sy * 32:sy * 32 + 32, sx * 32:sx * 32 + 32].any(): continue
                own = [c for (x, y), c in starts if (x, y) <= (sx, sy)]
                if (own[-1] if own else starts[0][1]) != cp: continue
                vv, rr = bytearray(v), bytearray(r)
                for li, base in enumerate((0x5000, 0x5800)):
                    lw = L[li]; lh, lwid = lw.shape[0] // 32, lw.shape[1] // 32
                    for page in range(2):
                        px, py = sx + page, sy
                        if lh == 0 or lwid == 0: continue
                        px %= lwid; py %= lh
                        blk = lw[py * 32:py * 32 + 32, px * 32:px * 32 + 32]
                        for y in range(32):
                            for x in range(32):
                                struct.pack_into("<H", vv, (base + page * 0x400 + y * 32 + x) * 2, int(blk[y, x]))
                for a in (0xAE, 0xB2): struct.pack_into("<H", rr, a, sx * 256)
                for a in (0xB0, 0xB4): struct.pack_into("<H", rr, a, sy * 256)
                for i in range(128): rr[0x700 + i * 4 + 1] = 0xE0          # no sprites (OBJ stats come from real snapshots)
                name = f"{flat}/lvl_c{cp}_{sx:02d}_{sy:02d}"
                open(name + ".vram", "wb").write(vv); open(name + ".ram", "wb").write(rr); n += 1
    print(f"levelsnaps: {n} level screens from checkpoints {[c for c, _, _ in cps]}")

if __name__ == "__main__":
    main(sys.argv[1], int(sys.argv[2], 16))
