#!/usr/bin/env python3
"""objbake.py collect STAGE... | bake STAGE...|all

Sprite observations for the baked sprite palette (HANDOFF "PLAN: unified baked colour palette").
From the SNES recordings of tools/replan_all.py (/tmp/mm7_replan/flatST: c<cp>b<bot>_fNNNNN.ram/.vram,
every 60 frames) it takes every on-screen OBJ and records, per 8x8 tile: its packed pixel data (the
Genesis upload format, as gfxconv writes it), the OBJ palette number it was drawn with, that palette's
15 colours, the section ($0B7E) and its pixel count. Output: build/run/objbake/obsST.pkl
  {(tilebytes, pal, palcolours): {section: pixels}}
"""
import glob, os, pickle, sys
from collections import defaultdict
from concurrent.futures import ProcessPoolExecutor
import numpy as np

T = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(T)
REC = "/tmp/mm7_replan"
OUT = os.path.join(ROOT, "build/run/objbake")

def packed(v, n):
    """SNES 4bpp planar OBJ tile n (VRAM byte $C000) -> 32 bytes packed 4bpp (2 px per byte, high first)."""
    o = 0xC000 + (n & 511) * 32
    tb = np.frombuffer(v, np.uint8, 32, o)
    p = [np.unpackbits(tb[(pl // 2) * 16 + (pl & 1)::2][:8].reshape(8, 1), axis=1) for pl in range(4)]
    px = p[0] | (p[1] << 1) | (p[2] << 2) | (p[3] << 3)
    return bytes((px[:, 0::2] << 4 | px[:, 1::2]).reshape(-1)), px

def one(path):
    r = open(path, "rb").read(); v = open(path[:-4] + ".vram", "rb").read()
    if r[0xD1] == 0 and r[0xD2] == 0: pass
    sec = r[0xB7E]
    cg = [r[0x300 + 2 * i] | r[0x301 + 2 * i] << 8 for i in range(256)]
    res = []
    for i in range(128):
        x, y, t, at = r[0x700 + 4 * i:0x704 + 4 * i]
        hi = (r[0x900 + i // 4] >> (2 * (i & 3))) & 3
        x |= (hi & 1) << 8
        if x >= 256: x -= 512
        sz = 16 if hi & 2 else 8
        if y >= 224 and y + sz <= 256: continue
        if x <= -sz: continue
        n = t | (at & 1) << 8; pal = (at >> 1) & 7
        pc = tuple(cg[128 + pal * 16 + k] & 0x7FFF for k in range(16))
        for ty in range(sz // 8):
            for tx in range(sz // 8):
                nn = (n & 0x100) | (((n & 0xF0) + ty * 16) & 0xF0) | ((n + tx) & 0x0F)
                b, px = packed(v, nn)
                cnt = int((px != 0).sum())
                if cnt: res.append((b, pal, pc, sec, cnt))
    return res

def collect(st):
    files = sorted(glob.glob(f"{REC}/flat{st:02X}/*.ram"))
    obs = defaultdict(lambda: defaultdict(int))
    with ProcessPoolExecutor(4) as ex:
        for res in ex.map(one, files, chunksize=32):
            for b, pal, pc, sec, cnt in res: obs[(b, pal, pc)][sec] += cnt
    os.makedirs(OUT, exist_ok=True)
    pickle.dump({k: dict(v) for k, v in obs.items()}, open(f"{OUT}/obs{st:02X}.pkl", "wb"))
    return len(files), obs

def report(st, obs):
    tiles = defaultdict(set); pals = defaultdict(int)
    for (b, pal, pc), secs in obs.items():
        tiles[b].add((pal, pc)); pals[pal] += sum(secs.values())
    multi = sum(1 for b, s in tiles.items() if len({p for p, _ in s}) > 1)
    multic = sum(1 for b, s in tiles.items() if len(s) > 1)
    print(f"stage {st:02X}: {len(tiles)} distinct tiles, {multi} drawn with >1 palette number, "
          f"{multic} with >1 palette content; pixels by palette {dict(sorted(pals.items()))}")


# ---------------------------------------------------------------------------
# bake: per plan, every observed enemy/boss tile content -> a remap of its colour indices onto the
# plan's fixed line 1 (build/plans/objline<N>.asm) for each section it was seen in. GenObjTileUp /
# GenObjStageTile hash an uploaded tile and, on a hit, upload it already remapped (objbake.asm).
STAGE_PLAN = {0: 3, 1: 4, 2: 5, 3: 6, 4: 13, 5: 21, 6: 14, 7: 7, 8: 15, 9: 16, 10: 17, 11: 18, 12: 19, 13: 20}
NB = 256                                       # hash buckets per section

def thash(b):
    h = 0
    for i in range(0, 32, 4):
        h = ((h << 5) | (h >> 27)) & 0xFFFFFFFF
        h ^= int.from_bytes(b[i:i + 4], "big")
    return h

def bucket(h): return ((h >> 24) ^ h) & 0xFF

def objline(plan):
    import re
    txt = open(os.path.join(ROOT, f"build/plans/objline{plan}.asm")).read()
    rows = re.findall(r"dc\.w\t(\$[0-9A-F]{4}(?:,\$[0-9A-F]{4}){15})", txt)
    return [[int(x[1:], 16) for x in r.split(",")] for r in rows]

def bake(st):
    sys.path.insert(0, T)
    from planner import c9, dist
    plan = STAGE_PLAN[st]
    obs = pickle.load(open(f"{OUT}/obs{st:02X}.pkl", "rb"))
    lines = objline(plan)
    bad = set(); best = defaultdict(lambda: defaultdict(int))   # (tile, sec) -> {palcolours: px}
    for (b, pal, pc), secs in obs.items():
        if pal in (1, 3): bad.add(b); continue
        if all(c >= 0x7FE0 for c in pc[1:]) or all(c == pc[1] for c in pc[1:]): continue   # flash
        for s, n in secs.items(): best[(b, s if s < len(lines) else 0)][pc] += n
    lg = [[c9(c) for c in L] for L in lines]
    remaps = {}; ent = [defaultdict(list) for _ in lines]
    nearest = {}
    for (b, s), pcs in best.items():
        if b in bad: continue
        pc = max(pcs, key=pcs.get)
        rm = [0]
        for i in range(1, 16):
            k = (pc[i], s)
            if k not in nearest:
                g = c9(pc[i]); nearest[k] = min(range(1, 16), key=lambda j: dist(g, lg[s][j]))
            rm.append(nearest[k])
        rm = bytes(rm)
        ri = remaps.setdefault(rm, len(remaps))
        h = thash(b); ent[s][bucket(h)].append((h, ri))
    n = sum(len(v) for e in ent for v in e.values())
    path = os.path.join(ROOT, f"build/plans/objbake{plan}.asm")
    with open(path, "w") as f:
        f.write(f"; generated by tools/objbake.py bake {st:X}: baked sprite tile remaps (objbake.asm)\n")
        f.write(f"ObjBake{plan}:\n\tdc.w\t{len(lines)}\n")
        for s in range(len(lines)): f.write(f"\tdc.l\tObjBake{plan}_s{s}\n")
        f.write(f"\tdc.l\tObjBake{plan}_r\n\tdc.l\tObjBake{plan}_t\n")
        for s, e in enumerate(ent):
            f.write(f"ObjBake{plan}_s{s}:\t\t\t\t; {NB + 1} bucket offsets, then hash.l, remap.w entries\n")
            offs = []; o = (NB + 1) * 2
            for k in range(NB + 1): offs.append(o); o += 6 * len(e.get(k, []))
            for i in range(0, NB + 1, 16): f.write("\tdc.w\t" + ",".join(str(x) for x in offs[i:i + 16]) + "\n")
            for k in range(NB):
                for h, ri in sorted(e.get(k, [])): f.write(f"\tdc.l\t${h:08X}\n\tdc.w\t{ri * 16}\n")
        f.write(f"ObjBake{plan}_r:\n")
        for rm in sorted(remaps, key=remaps.get): f.write("\tdc.b\t" + ",".join(str(x) for x in rm) + "\n")
        f.write(f"ObjBake{plan}_t:\t\t\t\t; [from section][to section]: old slot -> nearest new slot\n")
        for a in range(len(lines)):
            for b in range(len(lines)):
                tr = [0] + [min(range(1, 16), key=lambda j: dist(lg[a][k], lg[b][j])) for k in range(1, 16)]
                f.write("\tdc.b\t" + ",".join(str(x) for x in tr) + f"\t; {a} -> {b}\n")
    size = 2 + 4 * len(lines) + 4 + len(lines) * (NB + 1) * 2 + 6 * n + 16 * len(remaps)
    print(f"stage {st:X} plan {plan}: {n} entries, {len(remaps)} remaps, {len(bad)} excluded tiles, ~{size} bytes")
    return size

if __name__ == "__main__":
    cmd, args = sys.argv[1], sys.argv[2:]
    if args == ["all"]: args = [f"{s:X}" for s in STAGE_PLAN]
    tot = 0
    for a in args:
        st = int(a, 16)
        if cmd == "collect": n, obs = collect(st); print(f"{n} snapshots"); report(st, obs)
        else: tot += bake(st)
    if cmd == "bake": print(f"total ~{tot} bytes")
