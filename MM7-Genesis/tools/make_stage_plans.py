#!/usr/bin/env python3
"""make_stage_plans.py [--snap-root DIR] [--no-record] STAGE[=PLAN] ...   (stage = $0B73 value, hex)

Builds a dedicated palette plan for stages that still use the generic PLAN_STAGE (see HANDOFF.md, visual check):
  1. records dense snapshots of the ORIGINAL game in the stage (bot inputs, full health), every 60 frames
  2. tools/tileplan.py -> build/plans/plan<N>.asm / _sec.asm / .json
  3. tools/find_bg_set.py logic -> the graphics set that feeds the BG tiles (must sit at VRAM word $1100)
  4. patches tools/gfxconv.py VARIANTS, src/genvram.asm (equ, include, GenPlanSections, GenStagePlanTab) and src/main.asm
Already integrated stages are skipped. Plan numbers default to 13, 14, ... in the order given.
The snapshot directories live outside the repo (default: /tmp/mm7_plans). Afterwards run ./build.sh and
tools/vis_compare.py <stage> to check the result."""
import glob, os, random, re, shutil, subprocess, sys
T = os.path.dirname(os.path.abspath(__file__)); P = os.path.join(T, ".."); os.chdir(P)
sys.path.insert(0, T)
args = sys.argv[1:]; root = "/tmp/mm7_plans"; record = True
while args and args[0].startswith("--"):
    if args[0] == "--complete": args = args[1:]
    elif args[0] == "--snap-root": root = args[1]; args = args[2:]
    elif args[0] == "--no-record": record = False; args = args[1:]
    else: sys.exit("unknown option " + args[0])
if not args: sys.exit(__doc__)
BIN = "tools/bin-linux" if sys.platform.startswith("linux") else "tools/bin"

def bots():
    out = []
    for seed in (11, 12, 13, 14):
        r = random.Random(seed); L = []; t = 100
        while t < 7000:
            d = r.choice("RRRLUDR"); n = r.randint(20, 140); L.append(f"{t}-{t+n-1} {d}")
            for _ in range(r.randint(0, 3)):
                b = r.choice("bbyyxa"); s = t + r.randint(0, max(1, n - 4)); L.append(f"{s}-{s+r.randint(3,20)} {b}")
            t += n + r.randint(1, 20)
        p = f"{root}/bot{seed}.txt"; open(p, "w").write("\n".join(L) + "\n"); out.append(p)
    return ["build/run/audit/sw1.txt"] + out

def current_plans():
    s = open("src/genvram.asm").read()
    return {int(m.group(1), 16): int(m.group(2)) for m in re.finditer(r"PLAN_STAGE([0-9A-F]+)\s+equ\s+(\d+)", s)}

def patch(path, old, new, count=1):
    s = open(path).read(); assert s.count(old) == count, (path, old[:50], s.count(old)); open(path, "w").write(s.replace(old, new))

def add_variants(stage, plan, sets):
    g = open("tools/gfxconv.py").read()
    for sid, w in sets:
        line = f"    ({plan}, {stage}, {sid}, 0x{w:04X}),  # stage ${stage:X} background tiles (make_stage_plans.py)\n"
        if not re.search(r"\(%d,\s*%d,\s*%d,\s*0x%04X\)" % (plan, stage, sid, w), g, re.I):
            g = g.replace("]\n\ndef build_variants", line + "]\n\ndef build_variants", 1)
    open("tools/gfxconv.py", "w").write(g)

def integrate(stage, plan, sets):
    name = f"PLAN_STAGE{stage:X}"
    add_variants(stage, plan, sets)
    g = open("src/genvram.asm").read()
    if f"{name}\t" not in g:
        m = re.search(r"^PLAN_LAB\tequ\t12[^\n]*\n", g, re.M); assert m
        g = g[:m.end()] + f"{name}\tequ\t{plan}\t\t\t; stage ${stage:X} (generated)\n" + g[m.end():]
    dyn_old = "\tcmpi.b\t#PLAN_PAUSE, d0\n\tbhs.s\tGenSetPlan_ndyn\n\tst\t(GEN_DYNOBJ).l\nGenSetPlan_ndyn:\n"
    dyn_new = "\tcmpi.b\t#PLAN_PAUSE, d0\n\tblo.s\tGenSetPlan_dyn\n\tcmpi.b\t#13, d0\t\t\t; generated stage plans (13..): sprite line 1 follows the screen too\n\tblo.s\tGenSetPlan_ndyn\nGenSetPlan_dyn:\n\tst\t(GEN_DYNOBJ).l\nGenSetPlan_ndyn:\n"
    if dyn_old in g: g = g.replace(dyn_old, dyn_new, 1)
    # plan record include, before the palette-upload section
    marker = "; ---------------------------------------------------------------------------\n; Palette upload:"
    assert marker in g
    g = g.replace(marker, f"; {plan}: stage ${stage:X} (generated)\n\tinclude\t\"../build/plans/plan{plan}.asm\"\n" + marker, 1)
    # stage -> plan table
    m = re.search(r"GenStagePlanTab:.*?\n\teven\n", g, re.S); assert m
    tab = {i: "PLAN_STAGE" for i in range(16)}
    for l in m.group(0).split("\n"):
        pass
    cur = current_plans(); cur[stage] = plan
    base = {0: "PLAN_STAGE0", 1: "PLAN_STAGE1", 2: "PLAN_STAGE2", 3: "PLAN_STAGE3", 7: "PLAN_STAGE7"}
    for st in cur:
        if st not in base: base[st] = f"PLAN_STAGE{st:X}"
    base[stage] = name
    rows = [", ".join(f"{base.get(i, 'PLAN_STAGE'):<12}".strip() for i in range(r, r + 4)) for r in range(0, 16, 4)]
    new = "GenStagePlanTab:\t\t\t\t; stage ($0B73) -> palette plan\n" + "".join(f"\tdc.b\t{r}\n" for r in rows) + "\teven\n"
    g = g.replace(m.group(0), new, 1)
    # plan -> sections table (32 entries)
    secs = {3: 3, 4: 4, 5: 5, 6: 6, 7: 7}
    for st, pl in cur.items():
        if pl >= 13: secs[pl] = pl
    ents = [("PlanSections%d" % secs[i]) if i in secs else "0" for i in range(32)]
    m = re.search(r"GenPlanSections:.*?\n(\tdc\.l[^\n]*\n)+", g, re.S); assert m
    new = "GenPlanSections:\t\t\t\t; per plan: PlanSections table (tileplan.py) or 0\n" + "".join("\tdc.l\t" + ", ".join(ents[i:i + 8]) + "\n" for i in range(0, 32, 8))
    g = g.replace(m.group(0), new, 1)
    open("src/genvram.asm", "w").write(g)
    mm = open("src/main.asm").read()
    inc = f'\tinclude\t"../build/plans/plan{plan}_sec.asm"\n'
    if inc not in mm:
        k = mm.index('\tinclude\t"../build/plans/plan7_sec.asm"\n') + len('\tinclude\t"../build/plans/plan7_sec.asm"\n')
        mm = mm[:k] + inc + mm[k:]; open("src/main.asm", "w").write(mm)
    gf = open("tools/gfxconv.py").read()
    if "range(16)" in gf: open("tools/gfxconv.py", "w").write(gf.replace("for plan in range(16)", "for plan in range(32)"))

def record_snapshots(stage, flat, scripts=None):
    shutil.rmtree(flat, ignore_errors=True); os.makedirs(flat)
    for k, sc in enumerate(scripts or bots()):
        d = f"{root}/snap{stage:02X}_{k}"; shutil.rmtree(d, ignore_errors=True); os.makedirs(d)
        subprocess.run(["tools/snes.sh", "-f", "7500", "-i", "build/run/in_fm_boot.txt", "-trigger", "DF:6,AD:F", "-i2", sc, "-ticks", "D1",
                        "-poke", f"0-99999:B73:{stage:02X}", "-poke", "0-99999:C2E:1C", "-every", "60", d], capture_output=True, timeout=900)
        for v in glob.glob(d + "/*.vram"):
            b = os.path.basename(v)[:-5]; os.symlink(v, f"{flat}/r{k}_{b}.vram"); os.symlink(f"{d}/{b}.ram", f"{flat}/r{k}_{b}.ram")

done = current_plans(); nxt = max([12] + list(done.values())) + 1
complete = "--complete" in sys.argv
os.makedirs(root, exist_ok=True)
for a in args:
    st, _, pl = a.partition("="); stage = int(st, 16); plan = int(pl) if pl else nxt
    if stage in done:
        if complete:   # add BG sets the plan's variants do not cover yet (several sets can feed one stage)
            flat = f"{root}/flat{stage:02X}"
            if record or not os.path.isdir(flat): record_snapshots(stage, flat, bots()[:2])
            from find_bg_set import find_sets
            sets = [(sid, w) for n, sid, tiles, w in find_sets(flat, stage) if 0x1000 <= w and w + tiles * 16 <= 0x5000]
            add_variants(stage, done[stage], sets); print(f"stage {stage:X} plan {done[stage]}: variant sets", ", ".join(f"{a} @ ${b:04X}" for a, b in sets))
        else: print(f"stage {stage:X}: already has plan {done[stage]}, skipped (use --complete to add missing BG sets)")
        continue
    nxt = max(nxt, plan) + 1
    flat = f"{root}/flat{stage:02X}"
    if record: record_snapshots(stage, flat)
    out = f"{root}/out{plan}"; os.makedirs(out, exist_ok=True)
    r = subprocess.run([sys.executable, "tools/tileplan.py", flat, str(stage), str(plan), out], capture_output=True, text=True)
    print(f"stage {stage:X} plan {plan}:", r.stdout.strip().splitlines()[-1] if r.stdout.strip() else r.stderr[-200:])
    from find_bg_set import find_sets
    sets = [(sid, w) for n, sid, tiles, w in find_sets(flat, stage) if 0x1000 <= w and w + tiles * 16 <= 0x5000]
    if not sets: print("  no BG set inside the BG tile area ($1000-$5000) found; skipped"); continue
    for f in ("plan%d.asm", "plan%d_sec.asm", "plan%d.json"): shutil.copy(f"{out}/{f % plan}", "build/plans/")
    integrate(stage, plan, sets)
    print("  integrated: BG sets", ", ".join(f"{a} @ ${b:04X}" for a, b in sets))
