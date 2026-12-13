#!/usr/bin/env python3
"""rendercmp.py ROMA ROMB FRAMES [mdrun args...]

Render check for a native rewrite whose timing differs from the reference (so the
two runs drift apart in ticks): pairs game ticks by identical game state instead
of by tick number, then compares the screens of the paired ticks.
Both ROMs run with the same inputs; mdrun streams work RAM (-ramfull) and the
screen (-fbfull) of every frame. For each frame in which the game tick counter $D1
changes, the game-state window (SNES $0000-$1FFF minus tools/syncdiff.py's IGNORE
list and the VRAM queues $0500-$06FF) is hashed with the frame's screen. A tick of B
is paired with the next tick of A (moving forward only, within WIN ticks) whose
game state is identical; the screens of the pair must then be identical too.
Prints paired / unpaired ticks and the screen mismatches, with frame numbers for
`mdrun -shot`. LIST=1 compares the sprite list each tick starts with (built by the
previous tick, so lag frames do not shift it) instead of the screen. OC=400 adds the overclock option. SHOTS=k saves the first k
mismatching pairs as build/run/render/fNNNNN_{a,b}.png (re-run with -shot).
"""
import hashlib, os, subprocess, sys, time
import numpy as np

T = os.path.dirname(os.path.abspath(__file__)); P = os.path.join(T, "..")
BIN = os.path.join(T, "bin-linux" if sys.platform.startswith("linux") else "bin")
argv = sys.argv
src = open(os.path.join(T, "syncdiff.py")).read()
IGNORE = eval("[" + src.split("IGNORE = [", 1)[1].split("\n]", 1)[0] + "]")   # syncdiff.py's table
WIN = int(os.environ.get("WIN", "120"))
LIST = bool(os.environ.get("LIST"))   # LIST=1: compare the finished sprite list (GEN_SPRLIST, count, ring start) instead of the screen

def run(rom, frames, extra, tmp, tag):
    fr, fv = os.path.join(tmp, tag + "r"), os.path.join(tmp, tag + "v")
    os.mkfifo(fr); os.mkfifo(fv)
    p = subprocess.Popen([os.path.join(BIN, "mdrun"), os.path.join(BIN, "genesis_plus_gx_libretro.dylib"), rom,
                          "-f", frames] + extra + ["-ramfull", fr, "-fbfull", fv],
                         stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    return p, fr, fv

class Fifo:   # opened without waiting for the writer; EOF before it connects is retried
    def __init__(s, path, proc):
        s.fd = os.open(path, os.O_RDONLY | os.O_NONBLOCK); os.set_blocking(s.fd, True); s.p = proc
    def read(s, n):
        out = b""
        while len(out) < n:
            c = os.read(s.fd, n - len(out))
            if c: out += c; continue
            if s.p.poll() is not None:
                c = os.read(s.fd, n - len(out))
                if not c: break
                out += c
            else: time.sleep(0.01)
        return out

def main():
    roma, romb, frames = argv[1:4]; extra = argv[4:]
    if os.environ.get("OC"): extra += ["-opt", f"genesis_plus_gx_overclock={os.environ['OC']}"]
    import tempfile; tmp = tempfile.mkdtemp()
    runs = [run(roma, frames, extra, tmp, "a"), run(romb, frames, extra, tmp, "b")]
    fs = [(Fifo(fr, p), Fifo(fv, p)) for p, fr, fv in runs]
    idx = ((np.arange(0x2000) + 0x8000) & 0xFFFF) ^ 1   # SNES $0000-$1FFF in the raw core layout
    keep = np.ones(0x2000, bool)
    for lo, hi, _ in IGNORE: keep[lo:min(hi, 0x1FFF) + 1] = False
    keep[0x0500:0x0700] = False
    ticks = [[], []]; last = [None, None]; frame = 0; done = False
    while not done:
        for k in (0, 1):
            ram_f, fb_f = fs[k]
            h = fb_f.read(4)
            if len(h) < 4: done = True; break
            w, hh = np.frombuffer(h, np.uint16); fb = fb_f.read(int(w) * int(hh) * 2)
            r = ram_f.read(0x10000)
            if len(r) < 0x10000: done = True; break
            g = np.frombuffer(r, np.uint8)[idx]
            # LIST: sample where the frame ends with $D4 = 0 (the tick, GenSprites included,
            # has finished and the main loop waits for the NMI), once per tick; otherwise the
            # frame in which $D1 changes (its screen shows the finished previous tick).
            if (g[0xD1] != last[k]) if not LIST else (g[0xD4] == 0 and g[0xD1] != last[k]):
                last[k] = g[0xD1]
                if LIST:   # GEN_SPRLIST entries + GEN_FCOUNT + GEN_FRING (port RAM, raw layout g ^ 1)
                    raw = np.frombuffer(r, np.uint8); gb = lambda o, n: raw[np.arange(o, o + n) ^ 1].tobytes()
                    cnt = gb(0x4DD4, 2); n = int.from_bytes(cnt, "big")
                    vis = hashlib.md5(cnt + gb(0x4DD2, 2) + gb(0x4E00, 8 * min(n, 128))).digest()
                else: vis = hashlib.md5(fb).digest()
                ticks[k].append((hashlib.md5(g[keep].tobytes()).digest(), vis, frame))
        frame += 1
    for p, _, _ in runs: p.kill()
    A, B = ticks
    ai = 0; paired = bad = unp = 0; mism = []
    for bt in B:
        for j in range(ai, min(ai + WIN, len(A))):
            if A[j][0] == bt[0]:
                paired += 1; ai = j + 1
                if A[j][1] != bt[1]: bad += 1; mism.append((A[j][2], bt[2]))
                break
        else: unp += 1
    print(f"ticks A {len(A)}, B {len(B)}; paired by game state {paired}, B ticks unpaired {unp}")
    print(f"screen mismatches in paired ticks: {bad}" + ("" if not bad else
          "; first (frame A, frame B): " + " ".join(f"{a}/{b}" for a, b in mism[:20])))
    n = int(os.environ.get("SHOTS", "0"))
    if n and mism:
        out = os.path.join(P, "build/run/render"); os.makedirs(out, exist_ok=True)
        for rom, tag, col in ((roma, "a", 0), (romb, "b", 1)):
            sh = []
            for m in mism[:n]: sh += ["-shot", f"{m[col]}:{out}/f{m[1]:05d}_{tag}.png"]
            subprocess.run([os.path.join(BIN, "mdrun"), os.path.join(BIN, "genesis_plus_gx_libretro.dylib"), rom,
                            "-f", str(max(m[col] for m in mism[:n]) + 2)] + extra + sh,
                           stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        print(f"saved {min(n, len(mism))} pairs in build/run/render (named by B's frame)")

main()
