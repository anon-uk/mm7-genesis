#!/usr/bin/env python3
"""lab_plan.py SNAPDIR : palette plans 12 (Dr. Light's lab) and 30 (weapon get screen).

SNAPDIR holds SNES dumps fNNNNN.ram/.vram every 50 frames of a stage clear:
  tools/snes.sh -f 3600 -i build/run/in_fm_boot.txt -poke 0-99999:B73:01 -poke 950-950:E0:04 -every 50 DIR
(stage $E0 = 4 is CODE_C00D8F, stage clear -> lab -> weapon get -> password).
Both scenes use BG tile set 142 at $1100 ($DF = 6, BG mode 1). The lab is TM $16 (BG2 lab,
BG1 off), the weapon get TM $15 (BG1 portrait, BG2 off). A tile is used by one scene
only, so the two per-tile tables are joined as in intro_plan.py. gfxconv.py VARIANTS:
set 142 switches to plan 12; GenWindowPrepare switches 12 <-> 30 on TM $15.
"""
import json, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import scene_plan

SCENES = [(12, "Dr. Light's lab", 0x16), (30, "Weapon get", 0x15)]

def main(d):
    out = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "build", "plans")
    fr = sorted(int(f[1:6]) for f in os.listdir(d) if f.endswith(".ram"))
    for plan, name, tm in SCENES:
        ok = []
        for f in fr:
            r = open(os.path.join(d, "f%05d.ram" % f), "rb").read()
            if r[0xDF] == 6 and r[0xBA] == tm and r[0xAD] == 0x0F: ok.append(os.path.join(d, "f%05d" % f))
        snaps = ok[::max(1, len(ok) // 8)][:8]
        scene_plan.main(plan, name, snaps, out, objw=1, window=0x9280 if plan == 30 else 0)
    # one table for both (gfxconv.py: plan 30 uses plan 12's); the few tiles both scenes
    # show take the weapon get's line and remap (the portrait is the larger picture)
    union = {}
    for p, _, _ in SCENES: union.update(json.load(open(os.path.join(out, f"plan{p}.json")))["tiles"])
    for p, _, _ in SCENES:
        fn = os.path.join(out, f"plan{p}.json"); j = json.load(open(fn))
        j["tiles"] = dict(union)
        json.dump(j, open(fn, "w"))

if __name__ == "__main__":
    main(sys.argv[1])
