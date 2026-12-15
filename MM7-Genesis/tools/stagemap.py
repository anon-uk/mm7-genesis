#!/usr/bin/env python3
"""Whole-stage map renderer: SNES colours vs Genesis colours, side by side.

  python3 tools/stagemap.py STAGE [CP ...] [-o OUTDIR] [--snap DIR] [--rom GENROM]
  python3 tools/stagemap.py all            every stage (hex 0-D) and checkpoint

For each checkpoint it boots both ROMs straight into the stage (the vis_compare
pokes), dumps RAM + VRAM, then rebuilds the whole BG1/BG2 level from the level
structures the game keeps in RAM ($7E:2000/$2400 screen grids, $7E:2800 screens,
[$E7] 16x16 block table in ROM). The SNES map uses SNES VRAM + CGRAM; the
Genesis map uses the same tile words run through the port's palette mapping
(GEN_TILELINE / solid table / GEN_LINEMAP), Genesis VRAM and CRAM. No emulation
of the stage itself: only the tiles loaded for that checkpoint's section are
right, so render one checkpoint per section.

Output per checkpoint (OUTDIR, default build/run/stagemap):
  STcC_snes.png, STcC_gen.png  full maps
  STcC_cmp.png                 SNES / Genesis / diff heat map, stacked (half size)
and mean |diff| near the camera (the section whose tiles are loaded) and over all
level screens, with the worst screens near the camera. Warns when the two snapshots
are not at the same place (section, camera or level data differ).
"""
import os, subprocess, sys
import numpy as np
from PIL import Image

T = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(T)
B = T + ("/bin-linux" if sys.platform.startswith("linux") else "/bin")
SFC = os.path.join(ROOT, "../MM7-Disasm/MM7/AsarScripts/MM7.sfc")
GENRAM = 0x3C00

def snap(st, cp, d, gen_rom, late=0):
    sf, gf = 842 + 700 + late, 597 + 704 + late
    a = subprocess.Popen([T + "/snes.sh", "-f", str(sf), "-i", "build/run/in_fm_boot.txt", "-trigger", "DF:6,AD:F",
                          "-i2", "build/run/audit/sw1.txt", "-ticks", "D1", "-poke", f"0-99999:B73:{st:02X}",
                          "-poke", "0-99999:C2E:1C", "-poke", f"0-99999:B74:{cp:02X}", "-r", d + "/s.ram", "-v", d + "/s.vram",
                          "-shot", f"{sf - 2}:{d}/s.png"], cwd=ROOT, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    subprocess.run([B + "/mdrun", B + "/genesis_plus_gx_libretro.dylib", gen_rom, "-f", str(gf), "-i", "build/run/vis/boot.gen",
                    "-trigger", "DF:6,AD:F", "-i2", "build/run/vis/sw1.gen", "-ticks", "D1", "-opt", "genesis_plus_gx_overclock=400",
                    "-poke", f"0-99999:{(0x8000 + 0xB73) ^ 1:X}:{st:02X}", "-poke", "0-99999:8C2F:1C",
                    "-poke", f"0-99999:{(0x8000 + 0xB74) ^ 1:X}:{cp:02X}", "-r", d + "/g.ram", "-v", d + "/g.vram",
                    "-shot", f"{gf - 2}:{d}/g.png"], cwd=ROOT, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=600)
    a.wait(timeout=600)

def c5(w):   # SNES BGR555 -> RGB888
    return [((w >> s) & 31) * 255 // 31 for s in (0, 5, 10)]

def c3(w):   # CRAM as the core dumps it: 9-bit BBBGGGRRR -> RGB888
    return [((w >> s) & 7) * 255 // 7 for s in (0, 3, 6)]

def snes_tiles(v):
    """All 1024 4bpp tiles at byte $2000 (BG1/2 char base) -> (1024, 8, 8) colour indices."""
    a = np.frombuffer(v, np.uint8)
    out = np.zeros((1024, 8, 8), np.uint8)
    for t in range(1024):
        o = (0x2000 + t * 32) & 0xFFFF
        tb = a[o:o + 32] if o + 32 <= len(a) else np.zeros(32, np.uint8)
        p = [np.unpackbits(tb[(pl // 2) * 16 + (pl & 1)::2][:8].reshape(8, 1), axis=1) for pl in range(4)]
        out[t] = p[0] | (p[1] << 1) | (p[2] << 2) | (p[3] << 3)
    return out

def gen_tiles(v):
    a = np.frombuffer(v[:0x10000], np.uint8).reshape(-1, 2)[:, ::-1].reshape(-1)   # dump is byte-swapped
    t = a[:2048 * 32].reshape(2048, 8, 4)
    out = np.zeros((2048, 8, 8), np.uint8); out[:, :, 0::2] = t >> 4; out[:, :, 1::2] = t & 15
    return out

def gen_cram(v):
    c = v[0x10000:0x10080]
    w = [c[i] | c[i + 1] << 8 for i in range(0, 128, 2)]   # little-endian words
    return np.array([c3(x) for x in w], np.uint8)

def snes_sprites(ram, vram, cg):
    """SNES OAM buffer ($0700, hi table $0900) -> list of (x, y, rgba 2D array) in screen space,
    back to front. OBJ tiles at VRAM byte $C000 (word $6000), 512 names; sizes 8 / 16."""
    a = np.frombuffer(vram, np.uint8); out = []
    def tile(n):
        o = 0xC000 + (n & 511) * 32
        tb = a[o:o + 32]
        p = [np.unpackbits(tb[(pl // 2) * 16 + (pl & 1)::2][:8].reshape(8, 1), axis=1) for pl in range(4)]
        return p[0] | (p[1] << 1) | (p[2] << 2) | (p[3] << 3)
    for i in range(127, -1, -1):
        x, y, t, at = ram[0x700 + 4 * i:0x704 + 4 * i]
        hi = (ram[0x900 + i // 4] >> (2 * (i & 3))) & 3
        x |= (hi & 1) << 8
        if x >= 256: x -= 512
        sz = 16 if hi & 2 else 8
        if y >= 224 and y + sz <= 256: continue
        if y >= 224: y -= 256
        n = t | (at & 1) << 8; pal = (at >> 1) & 7
        px = np.zeros((sz, sz), np.uint8)
        for ty in range(sz // 8):
            for tx in range(sz // 8):
                nn = (n & ~0xFF & 0x1FF) | (((n & 0xF0) + ty * 16) & 0xF0) | ((n + tx) & 0x0F)
                px[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8] = tile(nn)
        if at & 0x40: px = px[:, ::-1]
        if at & 0x80: px = px[::-1, :]
        out.append((x, y + 1, px, cg[128 + pal * 16 + px]))
    return out

def gen_sprites(ram, gtiles, cram):
    """Genesis sprite table buffer (GEN_SATCUR: table 1 link chain + mid-screen table 2)
    -> list of (x, y, idx, rgb) in SNES screen space (Genesis x - 160), back to front."""
    import struct
    cur = struct.unpack(">I", ram[GENRAM + 0x12C:GENRAM + 0x130])[0] & 0xFFFF
    n1, s0, n2, h = struct.unpack(">4H", ram[cur:cur + 8])
    def ent(o):
        y, sl, at, x = struct.unpack(">4H", ram[o:o + 8])
        return (y & 0x3FF) - 128, (sl >> 8) & 15, sl & 0x7F, at, (x & 0x1FF) - 128 - 32
    es, k, seen = [], 0, set()
    while k not in seen and k < 80:
        seen.add(k); e = ent(cur + 16 + 8 * k); es.append(e); k = e[2]
        if k == 0: break
    es += [ent(cur + 16 + 640 + 8 * j) for j in range(min(n2, 80))]
    out = []
    for y, sz, _, at, x in reversed(es):
        w, hh = ((sz >> 2) & 3) + 1, (sz & 3) + 1
        t0 = at & 0x7FF; line = (at >> 13) & 3
        px = np.zeros((hh * 8, w * 8), np.uint8)
        for cx in range(w):
            for cy in range(hh):
                px[cy * 8:cy * 8 + 8, cx * 8:cx * 8 + 8] = gtiles[(t0 + cx * hh + cy) & 0x7FF]
        if at & 0x0800: px = px[:, ::-1]
        if at & 0x1000: px = px[::-1, :]
        if x <= -w * 8 or x >= 256 or y <= -hh * 8 or y >= 224: continue
        out.append((x, y, px, cram[line * 16 + px]))
    return out

def draw_sprites(img, spr, ox, oy, clip=(0, 0, 256, 224), mask=None):
    """Draw sprites (screen coords) into img at offset ox, oy, clipped to the screen window;
    marks drawn pixels in mask."""
    H, W = img.shape[:2]
    for x, y, px, rgb in spr:
        h, w = px.shape
        for yy in range(h):
            sy = y + yy
            if not (clip[1] <= sy < clip[3]) or not (0 <= sy + oy < H): continue
            for xx in range(w):
                sx = x + xx
                if px[yy, xx] and clip[0] <= sx < clip[2] and 0 <= sx + ox < W:
                    img[sy + oy, sx + ox] = rgb[yy, xx]
                    if mask is not None: mask[sy + oy, sx + ox] = True

def layer_words(ram, rd, rom, st, gridtab, gridoff):
    """SNES tilemap words for one layer, (rows, cols) of 8x8 cells, built from RAM level data."""
    p = rom[0x9000 + (gridtab - 0x9000) + 2 * st] | rom[0x9000 + (gridtab - 0x9000) + 2 * st + 1] << 8
    hdr = 0x010000 + p
    w, h = rom[hdr], rom[hdr + 1]
    blk = rd(0xE7) | rd(0xE8) << 8 | (rd(0xE9) & 0x3F) << 16
    words = np.zeros((h * 32, w * 32), np.uint16)
    for gy in range(h):
        for gx in range(w):
            s = rd(gridoff + gy * 32 + gx)
            base = 0x2800 + s * 0x200
            if base + 0x200 > 0x10000: continue
            for by in range(16):
                for bx in range(16):
                    o = base + (by * 16 + bx) * 2
                    b = rd(o) | rd(o + 1) << 8
                    q = blk + b * 8
                    tl, tr, bl, br = (rom[q + 2 * i] | rom[q + 2 * i + 1] << 8 for i in range(4))
                    y, x = gy * 32 + by * 2, gx * 32 + bx * 2
                    words[y, x], words[y, x + 1], words[y + 1, x], words[y + 1, x + 1] = tl, tr, bl, br
    return words

def render(words, tiles, pal_of, colours):
    """-> (rgb (H,W,3), opaque mask, priority mask)."""
    h, w = words.shape
    t = words & 0x3FF
    px = tiles[t]                                                     # (h, w, 8, 8)
    hf = (words >> 14) & 1; vf = (words >> 15) & 1
    px = np.where(hf[..., None, None].astype(bool), px[..., :, ::-1], px)
    px = np.where(vf[..., None, None].astype(bool), px[..., ::-1, :], px)
    line = pal_of(words)                                              # (h, w) base colour index
    ci = line[..., None, None].astype(np.int32) + px
    rgb = colours[ci]                                                 # (h, w, 8, 8, 3)
    rgb = rgb.transpose(0, 2, 1, 3, 4).reshape(h * 8, w * 8, 3)
    op = (px != 0).transpose(0, 2, 1, 3).reshape(h * 8, w * 8)
    pr = np.repeat(np.repeat(((words >> 13) & 1).astype(bool), 8, 0), 8, 1)
    return rgb, op, pr

def compose(layers, back):
    """layers = [(rgb, op, pr) BG1, BG2]; mode-1 order BG2 lo < BG1 lo < BG2 hi < BG1 hi."""
    (r1, o1, p1), (r2, o2, p2) = layers
    H = max(r1.shape[0], r2.shape[0]); W = max(r1.shape[1], r2.shape[1])
    out = np.zeros((H, W, 3), np.uint8); out[:] = back
    def put(r, o, m):
        mm = np.zeros((H, W), bool); mm[:o.shape[0], :o.shape[1]] = o & m
        rr = np.zeros((H, W, 3), np.uint8); rr[:r.shape[0], :r.shape[1]] = r
        out[mm] = rr[mm]
    put(r2, o2, ~p2); put(r1, o1, ~p1); put(r2, o2, p2); put(r1, o1, p1)
    return out

def build(st, cp, d, gen_rom):
    rom = open(SFC, "rb").read(); grom = open(gen_rom, "rb").read()
    s_ram, s_v = open(d + "/s.ram", "rb").read(), open(d + "/s.vram", "rb").read()
    g_ram, g_v = open(d + "/g.ram", "rb").read(), open(d + "/g.vram", "rb").read()
    srd = lambda a: s_ram[a & 0xFFFF]
    grd = lambda a: g_ram[(0x8000 + a) & 0xFFFF]
    L = []
    for tab, off in ((0x9195, 0x2000), (0x91B1, 0x2400)):
        L.append((layer_words(s_ram, srd, rom, st, tab, off), layer_words(g_ram, grd, rom, st, tab, off)))
    # SNES
    cg = np.array([c5(s_ram[0x300 + 2 * i] | s_ram[0x301 + 2 * i] << 8) for i in range(256)], np.uint8)
    st_t = snes_tiles(s_v)
    spal = lambda w: (((w >> 10) & 7) * 16).astype(np.int32)
    simg = compose([render(L[i][0], st_t, spal, cg) for i in range(2)], cg[0])
    # Genesis: GenMapWord's line choice
    gt = gen_tiles(g_v); cram = gen_cram(g_v)
    if (g_ram[0x80AD] & 15) != 15 or g_ram[0x80BD]:
        # mid-fade or flash: CRAM is scaled. Rebuild full-brightness colours the way GenPaletteSlots
        # does (GEN_SLOTSRC CGRAM index per slot, SnesToGenColor table); fixed-line overrides are lost.
        tab = open(os.path.join(ROOT, "build/snes2gen_pal.bin"), "rb").read()
        gcg = lambda i: g_ram[0x8300 + 2 * i] | (g_ram[0x8301 + 2 * i] & 0x7F) << 8
        gw = [tab[2 * gcg(g_ram[GENRAM + 0x48 + k])] << 8 | tab[2 * gcg(g_ram[GENRAM + 0x48 + k]) + 1] for k in range(64)]
        cram = np.array([[((w >> sh) & 7) * 255 // 7 for sh in (1, 5, 9)] for w in gw], np.uint8)
        print("   (Genesis snapshot mid-fade/flash: colours rebuilt at full brightness)")
    lm = np.array([g_ram[GENRAM + 0x30 + i] & 3 for i in range(8)], np.int32)
    tlp = int.from_bytes(g_ram[GENRAM + 0x104:GENRAM + 0x108], "big")
    tl = np.frombuffer(grom[tlp:tlp + 1024], np.uint8).astype(np.int32) if tlp else None
    sol = np.frombuffer(grom[tlp + 1024:tlp + 1152], np.uint8).astype(np.int32) if tlp else None
    def gwords(w):
        w = w.astype(np.int32); t = w & 0x3FF; p = (w >> 10) & 7
        line = lm[p]; tile = t.copy()
        if tl is not None:
            v = tl[t]; big = (t >= 16) & (v < 0x80); line = np.where(big, v & 3, line)
            sv = sol[(p * 16 + t) & 127]; small = (t < 16) & (sv < 0x80)
            line = np.where(small, (sv >> 4) & 3, line); tile = np.where(small, sv & 15, tile)
        return tile, line
    gl = []
    for i in range(2):
        tile, line = gwords(L[i][1])
        ww = (L[i][1].astype(np.int32) & 0xE000) | tile
        gl.append(render(ww.astype(np.uint16), gt, lambda w, line=line: line * 16, cram))
    gimg = compose(gl, cram[0])
    # sprites as each console shows them at the snapshot, drawn at the camera (BG1 scroll $AE/$B0)
    sw = lambda r, a: r[a] | r[a + 1] << 8
    scam = (sw(s_ram, 0xAE), sw(s_ram, 0xB0)); gcam = (g_ram[0x80AE] | g_ram[0x80AF] << 8, g_ram[0x80B0] | g_ram[0x80B1] << 8)
    sspr = snes_sprites(s_ram, s_v, cg); gspr = gen_sprites(g_ram, gt, cram)
    smask = np.zeros(simg.shape[:2], bool); gmask = np.zeros(gimg.shape[:2], bool)
    draw_sprites(simg, sspr, scam[0], scam[1], mask=smask); draw_sprites(gimg, gspr, gcam[0], gcam[1], mask=gmask)
    return simg, gimg, L, scam, (smask, gmask)

def main():
    a = sys.argv[1:]
    out = os.path.join(ROOT, "build/run/stagemap"); snapdir = None; gen_rom = os.path.join(ROOT, "build/mm7.bin")
    if "-o" in a: i = a.index("-o"); out = a[i + 1]; del a[i:i + 2]
    if "--snap" in a: i = a.index("--snap"); snapdir = a[i + 1]; del a[i:i + 2]
    if "--rom" in a: i = a.index("--rom"); gen_rom = os.path.abspath(a[i + 1]); del a[i:i + 2]
    NCP = {0: 2, 9: 1, 10: 4, 11: 4, 12: 3, 13: 4}   # Wily 3 ($C) has 3
    jobs = ([(st, cp) for st in range(14) for cp in range(NCP.get(st, 3))] if a[0] == "all"
            else [(int(a[0], 16), cp) for cp in ([int(x) for x in a[1:]] or [0])])
    os.makedirs(out, exist_ok=True); report = []
    for st, cp in jobs:
        tag = f"{st:02X}c{cp}"
        d = snapdir or os.path.join(out, "snap_" + tag); os.makedirs(d, exist_ok=True)
        if not snapdir:
            for late in (0, 400, 800):   # some stages are still fading in at the usual frame
                snap(st, cp, d, gen_rom, late)
                ok = [np.asarray(Image.open(f"{d}/{k}.png").convert("L")).mean() > 4 for k in "sg"]
                gr = open(d + "/g.ram", "rb").read()
                if all(ok) and (gr[0x80AD] & 15) == 15 and not gr[0x80BD]: break   # Genesis not mid-fade/flash
                if all(ok) and late == 800: break
            else: print(f"{tag}: WARNING screen still blank (SNES ok={ok[0]}, Genesis ok={ok[1]}); result unreliable")
        simg, gimg, L, scam0, (smask, gmask) = build(st, cp, d, gen_rom)
        H = min(simg.shape[0], gimg.shape[0]); W = min(simg.shape[1], gimg.shape[1])
        simg, gimg = simg[:H, :W], gimg[:H, :W]
        diff = np.abs(simg.astype(int) - gimg.astype(int)).sum(2) / 3
        Image.fromarray(simg).save(f"{out}/{tag}_snes.png"); Image.fromarray(gimg).save(f"{out}/{tag}_gen.png")
        heat = np.zeros((H, W, 3), np.uint8); heat[..., 0] = np.clip(diff * 3, 0, 255); heat[..., 1] = (gimg.mean(2) * 0.3).astype(np.uint8)
        cmp = Image.fromarray(np.concatenate([simg, gimg, heat], 0)); cmp = cmp.resize((W // 2, 3 * H // 2), Image.NEAREST)
        cmp.save(f"{out}/{tag}_cmp.png")
        same = int((L[0][0] != L[0][1]).sum() + (L[1][0] != L[1][1]).sum())
        sr, gr = open(d + "/s.ram", "rb").read(), open(d + "/g.ram", "rb").read()
        sw = lambda a: sr[a] | sr[a + 1] << 8
        gw = lambda a: gr[(0x8000 + a) & 0xFFFF] | gr[(0x8001 + a) & 0xFFFF] << 8
        scam, gcam = (sw(0xAE), sw(0xB0)), (gw(0xAE), gw(0xB0))
        ssec, gsec = sr[0xB7E], gr[0x8B7E]
        # score only screens that hold level data, and separately the ones near the camera (the loaded section)
        rows = []
        for sy in range(H // 256):
            for sx in range(W // 256):
                ys, xs = slice(sy * 256, (sy + 1) * 256), slice(sx * 256, (sx + 1) * 256)
                if simg[ys, xs].std() < 1 and gimg[ys, xs].std() < 1: continue   # empty screen
                near = abs(sx - scam[0] // 256) <= 2 and abs(sy - scam[1] // 256) <= 1
                rows.append((diff[ys, xs].mean(), sx, sy, near))
        allm = np.mean([r[0] for r in rows]) if rows else 0.0
        nr = [r for r in rows if r[3]]; nearm = np.mean([r[0] for r in nr]) if nr else 0.0
        print(f"{tag}: map {W // 256}x{H // 256} screens, near camera mean|diff| {nearm:.1f} ({len(nr)} screens), "
              f"all level screens {allm:.1f} ({len(rows)})")
        warn = []
        if ssec != gsec: warn.append(f"section SNES {ssec} / Genesis {gsec}")
        if abs(scam[0] - gcam[0]) > 256 or abs(scam[1] - gcam[1]) > 256:
            warn.append(f"camera SNES {scam[0]},{scam[1]} / Genesis {gcam[0]},{gcam[1]}")
        if same > 64: warn.append(f"{same} tile words differ")
        if warn: print("   WARNING snapshots out of step (" + "; ".join(warn) + "): colours not comparable")
        for m, sx, sy, near in sorted(nr, reverse=True)[:5]: print(f"   screen ({sx:2},{sy:2})  mean|diff| {m:5.1f}")
        # camera view (what the player sees, sprites included): SNES | Genesis | diff
        cx, cy = min(scam[0], W - 256), min(scam[1], H - 224)
        v = [simg[cy:cy + 224, cx:cx + 256], gimg[cy:cy + 224, cx:cx + 256], heat[cy:cy + 224, cx:cx + 256]]
        if all(x.shape[:2] == (224, 256) for x in v):
            Image.fromarray(np.concatenate(v, 1)).save(f"{out}/{tag}_view.png")
        sm = (smask[:H, :W] | gmask[:H, :W])
        sprm = diff[sm].mean() if sm.any() else 0.0
        print(f"   sprites on screen: mean|diff| {sprm:.1f} over {int(sm.sum())} px")
        report.append((tag, nearm, allm, sprm, warn))
    write_index(out, report)

def write_index(out, report):
    rows = "".join(
        f"<tr><td>{t}</td><td>{n:.1f}</td><td>{s:.1f}</td><td>{a:.1f}</td><td>{'; '.join(w)}</td>"
        f"<td><a href='{t}_view.png'><img src='{t}_view.png' width=384></a></td>"
        f"<td><a href='{t}_cmp.png'>map</a> <a href='{t}_snes.png'>snes</a> <a href='{t}_gen.png'>gen</a></td></tr>"
        for t, n, a, s, w in sorted(report, key=lambda r: -r[1]))
    open(f"{out}/index.html", "w").write(
        "<html><head><meta charset=utf-8><title>stagemap</title><style>body{font:13px sans-serif;background:#222;color:#ddd}"
        "td{padding:4px;border-bottom:1px solid #444;vertical-align:top}a{color:#9cf}</style></head><body>"
        "<h3>SNES vs Genesis, worst first (mean |diff|, 0 = identical)</h3><table><tr><th>stage/cp</th><th>near camera</th>"
        "<th>sprites</th><th>whole level</th><th>warnings</th><th>camera view: SNES | Genesis | diff</th><th>maps</th></tr>"
        + rows + "</table></body></html>")

if __name__ == "__main__":
    main()
