#!/usr/bin/env python3
"""cell_compare.py [-o OUTDIR] [-s SCRIPT] STAGE ...   (stage = $0B73 value, hex)

Plays build/run/audit/sw1.txt (or SCRIPT) in the original and in the port (OC=400, so no lag) with the stage forced,
logs RAM, then pairs frames where both games show the same camera position (32 px cells of $AE/$B0 in stage
mode $DF=6), screenshots both and prints the mean/worst abs pixel difference per stage. Worst pairs are
saved side by side (original left, port right) as OUTDIR/worstNN.png. The 9-bit colour floor is ~8."""
import json, os, subprocess, sys
from PIL import Image, ImageChops
P = os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."); os.chdir(P)
args = sys.argv[1:]; out = "build/run/cells"; script = "build/run/audit/sw1.txt"
while args and args[0].startswith("-"):
    if args[0] == "-o": out = args[1]
    elif args[0] == "-s": script = args[1]
    else: sys.exit(__doc__)
    args = args[2:]
if not args: sys.exit(__doc__)
B = "tools/bin-linux" if sys.platform.startswith("linux") else "tools/bin"
V = "build/run/vis"; N = 4500
tr = str.maketrans({"b": "a", "y": "b", "a": "y"})
def gen(src, dst):
    with open(src) as f, open(dst, "w") as g:
        for ln in f:
            p = ln.split(); g.write(ln if len(p) < 2 else f"{p[0]} {p[1].translate(tr)}\n")
os.makedirs(V, exist_ok=True); os.makedirs(out, exist_ok=True)
gen(script, f"{out}/play.gen"); gen("build/run/in_fm_boot.txt", f"{out}/boot.gen")
def snes(st, extra, tag):
    subprocess.run(["tools/snes.sh", "-f", str(N + 2), "-i", "build/run/in_fm_boot.txt", "-trigger", "DF:6,AD:F", "-i2", script, "-ticks", "D1",
                    "-poke", f"0-99999:B73:{st:02X}", "-poke", "0-99999:C2E:1C"] + extra, capture_output=True, timeout=900)
def port(st, extra):
    subprocess.run([f"{B}/mdrun", f"{B}/genesis_plus_gx_libretro.dylib", "build/mm7.bin", "-f", str(N + 2), "-i", f"{out}/boot.gen", "-trigger", "DF:6,AD:F",
                    "-i2", f"{out}/play.gen", "-ticks", "D1", "-opt", "genesis_plus_gx_overclock=400", "-poke", f"0-99999:{((0x8000 + 0xB73) ^ 1):X}:{st:02X}",
                    "-poke", "0-99999:8C2F:1C"] + extra, capture_output=True, timeout=900)
def cells(F, st):
    d = {}
    for i, f in enumerate(F):
        if f[0xDF] == 6 and f[0xB73] == st:
            d.setdefault(((f[0xAE] | f[0xAF] << 8) >> 5, (f[0xB0] | f[0xB1] << 8) >> 5), i)
    return d
for a in args:
    st = int(a, 16); d = f"{out}/s{st:02X}"; os.makedirs(d, exist_ok=True)
    snes(st, ["-ramlog", f"{d}/s.ramlog"], "s"); port(st, ["-ramlog", f"{d}/g.ramlog"])
    L = []
    for n in "sg":
        b = open(f"{d}/{n}.ramlog", "rb").read(); L.append([b[i:i + 0x2000] for i in range(0, len(b), 0x2000)])
    ca, cb = cells(L[0], st), cells(L[1], st); com = sorted(set(ca) & set(cb))
    if not com: print(f"{st:02X}: no common camera cells (orig {len(ca)}, port {len(cb)})"); continue
    sa, ga = [], []
    for i, k in enumerate(com):
        sa += ["-shot", f"{ca[k]}:{d}/s{i:03d}.png"]; ga += ["-shot", f"{cb[k] + 1}:{d}/g{i:03d}.png"]
    snes(st, sa, "s"); port(st, ga)
    res = []
    for i, k in enumerate(com):
        try: A = Image.open(f"{d}/s{i:03d}.png").convert("RGB"); G = Image.open(f"{d}/g{i:03d}.png").convert("RGB")
        except Exception: continue
        if G.size[0] > 256: G = G.crop((32, 0, 288, G.size[1]))
        df = list(ImageChops.difference(A, G).convert("L").getdata()); res.append((sum(df) / len(df), i, k))
    res.sort(reverse=True)
    print("%02X: %d cells (orig %d, port %d)  mean %.1f  worst %s" % (st, len(res), len(ca), len(cb), sum(r[0] for r in res) / len(res),
          [(round(m, 1), k) for m, i, k in res[:4]]), flush=True)
    W = Image.new("RGB", (520 * 2, 230 * 2))
    for n, (m, i, k) in enumerate(res[:4]):
        A = Image.open(f"{d}/s{i:03d}.png").convert("RGB"); G = Image.open(f"{d}/g{i:03d}.png").convert("RGB")
        if G.size[0] > 256: G = G.crop((32, 0, 288, G.size[1]))
        W.paste(A, ((n % 2) * 520, (n // 2) * 230)); W.paste(G, ((n % 2) * 520 + 260, (n // 2) * 230))
    W.save(f"{out}/worst{st:02X}.png")
    for f in os.listdir(d):
        if f.endswith(".ramlog"): os.remove(f"{d}/{f}")
