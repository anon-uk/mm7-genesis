#!/usr/bin/env python3
"""intro_plan.py SNAPDIR : palette plans 24-28 for the intro story (tools/scene_plan.py per scene).

SNAPDIR holds SNES dumps fNNNNN.ram/.vram every 50 frames of the intro played with no
input after the title (mdrun -every 50; input: start at 300 and 390, nothing more).
Each scene gets its own plan (CGRAM differs per scene). Scenes that share a BG tile set
share one tile -> line table: a tile is used by one scene only, so the union is exact.
The four lab scenes (set 161) share BG1 map tiles and differ only in BG palette 2
and two sprite palettes, so they are one plan, fitted to snapshots from all four, with
BG palette 2 (all the scene art) as line 2 slot for slot (live colours follow each scene).
gfxconv.py VARIANTS: the tile set's variant switches to the group's first plan and
recolors every tile with its own scene's remap; each later scene's BG2 map set is a
switch-only variant to its plan.
Trial and newspaper: the newspaper photo reuses 45 trial tiles (crowd, Wily's face) with
BG palette 2 where the trial has palette 3. Both plans put that palette on line 2 slot for
slot (identity remap), so one recolored tile is right in both; the trial plan is fitted
on BG1 only (BG2 holds the newspaper, hidden), with palette 4 on line 0 slot for slot too;
its OBJ palette 0 sprites go to the dynamic line 1 (GEN_MMPAL = 7 for plan 26, GenSetPlan). GenWindowPrepare switches 26 <-> 29 when
BG1 goes off/on (TM $16 = newspaper). The newspaper plan's window covers the whole
screen ($9280), which hides plane A (BG1, the trial picture) as TM does on the SNES. Captions (BG3 rows 21-23) show in the window, rows 20-27
($9294; GenWindowPrepare skips the dialogue box for these plans).
"""
import json, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import scene_plan

# plan, name, SNES frame range (dumps at 50-frame steps), tile set group[, exact [(palette, line)][, BG layers]]
SCENES = [
    (24, "Intro: Wily and the globe", 950, 1350, 155),
    (25, "Intro: Mega Man and the ship", 1350, 1900, 155),
    (26, "Intro: trial", 1900, 2350, 155, [(3, 2), (4, 0)], 1),
    (29, "Intro: newspaper", 2350, 2650, 155, [(2, 2)]),
    (27, "Intro: Wily's lab, capsules, robots launch", 3100, 5650, 161, [(2, 2)]),
    (28, "Intro: the city", 6150, 7650, 167),
]

def main(d):
    out = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "build", "plans")
    for plan, name, a, b, grp, *ex in SCENES:
        fr = list(range(a + 50, b, 50))
        ad = {f: open(os.path.join(d, "f%05d.ram" % f), "rb").read()[0xAD] for f in fr}
        top = max(ad.values())
        snaps = [os.path.join(d, "f%05d" % f) for f in fr if ad[f] == top][::max(1, len(fr) // 8)][:8]
        scene_plan.main(plan, name, snaps, out, mm=7 if plan == 26 else 0, objw=1, exact=ex[0] if ex else None,
                        window=0x9280 if plan == 29 else 0x9294,
                        layers=ex[1] if len(ex) > 1 else 3, textpal=1)   # captions: BG3 palette 1
    groups = {}
    for plan, _, _, _, grp, *_ in SCENES: groups.setdefault(grp, []).append(plan)
    for grp, plans in groups.items():
        union = {}
        for p in plans:
            union.update(json.load(open(os.path.join(out, f"plan{p}.json")))["tiles"])
        for p in plans:
            fn = os.path.join(out, f"plan{p}.json"); j = json.load(open(fn))
            own = j["tiles"]; j["tiles"] = dict(union); j["tiles"].update(own)
            json.dump(j, open(fn, "w"))

if __name__ == "__main__":
    main(sys.argv[1])
