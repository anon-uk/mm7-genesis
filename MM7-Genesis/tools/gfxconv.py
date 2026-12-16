#!/usr/bin/env python3
"""Build-time graphics conversion for the Genesis port.

For each graphics set (DATA_80E993): decompress, convert every piece by its
destination (gfxmap.py), recompress with MM7's own LZ format, and emit
build/gfx/gfx.asm with GenSetTable (one record per set):
    dc.l data        ; recompressed converted data (0 = set not converted)
    dc.w size        ; converted size in bytes (what CODE_C01637 counts down)
    dc.w bg3_src     ; SNES offset of the BG3 2bpp piece (or $FFFF)
    dc.w bg3_len     ; its SNES length
    dc.w bg3_dst     ; offset of the expanded 4bpp copy in the converted data

Palette plan: identity for now (SNES palette p -> Genesis line p & 3, colors
unchanged). Per-screen plans come next.
"""
import os, sys
sys.path.insert(0, os.path.dirname(__file__))
from mm7gfx import rom, gfx_table, decompress, pc
from gfxmap import collect, dest_kind

# --- format conversion -------------------------------------------------------
def planar4_to_packed(src):
    out = bytearray()
    for t in range(0, len(src) - len(src) % 32, 32):
        for r in range(8):
            p = [src[t + r * 2], src[t + r * 2 + 1], src[t + 16 + r * 2], src[t + 17 + r * 2]]
            row = 0
            for x in range(8):
                bit = 7 - x
                v = ((p[0] >> bit) & 1) | ((p[1] >> bit) & 1) << 1 | ((p[2] >> bit) & 1) << 2 | ((p[3] >> bit) & 1) << 3
                row = (row << 4) | v
            out += row.to_bytes(4, "big")
    out += src[len(src) - len(src) % 32:]
    return bytes(out)

def planar2_to_packed4(src):
    """BG3 2bpp tile -> 4bpp; pixel i stays i (line slots 1-3 hold that BG3 palette)."""
    out = bytearray()
    for t in range(0, len(src) - len(src) % 16, 16):
        for r in range(8):
            a, b = src[t + r * 2], src[t + r * 2 + 1]
            row = 0
            for x in range(8):
                bit = 7 - x
                row = (row << 4) | ((a >> bit) & 1) | ((b >> bit) & 1) << 1
            out += row.to_bytes(4, "big")
    return bytes(out)

BG3_TILE_BASE = 0x7000 // 32     # Genesis tile index of BG3 tile 0 (provisional, see PORTING.md)

def map_word(w, bg3=False, plan=None):
    """SNES map word vhopppcc cccccccc -> Genesis pccvhnnn nnnnnnnn (little-endian in, big out)."""
    t, p, pri, hf, vf = w & 0x3FF, (w >> 10) & 7, (w >> 13) & 1, (w >> 14) & 1, (w >> 15) & 1
    line = (plan or {}).get(("bg3" if bg3 else "bg", p), p & 3)
    tile = BG3_TILE_BASE + t if bg3 else t
    return (pri << 15) | (line << 13) | (vf << 12) | (hf << 11) | tile

def convert_maps(src, bg3):
    out = bytearray()
    for i in range(0, len(src) - 1, 2):
        out += map_word(src[i] | src[i + 1] << 8, bg3).to_bytes(2, "big")
    return bytes(out)

# --- MM7 LZ compressor (inverse of CODE_C01637) ---------------------------
def compress(data):
    out = bytearray(); i = 0; n = len(data)
    index = {}
    while i < n:
        ctrl_pos = len(out); out.append(0); ctrl = 0
        for bit in range(8):
            if i >= n: break
            best_len, best_d = 0, 0
            key = data[i:i + 3]
            for j in reversed(index.get(key, [])):
                d = i - j
                if d > 1023: break
                l = 0
                while l < 63 and i + l < n and data[j + l] == data[i + l]: l += 1
                if l > best_len: best_len, best_d = l, d
                if l == 63: break
            if best_len >= 3:
                ctrl |= 0x80 >> bit
                out += bytes([(best_len << 2) | (best_d >> 8), best_d & 0xFF])
                step = best_len
            else:
                out.append(data[i]); step = 1
            for k in range(step):
                if i + k + 3 <= n: index.setdefault(data[i + k:i + k + 3], []).append(i + k)
            i += step
        out[ctrl_pos] = ctrl
    return bytes(out)

# --- main ------------------------------------------------------------------
def main(outdir):
    R = rom(); T = gfx_table(); uses, _ = collect()
    os.makedirs(outdir, exist_ok=True)
    recs = []; conflicts = []
    for s, (addr, size) in enumerate(T):
        raw, _ = decompress(R[pc(addr):], size)
        raw = raw[:size]
        # kind of every byte range, from all known uses
        kind = ["bgchr"] * size            # unknown pieces: treat as 4bpp tiles
        known = [False] * size
        for ents in uses.get(s, []):
            for off, sz, dst in ents:
                k = dest_kind(dst)
                if k == "?": continue
                for b in range(off, min(off + sz, size)):
                    if known[b] and kind[b] != k and {kind[b], k} != {"bgchr", "objchr"}:
                        conflicts.append((s, off, kind[b], k)); break
                    kind[b] = k; known[b] = True
        conv = bytearray(raw)
        bg3 = None
        b = 0
        while b < size:
            e = b
            while e < size and kind[e] == kind[b]: e += 1
            k, piece = kind[b], raw[b:e]
            if k in ("bgchr", "objchr"):
                conv[b:e] = planar4_to_packed(piece)
            elif k in ("map12", "map3"):
                pass        # tilemaps stay SNES words; translated at load time with the screen's plan
            elif k == "bg3chr":
                assert bg3 is None, f"set {s}: two BG3 pieces"
                bg3 = (b, e - b, None)
            b = e
        if bg3:
            exp = planar2_to_packed4(raw[bg3[0]:bg3[0] + bg3[1]])
            bg3 = (bg3[0], bg3[1], len(conv)); conv += exp
        comp = compress(bytes(conv))
        chk, _ = decompress(comp, len(conv))
        assert chk[:len(conv)] == bytes(conv), f"set {s}: LZ round trip failed"
        with open(os.path.join(outdir, f"set{s:03d}.bin"), "wb") as f: f.write(comp)
        recs.append((s, len(conv), bg3, len(comp), size))
    with open(os.path.join(outdir, "gfx.asm"), "w") as f:
        f.write("; generated by tools/gfxconv.py\nGenSetTable:\n")
        for s, n, bg3, _, _ in recs:
            b0, bl, bd = bg3 if bg3 else (0xFFFF, 0, 0)
            f.write(f"\tdc.l\tGenSet{s:03d}\n\tdc.w\t${n:04X}, ${b0:04X}, ${bl:04X}, ${bd:04X}\n")
        for s, *_ in recs:
            f.write(f"GenSet{s:03d}:\tincbin\t\"../build/gfx/set{s:03d}.bin\"\n\teven\n")
    tot_c = sum(r[3] for r in recs); tot_o = sum(r[4] for r in recs)
    print(f"{len(recs)} sets converted; compressed {tot_c} bytes (SNES unpacked {tot_o})")
    if conflicts: print("kind conflicts:", conflicts[:10])

if __name__ == "__main__" and len(sys.argv) == 2:
    main(sys.argv[1])

def patch_rom(out_path):
    """Patched SNES image for the port: uncompressed 4bpp graphics converted to
    Genesis packed format in place (same addresses), so DMAs from ROM work."""
    import re
    R = bytearray(rom())
    asm = open(os.path.join(os.path.dirname(__file__), "../../MM7-Disasm/MM7/AsarScripts/AssetPointersAndFiles.asm")).read()
    sec = asm[asm.index("UncompressedGFXPointersStart:"):asm.index("UncompressedGFXPointersEnd:")]
    n = 0
    for a, b in re.findall(r"dl \$([0-9A-F]{6}),\$([0-9A-F]{6}),GFX_", sec):
        s, e = pc(int(a, 16)), pc(int(b, 16))
        R[s:e] = planar4_to_packed(bytes(R[s:e])); n += e - s
    open(out_path, "wb").write(R)
    print(f"patched ROM image: {n} bytes of uncompressed graphics converted")

if __name__ == "__main__" and len(sys.argv) > 2 and sys.argv[2] == "--patch-rom":
    patch_rom(sys.argv[3])

# ---------------------------------------------------------------- plan variants
VARIANTS = [   # (plan number, stage, set, SNES VRAM word address the set's tiles load to)
    (3, 0, 19, 0x1100),  # intro stage background tiles
    (4, 1, 20, 0x1100),  # Freeze Man stage background tiles
    (5, 2,  2, 0x1100),  # Cloud Man stage background tiles
    (6, 3,  3, 0x1100),  # Junk Man stage background tiles
    (7, 7, 23, 0x1100),  # Burst Man stage background tiles
    (13, 4, 21, 0x1100),  # stage $4 background tiles (make_stage_plans.py)
    (14, 6, 22, 0x1100),  # stage $6 background tiles (make_stage_plans.py)
    (15, 8, 58, 0x1100),  # stage $8 background tiles (make_stage_plans.py)
    (16, 9, 94, 0x1100),  # stage $9 background tiles (make_stage_plans.py)
    (17, 10, 121, 0x1100),  # stage $A background tiles (make_stage_plans.py)
    (18, 11, 144, 0x1100),  # stage $B background tiles (make_stage_plans.py)
    (19, 12, 122, 0x1100),  # stage $C background tiles (make_stage_plans.py)
    (20, 13, 123, 0x1100),  # stage $D background tiles (make_stage_plans.py)
    (15, 8, 24, 0x2000),  # stage $8 background tiles (make_stage_plans.py)
    (21, 5, 4, 0x1100),  # stage $5 background tiles (make_stage_plans.py)
    (9, 0xFFFE, 26, 0x1100),  # Stage Select BG2 tiles, any stage (tools/stagesel_plan.py)
    (22, 0xFFFE, 127, 0x1100),  # Auto's shop BG1 tiles (tools/scene_plan.py)
    (23, 0xFFFE, 124, 0x1100),  # Password screen BG1 tiles (tools/scene_plan.py)
    (24, 0xFFFE, 155, 0x1100),  # intro story tiles, scenes 1-3 (tools/intro_plan.py)
    (25, 0xFFFE, 158, None),    # intro: ship scene map, plan switch only
    (26, 0xFFFE, 159, None),    # intro: trial scene map, plan switch only
    (27, 0xFFFE, 161, 0x1100),  # intro: Wily's lab tiles
    (28, 0xFFFE, 167, 0x1100),  # intro: city tiles
    (12, 0xFFFE, 142, 0x1100),  # Dr. Light's lab + weapon get BG tiles (tools/lab_plan.py)
    (12, 0xFFFE, 181, None),    # weapon get portrait map (BG1): converted with the lab plan's lines
    (12, 0xFFFE, 143, None),    # lab map (BG2)
]   # dest None: the set is not recolored, loading it only switches to the plan

def build_variants(outdir):
    import json
    R = rom(); T = gfx_table()
    recs = []; plan_lines = {}
    for plan, stage, s, dest in VARIANTS:
        pj = json.load(open(os.path.join(outdir, "..", "plans", f"plan{plan}.json")))
        remap = {int(p): v for p, v in pj["remap"].items()}; owner = {int(t): p for t, p in pj["owner"].items()}
        tiles = {int(t): v for t, v in pj.get("tiles", {}).items()}   # tileplan.py: per-tile line + remap
        lines = plan_lines.setdefault(plan, bytearray([0xFF] * 1024))   # shared by all sets of the plan
        sol = bytearray([0xFF] * 128)                # solid tile n of SNES palette p -> line << 4 | slot
        for k, (L, slot) in pj.get("solid", {}).items(): sol[int(k)] = L << 4 | slot
        if dest is None:                             # switch only: the set's own record (gfx.asm)
            for t, (L, rm) in tiles.items(): lines[t] = L
            g = open(os.path.join(outdir, "gfx.asm")).read().split("\n")
            i = g.index("\tdc.l\tGenSet%03d" % s)
            recs.append((plan, stage, s, "GenSet%03d" % s, g[i + 1].split("\t")[2], bytes(lines) + bytes(sol)))
            print(f"variant plan {plan} set {s}: plan switch")
            continue
        a, size = T[s]
        raw, _ = decompress(R[pc(a):], size); raw = raw[:size]
        conv = bytearray(planar4_to_packed(raw))
        t0 = (dest - 0x1000) // 16
        changed = 0
        for k in range(len(conv) // 32):
            if t0 + k in tiles:
                L, rm = tiles[t0 + k]; lines[t0 + k] = L
            else:
                p = owner.get(t0 + k)
                if p is None: continue
                rm = remap[p]
            changed += 1
            for b in range(k * 32, k * 32 + 32):
                v = conv[b]; conv[b] = (rm[v >> 4] << 4) | rm[v & 15]
        comp = compress(bytes(conv))
        chk, _ = decompress(comp, len(conv)); assert chk[:len(conv)] == bytes(conv)
        name = f"var{plan:02d}_{s:03d}"
        open(os.path.join(outdir, name + ".bin"), "wb").write(comp)
        recs.append((plan, stage, s, name, "$%04X, $FFFF, 0, 0" % len(conv), bytes(lines) + bytes(sol) if tiles else None))
        print(f"variant plan {plan} set {s}: {changed} of {len(conv) // 32} tiles recolored")
    with open(os.path.join(outdir, "variants.asm"), "w") as f:
        f.write("; generated by tools/gfxconv.py --variants\nGenSetVariants:\t\t\t\t; stage.w, set.w, plan.w, then a GenSetTable-style record\n")
        for plan, stage, s, name, n, tl in recs:
            f.write(f"\tdc.w\t{stage}, {s}, {plan}\n\tdc.l\t{name}\n\tdc.w\t{n}\n")
        f.write("\tdc.w\t$FFFF\n")
        for plan, stage, s, name, n, tl in recs:
            if name.startswith("GenSet"): continue
            f.write(f"{name}:\tincbin\t\"../build/gfx/{name}.bin\"\n\teven\n")
        # per plan: 1024 bytes BG tile -> Genesis line ($FF = use the palette's line), then
        # 128 bytes for solid tiles 0-15: [SNES palette * 16 + tile] -> line << 4 | slot. Read by GenMapWord.
        tabs = {plan: tl for plan, stage, s, name, n, tl in recs if tl}
        f.write("GenPlanTiles:\t\t\t\t; per plan: tile -> line table, or 0\n")
        # weapon get: the lab's tile lines (one tile set, joined tables, lab_plan.py), its own solid tiles
        for a, b in {30: 12}.items():
            if b in tabs:
                pj = json.load(open(os.path.join(outdir, "..", "plans", f"plan{a}.json")))
                sol = bytearray([0xFF] * 128)
                for k, (L, slot) in pj.get("solid", {}).items(): sol[int(k)] = L << 4 | slot
                tabs[a] = bytes(tabs[b][:1024]) + bytes(sol)
        for plan in range(32):
            f.write(f"\tdc.l\t{'TileLines%d' % plan if plan in tabs else 0}\n")
        for plan, tl in tabs.items():
            f.write(f"TileLines{plan}:\n")
            for k in range(0, 1024 + 128, 32): f.write("\tdc.b\t" + ",".join(str(x) for x in tl[k:k + 32]) + "\n")

if __name__ == "__main__" and len(sys.argv) > 2 and sys.argv[2] == "--variants":
    build_variants(sys.argv[1])
