#!/usr/bin/env python3
"""oamcheck.py FRAMES [mdrun args...]

Tests whether anything except the port's sprite renderers reads the SNES OAM
mirror ($7E:0700-$091F). Runs build/mm7.bin twice in lockstep with the same inputs
(patched GPGX core, tools/patches/gpgx/core/m68k/m68kcpu.c):
  A: normal;
  B, MODE=read (default): OAM is written as usual, but every CPU read of it returns
     the stale byte FILL (hex, default 00) unless the reading instruction is in one
     of the RENDERERS below. Rendering, and so timing, is the same as in A; only a
     non-renderer reader would see different data. Its PCs go to build/run/oam_readers.txt.
  B, MODE=write: every CPU write to OAM is undone (OAM never written). B then draws
     no sprites and runs faster, which shifts load timing by a tick, so this mode
     shows timing differences as well as reads. Writer PCs: build/run/oam_writers.txt.
  CONTROL=1: B = A (checks the harness is deterministic).
  ROMA=file / ROMB=file: run different ROMs (default build/mm7.bin); with ROMB and no MODE,
     B runs unpatched (e.g. FUSE=0 vs FUSE=1 builds: game-state check of a native rewrite).
Both runs stream the whole 64 KB work RAM every frame (mdrun -ramfull). The RAM of
each new game tick ($D1 changed) is compared tick by tick outside IGNORE.

Extra mdrun arguments go to both runs, e.g. -i build/run/in_start.txt.gen
-trigger DF:6,AD:F -i2 build/run/in_cov1_r.txt.gen -poke 0-40000:8C2F:1C -ticks D1.
OC=400 adds the overclock option (no lag). SHOW=a-b prints the differences of ticks a-b.
"""
import os, subprocess, sys, tempfile
import numpy as np

T = os.path.dirname(os.path.abspath(__file__)); P = os.path.join(T, "..")
BIN = os.path.join(T, "bin-linux" if sys.platform.startswith("linux") else "bin")

# Ignore list (SNES bank $7E addresses), each range with the reason it may differ
# when OAM writes are removed without that being a game-state difference.
IGNORE = [
    (0x0700, 0x091F, "SNES OAM mirror: the bytes under test (never written in run B)"),
    (0xBC00, 0xDFFF, "Genesis-only port RAM (GENRAM, src/ram.asm): sprite lists, SAT buffers, "
                     "palette/recolour state, DMA staging, interrupt and task stacks"),
    (0xFF00, 0xFFBF, "GEN_VBLQ: port v-blank DMA command queue"),
]

# Port renderers allowed to read OAM in MODE=read (they turn it into Genesis sprites):
# each runs from its label to the next one listed.
RENDERERS = [("GenSprites", "GenSprPartition"), ("GenTilePass", "GenAddTileMaskWt"),
             ("GenObjSharedL1", "GenLoadLineW")]

def renderers():
    import re
    addr = {}
    for ln in open(os.path.join(P, "build/mm7.lst"), errors="replace"):
        m = re.match(r"^([0-9A-F]{8})\s.{0,40}?\s([A-Za-z_][A-Za-z0-9_]*):", ln)
        if m and m.group(2) not in addr: addr[m.group(2)] = int(m.group(1), 16)
    return ",".join(f"{addr[a]:X}-{addr[b] - 1:X}" for a, b in RENDERERS)

def main():
    frames = sys.argv[1]; extra = sys.argv[2:]
    if os.environ.get("OC"): extra += ["-opt", f"genesis_plus_gx_overclock={os.environ['OC']}"]
    tmp = tempfile.mkdtemp()
    fa, fb = os.path.join(tmp, "a"), os.path.join(tmp, "b")
    os.mkfifo(fa); os.mkfifo(fb)
    core = [os.path.join(BIN, "mdrun"), os.path.join(BIN, "genesis_plus_gx_libretro.dylib")]
    cmd = core + [os.environ.get("ROMA", os.path.join(P, "build/mm7.bin")), "-f", frames] + extra
    cmdb = core + [os.environ.get("ROMB", os.path.join(P, "build/mm7.bin")), "-f", frames] + extra
    if os.environ.get("CONTROL") or (os.environ.get("ROMB") and not os.environ.get("MODE")): envb = dict(os.environ)
    elif os.environ.get("MODE") == "write":
        envb = dict(os.environ, MM7_NOOAM="8700-891F", MM7_NOOAMLOG=os.path.join(P, "build/run/oam_writers.txt"))
    else:
        envb = dict(os.environ, MM7_OAMREAD="8700-891F", MM7_OAMALLOW=renderers(),
                    MM7_OAMFILL=os.environ.get("FILL", "00"), MM7_OAMLOG=os.path.join(P, "build/run/oam_readers.txt"))
    pa = subprocess.Popen(cmd + ["-ramfull", fa], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    pb = subprocess.Popen(cmdb + ["-ramfull", fb], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, env=envb)
    ra, rb = open(fa, "rb"), open(fb, "rb")
    # raw core layout: Genesis offset g at index g^1; SNES $7E:A at Genesis (A+$8000)&$FFFF
    snes = np.arange(0x10000)
    idx = ((snes + 0x8000) & 0xFFFF) ^ 1
    keep = np.ones(0x10000, bool)
    for lo, hi, _ in IGNORE: keep[lo:hi + 1] = False
    oam = np.zeros(0x10000, bool); oam[0x0700:0x0920] = True
    # Align on game ticks: keep the RAM of each frame in which $D1 (tick counter) changed,
    # and compare the k-th tick of A with the k-th tick of B.
    from collections import deque
    qa, qb = deque(), deque(); la = lb = None; ended = False
    n = bad = oamchg = 0; first = None; hist = {}; preva = None
    while not ended or (qa and qb):
        if not ended:
            a, b = ra.read(0x10000), rb.read(0x10000)
            if len(a) < 0x10000 or len(b) < 0x10000: ended = True
            else:
                A = np.frombuffer(a, np.uint8)[idx]; B = np.frombuffer(b, np.uint8)[idx]
                if preva is not None and (A[oam] != preva[oam]).any(): oamchg += 1
                preva = A
                if A[0xD1] != la: qa.append(A); la = A[0xD1]
                if B[0xD1] != lb: qb.append(B); lb = B[0xD1]
        while qa and qb:
            A, B = qa.popleft(), qb.popleft()
            d = np.nonzero((A != B) & keep)[0]
            if len(d):
                bad += 1
                if first is None: first = (n, [(int(x), int(A[x]), int(B[x])) for x in d[:24]])
                for x in d: hist[int(x)] = hist.get(int(x), 0) + 1
                sh = os.environ.get("SHOW")
                if sh and int(sh.split("-")[0]) <= n <= int(sh.split("-")[1]):
                    print(f"  tick {n} ($D1={A[0xD1]:02X}):", " ".join(f"${x:04X}(A{A[x]:02X}/B{B[x]:02X})" for x in d[:16]))
            n += 1
        if ended: break
    tickoff = abs(len(qa) - len(qb))
    pa.wait(); pb.wait()
    print(f"game ticks compared: {n} (unpaired at end: {tickoff}); frames where run A changed OAM: {oamchg}")
    print("ignored:", "; ".join(f"${lo:04X}-${hi:04X}" for lo, hi, _ in IGNORE))
    if not bad:
        print("no divergence"); return
    print(f"frames with differences outside the ignore list: {bad}")
    print(f"first at tick {first[0]}:", " ".join(f"${x:04X}(A{p:02X}/B{q:02X})" for x, p, q in first[1]))
    print("most frequent:", ", ".join(f"${x:04X}x{c}" for x, c in sorted(hist.items(), key=lambda t: -t[1])[:30]))
    sys.exit(1)

main()
