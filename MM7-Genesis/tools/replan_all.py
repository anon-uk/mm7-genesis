#!/usr/bin/env python3
"""replan_all.py [--no-record] [STAGE ...]   (stage = $0B73 value, hex; default: all 0-D)

Rebuilds the palette plan of stages that already have one, from snapshots of the ORIGINAL game taken from
EVERY checkpoint ($0B74, read by CODE_C0212A) of the stage, not only its start: the first plans came from
bots that rarely got past the first screens, so later sections were planned blind (wrong palettes there).
Per stage: record bots x checkpoints (snes.sh -every 60, in parallel), tools/tileplan.py, then the BG
graphics sets seen in every section (find_bg_set.py) are added to tools/gfxconv.py VARIANTS.
Snapshots go to /tmp/mm7_replan (outside the repo). Afterwards: ./build.sh and tools/vis_compare.py ST:CP."""
import glob, os, random, re, shutil, subprocess, sys
from concurrent.futures import ThreadPoolExecutor
T = os.path.dirname(os.path.abspath(__file__)); os.chdir(os.path.join(T, "..")); sys.path.insert(0, T)
ROOT = "/tmp/mm7_replan"
CHECKPOINTS = {0: 2, 1: 3, 2: 3, 3: 3, 4: 3, 5: 3, 6: 3, 7: 3, 8: 3, 9: 1, 10: 4, 11: 4, 12: 3, 13: 4}
FRAMES = 7500

def bots():
    out = []
    for seed in (11, 12, 13, 14):
        r = random.Random(seed); L = []; t = 100
        while t < FRAMES - 500:
            d = r.choice("RRRLUDR"); n = r.randint(20, 140); L.append(f"{t}-{t+n-1} {d}")
            for _ in range(r.randint(0, 3)):
                b = r.choice("bbyyxa"); s = t + r.randint(0, max(1, n - 4)); L.append(f"{s}-{s+r.randint(3,20)} {b}")
            t += n + r.randint(1, 20)
        p = f"{ROOT}/bot{seed}.txt"; open(p, "w").write("\n".join(L) + "\n"); out.append(p)
    return ["build/run/audit/sw1.txt"] + out

def plans():
    g = open("src/genvram.asm").read()
    m = re.search(r"GenStagePlanTab:.*?\n((?:\tdc\.b[^\n]*\n)+)", g, re.S)
    names = [x.strip() for l in m.group(1).splitlines() for x in l.split("dc.b")[1].split(",")]
    eq = {k: int(v) for k, v in re.findall(r"^(PLAN_\w+)\s+equ\s+(\d+)", g, re.M)}
    return {st: eq[n] for st, n in enumerate(names) if n != "PLAN_STAGE"}

def record(stage):
    flat = f"{ROOT}/flat{stage:02X}"; shutil.rmtree(flat, ignore_errors=True); os.makedirs(flat)
    jobs = [(cp, k, sc) for cp in range(CHECKPOINTS[stage]) for k, sc in enumerate(bots())]
    def run(job):
        cp, k, sc = job
        d = f"{ROOT}/snap{stage:02X}_{cp}_{k}"; shutil.rmtree(d, ignore_errors=True); os.makedirs(d)
        subprocess.run(["tools/snes.sh", "-f", str(FRAMES), "-i", "build/run/in_fm_boot.txt", "-trigger", "DF:6,AD:F", "-i2", sc,
                        "-ticks", "D1", "-poke", f"0-99999:B73:{stage:02X}", "-poke", f"0-99999:B74:{cp:02X}",
                        "-poke", "0-99999:C2E:1C", "-every", "60", d], capture_output=True, timeout=1800)
        return d
    with ThreadPoolExecutor(8) as ex: dirs = list(ex.map(run, jobs))
    for (cp, k, _), d in zip(jobs, dirs):
        for v in glob.glob(d + "/*.vram"):
            b = os.path.basename(v)[:-5]; os.symlink(v, f"{flat}/c{cp}b{k}_{b}.vram"); os.symlink(f"{d}/{b}.ram", f"{flat}/c{cp}b{k}_{b}.ram")
    return flat

def add_variants(stage, plan, sets):
    g = open("tools/gfxconv.py").read()
    for sid, w in sets:
        if re.search(r"\(%d,\s*%d,\s*%d,\s*0x%04X\)" % (plan, stage, sid, w), g, re.I): continue
        line = f"    ({plan}, {stage}, {sid}, 0x{w:04X}),  # stage ${stage:X} background tiles (replan_all.py)\n"
        g = g.replace("]\n\ndef build_variants", line + "]\n\ndef build_variants", 1)
    open("tools/gfxconv.py", "w").write(g)

def main():
    args = sys.argv[1:]; rec = True
    if args and args[0] == "--no-record": rec = False; args = args[1:]
    os.makedirs(ROOT, exist_ok=True)
    P = plans(); stages = [int(a, 16) for a in args] or sorted(P)
    from find_bg_set import find_sets
    for st in stages:
        plan = P[st]; flat = record(st) if rec else f"{ROOT}/flat{st:02X}"
        subprocess.run([sys.executable, "tools/levelsnaps.py", flat, f"{st:X}"], check=True)   # whole-level coverage
        out = f"{ROOT}/out{plan}"; os.makedirs(out, exist_ok=True)
        r = subprocess.run([sys.executable, "tools/tileplan.py", flat, str(st), str(plan), out], capture_output=True, text=True)
        tail = r.stdout.strip().splitlines()
        if r.returncode or not tail: print(f"stage {st:X}: tileplan failed: {r.stderr[-300:]}"); continue
        print(f"stage {st:X} plan {plan}: {tail[0]} | {tail[-1]}")
        for f in ("plan%d.asm", "plan%d_sec.asm", "plan%d.json"): shutil.copy(f"{out}/{f % plan}", "build/plans/")
        subprocess.run([sys.executable, "tools/objline.py", flat, str(st), str(plan), out], check=True)
        shutil.copy(f"{out}/objline{plan}.asm", "build/plans/")
        sets = [(sid, w) for n, sid, tiles, w in find_sets(flat, st) if 0x1000 <= w and w + tiles * 16 <= 0x5000]
        add_variants(st, plan, sets); print("  BG sets:", ", ".join(f"{a} @ ${b:04X}" for a, b in sets))

if __name__ == "__main__":
    main()
