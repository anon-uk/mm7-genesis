#!/usr/bin/env python3
"""audit_idx.py: find indexed-absolute accesses (LDA.w $0000,y ...) whose index is a bank-$80 ROM pointer.

Bug class: a SNES operand `$XXXX,x|y` with a small base is *work RAM* when the index is a RAM offset but *ROM*
(DB:$8000-$FFFF) when the index holds a ROM pointer. A port that always uses `lea (W+$XXXX).w,a0 / (a0,dN.w)`
reads the wrong memory in the second case (found in unit748/749/770/774, Freeze Man ladder transition).

Method: runs the ORIGINAL (instrumented Snes9x, tools/patches/snes9x/cpuaddr.h, env MM7_IDXLOG) for every stage
number with bot inputs, logs each executed instruction whose base < $2000 but effective address is outside work
RAM, then maps each hit to the port unit that implements it. Only code the original executes is found
(coverage was ~6% of the new routines on 2026-11-27), so use it together with the static review in HANDOFF.md.

usage: audit_idx.py [frames=6500]      output: hits per unit; check each one in the port for ROM (not W+) access.
"""
import os, random, re, subprocess, sys, glob, bisect, collections
P = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
os.chdir(P)
frames = sys.argv[1] if len(sys.argv) > 1 else "6500"
out = "build/run/audit"; os.makedirs(out, exist_ok=True)
log = f"{out}/idx.log"
if os.path.exists(log): os.remove(log)
def bot(seed):
    r = random.Random(seed); L = []; t = 100
    while t < 6000:
        d = r.choice("RRRLUDR"); n = r.randint(20, 140); L.append(f"{t}-{t+n} {d}")
        for _ in range(r.randint(0, 3)):
            b = r.choice("bbyyxa"); s = t + r.randint(0, n); L.append(f"{s}-{s+r.randint(3,25)} {b}")
        t += n + r.randint(0, 20)
    p = f"{out}/bot{seed}.txt"; open(p, "w").write("\n".join(L) + "\n"); return p
bots = [bot(s) for s in (1, 2, 3)]
env = dict(os.environ, MM7_IDXLOG=log)
for st in range(16):
    for b in bots:
        subprocess.run(["tools/snes.sh", "-f", frames, "-i", "build/run/in_fm_boot.txt", "-trigger", "DF:6,AD:F", "-i2", b,
                        "-ticks", "D1", "-poke", f"0-99999:B73:{st:02X}", "-poke", "0-99999:C2E:1C"],
                       env=env, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=300)
hits = {}
for ln in open(log):
    pc = int(ln.split()[0], 16); hits.setdefault(pc, ln.strip())
lab2unit = {}
for p in glob.glob("src/gen/unit*.asm") + glob.glob("src/*.asm"):
    u = os.path.basename(p)[:-4]
    for l in open(p, errors="replace"):
        m = re.match(r"^(CODE_[0-9A-F]{6}):", l)
        if m: lab2unit.setdefault(m.group(1), u)
names = sorted(lab2unit, key=lambda n: int(n[5:], 16)); vals = [int(n[5:], 16) for n in names]
by = collections.defaultdict(list)
for pc, ln in sorted(hits.items()):
    k = bisect.bisect_right(vals, pc) - 1
    by[lab2unit[names[k]] if k >= 0 else "?"].append((names[k], ln))
print(f"{len(hits)} distinct instructions hit the pattern in the original; per port unit:")
for u in sorted(by): print(f"  {u}: {len(by[u])} hit(s), e.g. {by[u][0][0]}  {by[u][0][1]}")
