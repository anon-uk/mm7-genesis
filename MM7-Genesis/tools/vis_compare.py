#!/usr/bin/env python3
"""vis_compare.py [stage[:checkpoint] ...]: picture of the SNES original vs the port at game tick ~700 of each stage.
Forces the stage ($0B73) and full health, plays build/run/audit/sw1.txt (right+jump+shoot), saves original and
port screenshots to build/run/vis/{sNN,gNN}.png and prints mean abs diff / % pixels differing > 40.
Stages with a dedicated palette plan (0,1,2,3,7) should be small; large values = generic PLAN_STAGE palette.
Needs build/run/audit/sw1.txt (see tools/audit_idx.py / HANDOFF) and Pillow."""
import subprocess, os, sys
from PIL import Image, ImageChops
P = os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."); os.chdir(P)
V = "build/run/vis"; os.makedirs(V, exist_ok=True)
B = "tools/bin-linux" if sys.platform.startswith("linux") else "tools/bin"
PL = "build/run/audit/sw1.txt"
tr = str.maketrans({"b": "a", "y": "b", "a": "y"})
def gen(src, dst):
    with open(src) as f, open(dst, "w") as g:
        for ln in f:
            p = ln.split(); g.write(ln if len(p) < 2 else f"{p[0]} {p[1].translate(tr)}\n")
gen(PL, V + "/sw1.gen"); gen("build/run/in_fm_boot.txt", V + "/boot.gen")
stages = [(int(a.split(":")[0], 16), int(a.split(":")[1]) if ":" in a else 0) for a in sys.argv[1:]] or [(s, 0) for s in range(16)]
for st, cp in stages:
    tag = f"{st:02X}" + (f"c{cp}" if cp else "")
    sf, gf = 842 + 700, 597 + 704
    subprocess.run(["tools/snes.sh", "-f", str(sf + 2), "-i", "build/run/in_fm_boot.txt", "-trigger", "DF:6,AD:F", "-i2", PL, "-ticks", "D1",
                    "-poke", f"0-99999:B73:{st:02X}", "-poke", "0-99999:C2E:1C", "-poke", f"0-99999:B74:{cp:02X}", "-shot", f"{sf}:{V}/s{tag}.png"], capture_output=True, timeout=300)
    subprocess.run([f"{B}/mdrun", f"{B}/genesis_plus_gx_libretro.dylib", "build/mm7.bin", "-f", str(gf + 2), "-i", V + "/boot.gen", "-trigger", "DF:6,AD:F",
                    "-i2", V + "/sw1.gen", "-ticks", "D1", "-opt", "genesis_plus_gx_overclock=400", "-poke", f"0-99999:{((0x8000 + 0xB73) ^ 1):X}:{st:02X}",
                    "-poke", "0-99999:8C2F:1C", "-poke", f"0-99999:{((0x8000 + 0xB74) ^ 1):X}:{cp:02X}", "-shot", f"{gf}:{V}/g{tag}.png"], capture_output=True, timeout=300)
    a = Image.open(f"{V}/s{tag}.png").convert("RGB"); b = Image.open(f"{V}/g{tag}.png").convert("RGB")
    if b.size[0] > 256: b = b.crop((32, 0, 288, b.size[1]))
    d = list(ImageChops.difference(a, b).convert("L").getdata()); n = len(d)
    print("%-5s mean|diff| %5.1f   pixels>40 %5.1f%%" % (tag, sum(d) / n, 100 * sum(1 for x in d if x > 40) / n))
