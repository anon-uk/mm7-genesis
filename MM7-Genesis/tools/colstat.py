#!/usr/bin/env python3
"""colstat.py [frames] [mdrun args...]

Counts sprite colour churn in build/mm7.bin (patched GPGX core, MM7_PCLOG):
  - recomputes: GenObjSharedL1 cache misses (line 1 refit + LUT rebuild), split by
    cause: active palette set changed / line-1 anchor switched / colours changed
    (CGRAM of Mega Man's palette or an active one, or lines 2-3);
  - anchor switches (GenObjDyn_sw);
  - tiles queued for recolouring by GenTilePass (visible tiles whose LUT changed).
Default run: the six 30,000-frame coverage inputs, OC=400, -ticks D1.
"""
import os, re, subprocess, sys, tempfile
T = os.path.dirname(os.path.abspath(__file__)); P = os.path.join(T, "..")
BIN = os.path.join(T, "bin-linux" if sys.platform.startswith("linux") else "bin")

def addr(lab):
    for ln in open(os.path.join(P, "build/mm7.lst"), errors="replace"):
        m = re.match(r"^([0-9A-F]{8})\s.{0,40}?\s" + re.escape(lab) + r":", ln)
        if m: return int(m.group(1), 16)
    sys.exit("label not found: " + lab)

def rq_pc():   # the OBJ_RQ append in GenTilePass: "move.b d1, (a2,d0.w)" just before GenTilePass_full
    lo, hi = addr("GenTilePass_t"), addr("GenTilePass_full")
    for ln in open(os.path.join(P, "build/mm7.lst"), errors="replace"):
        m = re.match(r"^([0-9A-F]{8})\s.*move\.b\s+d1, \(a2,d0\.w\)", ln)
        if m and lo < int(m.group(1), 16) < hi: last = int(m.group(1), 16)
    return last

def run(frames, args):
    ent, upd, sw, rq = addr("GenObjSharedL1"), addr("GenObjSharedL1_upd"), addr("GenObjDyn_sw"), rq_pc()
    log = tempfile.mktemp()
    env = dict(os.environ, MM7_PCLOG=f"{ent:X},{upd:X},{sw:X},{rq:X}", MM7_PCLOGF=log)
    subprocess.run([os.path.join(BIN, "mdrun"), os.path.join(BIN, "genesis_plus_gx_libretro.dylib"),
                    os.path.join(P, "build/mm7.bin"), "-f", str(frames)] + args, env=env,
                   stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    c = dict(recompute=0, set=0, anchor=0, colour=0, switches=0, recolour=0)
    lastmask = None; pend = None
    for ln in open(log):
        f = ln.split(); pc = int(f[0], 16); d5 = int(f[6], 16) & 0xFF; d7 = int(f[7], 16) & 0xFF
        if pc == ent: pend = (d5, d7)
        elif pc == upd:
            c["recompute"] += 1
            m, s = pend
            if m != lastmask: c["set"] += 1
            elif s: c["anchor"] += 1
            else: c["colour"] += 1
            lastmask = m
        elif pc == sw: c["switches"] += 1
        elif pc == rq: c["recolour"] += 1
    os.remove(log)
    return c

if __name__ == "__main__":
    if len(sys.argv) > 2:
        runs = [(int(sys.argv[1]), sys.argv[2:])]
    else:
        runs = [(30000, ["-i", "build/run/in_start.txt.gen", "-trigger", "DF:6,AD:F", "-i2",
                         f"build/run/in_cov{n}_r.txt.gen", "-poke", "0-40000:8C2F:1C", "-ticks", "D1",
                         "-opt", "genesis_plus_gx_overclock=400"]) for n in range(1, 7)]
    tot = {}
    for fr, a in runs:
        c = run(fr, a)
        print(" ".join(f"{k}={v}" for k, v in c.items()), "|", next((x for x in a if "in_cov" in x or "in_play" in x), ""))
        for k, v in c.items(): tot[k] = tot.get(k, 0) + v
    print("TOTAL", " ".join(f"{k}={v}" for k, v in tot.items()))
