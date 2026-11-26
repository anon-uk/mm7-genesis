#!/usr/bin/env python3
"""Where does each MM7 graphics set go? Collects destinations from DATA_80ED2B
(menu/boot lists via CODE_C016D4) and DATA_80EF48 + DATA_80F6A1 (stage loads via
CODE_C0174E). Returns {set: [(src_offset, size, snes_vram_word_addr), ...]}."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mm7gfx import rom, gfx_table

def w(R, o): return R[o] | R[o + 1] << 8

def dest_kind(addr):
    if 0x1000 <= addr < 0x5000: return "bgchr"
    if 0x5000 <= addr < 0x6000: return "map12"
    if 0x6000 <= addr < 0x8000: return "objchr"
    if addr < 0x0800: return "bg3chr"
    if addr < 0x1000: return "map3"
    return "?"

def collect():
    R = rom(); T = gfx_table(); uses = {}
    # menu lists
    base = 0xED2B; first = w(R, base); n = (first - base) // 2
    for k in range(n):
        p = w(R, base + k * 2)
        if p < 0x8000: continue
        s = R[p]; o = p + 1; off = 0; ents = []
        while True:
            sz, dst = w(R, o), w(R, o + 2); ents.append((off, sz, dst)); off += sz; o += 4
            if R[o] & 1 or len(ents) > 16: break
        uses.setdefault(s, set()).add(tuple(ents))
    # stage lists
    ef = 0xEF48; f6 = 0xF6A1
    for stage in range(14):
        sub_tab = w(R, ef + stage * 2)
        for sub in range(16):
            lst = w(R, ef + sub_tab + sub * 2) if sub_tab < 0x800 else None
            if lst is None or lst >= 0x800: break
            x = ef + lst; guard = 0
            while R[x] != 0xFF and guard < 40:
                s = R[x]; basev = w(R, x + 1); x += 5; guard += 1
                if s >= len(T): break
                p = f6 + w(R, f6 + s * 2); off = 0; ents = []
                while True:
                    sz = R[p] * 16; b = R[p + 1]
                    ents.append((off, sz, ((b & 0x3F) << 8) + basev)); off += sz; p += 2
                    if b & 0x80 or len(ents) > 32: break
                uses.setdefault(s, set()).add(tuple(ents))
    return uses, T

if __name__ == "__main__":
    uses, T = collect()
    kinds = {}
    for s in range(len(T)):
        ks = {dest_kind(d) for e in uses.get(s, []) for (_, _, d) in e}
        kinds[s] = ks
    print("sets used:", len(uses), "of", len(T))
    from collections import Counter
    print(Counter(",".join(sorted(k)) or "unreferenced" for k in kinds.values()))
    mixed = [s for s, k in kinds.items() if len(k) > 1]
    print("sets with several destination kinds:", mixed[:20])
    unref = [s for s, k in kinds.items() if not k]
    print("unreferenced sets:", unref)

def stage_sets(stage):
    """[(set, [(src_off, size, snes_vram_word), ...])] loaded by DATA_80EF48 for one stage (all areas)."""
    R = rom(); T = gfx_table(); out = []
    ef = 0xEF48; f6 = 0xF6A1
    sub_tab = w(R, ef + stage * 2)
    for sub in range(16):
        lst = w(R, ef + sub_tab + sub * 2) if sub_tab < 0x800 else None
        if lst is None or lst >= 0x800: break
        x = ef + lst; guard = 0
        while R[x] != 0xFF and guard < 40:
            s = R[x]; basev = w(R, x + 1); x += 5; guard += 1
            if s >= len(T): break
            p = f6 + w(R, f6 + s * 2); off = 0; ents = []
            while True:
                sz = R[p] * 16; b = R[p + 1]
                ents.append((off, sz, ((b & 0x3F) << 8) + basev)); off += sz; p += 2
                if b & 0x80 or len(ents) > 32: break
            out.append((s, ents))
    return out
