#!/usr/bin/env python3
"""syncdiff.py: run the port and the SNES original from power-on with the same
input, log SNES low RAM ($0000-$1FFF) every frame, align frames on MM7's own
main-loop frame counter ($D1) and report the first divergence.

syncdiff.py FRAMES [input_script]
"""
import os, subprocess, sys
T = os.path.dirname(os.path.abspath(__file__)); P = os.path.join(T, "..")
frames = sys.argv[1]; inp = sys.argv[2:3]
trig = os.environ.get("TRIGGER")          # e.g. TRIGGER=DF:6 PLAY=script: gameplay inputs relative to it
out = os.path.join(P, "build/run"); os.makedirs(out, exist_ok=True)
gl, sl = os.path.join(out, "g.ramlog"), os.path.join(out, "s.ramlog")
for f in (gl, sl):
    if os.path.exists(f): os.remove(f)
# Scripts are written in SNES buttons. The port maps Genesis C/B/A to SNES B/Y/A and
# GPGX maps libretro a/b/y to Genesis C/B/A, so the Genesis run needs b->a, y->b, a->y.
def to_gen(path):
    out = path + ".gen"
    tr = str.maketrans({"b": "a", "y": "b", "a": "y"})
    with open(path) as f, open(out, "w") as g:
        for ln in f:
            parts = ln.split()
            g.write(ln if len(parts) < 2 else f"{parts[0]} {parts[1].translate(tr)}\n")
    return out
extra = ["-i", inp[0]] if inp else []
if trig: extra += ["-trigger", trig] + (["-i2", os.environ["PLAY"]] if os.environ.get("PLAY") else [])
if os.environ.get("TICKS"): extra += ["-ticks", os.environ["TICKS"]]   # inputs per game tick
# POKES="a-b:ADDR:VAL,..." (frames a..b, SNES low-RAM address and value in hex): held on both
# sides every frame. The Genesis address is translated to its raw work-RAM offset.
pokes_snes, pokes_gen = [], []
for sp in filter(None, os.environ.get("POKES", "").split(",")):
    rng, addr, val = sp.split(":")
    pokes_snes += ["-poke", sp]
    pokes_gen += ["-poke", f"{rng}:{((0x8000 + int(addr, 16)) ^ 1):X}:{val}"]
import re as _re
gextra = [to_gen(a) if i > 0 and extra[i - 1] in ("-i", "-i2") else a for i, a in enumerate(extra)]
if os.environ.get("OC"): gextra += ["-opt", f"genesis_plus_gx_overclock={os.environ['OC']}"]   # remove port lag for logic checks
BIN = os.path.join(T, "bin-linux" if sys.platform.startswith("linux") else "bin")
rg = subprocess.run([os.path.join(BIN, "mdrun"), os.path.join(BIN, "genesis_plus_gx_libretro.dylib"),
                os.path.join(P, "build/mm7.bin"), "-f", frames, "-ramlog", gl] + gextra + pokes_gen, capture_output=True, text=True)
rs = subprocess.run([os.path.join(T, "snes.sh"), "-f", frames, "-ramlog", sl] + extra + pokes_snes, capture_output=True, text=True)
tg = _re.search(r"trigger at frame (\d+)", rg.stderr); ts = _re.search(r"trigger at frame (\d+)", rs.stderr)
gstart = int(tg.group(1)) if tg else 0; sstart = int(ts.group(1)) if ts else 0
if trig: print(f"trigger: genesis frame {gstart}, snes frame {sstart}")
G, S = open(gl, "rb").read(), open(sl, "rb").read()
gf = [G[i:i + 0x2000] for i in range(0, len(G), 0x2000)][gstart:]
sf = [S[i:i + 0x2000] for i in range(0, len(S), 0x2000)][sstart:]
# Ignore list: SNES low-RAM bytes not compared. Everything else is game state and must
# match exactly (owner's rule, 2026-12-12). Each entry: (first, last, reason).
# Port-only RAM (GENRAM, $7E:BC00-$E3FF; GEN_VBLQ $7E:FF00-$FFBF) is outside the
# $0000-$1FFF logged here, so it needs no entry.
IGNORE = [
    (0x0000, 0x0005, "decompressor scratch: the port decodes pre-converted data"),
    (0x0034, 0x0035, "task 0 saved SP: holds a 68k value in the port"),
    (0x0044, 0x0045, "task 1 saved SP (68k)"), (0x0054, 0x0055, "task 2 saved SP (68k)"),
    (0x0064, 0x0065, "task 3 saved SP (68k)"), (0x0074, 0x0075, "task 4 saved SP (68k)"),
    (0x0084, 0x0085, "task 5 saved SP (68k)"), (0x0094, 0x0095, "task 6 saved SP (68k)"),
    (0x0099, 0x009F, "decompressor scratch: the port decodes pre-converted data"),
    (0x00D1, 0x00D1, "frame counter: drifts by load-time differences (ticks are aligned instead)"),
    (0x00D3, 0x00D3, "NMI counter: sampling-phase artifact"),
    (0x00D5, 0x00D5, "sampling-phase artifact"),
    (0x00E3, 0x00E4, "end-of-display IRQ flag: sampling-phase artifact"),
    (0x0100, 0x02FF, "SNES stack page: the port uses 68k stacks"),
    (0x0600, 0x06FF, "VRAM queue data: intentional text change"),
    (0x0700, 0x091F, "SNES OAM mirror: rendering output only. tools/oamcheck.py (2026-12-12) shows "
                     "no code but the port's sprite renderers reads it, so a native sprite path "
                     "may stop writing it"),
]
IGN = {a for lo, hi, _ in IGNORE for a in range(lo, hi + 1)}
def diff(g, s): return [a for a in range(0x2000) if a not in IGN and g[a] != s[a]]
# Resynchronising alignment: walk the SNES frames; for each, pick the Genesis frame
# (moving forward only, within a window) with the fewest differing bytes.
WIN = 60
gi, first, bad = 0, None, 0
badframes, hist = [], {}
for si in range(1, len(sf)):
    if sf[si][0xD4] != 0:
        continue
    best = None
    for g in range(gi, min(len(gf), gi + WIN)):
        d = diff(gf[g], sf[si])
        if best is None or len(d) < len(best[1]): best = (g, d)
        if not d: break
    if best[1]:
        bad += 1
        badframes.append(si)
        _sh = os.environ.get('SHOW')
        if _sh and int(_sh.split('-')[0]) <= si <= int(_sh.split('-')[1]):
            print(f'  snes frame {si} ~ genesis {best[0]}:', ' '.join(f'${x:04X}(p{gf[best[0]][x]:02X}/s{sf[si][x]:02X})' for x in best[1][:14]))
        for _a in best[1]: hist[_a] = hist.get(_a, 0) + 1
        run = run + 1 if 'run' in dir() else 1
        if run == 1: cand = (si, best[0], best[1])
        if first is None and run >= 5 and cand[0] >= int(os.environ.get('FROM', '0')): first = cand     # sustained divergence
    else:
        gi = best[0]; run = 0
print(f"genesis frames {len(gf)}, snes frames {len(sf)}, SNES frames with no exact Genesis match: {bad}")
if os.environ.get("HIST") and bad:
    print("unmatched SNES frames:", badframes[:60], "...")
    print("most frequent differing addresses:", ", ".join(f"${a:04X}x{n}" for a, n in sorted(hist.items(), key=lambda t: -t[1])[:24]))
if first is None:
    print("no divergence"); sys.exit(0)
si, g, d = first
print(f"first unmatched SNES frame {si} (closest Genesis frame {g}): {len(d)} bytes")
for a in d[:40]:
    print(f"  ${a:04X}: port {gf[g][a]:02X}  snes {sf[si][a]:02X}")
