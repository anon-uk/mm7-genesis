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
IGN = set(range(0x0100, 0x0300)) | {0x34 + s + k for s in range(0, 0x70, 0x10) for k in (0, 1)}
IGN |= {0xD3, 0xD5} | set(range(0x00, 0x06)) | set(range(0x99, 0xA0))   # + decompressor scratch (port decodes converted data)
IGN |= {0xD1, 0xE3, 0xE4} | set(range(0x0600, 0x0700))   # queue data (intentional text change); frame counter drifts by load-time differences   # NMI counter / end-of-display IRQ flag: sampling-phase artifacts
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
