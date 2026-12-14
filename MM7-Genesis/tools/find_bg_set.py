#!/usr/bin/env python3
"""find_bg_set.py <snapshot dir> <stage>: which graphics set(s) the stage's background tiles come from.
For one usable snapshot (mode 6, stage, brightness F) decompress every set and report the VRAM word address where its
first 256 bytes appear, with the number of tiles that match. Used to write the VARIANTS line in tools/gfxconv.py."""
import glob, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gfxconv as G
def find_sets(snapdir, stage):
    """[(identical tiles, set, tiles, VRAM word)], best first. Only usable snapshots (mode 6, stage, brightness F)."""
    snaps, seen = [], set()           # one snapshot per stage section ($0B7E): sections load other sets
    for vf in sorted(glob.glob(os.path.join(snapdir, "*.vram"))):
        r = open(vf[:-5] + ".ram", "rb").read(0x2000)
        if r[0xDF] == 6 and r[0xB73] == stage and r[0xAD] == 0x0F and r[0xB7E] not in seen:
            seen.add(r[0xB7E]); snaps.append(open(vf, "rb").read())
    best = {}
    for snap in snaps:
        for n, s, tiles, w in _find(snap):
            if (s, w) not in best or n > best[(s, w)][0]: best[(s, w)] = (n, s, tiles, w)
    return sorted(best.values(), reverse=True)

def _find(snap):
    R = G.rom(); T = G.gfx_table(); out = []
    for s in range(len(T)):
        a, size = T[s]
        try: raw, _ = G.decompress(R[G.pc(a):], size)
        except Exception: continue
        raw = bytes(raw[:size])
        if len(raw) < 512: continue
        key = raw[:256]
        if key.count(0) > 200: continue
        hits = []; i = snap.find(key)
        while i >= 0 and len(hits) < 4:
            if i % 32 == 0: hits.append(i)
            i = snap.find(key, i + 1)
        for off in hits:
            n = sum(1 for t in range(len(raw) // 32) if off + t * 32 + 32 <= len(snap) and snap[off + t * 32:off + t * 32 + 32] == raw[t * 32:t * 32 + 32])
            if n >= 16 and n * 5 >= len(raw) // 32 * 4: out.append((n, s, len(raw) // 32, off // 2))
    return sorted(out, reverse=True)

if __name__ == "__main__":
    for n, s, tiles, w in find_sets(sys.argv[1], int(sys.argv[2], 0))[:12]:
        print(f"set {s:3d}: {tiles:4d} tiles at VRAM word ${w:04X}: {n} tiles identical in the snapshot")
