# MM7 Genesis port — handoff

Read this first. Keep it current: **every change to the port updates this file**
(status, decisions, todo). Last updated: 2026-11-24 (Stage screen transitions, Freeze Man end-to-end completion, Weapon Get / Password / Title / Cloud Man parallax visuals, 68k speed B1+B2, Wave 2 units `unit227..277` + `unit330..331`).

The project: a hand port of Mega Man 7 (SNES, from Yoshifanatic1's disassembly in
`../MM7-Disasm`) to the Sega Genesis in 68000 assembly. Core game logic is kept
frame-exact with the SNES original and checked against Snes9x.

Deeper references:
- [Project map and subsystem guides](docs/project/README.md)
- [Review quick reference](docs/REVIEW_QUICK_REFERENCE.md) and [stub review packet](docs/STUB_REVIEW.md)
- `PORTING.md`: conventions (memory map, registers, scheduler, video, controls, stubs, sound)
- `docs/TRANSLATION_GUIDE.md`: 65816 → 68000 rules (flags, carry, widths, pitfalls)
- `src/gen/unitNNN.notes.md`: per-unit caveats from translation

---

## 1. Decisions (do not reopen without asking the owner)

| Topic | Decision |
|---|---|
| Method | Hand rewrite in pure 68000 asm (clownassembler, asm68k syntax). No C, no recompiler. |
| Hardware target | Emulator + 64 KB SRAM cart at `$200000` (stands in for SNES bank `$7F`). Test emulator: Genesis Plus GX. |
| Video | H40 mode, 256 px playfield centred. **Side margins are plain black for now.** Per-stage animated borders were designed (`tools/make_border.py`, `tools/border_anim.py`, `test/`) and may come back later. |
| Sprite overflow | **Flicker**: when more than 80 Genesis sprites are needed, the starting OAM entry rotates each frame so dropped sprites change (`GenSprites`, `GEN_FLICK`). |
| Graphics | Pre-converted at build time (`tools/gfxconv.py`), recompressed in MM7's own LZ format. |
| Audio | Full Z80-driven YM2612 FM (5 ch) + Ch6 DAC (MM7 BRR-decoded 8-bit PCM drums) + SN76489 PSG (3 tone + 1 noise) driver (`tools/z80drv.py`, `tools/musicconv.py`, `src/sound.asm`, `src/apu.asm`) playing all 37 MM7 songs and 121 SFX converted directly from `MM7.sfc`. |
| Text | "LICENCED BY NINTENDO" replaced with "ALL RIGHTS RESERVED" (`GenText1E`, `src/c0_misc.asm`). Capcom lines kept. |
| Work order | Player code first, then SFX (done), then the intro stage. Current focus: **stage visuals**, then speed. |
| ROM | User-supplied US ROM (headerless, MD5 `301d8c4f1b5de2cd10b68686b17b281a`). Not in this folder; the disassembly build is at `../MM7-Disasm/MM7/AsarScripts/MM7.sfc`. |
| Multiple agents (2026-11-26) | Claude Code and Google Antigravity both work on this repo. Shared rules (sync before push, one branch per agent, claim unit-number ranges, no duplicate labels, only integrate passing units) are in `../AGENTS.md`. |
| Porting workflow (2026-11-26) | One orchestrator + Sonnet workers, **at most 4 at a time**. Workers translate assigned routines into new `src/gen/unitNNN.asm` until `check_unit.sh` passes; the orchestrator reviews, sends corrections, integrates, and runs parity + coverage checks. Details in `CLAUDE.md`. |
| Repo / environment (2026-11-26) | Project now lives in git (`MM7-Genesis/` + `MM7-Disasm/`). Linux cloud sessions build tools with `tools/setup_linux.sh` (→ `tools/bin-linux`); the Linux build reproduces the macOS ROM byte for byte. Not in git (left on Drive): `build/run` outputs, `ref/`, `test/anim`, third-party sources. |

## 2. Current status

- Boots through copyright → intro cutscene → title → intro stage → stage select → normal stages.
  Mega Man runs, jumps, slides, climbs ladders, shoots; stage screen transitions (UP/DOWN/LEFT/RIGHT/Boss doors) work; full FM+PSG+DAC music and stereo SFX play.
- **Logic parity:** with the emulator overclocked (`OC=400`), intro-stage RAM matches
  Snes9x exactly (`tools/syncdiff.py`: 2,200f, `0` unmatched SNES frames, "no divergence").
- **Normal stage end-to-end completion verified (Freeze Man):**
  - Fixed stage screen transitions by porting `CODE_C3D9A3` (UP/LEFT scroll), `CODE_C3DA84` (DOWN/RIGHT scroll), `CODE_C02918`/`CODE_C0297E` (split-band BG2 streaming), and 6 BG2 scroll handlers (`CODE_C024F8`..`CODE_C027DB`) in `src/gen/unit330.asm`.
  - Ported Robot Master defeat & stage-clear chain (`CODE_C21090`, `CODE_C30C59`, `CODE_C3B18B..C3B309`, `CODE_C28EE5`, `CODE_C2F6E8..C2F843`, `CODE_C120C5`/`CODE_C120D3` in `unit330.asm`) and the full Weapon Get / Dr. Light's Lab cutscene (`CODE_D8E7B1..CODE_D8EB0D` in `unit331.asm`).
  - Verified Freeze Man start (`cp0`) → ladder UP/DOWN transitions → Shirokumachine GTV (`unit262` + `CODE_C26283`) → `cp1` → `cp2` → Boss Shutter Door → Freeze Man fight & defeat → Weapon Get (`Freeze Cracker`, `wpn=$80`) → Post-Stage-Clear Password → Stage Select with `TRAP_ADDR = $000000`.
- **Visuals (verified vs live Snes9x):**
  - Dedicated palette plans: `PLAN_TITLE` (11, diff 7.3 vs SNES), `PLAN_PASSWORD` (10, shared in `CODE_C06782` for both Title→Password and Post-Stage-Clear Password with warm `OBJ3` character portraits), `PLAN_STAGESEL` (9, 97.0% exact Wave 1 px), `PLAN_LAB` (12, Dr. Light's Lab / Weapon Get with weapon-colored giant portrait, grey lab walls, and crisp black-on-white bottom dialogue box).
  - Cloud Man 6-band per-8px-cell BG2 H-scroll parallax (`$8B02` in `GenScroll`), zero-conflict VRAM layout (`MARGIN_TILE` at `$DE00`, `GenWindowMargin` capped to 28 visible rows).
  - Crisp rounded dialogue text box border (`src/textbox.asm`) and SNES fixed-color colour-math (`$BD..$C0` in `GenPaletteSlots`).
- **Speed (owner's target: SNES frame rate, 300 ticks per 300 frames, no flicker):**
  147 ticks per 300 video frames at stock clock (batches B1+B2: fused `GenSprChooseH` histogram, 128-word `GEN_OBJATTR`, `GEN_CRAMSRC` dirty cache, `GEN_OAMEND`, `fastmeta` & slot-walk optimizations; idle `CODE_C000A8` rose 25.6% → 28.3%).
  `SPR_MULTIPLEX equ 0` in src/genvram.asm turns sprite multiplexing off.
- **Visual check (2026-11-27, `tools/vis_compare.py`):** only the five stages with a dedicated palette plan (`plan3-7`: intro `$0B73=0`, Freeze 1, Cloud 2, Junk 3, Burst 7) are close to the original (mean abs diff ~10-13); every other stage number falls back to the generic `PLAN_STAGE` and looks wrong: stage 4 (blue sky stage) renders black/dark green, stage 6 (purple night) grey/red, stage `$0A` (Wily castle, dark blue) magenta. Burst Man also shows a stray ring of red circles (a sprite/recolour artifact). Needed per missing stage: dense SNES snapshots (`snes.sh ... -every 60 ref/plan_<name>`), `tileplan.py`, a `VARIANTS` line in `tools/gfxconv.py` (BG tile set), a `GenStagePlanTab`/`GenPlans`/`GenPlanSections` entry in `src/genvram.asm` and a `build.sh` line (plan numbers 8-12 are taken by pause/stage select/password/title/lab, so new plans need numbers >= 13).
  - **Speed at stock clock** (game ticks per 300 video frames, target 300): Freeze Man 261, Junk 210, Cloud 188, stage 4 183, stage 6 189, Burst 171, `$0A` 151, intro 147. Missed frames also cause sprite-table flicker (see the sprite section).
- **Audit for the ROM-pointer-index bug class (2026-11-27):** `tools/audit_idx.py` (instrumented Snes9x, `MM7_IDXLOG`, hook in `tools/patches/snes9x/cpuaddr.h`) runs the original over stages 0-15 with bot inputs and logs every executed `LDA.w $small,x|y` whose effective address is outside work RAM, then maps hits to port units. Static scans of `build/work_all/shard_*.txt` (index loaded from a `DATA_` table, or from a RAM variable that is filled with ROM addresses, mainly `$23/$24`) covered the rest.
  - **Fixed (all in `unit770`/`unit774`, from the `c3b` rounds): `CODE_C3F25C`, `C3F370`, `C3F3DC`, `C3F427`, `C3F498`.** They read `$10-$1A,x` / `$00-$05,y` records through `DATA_80DE18` / `DATA_80DE8C` pointers from work RAM instead of ROM (`C3F427` returns a wrong V flag to its callers; `C3F3DC` spawned objects with garbage fields). They now use `CODE_C3D861_db80`. Together with `unit748/749` (scroll limits) that is 7 routines.
  - **Checked and correct:** `unit450` `C101F3`, `unit406` `C04EC6/C04ECD` (a4 = ROM base), `unit428` `C06BDE` (table holds RAM addresses), `unit847` `D8EDFB` (byte offsets), `unit463` `C14A28`, all `$0B83,y` users (small offsets), and writes through table pointers (RAM by definition).
  - **Limits:** the dynamic run executes only about 6% of the 6,936 routines integrated in this session (398), so it proves little about the rest; the static signals found no further sites, but a ROM pointer passed in a register from an unseen caller or loaded from an object field is not detectable that way. Re-run `tools/audit_idx.py` after each large batch of new units and after any new coverage script.
- **Freeze Man parity test (2026-11-27):** `tools/fm_parity.sh [frames [script]]` runs the port and the SNES original from power-on, forces Freeze Man (`$0B73`=1) with full health, and compares RAM every frame while a game-tick script plays (`syncdiff.py` options: `POKES=`, `HIST=1`, `FROM=`, `SHOW=a-b`; never press Left+Right in one tick: Snes9x filters it, GPGX does not).
  - `build/run/in_fm_play_pass.txt` (start, walk, jump, shoot, climb the first ladder): 2,158 frames, `no divergence`.
  - `build/run/in_fm_play_ladder_up.txt` (then walk left on the pipe platform, jump left, climb the ladder that scrolls the screen UP): **fixed 2026-11-27, residual timing difference remains.**
    - **Bug found and fixed:** the vertical-scroll finish code in `unit748` (`CODE_C3D9CB`, UP) and `unit749` (`CODE_C3DAC1`, DOWN/RIGHT) loaded the 4-word scroll-limit record `$1DFA-$1E00` through the pointer `$0E` (a bank-`$80` ROM table, offsets `$00-$06` / `$08-$0E`) using work RAM (`lea (W+$0000).w, a0`), so the limits became garbage (`$6000`) and the camera drifted right with the player. They now go through `CODE_C3D861_db80` like `unit147` `CODE_C3D895`. After the fix camera, limits, player X/Y match the original after the climb.
    - **Not a bug, by design:** after the transition the original keeps the player frozen a few ticks longer. The section-load task (`CODE_C0174E`, scheduler slot `$50`) waits in `CODE_C017B2` for slot `$90` (the LZ decompress task `CODE_C01637`) to finish; the original's decompression takes several frames, the port's finishes in one, so the task ends ~3 ticks earlier and the player unfreezes earlier (`$0C02` 1A vs 10 at tick 2097). From there game state is no longer frame-exact (tick counters `$D2` and RNG `$FA/$FB` stay in lockstep through it, positions agree in the settled state). `syncdiff.py` then loses alignment because it only re-aligns after an exact match.
    - **Lesson (audit TODO):** an indexed absolute operand with a low base (`LDA.w $0000,y`) is ROM, not RAM, when the index register holds a bank-`$80` pointer (`>= $8000`). The `not run` units ported on 2026-11-26 from the shards (`unit4xx-8xx`) may contain more of these; grep the port for `lea (W+$00..).w, a0` followed by indexing, and check what the index holds in the SNES source.
- **Tooling bug fixed (2026-11-27):** `tools/mdrun.c` identified the Genesis core by searching the whole core path for `genesis`. In a checkout whose path contains `genesis` (e.g. `/home/user/mm7-genesis/...`) it mistook Snes9x for the Genesis core and logged garbage RAM, which made `syncdiff.py` skip every frame and print `no divergence` vacuously. It now checks the core's file name only. Every parity result recorded in a Linux/cloud session before this fix is void; parity was re-run after it (intro stage, 1,457 SNES frames, 0 unmatched). Coverage-run results (Genesis only) were unaffected.
- **Ported coverage (2026-11-27, end of stub porting):** **13,077 ported routines, 0 stubs** (`build/stubs.asm` empty). Last units: `unit469-474`, `unit848`, `unit851-853` (the final 13 stubs plus 5 labels exposed by restoring dropped jump-table entries). Every integration passed parity (`no divergence`) and the six `in_cov*` runs (`TRAP_ADDR=0`), but most of this code is 'not run' in the reference playthrough, so those checks do not exercise it. Review of the 191 units added this session (2026-11-27): jump tables of all 473 `DATA_xxxx_68k` checked against the disassembly (2 defects fixed: `unit407` `DATA_C054C3`, `unit669` `DATA_C31B21`); lints for odd-address word access (0), flag clobbering by `SEP` masking (2 fixed, `unit609`), ROM-pointer indexing (7 routines fixed, `tools/audit_idx.py`). Parity sweep (original vs port, stages 0-5, bot inputs): stages 0 and 1 match for ~3,700 frames; stages 2-5 diverge at the graphics-load task timing (known, by design) and `syncdiff.py` then loses alignment, so they prove little; stage 4's first difference is `$1A59` (`FF` in the original, `00` in the port, an object field) and is NOT yet investigated. Weapon Get / Dr. Light's Lab bodies are ported. `c2a`/`c2b` were script-assisted and only spot-checked. Next: playtest each stage on real hardware/emulator; investigate stage-4 `$1A59`; extend `in_fm_play_ladder_up.txt` through the rest of Freeze Man.
- **Ported coverage (2026-11-26):** **10,243 ported routines, 395 stubs** (round 1 of stub porting done: shards c0/c1/c2a/c2b/c3a/c3b/d8 in `unit405..412`, `458..460`, `507..525`, `586..613`, `665..668`, `747..751`, `825..827`; added to `src/gen/accepted.txt`). Remaining stubs are jump-table targets and callees; round 2 is in progress (`build/stubs.asm` lists them). Code from this round is mostly 'not run' in the reference playthrough, so parity/coverage checks do not exercise it; `c2a`/`c2b` were script-assisted and only spot-checked. Weapon Get / Dr. Light's Lab bodies (`CODE_D8E7C3..D8EAAC`) still pending.
- **Ported coverage:** **6,580 ported routines** (`unit001`, `unit020`, `unit100..unit277`, `unit330`, `unit331` in `src/gen/accepted.txt`; Wave 2+ units placed in `src/gen/units_w2.asm` after `SfxData` at `$316000+`); 479 `CODE_` labels remain auto-stubbed.
  `TRAP_ADDR..TASK_SP68` relocated to `GENRAM+$1190..$11BB` (WRAM `0x4D90`) so Shade Man's `DATA_809179[6]` (`$7E:BC00..$BC1B`) never collides with Genesis RAM.


### Sprites (read before touching GenSprites)
- 16x16 SNES sprites are one Genesis 2x2 sprite unless the tile is on an odd row or
  in column 15 (`GenObjPermTab` stores each pair of tile rows column-major).
- Margins: left 32 px = window plane columns 0-3 (black tiles, `GenWindowMargin`,
  VDP reg $9102 always); right 32 px = 7 sprites (`GenMarginSat`). Tiles: 16 solid
  colour-15 tiles at VRAM $FDA0; CRAM line 3 slot 15 forced black.
- `GenSprites` builds all sprites into `GEN_SPRLIST`; `GenSprPartition` either
  makes one table or picks a split line H (`GenSprChooseH`, 8-line band
  histograms) and writes table 1 (margin, sprites reaching [H, H+40), sprites ending
  above H) and phase 2 (sprites starting at/below H+40) into a double buffer
  (`GEN_SATBUF0/1`, `GEN_SATCUR`). V-blank uploads table 1 every frame and arms the
  H-int (reg $8A = H-1, reg 0 = $8014); `HInt` DMAs phase 2 over the entries
  from s0. The H-int only acts on display lines >= H-2 (a pending interrupt can be
  taken right when v-blank enables it).
- Interrupts run on their own stacks (`GEN_VSTACK`, `GEN_HSTACK`): task stacks are
  256 bytes. VInt ends with its own `rte` (it used to fall into HInt).
- Main code runs at SR $2300 (level 4 = H-int allowed). Main-thread VDP access
  (`CODE_C03BDC`) disables interrupts around it.
- Recoloring (src/objrecolor.asm): line 0 = Mega Man, line 1 = biggest other OBJ
  palette (`GenObjDyn`), line 2 HUD; every other OBJ palette gets a nearest-colour
  table onto line 0 or 1 (`GenObjLuts`, rebuilt only when colours change) and its
  tiles are recoloured: on upload (`GenObjTileUp`) or via `GenTilePass` (every 4th
  game frame) + `GenRecolorQueue` (v-blank). Originals of recoloured tiles are read
  back from VRAM into a 32-slot pool. Palettes equal to a line owner index-by-index
  are exact (no recolouring).
- **RAM rule:** Genesis-only data must be below `GENRAM+$2400` (SNES $7E:E000);
  MM7's $7E:E000 tilemap queue uses the memory above (it corrupted the background
  when the tile-state table sat at $7E:E040). Other free SNES RAM used: $7E:EB28
  (tile palette/slot tables, recolour queue) and $7E:F8A0 (pool). The port's $7F
  (SRAM) is NOT free where the SNES leaves it unused: it holds converted graphics.

## 3. Build

```sh
./build.sh            # → build/mm7.bin, build/mm7.sym, build/mm7.lst
```

What it does: gfxconv (graphics + patched SNES ROM image), sfxbuild (SFX + Z80 driver),
tileplan (palette plan 3, ~3 min) if missing, tile variants, `src/gen/units.asm` from
`accepted.txt`, `tools/gen_stubs.py` (stubs/labels/codemap), then assembles `src/main.asm`.
To force regeneration of a generated input, delete it (e.g. `rm build/plans/plan3.asm`).

### How stage colours work (read before touching palettes)
- SNES: 8 BG + 8 OBJ palettes × 15 colours (104 distinct BG colours in the intro
  stage). Genesis: 4 lines × 15. Stage plans use the lines like this:
  - line 0: SNES OBJ palette 1 (Mega Man), exact; BG tiles may use it too.
  - line 1: **dynamic** — `GenObjDyn` (src/genvram.asm, called by `GenSprites`) gives
    it to the OBJ palette with the most on-screen area last frame (switches when the
    new one is >2× the current); other OBJ palettes go to line 0 or 1, whichever has
    closer colours index by index (recomputed every 8 frames). Not used by BG.
  - line 2: the HUD bar's colours (OBJ palette 3, indices used at x<24) pinned at
    their own indices, so the bar is exact; remaining slots free for BG. Palettes with
    plan line ≥ 2 are left alone by `GenObjDyn`.
  - line 3: slots 1–3 BG3 text, 14 forced white (text box, stage plans), 15 forced
    black (margins), 4–13 BG.
- `tools/tileplan.py <snapdir> <stage> <plan#> build/plans` (~1 min) assigns **each BG
  tile** to line 0, 2 or 3 and each of its colours to a slot. Plans by SNES CGRAM
  *index* (a slot shows the live colour of one index). Snapshots weighted by distinct
  camera position (so idle stretches don't dominate). Free line 2–3 slots may show a
  different source per stage section (SNES `$0B7E`): `plan<N>_sec.asm` →
  `PlanSections<N>`, switched by `GenSection` (`GEN_SECTAB`/`GEN_SECKEY`).
- Snapshots: `tools/snes.sh -load ref/st_title.bin -f 24000 -i ref/in_intro.txt -poke 600-24000:C2E:1C -every 60 ref/plan0d`
  (`-every N dir` is a new mdrun option). `tools/cmpshot.py out.png snes.png gen.png ...`
  makes aligned side-by-sides (SNES frame = port frame − 582 + 743 with the section-4
  inputs and OC=400) and prints the mean colour difference.
- `gfxconv.py --variants` bakes the recoloured copy of the stage's BG set (set 19,
  tiles 16–1023) and writes `GenPlanTiles` → `TileLines<plan>` (1024 bytes tile →
  line, `$FF` = palette's line; then 128 bytes for solid tiles 0–15:
  `[pal*16+n] = line<<4 | slot`). Tiles 0–15 are solid fills made at runtime by
  `CODE_C03BDC`; `GenMapWord` (src/c0_gfxload.asm) swaps them for Genesis solid tile
  `slot` on the planned line.
- `GenSetPlan` sets `GEN_TILELINE` (GENRAM+$104) to the plan's table.
- A new stage needs its own snapshot dir and input
  script, a new plan number in `GenPlans`/`GenPlanSections`/`GenStagePlanTab`, a `VARIANTS` line in `gfxconv.py`
  (find which set feeds the BG tiles by matching snapshot VRAM against decompressed
  sets, as done for set 19), and a `build.sh` line.
- **Stage palette plans integrated:**
  - `plan3` (Intro Stage, `$0B73=0`, BG set 19 @ `$1100`): ~60% exact BG px (weighted across stage).
  - `plan4` (Freeze Man, `$0B73=1`, BG set 20 @ `$1100`, `ref/plan_freeze`): 77.6% exact BG px, `cmpshot.py` diff 14.0.
  - `plan5` (Cloud Man, `$0B73=2`, BG set 2 @ `$1100`, `ref/plan_cloud`): 84.9% exact BG px (foreground; BG2 sky layer still missing on Genesis).
  - `plan6` (Junk Man, `$0B73=3`, BG set 3 @ `$1100`, `ref/plan_junk`): 81.4% exact BG px, `cmpshot.py` diff 12.1.
  - `plan7` (Burst Man, `$0B73=7`, BG set 23 @ `$1100`, `ref/plan_burst`): 71.0% exact BG px, `cmpshot.py` diff 16.2.
  - `GenSetStagePlan` (`src/genvram.asm`, called at `CODE_C0212A` in `src/gen/unit104.asm` and `CODE_C0174E` in `src/gen/unit103.asm`) activates each stage's plan before the initial BG1/BG2 tilemap build.
- `tools/planner.py` is the older per-palette planner (kept for reference).

## 4. Run and test

All binaries are in `tools/bin` (`mdrun` = headless libretro frontend, source `tools/mdrun.c`;
GPGX and Snes9x cores; assembler).

Screenshot / RAM dump of the port:
```sh
tools/bin/mdrun tools/bin/genesis_plus_gx_libretro.dylib build/mm7.bin -f 1400 \
  -i build/run/in_start.txt.gen -trigger DF:6,AD:F -i2 build/run/in_play_t.txt.gen -ticks D1 \
  -opt genesis_plus_gx_overclock=400 -shot 1300:build/run/a.png -p build/run/b.png -r build/run/gr.bin
```
Same for the SNES original: `tools/snes.sh <same options>` (input scripts are in SNES
buttons; `.gen` files are the Genesis translation that `syncdiff.py` writes).

mdrun options: `-f N` frames, `-p png`, `-shot N:png`, `-r` RAM dump, `-s` SRAM dump,
`-v` VRAM dump, `-i script` (lines `first-last BUTTONS`; `UDLR`, lowercase libretro
`b a y x l r s e`), `-trigger ADDR:VAL,...` (SNES-RAM condition), `-i2 script` (frames
relative to the trigger), `-ticks ADDR` (count script frames in game ticks of that RAM
byte), `-poke a-b:ADDR:VAL`, `-opt key=val`, `-load/-save state`, `-ramlog file`
(SNES low RAM every frame), `-ramstat`, `-wav`, `-wavfrom N`.
Env: `MM7_PCHIST=file` (PC history, read with `tools/pcsym.py`), `MM7_PROFILE=file`.

**Parity check (run after every code change):**
```sh
OC=400 TRIGGER=DF:6,AD:F PLAY=build/run/in_play_t.txt TICKS=D1 \
  python3 tools/syncdiff.py 2200 build/run/in_start.txt
```
Expected: `SNES frames with no exact Genesis match: 0` and `no divergence`. If it
reports a divergence, it prints the frame and differing addresses; dump both RAMs at
that frame (`-r`) and compare with `python3 tools/ramcmp.py gen.bin snes.bin`.

**When the port traps** (unported stub, bad opcode, address error): the screen stops;
`python3 tools/ramcmp.py build/run/gr.bin <snes ram>` prints [`TRAP_ADDR`](src/ram.asm#L12) =
the SNES address of the missing routine, plus registers. Use `MM7_PCHIST` and
`tools/pcsym.py` to see how it got there.

**Performance:** `tools/perf.sh [N]` prints game ticks per 300 video frames (target 300)
and the top N routines by master clocks, including DMA stalls.

## 5. How to port more code

1. Record SNES coverage for the new content: add a line to
   `tools/record_coverage.sh` (or run it with a new input script in `ref/`) so
   Snes9x writes executed flags + widths + DB/D into a coverage file.
2. `python3 tools/annotate.py ref/<coverage>.bin` → `build/work/unitNNN.txt`
   (annotated 65816 source per unit, with A/X widths and executed marks) and
   `units.json`. Already-ported labels are listed in `build/work/already_ported.txt`
   (adjust the unit numbering so you don't overwrite existing `unit1xx` files).
3. Translate the unit by hand into `src/gen/unitNNN.asm` following
   `docs/TRANSLATION_GUIDE.md`; write caveats into `unitNNN.notes.md`.
4. `tools/check_unit.sh src/gen/unitNNN.asm` until it assembles.
5. Add `unitNNN` to `src/gen/accepted.txt`, `./build.sh`, run the parity check over a
   script that reaches the new code. Fix until no divergence.

Key conventions (details in PORTING.md): SNES `$7E:xxxx` = 68k `$FF0000+((xxxx+$8000)&$FFFF)`
(low RAM via `(W+$xx).w`, `W = $FFFF8000`); `$7F` = SRAM `$200000`; RAM keeps SNES
little-endian layout (use `LDW/STW` macros); SNES ROM data is the embedded image at
`SNESROM = $100000` (`DATA_` labels are equates); 68k C = X = SNES carry on returns.
Genesis-only variables live at `GENRAM = $FF3C00` (SNES `$7E:BC00-E3FF`, unused by MM7).

## 6. Todo (in priority order) with exact steps

### 6.0 Sprite follow-ups
- Speed: multiplexing + recolouring cost ~20%; `GenSprites` (builder) is ~11% of CPU.
- Recolour pool is 32 tiles; tiles that get no slot stay unrecoloured.
- Tile palettes are learned from OAM; a sprite whose tiles are first drawn with an
  approximated palette shows original colours for up to 4 game frames.

### 6.1 Dialogue text box (owner chose a bottom box over the bubble)
src/textbox.asm. Stage plans + BG3 dialogue layout: window plane from row 20 down
(full width). BG3 map rows 0-19 are written unchanged to window rows 0-19, which the
window doesn't display in this mode (a hidden copy); `GenBoxCompose` copies 8 rows
starting at the bubble's top row (`GenBubbleTop`: first non-empty line of the SNES
window HDMA table at $7F:C000) plus the BG3 vertical scroll ($B8, whole rows) into
rows 20-27, blanks -> white (solid tile 14, line 3 slot 14 forced white). Recomposed
when the source row changes or BG3 rows were written (`GEN_BOXDIRTY`). Text lands on
rows 22/24/26 and scrolls up a line like the SNES when a 4th line arrives. Font
background turns white while the box is open (`GenFontStep`/`GenFontUp`).
Non-stage screens keep the old top window ($920A). Possible polish: a border.

### 6.2 Palette accuracy
Current scheme above. Next ideas: per-section *tile* recolouring (re-upload set 19
recoloured per section when `$0B7E` changes, spread over frames) would let each
section use all free slots for its own tiles; the dialogue/HUD pins cost line 2 most of
its slots, so moving the HUD to sprite line 1 when no big object is on screen is
another option.

### 6.2b Black side margins (done 2026-11-21)
H40 shows 320 px but the playfield is 256, so the 32 px margins on each side would
show plane content past the SNES screen edge. Now covered by 14 black 32×32 sprites
(`GenMarginSat` in src/genvram.asm, copied first into the SAT by `GenSprites`, so
they draw over planes and game sprites). Details:
- Tiles: 16 solid colour-15 tiles at VRAM `$FDA0-$FF9F` (`MARGIN_TILE`, written by
  `VdpInit`). To make room, BG3 font tiles that were at `$7E1-$7F8` were moved to
  `$7D4-$7DF` (`$FA80-$FBFF`) and `$7E1-$7EC` (`$FC20-$FD9F`) in `src/bg3lut.asm`.
- Colour: CRAM line 3 slot 15 is forced to black after every palette upload
  (`GenPaletteSlots_black`). `tileplan.py` gives line 3 only 11 colours (slots 4–14).
  On non-stage plans that slot's SNES colour is lost (minor).
- Cost: the game now gets 66 of 80 sprites and 18 of 20 per scanline, so flicker is
  a bit more frequent.
- Pitfall: the `VRAM_W`/`CRAM_W` macros mis-assemble when given an expression
  (e.g. `MARGIN_TILE*32`); pass a literal address.

### 6.2c Decorative borders (later)
Per-stage animated borders were designed (`tools/make_border.py`,
`tools/border_anim.py`, `test/`). If revived, replace the black tiles with border
art in the same 14 sprites (needs 16 tiles per sprite instead of 16 shared ones:
find VRAM, e.g. by moving more of the BG3 font).

### 6.3 Speed to 60 fps (in progress; the owner's top priority with flicker)
Per game tick at stock clock (from `tools/perf.sh`, units are master clocks; /7 =
68k cycles; a frame is ~128k cycles): translated game code ~150k, port code ~110k,
rest idle. Target: everything under ~125k per tick.
Done so far (2026-11-21): sprite table re-uploaded on lag frames too (fixed the
flicker); `GenDma` debug counters removed; sprite builder walks OAM in groups of 4;
`src/fastmeta.asm` replaces the four SNES sprite-map walkers + `CODE_C04106`
(identical RAM results, verified with syncdiff; was ~90k cycles/tick); sprite colour
tables only rebuilt for on-screen palettes. 94 -> 128 ticks/300 frames.
Next, biggest first (profile: `tools/perf.sh 30`):
- `GenMetaWalk` (~15%): keep $16/$17/$18 in registers, avoid per-piece stack
  writes; skip the walk entirely for objects fully off screen.
- `GenSprites` (~11%) + `GenSprChooseH`/`GenSprWrite` (~10%): compute band
  histograms inside the builder; consider building Genesis sprites directly in
  `GenMetaWalk` (it already has screen X/Y, tile, attr) and skipping the OAM decode.
- `GenDma` (~6%): the H-int DMA halts the CPU (~18 bytes/line); choose H so phase 2
  is as small as possible (largest H with table 1 <= 80).
- Hot translated routines next: `CODE_C1070E`, `C106EB`, `C10703`, `GenSnesPtr`
  callers (cache pointers), `GenPaletteSlots` (only changed slots).
- Verify every step with the parity check.

### 6.3a Real-hardware efficiency findings (measured 2026-11-22; V-blank fixed 2026-11-23)
- **V-blank overrun (FIXED 2026-11-23):** previously, with display on, V-blank ran as
  deep as display line 218 (519 active-display overruns and 33 late entries over 3,000
  frames). Now eliminated via a main-loop V-blank DMA pipeline (`GenVblPrepare` /
  `GenVblExec`, `GEN_VBLQ` at `$7E:FF00`):
  - `GenPalUpload`: CRAM DMA of `GEN_CRAMBUF` (prepared in `GenPalPrepare`).
  - `GenTilemapClears`: VDP DMA fill (`GenDmaFillStart` / `GenDmaFillWait`), overlapping
    the 640-byte `GenBg3ShadowClr` RAM clear with the BG3 fill; forced-blank requests
    (`$AD` bit 7) blank VDP at `VInt_frame` entry before clears/uploads.
  - `$0500` / `$0600` / `$7E:E000`: prepared in main loop into `GEN_MAPBUF` (512B,
    coalescing horizontal runs and `$8F80` vertical column DMAs via `GenDmaCol`) and
    `GEN_OBJBUF` (1024B) + unused `GEN_SATBACK` overflow (`GenObjAlloc` /
    `GenObjAllocPart`, 640B below `SATB_T2` when H-int targets `SATBACK` or full 1240B
    otherwise), with 2-row OBJ batching, adjacent even+odd row pairing
    (`GenPrep0500Pair`), and tail-append safety (`GEN_PREPCB`/`CC`/`CD`).
  - Dialogue text box: 640-byte `GEN_BG3SHADOW` + `GenBoxPrepare` (zero VRAM reads;
    stages dirty 64-byte box rows into `GEN_OBJBUF`/`GEN_SATBACK`/`GEN_MAPBUF` so
    `GenWindow` takes 0 scanlines in V-blank).
  - `GenRecolorQueue` (V-counter cutoff `$EC`) and `GenFontStep` (256-byte LUT + cutoff
    `$F2`) defer cleanly across V-blanks; `GenHdmaTable` unrolled to 16× `move.l`.
  - **Measured (VMARK scanline probes, stock clock, 12,000 frames total):**
    - `in_play_t.txt.gen` (3,000 frames): **0** active-display overruns (was 519), **0**
      late entries (was 33); worst exit **+34/38 V-blank lines (`V = $FC`)**, 4 full
      scanlines before active display (even with 10 VMARK probes active).
    - `in_cov1_r.txt.gen` (6,000 frames) & `in_cov2_r.txt.gen` (3,000 frames): **0**
      active-display overruns, **0** late entries `> $E1`, worst exit **`+34/38` (`V = $FC`)**.
    - Per-stage peaks (out of 38 V-blank lines): `SatDma` +5 (`$E5`), `PalUpload` +6
      (`$E6`), `TilemapClears` +7 (`$E7`), `VblExec` +30 (`$F8`), `Window` +30 (`$F8`),
      `RecolorQueue` +30 (`$F8`), `FontStep` +31 (`$F9`), `HdmaTable` +32 (`$FA`),
      `exit` +34 (`$FC`).
    - Parity (`syncdiff.py` 2,200 frames): `no divergence`. Speed (`perf.sh 20`):
      **140 ticks / 300 frames** (up from 127 baseline, +10.2%).
- **SRAM:** the port uses the 64 KB SRAM as 16-bit word memory and DMAs from it
  (decompressed graphics in $7F). Real carts usually have 8-bit SRAM on odd bytes
  only; the target cart must provide 16-bit SRAM plus the $A130F1 SRAM/ROM switch for
  ROMs over 2 MB. While SRAM is on, ROM $200000-$20FFFF (SNES bank $D0: graphics sets
  21-23) is hidden; the port reads those sets from its converted copies, so it is safe
  as long as nothing reads raw bank $D0.
- CPU per tick still ~2x over budget (see 6.3). Next: build Genesis sprites directly
  in `GenMetaWalk` (skip the OAM decode in `GenSprites`), cache pointers instead of
  calling `GenSnesPtr`, keep hot little-endian variables in registers inside loops
  (each LDW/STW costs two 22-cycle rotates).

### 6.3c Sprite colours (2026-11-23)
- **Runtime Shared Line 1 (`GenObjSharedL1` in `src/objrecolor.asm`, driven by `GenObjDyn` in `src/genvram.asm`)**:
  - Instead of dedicating Genesis palette line 1 to one SNES OBJ palette, Line 1's 15 slots are shared dynamically across all active non-Mega-Man, non-HUD OBJ palettes on screen (palettes other than pal 1 and `GEN_OBJPIN`).
  - Tile-usage bitmasks (`OBJ_TILEMASK`, 16-bit used-colour mask per OBJ tile via 256-word `NibbleMaskTab`, 8 diagonal bytes per tile) filter out unused CGRAM entries (e.g. Dr. Light pal 7 has 4 unused entries, Rush pal 2 and Auto's car pal 6 have 2 each).
  - Active OAM tiles weight each palette's used colours, merging exact Genesis-9-bit (`0BBB0GGG0RRR`) duplicates across palettes. The dominant palette (`GEN_OBJL1`, with 2x hysteresis) anchors its used colours at their original indices so its tiles require zero recolouring (`OBJ_KEY = 0` identity). Remaining Line 1 slots are filled greedily by highest tile-weighted unused colours (skipping colours already exact on Lines 0/2/3).
  - `GenObjLutLW` maps each active palette's used colours to the best Genesis line (0..3) and remaps indices via `GenObjLuts`; `OBJ_LUTDIFF` skips recolouring any tile whose used colours are all identity-mapped. `OBJ_DIRTY` triggers `GenTilePass` immediately on palette/slot updates (eliminating the previous up-to-4-frame colour flash).
  - **128-tile recolour pool in verified unused SRAM (`$7F:E000-$FB9F`)**: measured untouched (`$FF`) across all 14 stages in `ref/ramstat.bin` and live 4,200-frame Genesis `-s` dumps. Expands the pool from 32 to 128 tiles (`OBJ_POOL` 4,096 B + metadata) and doubles the recolour queue (`OBJ_RQ_MAX = 64`), eliminating pool exhaustion in 4-palette cutscenes (Wily + Saucer + Dr. Light + Rush + Mega Man). `GenSetPlan` resets shared state via `GenObjPlanReset`.
  - Offline fixed-Line-1 per-section plans were tested on `ref/plan0d/` and rejected (regressed accuracy from 97.98% to 95.12% because Stage 0 section 0 spans 3 incompatible multi-palette scenes totaling 49 used colours); runtime tile-mask-weighted sharing works automatically across all 14 stages and bosses with zero per-stage OBJ tile variants.
  - **Measured results**: 4-palette cutscene whole-frame `cmpshot.py` mean channel error `14.6 -> 13.5`; Rush + Dr. Light exact pixels `85.0% -> 99.5%`, Roll blonde/green/red alongside exact green Auto's car, Wily/Saucer/Light/Rush all clean simultaneously. Parity: `no divergence` (0 unmatched frames). Speed: `130 ticks/300 frames` (`perf.sh 20`). Coverage: `0` traps across 30,000 frames (`in_cov1_r.txt.gen`). Preserves all `vblank` V-blank staging and `$EC` budget guards.

### 6.3b Open divergence (pre-existing, found 2026-11-21; narrowed 2026-11-22)
The text engine: $78/$79 is the dialogue script pointer. At this point the SNES waits
at $8C while the port's text task already runs the next command (`CODE_C015A9`, which
matches the disassembly). Suspect: the wait condition before it (button edge in
$0C41 via `CODE_C01611`/`C0161B`, or the per-character delay), i.e. input/lag timing.
Found with the new GPGX RAM watch: `MM7_WATCH=<work-RAM offset hex>
MM7_WATCHLOG=file` logs "PC value" for every change of that byte (offset = SNES
address + $8000 for low RAM).
With `PLAY=build/run/in_ps_t.txt` (play + slides) syncdiff diverges at relative SNES
frame 2335 (player state $36 = cutscene): $10/$11 (last sprite-map pointer), $70/$71,
$78 differ; same with the original (non-fast) walkers, so it predates today's work.
Investigate with `ramcmp.py` dumps at that frame and the SNES coverage of that cutscene.

### 6.4 Rest of the intro stage and beyond (porting)
- 2026-11-22: broader SNES coverage `ref/cov_m2.bin` (Milestone-1 runs + six random
  move scripts `ref/in_cov1-6.txt` + play/slide). `python3 tools/annotate.py
  ref/cov_m2.bin build/work2 151` found 624 new instructions; ported in `unit151`
  (player state $0E, C11895/C118AA, C12A95, object C1624C (entry C162B9 still a stub),
  C254E9, C256F6/C2571A, C30F12, C39290, C06845, C132DD). Colour-math placeholder
  traps in `unit136`/`unit137` (`$2131-$2134` writes) now skipped.
- All six scripts run 30,000 frames on the port without a trap (through the Mad
  Grinder fight into the green-building section). Genesis versions:
  `build/run/in_covN_r.txt.gen` (trigger-relative); hold health with
  `-poke 0-40000:8C2F:1C`. In zsh pass optional args as `${=P}`.
- Snes9x filters Left+Right, GPGX doesn't: parity scripts must not press both
  (`build/run/in_cov1_p.txt` drops the L lines).
- 2026-11-23: broader SNES coverage `ref/cov_m3.bin` (Milestone-1 runs + `in_cov1-6` +
  Pause Menu + Rush Coil + death tests; 13,334 covered addresses; `build/work3/unit152..158.txt`,
  190 blocks / 1,655 instructions). Translated and integrated `unit152`..`unit158` (+187
  ported routines -> 2,131 total, 351 stubs): VRAM DMA list helper (`CODE_C03A3E`), full
  Pause / Weapon Select menu (`CODE_C0441E..C04F6F`; direct SNES PPU VRAM backup/restore
  DMAs `CODE_C04A39`/`C04A6C` skipped with `rts` — follow-up needed to restore BG tilemaps
  visually after closing pause), hitbox/platform collision (`CODE_C10A7E..C10CA4`), weapon
  switch (`CODE_C12C9B..C12D08`), Rush spawn (`CODE_C13001`/`C13040`), and Rush Coil object
  (`CODE_C14398..C14EB3`). Verified: `syncdiff.py` 2,200 frames (`no divergence`, 0 unmatched),
  all six 30,000-frame `in_cov1-6` runs (`TRAP_ADDR=0`), and live Pause Menu -> Rush Coil
  summon (`TRAP_ADDR=0`). Test ROM copied to `build/MM7-Genesis-test-2026-11-23.bin`.
- 2026-11-23: Full Intro Stage finish through **Bass encounter, Bass boss fight, post-Bass
  cutscene (Bass & Treble), Stage Clear, and Stage Select** (`ref/cov_bass.bin`,
  `ref/in_bass_full.txt`, `build/work4/unit159..165.txt`; 205 blocks / 1,640 instructions).
  Translated and integrated `unit159`..`unit165` (+205 ported routines -> **2,336 total**,
  364 stubs): Stage Clear & Stage Select (`CODE_C013BA..CODE_C03895`, `CODE_C3BAA6..C3BB36`),
  Bass boss AI & encounter/cutscene (`CODE_C32AE9..CODE_C33351`), Bass plasma projectiles &
  effects (`CODE_C36489..C36521`, `CODE_C3A18B..C3A1B1`), and sprite-walker internal entries
  (`CODE_C03F63..C03FF4`). Direct `$2108` BG2-base writes in Stage Select (`unit159`/`unit160`)
  skipped without traps. Verified on Genesis (`mdrun` OC=400): **0 traps (`TRAP_ADDR = $00000000`)**
  all the way through Mad Grinder, green building, Bass encounter, Bass fight, post-Bass
  cutscene with Bass & Treble, Stage Clear teleport out, and Stage Select (`mode=04`);
  `syncdiff.py` 2,200f (`no divergence`, 0 unmatched); `perf.sh 20` (`130 ticks/300 frames`).
  Test ROM copied to `build/MM7-Genesis-test-2026-11-23.bin`.
- 2026-11-23: **Wave 1 Robot Masters + Menus ported** (`ref/cov_rm1.bin`, `build/work5/unit166..224.txt`
  + `unit225.asm`, 15,438+ instructions -> **4,530 ported routines**, 402 stubs): Freeze Man (`$01`),
  Cloud Man (`$02`), Junk Man (`$03`), Burst Man (`$07`) stages, enemies, gimmicks, bosses, and
  weapons (Freeze Cracker, Thunder Bolt, Junk Shield, Danger Wrap), plus Auto's Shop, Password
  screen, and Game Over / Continue. Also fixed a stack-corruption bug on `GenPrepInline_ee`
  overflow in `src/genvram.asm` (`bra.s GenPrepInline_ov` before `GenPrepInline_ovp`) and matched
  `PHP`/`PLP` CCR stack balance in `CODE_C15E1A` (`src/gen/unit173.asm`). Verified on Genesis
  (`mdrun` OC=400): **0 traps (`TRAP_ADDR = $00000000`)** across all 4 stages (CP 0/1/2 + boss
  fights & clears), Auto's Shop, Password, Game Over/Continue, and all 4 weapons; `syncdiff.py`
  2,200f (`no divergence`, 0 unmatched); `perf.sh 5` (`130 ticks/300 frames`); ROM `3,235,271` B
  (~131 KB free before `SNESROM` `$100000`).
- Next: Wave 2 (Intermission/Museum, Shade/Turbo/Slash/Spring Man, Wily Castle 1–4,
  Ending); restore Genesis plane tilemaps around `CODE_C04A39`/`C04A6C` for clean
  pause-menu visuals.
- `tools/check_unit.sh` links build/plans and build/sfx.

### 6.5 Audio (done & accuracy-verified 2026-11-23)
- `tools/z80drv.py` + `tools/musicconv.py` (invoked via `tools/sfxbuild.py` in `build.sh`):
  100% Z80-driven native Genesis audio engine (4,090 bytes, 0% 68k CPU overhead) running
  YM2612 FM (5 ch) + YM2612 Ch6 DAC (6 real BRR-decoded MM7 drum samples @ 10,140 Hz:
  kick, snare, tom, crash, orch hit, perc, resampled from true 30–38 kHz SNES rates) +
  SN76489 PSG (3 tone + 1 pitch-mapped noise), synced at exact 60 Hz via Genesis V-blank
  INT (`$0038`, 62.5→60 Hz tempo scaled).
- Converts all 37 MM7 songs (`$11..$35`, 51.2 KB) and all 121 MM7 SFX (`$1CA2`, 4.6 KB)
  from `MM7.sfc` into 32 KB bank-aligned `build/sfx/sfx.bin` (**89,543 bytes** total,
  saving **741 KB** of ROM vs the old 830 KB recorded PCM `sfx.bin`; ROM `3,235,271` bytes).
- Accuracy audit & fixes vs SNES `SPC700/Engine.asm` + `MM7.sfc` (2026-11-23):
  - Fixed critical `PitchFm` register-clobber bug (`ld hl,V_TMP1` before `push hl` had
    overwritten every FM channel's F-num low byte `$A0` with `$78`), and fixed YM2612
    `TblFmFnum` formula (`2**17` for Block 4 instead of `2**16`, which was 1 octave flat)
    + octave-0 halving.
  - Added 128-byte logarithmic `TblVolToTl` (0.75 dB/step YM2612 TL, exact `3/8` scaling
    to 2 dB/step PSG with +4 dB SN76489 compensation) and removed the SFX `max(40, v+16)`
    volume clamp so quiet harmony tracks, crescendos, and SFX fade-outs match SNES.
  - Added dynamic per-patch routing (`T_PTYPE`) so mixed-instrument channels (29 cases
    across 14 songs including Intro Stage `$16`) dynamically route DAC drums to Ch6 and
    hi-hats/cymbals to PSG Noise without corrupting FM voices.
  - Fixed `StartSfx` center-pan bug (`-$28 <= pan < +$28` had leaked raw `pan` instead
    of `$C0` into YM2612 `$B4`, muting center-panned FM SFX).
  - Fixed `Op1A` register-clobber bug (`ld a,b` had overwritten vibrato value with param),
    implemented smooth triangle-wave LFO vibrato + 16-bit 1/16-semitone interpolated
    portamento (`T_SLSPD * 2` matching `Engine.asm` `ASL A`) on both FM and PSG.
  - Matched `DAC_RATE = 10140 Hz` to Z80 `DacSample` (353 cycles) and resampled BRR drums
    from measured SNES playback rates (`30–38 kHz` instead of `16 kHz`).
  - Fixed `pk$4B` Flute octave (`+12 st`), `$2B..$2D` Flute timbre, `$2F..$31` fast attack
    (`AR=$1D/$1F`), bass vs guitar/brass carrier TL mix balance, and FM4/FM3 SFX routing.
  - Verified vs SNES reference WAVs: Intro (`$12`) chroma@0st `0.696` (0st peak, 0.99x
    tempo, RMS `0.0636` vs `0.0580`), Title (`$14`) chroma@0st `0.673` (0st peak, 0.99x
    tempo, RMS `0.0729` vs `0.0591`), Stage (`$16`) 0st peak, 0 clipping across all music
    and SFX; `syncdiff.py` 2,200f `no divergence`; `perf.sh` 130 ticks/300 frames.
- `src/apu.asm` (`CODE_C0315A`) + `src/sound.asm` (`SoundCheckSong`, `SoundCmd`): 16-byte
  Z80 ring-buffer mailbox (`$A01FC0..$A01FE3`) forwards song changes (`$7EFFFD`),
  stereo-panned SFX (`$00..$7F` + pan from `CODE_C031DA`), and APU commands (`$F0..$FF`:
  stop all/SFX/music, pause/resume, fade in/out, restart, tempo/pitch offset) with
  priority-based SFX voice-stealing and seamless music channel restore.

## 7. Change log
- 2026-11-26: Added the project map and short guides to the build, runtime,
  graphics, audio, SNES reference, and verification workflows. Linked them
  from the repository entry points.
- 2026-11-26: Added a review quick reference and indexed all 420 active stubs by
  shard. Checked the existing D8 candidate in isolation and recorded its
  pending integration and runtime checks in the stub review packet.
- 2026-11-26: Fixed `tools/perf.sh` to count the full 300-frame window, use
  fresh temporary captures, and stop on emulator errors or incomplete data.
  Corrected the profiler's units to master clocks. The stock-clock intro-stage
  baseline is 147 ticks per 300 frames, with `GenSprites` at 16.4% and
  `GenMetaWalk` at 10.6% of the measured clocks.
- 2026-11-23: **Ladders, Stage Select, Weapons/Pause Menu, Cloud Man BG2 sky, Speed & Audio fidelity pass**:
  - **Ladders (`src/gen/unit226.asm`, `unit226.notes.md`, `accepted.txt`)**: Ported all 45 blocks from `ref/cov_ladder.bin` (`CODE_C11597` state `$10` climbing/shooting/jump-off, `CODE_C116BD` state `$12` climb off top, `CODE_C11724` state `$14` climb onto top, `CODE_C126F4`/`C12741` ladder weapons, `CODE_C132EC` top-exit transition -> **4,580 ported routines, 399 stubs**). Verified in Freeze Man (`$10`=87f, `$12`=12f, `$14`=12f, `TRAP=$00000000`).
  - **Visuals**:
    - **Cloud Man BG2 sky layer (+ 7 other stages)**: Fixed bank-`$7E` address wrap in `CODE_C026D0` (`src/gen/unit106.asm:434-455`) using rotated `WRAM7E` addressing so screens `>= $2C` no longer wrap past `$FFFFFFFF` into ROM.
    - **Stage Select (`src/gen/unit159.asm`, `src/genvram.asm`, `build/gfx/set026.bin`, `tl9.bin`, `variants.asm`)**: Added dedicated `PLAN_STAGESEL` (plan 9) with per-tile recolored `Set 26` + `TileLines9` (97.0% exact Wave 1 pixels: exact Freeze/Burst/Cloud/Junk Man portraits, Dr. Wily, blue bevels, dark-blue frame gaps, and glowing pink `OBJ0` cursor) and hid BG1 (`Plane A`) on Wave 1 (`$DF==4`, `$BA` bit 0 == 0). Live Snes9x `cmpshot.py` mean channel diff: **10.9**.
    - **Weapons / Pause Menu (`src/gen/unit152.asm`, `unit153.asm`, `unit154.asm`, `src/c0_gfxload.asm`, `src/genvram.asm`)**: Added dedicated `PLAN_PAUSE` (plan 8: exact `BG1`/`BG2`/`BG3`/`BG5` 4-line mapping + black backdrop), preserved `PLAN_PAUSE` during stage BG pre-decompress in `CODE_C01637_var`, hid OBJ sprites when `$BA` bit 4 is clear (hiding Mega Man & HUD on Pause), routed raw SNES tilemaps in `$7F:8000+` (`$7F:A300` Pause BG2, `$7F:C000` Stage Select BG3) through `GenMapWord` without mutating `$7F`, and implemented `CODE_C04A39`/`CODE_C04A6C` Plane A+B VRAM backup/restore via `SRAM7F+$8100..$A0FF`. Live Snes9x `cmpshot.py` mean channel diff: **9.3**.
  - **Bug fix (`tools/syncdiff.py`)**: Skipped incomplete SNES lag frames (`$D4 != 0`, e.g. SPC700 IPL upload in `CODE_C03015`), resolving the §6.3b cutscene dialogue false-positive divergence.
  - **Speed (`src/fastmeta.asm`, `src/helpers.asm`, `src/gen/unit117.asm`, `src/genvram.asm`)**: Specialized Mode 0/1 `GenMetaWalk` with O(1) off-screen fast-reject and zero per-piece stack writes; zero-stack `GenSnesPtr`; ~2.9× faster `CODE_C106EB..C1070E` collision checks; `GenPaletteSlots` even word loads; `GenSprCopy`/`GenSprWrite` register link assembly + hoisted limits; `GenSprChooseH` largest-fitting-H to minimize H-int active-display DMA stall. Stock-clock gameplay speed **139 -> 146 ticks / 300 video frames (+5.0%)** with **0 RAM diffs across 1,158 game ticks**.
  - **Audio fidelity (`tools/z80drv.py`, `tools/musicconv.py`, `src/sound.asm`, `src/gen/unit110.asm`)**: 10-bit vibrato phase (fixed 3.84× too-fast rate) + 1.5× depth; `ResumeMusic` FM TL + pitch/key-on restore; fixed inverted `$F5`/`$F6` fade divider speed; `SoundResetLastSong` for same-song restart; rest key-off after `gate_ratio == 0`; extended melodic range to note 107 (Block 7); `EndSfxTrack` full PSG+FM restore; preserved `$1D` release rate; fixed slow-attack/infinite-sustain patches; prioritized `min_note < 45` channels onto FM (0 low-pitch channels on PSG across all 37 songs); improved DAC box-filter + `DAC_ORCHHIT` 45 kHz rate + `$010B` default tempo. Verified: Z80 driver 4,382 B, `audio.bin` 90,109 B, 15.9s live WAV RMS 3151.7, peak 17615, 0 clips, ROM `3,235,837` B.
- 2026-11-23: **Wave 1 per-stage palette plans (`plan4`..`plan7`) integrated** (`tools/gfxconv.py`
  `VARIANTS`, `src/genvram.asm` `GenPlans`/`GenPlanSections`/`GenStagePlanTab`/`GenSetStagePlan`,
  `src/main.asm`, `src/gen/unit103.asm`, `src/gen/unit104.asm`, `build.sh`): Freeze Man (`$01`,
  `plan4`, set 20 @ `$1100`, 77.6% exact BG px, `cmpshot.py` diff 14.0), Cloud Man (`$02`, `plan5`,
  set 2 @ `$1100`, 84.9% exact BG px), Junk Man (`$03`, `plan6`, set 3 @ `$1100`, 81.4% exact BG px,
  `cmpshot.py` diff 12.1), Burst Man (`$07`, `plan7`, set 23 @ `$1100`, 71.0% exact BG px,
  `cmpshot.py` diff 16.2). Also fixed `CODE_C0174E` overwriting `GEN_PLAN` to `PLAN_STAGE` for
  `$0B73 != 0` and called `GenSetStagePlan` at `CODE_C0212A` so initial screen tilemaps use the
  stage's `TileLines` immediately. Verified: ROM `3,235,271` B (~63.6 KB free before `SNESROM`
  `$100000`), 0 traps across all 4 stages, `syncdiff.py` 2,200f (`no divergence`, 0 unmatched),
  `perf.sh 5` (`138 ticks/300 frames`). Updated `build/MM7-Genesis-test-2026-11-23.bin`.
- 2026-11-23: **Wave 1 Robot Masters + Shop/Password/Continue ported** (`unit166`..`unit225` from
  `ref/cov_rm1.bin` / `build/work5/`, +2,194 routines -> **4,530 ported routines**, 402 stubs):
  Freeze Man (`$01`), Cloud Man (`$02`), Junk Man (`$03`), Burst Man (`$07`) stages, bosses,
  weapons, Auto's Shop, Password, Game Over/Continue. Fixed `GenPrepInline_ee` overflow stack bug
  (`src/genvram.asm`) and `CODE_C15E1A` CCR stack balance (`src/gen/unit173.asm`). Verified on
  Genesis: 0 traps across all 21 Wave 1 tests; `syncdiff.py` 2,200f (`no divergence`, 0 unmatched);
  `perf.sh 5` (`130 ticks/300 frames`); ROM `3,235,271` B. Updated `build/MM7-Genesis-test-2026-11-23.bin`.
- 2026-11-23: Intro Stage finished through **Bass encounter, Bass fight, post-Bass cutscene
  (Bass & Treble), Stage Clear, and Stage Select** (`unit159`..`unit165` from `ref/cov_bass.bin` /
  `build/work4/`, 1,640 instructions -> 2,336 ported routines, 364 stubs): Stage Clear/Select
  (`CODE_C013BA..C03895`, `CODE_C3BAA6..C3BB36`), Bass boss AI & Treble cutscene
  (`CODE_C32AE9..C33351`), Bass projectiles & effects (`CODE_C36489..C36521`, `CODE_C3A18B..C3A1B1`).
  Verified on Genesis: 0 traps (`TRAP_ADDR=$00000000`) through Bass fight, Bass & Treble cutscene,
  Stage Clear, and Stage Select (`mode=04`); `syncdiff.py` (`no divergence`, 0 unmatched);
  `perf.sh 20` (`130 ticks/300 frames`). Copied verified ROM to `build/MM7-Genesis-test-2026-11-23.bin`.
- 2026-11-23: Audio accuracy fix (`tools/z80drv.py`, `tools/musicconv.py`): fixed FM F-num
  low-byte `$78` clobber + 1-octave-flat `TblFmFnum` (`2**17`), logarithmic `TblVolToTl`
  volume curve + PSG balance, dynamic per-patch DAC/Noise routing (`T_PTYPE`, fixing 29
  mixed-channel bugs across 14 songs), `Op1A` vibrato bug + triangle-wave vibrato + smooth
  1/16-semitone `2x` portamento on FM & PSG, exact 10,140 Hz DAC rate & 30–38 kHz BRR drum
  resampling, Flute/+12st & Strings fast-attack & bass/lead patch balance. Verified vs SNES
  WAVs (Intro chroma `0.696@0st`, Title `0.673@0st`, 0.99x tempo, 0 clips), `syncdiff.py`
  (`no divergence`), `perf.sh` (130 ticks/300 frames). Updated `build/MM7-Genesis-test-2026-11-23.bin`.
- 2026-11-23: Pause Menu & Rush Coil ported (`unit152`..`unit158` from `ref/cov_m3.bin` /
  `build/work3/`, 1,655 instructions -> 2,131 ported routines, 351 stubs): `CODE_C03A3E`,
  Pause / Weapon Select (`CODE_C0441E..C04F6F`), hitbox/platform carry (`CODE_C10A7E..C10CA4`),
  weapon switch (`CODE_C12C9B..C12D08`), Rush spawn (`CODE_C13001`/`C13040`), and Rush Coil
  (`CODE_C14398..C14EB3`). Verified: `syncdiff.py` (`no divergence`, 0 unmatched), all six
  30k-frame `in_cov1-6` runs (0 traps), and live Pause -> Rush Coil summon (0 traps).
  Copied verified ROM to `build/MM7-Genesis-test-2026-11-23.bin`.
- 2026-11-23: Full MM7 music & SFX audio engine (`tools/z80drv.py`, `tools/musicconv.py`,
  `tools/sfxbuild.py`, `src/sound.asm`, `src/apu.asm`): Z80 FM (5 ch) + Ch6 DAC (6
  BRR-decoded MM7 drums @ 8.5 kHz) + PSG (3 tone + 1 noise) driver playing all 37 songs
  and 121 stereo SFX with priority voice-stealing & music restore, pause/resume/fade/stop.
  ROM shrunk `3,976,590 -> 3,235,271` bytes (-741 KB). Verified with 30s live gameplay
  `mdrun -wav` (RMS ~1500-3500, peak 13,600, 0 clipping), `syncdiff.py` (`no divergence`,
  0 unmatched), and `perf.sh` (130 ticks/300 frames, 0% regression).
- 2026-11-23: Shared sprite colours (`GenObjSharedL1`, `OBJ_TILEMASK` + `NibbleMaskTab`,
  128-tile `OBJ_POOL` in unused SRAM `$7F:E000-$FB9F`, `OBJ_RQ_MAX = 64`, `OBJ_LUTDIFF`
  identity skip, `OBJ_DIRTY` immediate pass, dominant anchor-slot placement). Roll,
  Rush, Dr. Light, Wily, and multi-palette enemies render cleanly simultaneously;
  4-palette cutscene `cmpshot.py` error 14.6 -> 13.5. Parity: no divergence (0 unmatched).
  Speed: 130 ticks/300 frames. Coverage: 0 traps over 30,000 frames (`in_cov1_r`).
- 2026-11-23: V-blank upload pipeline complete (`GenVblPrepare`/`GenVblExec`, CRAM DMA,
  VDP DMA fill overlapped with `GenBg3ShadowClr`, `$8F80` vertical column DMAs, chunked
  2-row OBJ batching + even/odd row pairing across `GEN_OBJBUF` + `GEN_SATBACK`,
  `GEN_BG3SHADOW` + `GenBoxPrepare`, budget guards on `GenRecolorQueue`/`GenFontStep`,
  early forced-blank in `VInt_frame`, unrolled `GenHdmaTable`). Active-display overruns
  519 -> 0 (worst exit +34/38 V-blank lines, `V=$FC`) across 12,000 frames (`in_play_t`
  3k + `in_cov1_r` 6k + `in_cov2_r` 3k), late entries 33 -> 0. Parity: no divergence.
  Speed: 127 -> 140 ticks/300 frames.
- 2026-11-22: text box rebuilt (hidden copy + compose, follows SNES scroll), recolour
  pool eviction + retry.
- 2026-11-22: unit151 (new coverage), colour-math traps skipped, text box follows the
  bubble's top row (`GenBubbleTop`), sprite colour tables over 4 lines + owner mapping
  fix, `GEN_OBJPIN`, GPGX RAM watch (`MM7_WATCH`), v-blank overrun measured.
- 2026-11-21: flicker fix (SAT on lag frames), speed work (fastmeta, builder, DMA,
  LUTs) 94 -> 128 ticks/300, slide ported (unit149/150). Parity: no divergence on
  the standard check.
- 2026-11-21: bottom dialogue text box (textbox.asm). Parity: no divergence.
- 2026-11-21: sprites: 16x16 alignment relaxed, left margin = window plane, mid-screen
  SAT multiplexing (H-int, double-buffered tables), OBJ tile recolouring for palettes
  without a line (Roll), interrupt stacks, VInt `rte`, Genesis RAM moved below
  $7E:E000. Car/HUD/Roll correct, background intact. Parity: no divergence (one
  `$D4` lag-flag sample differs). Speed 95 ticks/300 frames.
- 2026-11-21: colour pass vs aligned SNES frames: dynamic sprite line 1 (`GenObjDyn`),
  HUD colours pinned on line 2, BG off line 1, per-section slot sources (`GenSection`,
  `plan3_sec.asm`), planner on dense snapshots (`ref/plan0d`, mdrun `-every`), position
  weighting; `tools/cmpshot.py`. Car/HUD/yellow building now match. Parity: no divergence.
- 2026-11-21: black side margins (14 sprites, black tiles at `$FDA0`, BG3 font tiles
  moved, CRAM 63 forced black). Parity re-verified: no divergence.
- 2026-11-21: per-tile palette planning (`tools/tileplan.py`, tile-line tables,
  solid-tile remap in `GenMapWord`, `GEN_TILELINE`). Intro stage ~86% exact visible
  BG pixels (was ~81%, pink building blue). Parity re-verified: no divergence.
- 2026-11-21: sprite-overflow flicker in `GenSprites` (rotating start index `GEN_FLICK`
  at GENRAM+$102). Parity re-verified. This file created.

## Burst Man "red circles" (2026-11-27)
Not a graphics bug. They are Mega Man's death-explosion rings: in stage 7 the port reaches the spikes earlier than the
original (graphics-load task finishes sooner, see timing note), so Mega Man dies ~frame 700 where the original is still
alive. OAM at the ring frames matches the original (0 bytes differ). Remaining visual difference in stage 7: some BG
sections use a different palette than the original (orange top bar / purple vs dark-blue room); needs more section plans.

## Speed analysis (2026-11-27)
Intro stage, stock clock: 147 ticks/300 frames, 30% idle. A tick costs ~183k 68k cycles vs ~128k per frame, so every tick
spills into a second frame. GenSprites ~43k cycles/tick, spread evenly over the per-entry paths (8x8 `_t0`, 16x16
`_bigok`, band histogram, writes); GenMetaWalk ~27k. Micro-optimising these gains only a few % of total; reaching 300/300
needs ~30% less per tick (e.g. caching unchanged OAM groups, building Genesis sprites directly in GenMetaWalk).
`tools/perf.sh` now takes `KEEP=1` (keeps profile dir) and `tools/profile.py` takes `FULL=<prefix>` (per-sub-label split).
- 2026-11-28: `GenSprites` band histogram, Genesis y and size words now come from `GenSprBandTab` (`src/bandtab.asm`, made by `tools/make_bandtab.py`, 4 KB at the ROM tail); a6 = table, tally `GEN_OBJAREA` addressed as `-48(a5,..)` (so `GEN_OBJAREA` must stay `GEN_SPRHIST-$30`). GenSprites 43.96M -> 38.54M master clocks/300 frames (-2% total), ticks 147 -> 148. Verified: GEN_SPRLIST/SPRHIST/OBJAREA identical to the old ROM at frames 1000/1300/1700 (OC=400), parity `no divergence`, six coverage runs TRAP=0.
- 2026-11-28: **Stage 7 (Burst Man) plan regenerated** from 1,250 dense snapshots (sw1 + 4 bots, `/tmp/mm7_plans/flat07`, `tileplan.py ... 7 7`, 15 min) because the old plan 7 (from `ref/plan_burst`) did not cover the purple rooms (x >= 1024): they drew bright light-purple. Matched-camera comparison (`tools/` ad-hoc: same camera cell in original and port, 42 cells): mean abs diff 40 -> 22.6, worst cell 66 -> 27 (9-bit floor ~8). Plan now has 1 section (stage never changes `$0B7E`). Remaining: low-contrast outlines flattened in the purple rooms (slot shortage on lines 2-3), glass-tank liquid/orange bar colours in room 1.
- 2026-11-28: **Stage 5 (jungle) plan** added (plan 21, `PLAN_STAGE5`, BG set 4 @ $1100; `make_stage_plans.py 5`, 30 s). It had been on the generic plan (red/orange jungle). Matched-camera mean diff 58.5 -> 23.5. Verified: parity `no divergence`, six coverage runs TRAP=0.
- 2026-11-28: **`tools/cell_compare.py STAGE...`**: plays sw1 in original and port (OC=400), pairs frames with the same camera cell, prints mean/worst abs diff and saves worst pairs to `build/run/cells/worstNN.png`. Results after this session (mean; 9-bit floor ~8): 1: 25.9, 2: 20.0, 3: 14.5, 4: 18.0, 5: 23.5, 6: 25.4, 7: ~22.6, 9: 22.7, A: 19.3, B: 20.1. Stage 0 (57.9) is not a valid reading (cutscene, frames do not line up); stages 8/C/D/E/F: the script only reaches 1-3 cells (menus/boss gates), no usable comparison.
- Remaining visible errors (not fixed): Freeze Man sky is flat grey in the port, original lavender (e.g. (213,206,230) vs (205,206,205): blue tint lost, planner picks a grey slot; worst cell (32,32) mean 55.7); low-contrast outlines flattened in Burst Man purple rooms (slot shortage on lines 2-3); sprite recolouring (only 2 OBJ lines free) not measured yet; stage `$0E`/`$0F` have no plan and could not be reached by the test script; boss rooms not compared.
- 2026-11-28 **Freeze Man sky (analysis, no code change):** original sky = SNES CGRAM $46/$57 (26,25,28) (5-bit) = RGB (214,206,230); Genesis 9-bit gives (6,6,6) either way because the DAC steps are ~25-50 apart: blue level 6 = 206, level 7 = 255 (emulator output measured 205/255), i.e. 24 below vs 25 above the true 230. Rounding policy cannot improve it; the planner's `c9()` is already nearest-level. Only temporal dithering (alternate level 6/7 per frame on those CRAM slots) or shadow/highlight mode could approximate the tint; both untested, dithering flickers when ticks lag.
- 2026-11-28 **Speed ceiling:** the main loop waits for v-blank after every tick, so tick time ~183k cycles (> 1 frame = 128k) gives exactly 1 tick per 2 frames = 150 per 300 frames max; we are at 148. Ticks per 300 frames cannot rise until the tick fits in one frame (-30%), whatever smaller cuts are made. Measured on stage 7 (OAM log): 16 of 32 OAM groups visible per tick, 46% of them unchanged from the previous tick -> an OAM group cache could save ~10k cycles/tick (~6%); `GenMetaWalk` loop unrolling ~1.5%; both below the threshold. Decoupling ticks from v-blank is unsafe (the game's tile/DMA queues assume one tick per v-blank).

## Sprite-path speed review (2026-12-12)
Measured on the committed ROM (rebuilt on Linux byte-identical; `syncdiff.py` 2,200 frames: `no divergence`), intro stage, `tools/perf.sh`: **148 ticks / 300 frames**, ~177k 68k cycles busy per tick. Full speed needs a tick under ~123k (~54k to cut).
- Per tick (68k cycles = master clocks / 7 / 148): `GenSprites` own decode 37k (`_t0` 8x8 path 11k, `_bigok` 16x16 path 7k, `_e` 7k, `_xok` 4.5k, `_skip` 3.5k); `GenMetaWalk` 28k (piece loop `GenMetaWalk_m1` 21k); `GenSprWrite` 8k + `GenSprChooseH` 3.4k; `GenDma` 9k; `GenPaletteSlots` 5.5k; `GenTilePass` 4.5k.
- Counts per tick (from per-instruction profile clocks): ~102 OAM entries examined, ~78 drawn (~45 8x8, ~34 16x16, splits ~0); ~72 map pieces walked. Roughly 900 cycles per drawn sprite end to end (walk ~300, decode ~475, choose/write the rest).
- OAM writers in play: only `GenMetaWalk` writes pieces; `CODE_C03DD7` / `C03DE9` clear the tail. `CODE_C04106`, `unit113/114/403` walkers did not run in this test.
- `GenMetaWalk` already has an O(1) off-screen X reject for modes 0/1. An exact Y reject is not O(1): the saved state ($06/$07, $1A/$1B) comes from the last piece whose X was in range, so it needs a backward scan.
- Estimates (not measured): dual-writing Genesis entries from `GenMetaWalk` while keeping SNES OAM saves only ~12-16k/tick, because the tile/attr/band lookups and histogram tallies move rather than disappear. A fused one-pass pipeline (walk -> finished Genesis entry, choose/write merged, SNES OAM written only in a parity build) is estimated at ~350-400 cycles per sprite, ~40k saved: still ~15k short of one tick per frame. Note `syncdiff.py` compares $0700-$091F, so dropping OAM writes needs a parity-build flag plus a release-vs-parity RAM check (excluding OAM) to prove nothing reads OAM.
- 32X: not useful without retranslating the game for SH-2 (SH-2s cannot access 68k work RAM or the Genesis VDP), and GPGX (the parity core) does not emulate 32X.
- Linux build note: without `ref/`, `build.sh` regenerates plans/sfx and fails or changes audio. Run `git checkout build/sfx` and `touch build/gfx/* build/mm7_patched.sfc build/sfx/* build/plans/*` first; the ROM is then byte-identical. `build/mm7.lst` contains NUL bytes, so use `grep -a`.

## OAM read test (2026-12-12; owner's new rule: native rewrites allowed, game state must match)
Question: does anything except the port's sprite renderers read the SNES OAM mirror `$7E:0700-$091F`? If not, a fused sprite path may stop writing it.
- **Method (emulator, ROM unchanged):** `tools/oamcheck.py` runs `build/mm7.bin` twice in lockstep (`mdrun -ramfull`: whole 64 KB work RAM every frame, compared per game tick, `-ticks D1`, OC=400). Run B uses the patched GPGX core (`tools/patches/gpgx/core/m68k/m68kcpu.c`): `MM7_OAMREAD` makes every CPU read of OAM return a stale byte (`FILL` 00 or FF) unless the reading instruction is in a renderer (`GenSprites`..`GenSprPartition`, `GenTilePass`..`GenAddTileMaskWt`, `GenObjSharedL1`..`GenLoadLineW`); `MM7_OAMLOG` lists any other reader PC. Writes are untouched, so rendering and timing are identical to run A. `CONTROL=1` (B = A) gives `no divergence` (harness is deterministic).
- **Result:** intro-stage parity input (2,200 frames) and the six 30,000-frame `in_covN_r` inputs, FILL 00 and FF (14 runs): `no divergence` in every run (all RAM outside `$0700-$091F`, GENRAM `$BC00-$DFFF`, `GEN_VBLQ` `$FF00-$FFBF`), and **no read of OAM outside the three renderers**. Without the stale-read substitution, the only readers seen are `GenSprites` (`_g`, `_e`, `_xok`) and `GenObjSharedL1` (`_oam`, `_oy`, `_ox`).
- **`MODE=write`** (every OAM write undone, so OAM is never written): B draws no sprites, and from tick 375 (during loading) B runs a tick out of phase with A (task slot `$31` alternates, fade `$AD` one step behind, then queue/decompressor bytes differ). Inference, not proven: this is the known load-timing sensitivity (B renders less, so the loading task gets ahead), not a data read, because the read test above shows identical state when only the data seen by game code changes. Consequence for Phase 1: the fused path must keep the per-tick CPU cost of loading screens out of the game's load timing in the same way, or the game-state check will show this shift.
- **OAM writers seen** (`MODE=write`, all 7 inputs, 70 PCs; inventory for Phase 1): `GenMetaWalk` (16), `CODE_C042CA` (14, HUD meter draw), `CODE_C04312` (11), `CODE_C043DF` (5), `CODE_C03DE9` (5, tail clear), `CODE_C043B3` (3), `CODE_C0416C` (3), `CODE_C043D5`, `C0419B`, `C04189`, `C03DF4` (2 each), `C0440C`, `C04352`, `C042BF`, `C03DC4`, `C03A2F` (1 each). `CODE_C04106` and `unit403` did not write in these inputs.
- `tools/syncdiff.py`: ignore list rewritten as a documented table (`IGNORE`), same entries as before plus `$0700-$091F` (OAM). Parity 2,200 frames: `no divergence`.
- `tools/mdrun.c`: new `-ramfull file`. Rebuild the tools after pulling (`tools/setup_linux.sh`) to get the core patch.

## Phase 1 (fused sprite path) scoping (2026-12-12, no ROM change)
- Baseline `perf.sh` (intro, 148 ticks/300 frames), 68k cycles per tick: `GenSprites` 37.2k, `GenMetaWalk` 27.7k, `GenSprWrite` 8.0k, `GenSprChooseH` 3.4k, `GenTilePass` 4.5k; busy total 176.8k (target < ~123k).
- OAM slot use (core `MM7_NOOAMADDR=1` with `MM7_NOOAM`/`MM7_NOOAMLOG`: logs PC, SNES address, value of every OAM write; six coverage inputs): slots 0-$17 + high bytes 0-5 = HUD/fixed-slot writers only (`C0416C`, `C04189`, `C0419B`, `C042BF`, `C042CA`, `C04312`, `C04352`, `C043B3`, `C043D5`, `C043DF`, `C0440C`; mostly partial byte writes); slots $18-$7F = `GenMetaWalk` only, plus tail clear `C03DE9` (Y), `C03DF4` (slot $7F), `C03DC4` (high bytes) and `C03A2F` (Y of all slots).
- RAM: no free ~1 KB block for a persistent Genesis slot store. Workable layout found: walker entries in `GEN_SPRLIST` indexed by slot (valid only within the tick: `GenVblPrepare` reuses it as `GEN_OBJBUF` after `GenSprites`), HUD slots 0-$17 kept in SNES format at $0700 and decoded as now, per-slot SNES tile/palette for `GenTilePass` in the freed OAM bytes.
- Estimate (cycle counts, not measured): decode of walker entries removed (~34k), walker +~75 cycles/piece (~5k), band histogram pass in multiplex ticks (~5k) -> **~20-28k saved, most likely just under 25k**. Owner decision pending.

## Sprite-tile upload volume (2026-12-13, for the 32X question; no ROM change)
- Method: core `MM7_PCLOG=4C9E,4D36` (`GenObjStageTile`, `GenObjTileUp` entries; one line per tile: PC, tick `$D1`, A0 = source) over the six 30,000-frame `in_cov*` inputs (gameplay incl. 59 held-fire spans in cov1), OC=400, grouped by game tick.
- Result: tiles are uploaded in ~25% of ticks (44,813 of ~179,000); per upload tick median 20 tiles (640 B), p99 32 (1 KB), max 128 (4 KB, 16 ticks, likely loads). Sources: 98.7% ROM above 2 MB (the converted graphics copies), 1.3% the SRAM window $200000-$20FFFF.
- Not covered: Junk Shield / other weapons (no input reaches them); the hand-made charge input was still in the intro cutscene (frames identical), so charge was only seen in the coverage runs.

## 32X memory-map check (2026-12-13; documentation only)
Source: Sega 32X Hardware Manual (1994, MAR-32-R4-072294), archive.org OCR text, section 3.1 "Mapping"; community notes from the 32XDK wiki (Bank switching, Bugs and quirks).
- Manual: with the 32X active (ADEN=1, RV=0) the 68000 sees cartridge ROM only at $880000-$8FFFFF (fixed first 512 KB) and $900000-$9FFFFF (1 MB bank of 4, bank set register $A15104). $000000-$0000FF holds vectors from the 32X built-in ROM pointing into $880200+. Cartridge ROM at $000100-$3FFFFF only "when the RV bit is 1" (OCR partly garbled; my reading). With RV=1, SH-2 ROM access waits until RV=0.
- Community (32XDK wiki, not in the OCR text): 68000 interrupts must be off while RV=1; cartridge save RAM / mapper access needs ints off + RV=1 + SH-2s parked off ROM.
- Consequence for this port: (1) the 3.86 MB ROM (68k code at $000000-$0FFFFF, SNES ROM copy at $100000, units at $316000+, all absolute addresses) would have to be relinked into a 512 KB fixed window plus a switched 1 MB bank; (2) the SNES $7F bank lives in 64 KB cartridge SRAM and is accessed constantly; under the 32X each access would need RV=1 with interrupts off, and the 68000 cannot use 32X SDRAM, so the $7F bank has no workable home. Verdict: a 32X build is a near-rewrite of the memory layout; not pursued.

## Sprite colour-shift damping (2026-12-13)
- Problem (owner playtest): sprite colours shift when objects appear/leave or Mega Man charges. Cause: `GenObjDyn` refits shared line 1 (`GenObjSharedL1`) and recolours tiles whenever the active palette set changes or the line-1 anchor switches.
- Change (`src/genvram.asm`, `GenObjDyn`):
  1. When palettes only **leave** the screen, the last fit is kept (`d5` = cached mask): no refit, no recolour. A refit happens when a new palette appears, the anchor switches, or the 8-frame colour check sees CGRAM change.
  2. After an anchor switch, the anchor is held for `OBJ_HOLD_T` = 60 game frames (`OBJ_HOLD` = `SRAM7F+$FBB0`), unless the anchor leaves the screen. `GenSetPlan` clears it.
- Tried and rejected: a 90-frame per-palette linger (recolour tiles +35%), and a 180-frame hold (more recolours than 60).
- Measured with the new `tools/colstat.py` (six 30,000-frame cov runs, OC=400): refits 636→507 (−20%), anchor switches 436→401, tiles recoloured 10,412→9,382 (−10%). That is fewer shifts, not zero: most remaining refits are new palettes appearing (enemy spawns), which need a refit.
- Checks: syncdiff 2200 `no divergence`; six cov runs `TRAP_ADDR=0`; perf unchanged (148 ticks/300); old/new screenshots of cov3 match by eye.
- Tools: `colstat.py` counts refits by cause; the core `MM7_PCLOG` hook now also logs D5 and D7.

## Phase 1 fused sprite path (2026-12-13; WORK IN PROGRESS, fails checks)
Committed on the owner's instruction as work in progress. **It does not pass every check yet; do not merge to main until it does.**
- Design: GenMetaWalkF (`src/fastmeta.asm`) writes Genesis list entries straight into `GEN_SPRLIST` while the object pass runs (`src/fuse.asm`, tables `src/fusetabs.asm` from `tools/make_fusetabs.py`). GenSprites only decodes the HUD/legacy part. SNES order kept: GenObjDyn reads the previous tick's area tally (`GEN_OBJAREAP`); a tick without a build re-tallies the kept list (`GenFuseRetally`); ring starts at OAM slot `GEN_FLICK` (`GEN_FMARK`); 112-entry cap; slot `$7F` is never drawn; GenTilePass scans in OAM order (HUD first).
- RAM: `GEN_FHUD/FTMOFF/FMPEND/FSLOT/FMARK/FMADDR/OBJAREAP` (GENRAM+$11DA..$11F7). `GEN_OBJBUF` moved to `$7F:FBC0-$FFBF` (SRAM), which the SNES never writes (checked: all 16 stages with bot inputs, and a static grep).
- `src/c0_gfxload.asm`: two branches became `jsr`/`jmp` (range only).
- Checks: parity `no divergence`; six covs `TRAP_ADDR=0`; Freeze Man 1,600 frames fully match the old ROM (sprite table, recolour state, sprite VRAM). **Fail:** frame-by-frame stream compare against HEAD shows render mismatches in the same game state (cov1 622, cov2 94, cov3 30, cov4 8,090, cov5 10,028, cov6 115; cov5 traced to one tile's recolour bookkeeping, `$61`, SAT/VRAM identical; cov4 not diagnosed) and game-state drift late in cov1/2/3/5/6 (first from frame 14,235 to 22,624; cause not found). Screenshots not taken.
- Perf (intro 900-1200): 148 -> 171 ticks per 300 frames; busy 176.9k -> 156.2k cycles/tick (saving 20.7k, **under the owner's 25k gate**). Per routine: GenSprites 37.2k->5.7k, GenMetaWalk 27.7k->4.6k, GenMetaWalkF 0->33.4k, GenTilePass 4.5k->2.9k.
- Todo: find the late game-state drift (compare game RAM at the first unmatched tick), cov4 render mismatches, tile `$61` state; then screenshots; then the owner decides whether to keep it.

## Debug ROM (2026-12-13)
- `MM7_DEBUG=1 ./build.sh` builds `build/mm7_debug.bin` (the normal build writes `build/mm7.bin`, byte-identical to before; `build/debug.inc` is generated and git-ignored). The only difference is `GenDebugCheat` (end of `src/genvram.asm`, called at the start of GenSprites once per tick): while HP `$0C2E` is nonzero it keeps HP at `$1C`, the hit-invincibility timer `$0C2F` at least 2 (no contact or spike damage; Mega Man blinks; addresses from `CODE_C3054F`/`CODE_C3058C`), and lives `$0B81` at 9 (from `CODE_C25675`). Pits still kill; lives never run out. Stage select: the debug ROM opens a menu at power-on (`src/debugmenu.asm`, font from `tools/make_debugfont.py` -> `src/debugfont.asm`): Left/Right picks NORMAL GAME or stage `$00-$0D`, Start begins; a new game then starts on that stage (`GenDebugStage`, hooked in `CODE_C00C49` of `unit101.asm` under `if DEBUG`; clears the intro flag `$0B79` for stages other than 0). Choice kept in `$7F:FBBE` (unused SRAM). Stage numbers, identified from SNES screenshots (`snes.sh` with `$0B73` poked) and the stage-select table `DATA_809324`: 0 intro, 1 Freeze, 2 Cloud, 3 Junk, 4 Turbo, 5 Slash, 6 Shade, 7 Burst, 8 Spring, 9 Robot Museum (`CODE_C00C49` after the first four), `$0A-$0D` Wily 1-4 (`$0B7C`+9; order inferred). `$0E/$0F` show nothing on the SNES either (not stages). Checked: all 14 entries start their stage from the menu (inputs only, no pokes), TRAP_ADDR=0 after 3,000 frames, screenshots match the SNES stages.
- Smoke test, debug ROM, stage numbers `$0B73` = 0..F poked at boot, random bot inputs (`audit_idx.py` bot seed 1), 6,000 frames each: stages 0..D load, play and respawn after deaths with `TRAP_ADDR=0`; E and F trap, and the SNES original does not start a stage there either (HP stays 0), so they are not real stages. The bot does not finish any stage: **full start-to-finish play-throughs still need a person.**

## Item pickups fixed (2026-12-13)
- Bug: no item (health/weapon energy, 1-up, etc.) could ever be collected. `CODE_C25774` (`unit134.asm`), the shared item-touches-Mega-Man test, called `CODE_C30371` (hitbox overlap, result in carry) and then translated `SEP #$10` as `andi.w #$00FF,d1/d2`, which clears the 68k carry. Every caller (`unit133` x3, `unit225`, `unit516`) branches on that carry, so the touch was always "no". SEP/REP never change SNES flags; the fix saves/restores the CCR around the masking.
- Lint over all `andi.w #$00FF,d1/d2` before `rts` (593 sites), following callers and tail jumps to a flag branch right after the call: this was the only site whose flags a caller reads. Masks right before a branch (14) were all real `AND #$00FF` on A (flags intended).
- Checked: core PC log over cov4 (full HP): the full-HP pickup path (`CODE_C254AF` -> `CODE_C108EF`) now runs, and item objects run 37 times instead of 334 (they are collected instead of lingering). Parity `no divergence`; six covs `TRAP_ADDR=0`. Not yet checked against the SNES pickup by pickup. The late game-state drift noted under Phase 1 compares two builds that both had this bug, so it is not explained by it.

## Debug ROM crash report and hang watchdog (2026-12-13)
- Owner reports a crash point in every stage except Freeze and Junk Man (location not yet known). A bot (hold right, jump, shoot; debug ROM; 20,000 frames per stage, 12 stages) found no trap or hang: it stops at walls, ladders and the museum mid-boss before reaching them.
- Debug build only: `Trap` (stubs and CPU exceptions) now jumps to `DebugCrash` (`src/debugmenu.asm`), a screen with TRAP_ADDR (`$00FFFFvv` = CPU exception vector vv, `$00FFFF80` = hang, else the SNES address of a stub), the exception frame (for vectors 2/3: access info, fault address, IR, SR, PC; else SR then PC), stage, Mega Man X/Y and d0-a6. A v-blank watchdog (`DbgWatch`, called from VInt) reports a hang when the game tick `$D1` has not changed for 600 v-blanks; frame = the interrupted SR/PC. Uses unused SRAM `$7F:FBB4-$FBB6`. Checked: forced stage `$0E` shows vector 4 with its PC; 6 stage loads incl. the intro dialogue run 6,000 frames without a false alarm. Normal ROM unchanged.

## Routine review: carry-return scan (2026-12-13)
- Owner asked to review the routines and stubs. Stubs: 0 (`gen_stubs.py`: 13,077 ported routines, 0 stubs). A line-by-line review of all routines is not practical; instead `tools/lint_carry.py` checks the bug class behind the item-pickup bug: a routine whose caller branches on carry, with a return path where an incidental 68k flag change (move/and/or/clr/tst...) replaces the SNES carry. It follows control flow and tracks the known carry value (CLC then LDA is fine).
- Found and fixed: `CODE_C30163` (`unit137`, "is Mega Man left of me", sets/clears bit 6 of `$14`): on the carry-set path the TRB translation (`and.b`) cleared the carry, so the caller `unit501` `bcs CODE_C2183A` never branched. Same pattern fixed in `CODE_C30176` (`unit660`, TSB path). Remaining reports are false positives: `CODE_C125B3` (drops its caller's return address and jumps on) and `CODE_C30163` line 363 (the fall-through after `bhs` already has carry clear; the lint does not track branch outcomes).
- Checks: parity `no divergence`; six covs `TRAP_ADDR=0`. Debug ROM rebuilt.

## Shade Man crash: stack imbalances (2026-12-13)
- Owner's debug crash screen: Shade Man (stage 6), X=$0A1E, vector 4 (illegal instruction), a5=$19C0, return address $12F0C (after `jsr (a0)` in the object dispatcher `CODE_C2002C`). Object type $3B (`CODE_C2D772`), state 1 handler `CODE_C2D780`: SNES `PHD : PLA` was translated `move.l a5,-(sp)` / `move.w (sp)+,d0`, leaving 2 bytes on the stack; the following `PLP : RTS` then returned into the saved SR ($2304xxxx). Fixed in `unit598` with `move.w a5,d0 / subi.w #W&$FFFF,d0`.
- `tools/lint_stack.py` (new): walks control flow from every jsr/bsr target and jsr-dispatched table entry, tracks stack depth, and reports `rts` with nonzero depth. Most reports are the intended SNES `PLA : PLA` (drop caller return, +4/+8) idiom, or false alarms in native code (movem/loops). Real bugs found and fixed:
  - `unit513` `CODE_C238E8`: same `PHD : PLA` bug as above.
  - `unit525` `CODE_C2745B`: `PHD : PHA : PLD` became `move.l a5 / move.w d0 / movea.l (sp)+,a5` (left 2 bytes, a5 = junk); now `lea (W).w,a5 / adda.w d0,a5`.
  - A grep for the same push/pop size mismatches across all units finds no others.
- Checks: parity `no divergence`; six covs `TRAP_ADDR=0`. Debug ROM rebuilt. Not yet re-tested in Shade Man at X=$0A1E (no scripted route there); owner to retest.

## Pause menu, debug extras, Stage Select table (2026-12-13)
- **Pause menu stray sprite fixed** (all ROMs): the Pause / Weapon Select loop builds no sprite table, so the last gameplay table (Mega Man) stayed on screen. `GenSatDma` now uploads only the margin sprites while the SNES OBJ layer is off (`$BA` bit 4 clear), from the new ROM table `GenMarginSatOff`.
- **Weapon Select cursor** (all ROMs, Genesis-only): the SNES darkens the unselected entries through a colour-math window (HDMA table `$7F:B300`, `CODE_C04BF2`), which the port does not draw. `src/pausearrow.asm` `GenPauseArrow` puts an arrow sprite left of the same rectangle (`DATA_80969A`, index from `$1F90`/`$1F91`/`$1F94`). The tile is at `ARROW_TILE` (VRAM `$DAE0`, off-screen window row 21): its outline uses line 3 colour 15 (black) and its fill the brightest of line 3 colours 1-14. It shows no arrow for the `$34` bit 7 layouts.
- **Debug ROM**:
  - all 15 weapon slots (`$0B82+2n = $FF`, `$0B83+2n` bit 7 + energy);
  - E/W/S tanks at least 4/1/1 (`$0BA0-$0BA2`), Beat `$0BA3 = $84`, all shop items `$0BA4 = $FF` (in `GenDebugCheat`);
  - Mega Man no longer blinks while invincible (`unit127` `CODE_C13265`, `if DEBUG`, a5 = `$0C00`);
  - wrench icon in the bottom-left margin as the debug marker: entry 8 of `GenMarginSat` (`MARGIN_SPRITES` = 8 in debug; moved from `macros.asm` to `genvram.asm`), tile `WRENCH_TILE` (VRAM `$DA60`), drawn each v-blank by `DbgWrench` in the brightest line 3 colour.
- **Stage Select**: `tools/gfxconv.py` no longer emitted `TileLines9` (the plan 9 tile-to-line table `build/gfx/tl9.bin`; lost in the source import), so plan 9 ran without it. It is restored: the mean pixel error against Snes9x dropped from 75 to 63 (`ss_s` vs `ss_g`), but this is still far from the 10.9 the 2026-11-23 entry reports.
  - Remaining gap: the SNES screen uses colour math (`$BD = $7F`, add-half of main `$BA = $16` and sub `$BB = $12`), and no planner exists for it (`tileplan.py` only handles stages, `$DF == 6`).
  - Repro: Snes9x / port with `-poke 0-1100:0B73:1 -poke 0-1100:0B79:0` (Genesis `8B72`/`8B78`) and the 5 boot Start presses; screenshot at frame 1500.
- Checks: parity `no divergence`; six covs `TRAP_ADDR=0`; debug ROM gameplay 3000 frames `TRAP_ADDR=0`.

## Palette re-plan from every checkpoint; fixed sprite line (2026-12-13)
- **Cause of the bad mid-stage colours:** the plans were built from bot snapshots that rarely got past the first screens, so later stage sections were planned blind (their per-section slot sources were wrong).
- **Checkpoints:** `$0B74` selects the checkpoint (`CODE_C0212A`, table `DATA_808D1F`). Valid checkpoints per stage: 0:2, 1-8:3, 9:1, A-D:4.
- **`tools/replan_all.py`** re-records 5 bots x every checkpoint per stage (`snes.sh -every 60`, 8 in parallel; snapshots in `/tmp/mm7_replan`, about 5 min a stage) and re-runs `tileplan.py` into the same plan numbers. `find_bg_set.py` now checks one snapshot per section.
- **All 14 stage plans rebuilt** (`build/plans/plan{3-7,13-21}.*`); `build.sh` only regenerates plans 3-7 when `ref/` exists, and the original captures in `ref/` are missing from this checkout.
- **`tools/vis_compare.py ST:CP`** compares from a checkpoint. Mean abs diff, old -> new:
  - 4c1 84 -> 18, 4c2 60 -> 19; 5c2 101 -> 16; 6c1 48 -> 16, 6c2 45 -> 16; 7c2 37 -> 13;
  - Ac1 37 -> 32, Ac3 47 -> 14; Bc2 46 -> 12, Bc3 32 -> 16; Cc1 82 -> 15, Cc2 68 -> 39; Dc2 23 -> 10, Dc3 22 -> 9;
  - stage starts unchanged.
  - Remaining high values are not palette errors: game-timing differences (00, 2c1/2c2, 3c1 "READY"), the Bass dialogue drawn as the bottom text box instead of the SNES speech bubble (Ac2, Bc1), and SNES colour-math overlays (7c1 translucent layer).
- **Fixed sprite line 1 (owner's option 2): built but OFF.**
  - `tools/objline.py` picks 15 real colours per section from enemy sprite pixels (weighted k-medoids).
  - `src/objfix.asm` puts them on line 1 (`GEN_OBJFIXT`/`GEN_OBJFIX`, hooks in `GenSetPlan`, `GenSection`, `GenPaletteSlots_black`, `GenObjSharedL1`, `GenLoadLineW`). `build.sh` generates `GenPlanObjLine` from `build/plans/objline<N>.asm`.
  - Measured: 148 vs 167 game ticks / 300 frames (`perf.sh 20`; every enemy palette's tiles must be recoloured), and big multi-palette bosses lose their exact colours (Freeze mini-boss head speckled).
  - The tables are parked in `build/plans/objline_off/`. Move them to `build/plans/` to enable; awaiting the owner's decision.
- Checks (dynamic line): parity `no divergence`; six covs `TRAP_ADDR=0`; `perf.sh 20` = 167 ticks.

## Cloud Man crash at X=0E20 (2026-12-13)
- User crash screen: CODE `00C3EA27`, stage 02, X `0E20` Y `0425`. Cause: the last gameplay placeholder trap, `unit750` `CODE_C3E9DB` (STA `$212A` window mask logic). The write is dropped (no Genesis equivalent).
- The code after it had never run. Second bug fixed there: `PHD / PEA $0000 / PLD` popped a5 immediately, so the loop ran with the object's direct page and the later `PLD` popped the stack twice (would have crashed). Now `move.l a5,-(sp)` / `lea (W).w,a5`, popped once after the loop. Rest of the routine checked against the disassembly.
- Not reproduced by the bot inputs (they never reach X=0E20). Parity `no divergence`; six covs TRAP_ADDR=0; `lint_stack.py` clean for unit750.
- Remaining `TRAP_ADDR` writes: `unit100` (C00030/38), `unit111` (C03C05), boot/VRAM-port paths not hit in play.

## Phase 1 checks redone; sprite reuse cache (2026-12-13)
- **Tools.** `tools/oamcheck.py`: `ROMA`/`ROMB` (two builds in lockstep), `IGN=lo-hi,...`, `RENDER=1` (screen per tick), `DUMP`/`DUMPAT` (PNGs). `tools/mdrun.c`: `-fbfull file` (per frame: u16 w, u16 h, RGB565 rows); rebuild with `tools/setup_linux.sh`. New `tools/rendercmp.py ROMA ROMB FRAMES args`: pairs ticks by identical game state (SNES $0000-$1FFF minus syncdiff's IGNORE and $0500-$06FF) instead of tick number, then compares the screens (or with `LIST=1` the finished sprite list: `GEN_SPRLIST`, `GEN_FCOUNT`, `GEN_FRING`); `SHOTS=k` saves PNGs. Negative control (a ROM with GenSprBandTab y + 1): caught on every sprite frame.
- **FUSE=0 was broken** since Phase 1: `GenSprites` decodes OAM only when `GEN_OAMDIRTY` is set, which nothing sets in a FUSE=0 build, so it drew no sprites. Fixed (`if FUSE=0: bra GenSprites_leg`); FUSE=1 ROM byte-identical.
- **Game state, Phase 1 vs old path** (six 30,000-frame covs, lockstep, OC=400): identical on every tick except (a) `$D3` NMI counter, (b) stale bytes past the end of the VRAM queues (`$0500-$05FF`, `$7E:E000+`: consumed up to `$CB`/`$CD`, then left), and (c) ~50 ticks per run around a lag frame (tick 519: the sample frame is mid-tick, `$D4`). **The earlier "late game-state drift" is not a game-state change**: no divergence outside these. (The broken FUSE=0 build was used for this lockstep run; its game code is the same, it only skipped the decode.)
- **Render, Phase 1 vs fixed FUSE=0** (`rendercmp.py`, six covs): 14,000-19,000 ticks pair per run (the slower FUSE=0 lags differently later, shifting inputs), 3-7 screen mismatches per run. All inspected ones are one case: a tick with more than 112 list entries. The old SNES-order decode drops the object slots just before the ring start (`GEN_FLICK`), the fused path drops HUD groups (e.g. Mad Grinder fight: health bar segments missing for one frame instead of part of Mega Man). **Not fixed** (needs ring-order truncation within the 128-entry buffer); about 1 frame in 3,000, only during heavy overflow.
- **Sprite reuse cache** (`src/rcache.asm`, hooks in `src/fastmeta.asm` GenMetaWalkF_ok/_sp/_end, `GenFuseBegin`, `GenObjAttrBuild`; RAM `RC_*` in `src/ram.asm`, `$7F:C800-$DFFF`, verified unused by the SNES: 6,720 stage snapshots, no literal reference). Each fast-path call of the fused walker is recorded (key: piece list (ROM only), d3, tile row a4, base Y + 16, ($17 & $3E) | mode; results: entries, final d1/d2, 16x16 count, the `$15` bits). The next build looks calls up in order (record at the cursor or the next one) and copies the entries, rebuilding the band tallies from each entry's y. Not cached: X = -16 pieces, splits/drops, calls without entries. Records are double-buffered (two 3 KB regions, swapped in `GenFuseBegin`); `GenObjAttrBuild` invalidates. Measured reuse beforehand: 74-80% of sprites equal a previous-tick sprite when OAM changes.
- **Result:** `perf.sh` 167 -> **189 ticks/300 frames**; parity `no divergence`. Cache vs pre-cache ROM (`rendercmp.py`, six covs): 29,887-29,914 of ~29,900 ticks pair by game state per run; 12 screen mismatches in all, each on a tick where the frame offset between the runs changes (a lag frame: the screen shows a tick-old sprite there). The finished sprite list (`rendercmp.py LIST=1`, sampled where a frame ends with `$D4 = 0`) matches on every paired tick: **0 mismatches in ~179,000 ticks** (six covs; negative control caught). Six covs `TRAP_ADDR=0`. FUSE=0 build unchanged by the cache (code under `if FUSE`).
- Todo: the >112-entry HUD/object drop order above; measure the cache on heavier scenes (perf.sh covers the intro only); next speed candidates (HANDOFF "speed" list): skip unchanged SAT/CRAM uploads, map-tile lookup cache (`CODE_C1070E` family ~10k cycles/tick), palette slot caching.

## Next speed work: brief for another agent (2026-12-14; not started)
Owner approved three speed fixes. Not started; free for any agent (e.g. Antigravity). Work on your own branch, per `AGENTS.md`.

**Goal.** Raise `tools/perf.sh` above 189 ticks/300 frames (target 300 = full speed; about 18% fewer cycles per tick needed) **without changing game state**. The owner's rule: native rewrites are allowed only if the game state matches the SNES exactly.

**Baseline to beat.** Commit 72136ce: `perf.sh` 189. Pre-cache profile (intro, cycles per tick): sprites ~55k, `CODE_C1070E` family ~10.5k, `GenDma` 8.6k, `GenPaletteSlots` 5.5k, ~32% idle. Profile again first; numbers here are from before the sprite cache.

**Order (do one, verify, commit, then the next):**
1. **Skip unchanged SAT/CRAM uploads** (`src/genvram.asm`: `GenVblPrepare` and the VInt upload path, `GenDma`). Keep a checksum or dirty flag of the last uploaded sprite table (`GEN_SPRLIST` + count) and `GEN_CRAMBUF`; skip the DMA when nothing changed. Pitfall: anything that writes VRAM/CRAM outside this path (pause menu plane save, stage load, forced blank via `GEN_DISP_OFF`, fades) must clear the "last uploaded" state, or a stale screen stays up.
2. **Map-tile lookup cache** (`CODE_C10703` / `CODE_C1070E` / `_7f` / `_got` / `_slow` in `src/gen/unit117.asm`). Memoise the last lookups by input coordinates/layer. Must be invalidated whenever the level map or the screen/room pointers change (room transitions, destructible blocks, boss doors); find every writer of the source tables before caching. Results must be bit-identical to the uncached call, including flags/registers the callers read.
3. **Palette slot caching** (`GenPaletteSlots`, `src/genvram.asm` ~line 1812). It already records `$BD-$C0` in `GEN_LASTMATH` and `$AD` in `GEN_LAST_AD` and has a colour-math invalidation; extend it to skip the rebuild when CGRAM, those registers and the slot map are unchanged. Don't change the palette re-plan or the parked "Option 2" fixed enemy colour line (Decisions table).

**Free RAM.** `$7F:C000-$C7FF` is the SNES 2 KB table buffer (taken); `$7F:C800-$DFFF` is used by the sprite cache (`RC_*`). Find other space in `src/ram.asm` and prove the SNES never touches it before using it (the cache used 6,720 stage snapshots plus a literal-reference grep).

**Checks after each fix (all required, see `CLAUDE.md` and `docs/project/verification.md`):**
- `./build.sh` succeeds; `tools/perf.sh` shows the gain (also try a busier stage, not just the intro).
- Parity: `OC=400 TRIGGER=DF:6,AD:F PLAY=build/run/in_play_t.txt TICKS=D1 python3 tools/syncdiff.py 2200 build/run/in_start.txt` prints `no divergence`.
- Six covs (`in_cov1..6`, 30,000 frames) end with `TRAP_ADDR = 0` (RAM dump offset 0x4D90).
- Render: `tools/rendercmp.py OLD.bin NEW.bin 30000 <cov args>` for all six covs, screens and `LIST=1`. Expect only lag-frame mismatches (inspect each with `SHOTS=k`). Run a negative control once (a deliberately wrong ROM must be caught).
- `FUSE=0` build still assembles and draws sprites.
- Rebuild the debug ROM; log results here; commit and push.

**Stop and ask the owner** if a fix needs a game-state change, a Decisions-table change, or the checks show a mismatch you can't explain.

## Speed fixes from the brief above (2026-12-14)
- **Profile first** (intro, 68k cycles per tick, `perf.sh` + per-PC split): sprite-table DMA 5.4k (v-blank upload 2.3k, mid-screen H-int upload 3.1k; active-display DMA is ~18 bytes/line), `GenPaletteSlots` 5.5k (runs nearly every tick: `$C9` set), map lookup `CODE_C106EB`/`C10703`/`C1070E` ~11k (~15 calls of ~730), SNES VRAM queue DMA 0.7k. **CRAM upload already skipped when unchanged** (`GEN_PALREADY`, 42 cycles/tick): nothing to gain there.
- **1. Sprite table: skip unchanged v-blank uploads.** `SATB_UP` (byte 8 of each `GEN_SATBUFn` header): set by `GenSatDma` once that buffer's table 1 is in VRAM, cleared by `GenSprPartition` when it refills the buffer, by the OBJ-off/pause-arrow path and while the display is blanked (bulk loads), and at init. A lag frame showing the same table uploads only entries s0..n1-1 (what the H-int overwrote) when split, nothing otherwise. Check: test build `SATCHECK equ 1` reads table 1 back from VRAM after every upload/skip and counts mismatching frames in `GENRAM+$13D`: **0 on all six covs**; negative control (partial upload skipped): caught.
- **3. Palette slots:** unchanged CRAM slots now take 48 cycles instead of ~78 (4x unrolled compare, changed slots in `GenPaletteSlots_new`). Same cache (`GEN_CRAMSRC`) and outputs. `GenPaletteSlots` 5.5k -> 3.7k cycles/tick.
- **2. Map-tile lookup cache: not done.** The routine is already tight (byte-swaps and the room/block reads are the cost; a rewrite saves ~15 cycles a call). A cache must be invalidated on every write to `$7E:2000-$7F:FFFF` block data: 5 runtime `STA $7E2800,x` sites (breakable blocks etc.) plus every stage/room loader; a version that re-reads the map to stay exact saves only ~200 of ~730 cycles a hit (~1.5-2k/tick). Left for the owner to decide.
- **Result:** `perf.sh` 189 -> **190** ticks/300 frames (about 2.5k fewer cycles per tick of ~147k busy; a tick only gains a frame when it drops under one frame, ~128k, so small savings barely show). Parity `no divergence`. Six covs `TRAP_ADDR=0` (normal and SATCHECK builds). `rendercmp.py` vs 72136ce, six covs: 29,878-29,917 ticks paired per run, 0-5 screen mismatches per run, each one 8x8 sprite tile with different colours for one frame (inspected cov3 8764, cov4 9296: identical one frame before and after): the budget-guarded recolor upload (`GenRecolorQueue`) lands a frame earlier/later because v-blank DMA time changed.
- **Where the time is** (for reaching 300): busy ~147k cycles per tick vs ~128k per frame; the biggest remaining costs are the sprite path (`GenMetaWalkF` ~24k, `GenSprWrite` ~8k, `GenSprites` ~5.7k), the map lookups (~11k) and the mid-screen sprite DMA (~3.1k).

## Enemy colours, weapons menu speed (2026-12-14)
- **Owner's direction:** reduce enemy colours to stable, fixed sets (Wily Wars-style); backgrounds need only "convey the same message", not match 1:1. Mega Man stays exact on line 0 (he already was).
- **Fixed enemy line (option 2) is now ON** (`build/plans/objline*.asm` restored from `objline_off/`, regenerated). Each stage section gets 15 fixed enemy colours (k-medoids over enemy pixels, `tools/objline.py`), so enemies no longer change colour as others appear. Big multi-palette bosses improved (Wily stage `0Ac3` boss: yellow/green parts now right; was pink/brown).
  - **Speed:** on its own it cost 190 -> 151 ticks/300. Two fixes: (1) `objline.py` now orders the 15 colours so the dominant enemy palette maps index for index (identity LUT -> those tiles need no recolouring); (2) recolour pool fail-fast (`OBJ_PFAIL`, `src/objrecolor.asm`): once allocation failed in a tile pass, later tiles in that pass don't rescan the 128 slots twice each. Result **191 ticks/300** (same as before the change).
  - Pool still runs out in ~1,000 tile passes per 30,000 frames (was ~1,500 before ordering): those tiles show their original colours for a pass. Visible case: Roll's hair in the intro cutscene flips to pale on some animation frames (new tiles shown before recolouring). Next step: recolour on upload (`GenObjTilesDma`, using the tile's last palette key), and/or a bigger pool; no verified-free 4 KB found: `$7F:8000-$BFFF` is used by the SNES menus (`$7F:A100`, `$B3xx`, `$B400`) and `CODE_C05A3x` clears `$7F:C000-$EFFE`.
- **Weapons menu speed:** each game tick the menu re-sends its whole 4 KB BG2 map (`$7F:A300` -> SNES VRAM `$5800`); too big for the prepared queue, so v-blank converted all 2,048 words one by one (~3 frames per tick; the fade-in took 170+ frames). New `GenQCache` (`src/genvram.asm`, used by `GenQueueEntry_rom` for plane A/B maps): skips the conversion when the same map goes to the same place and nothing else wrote the planes since. Key: Fletcher checksum of the source folded with destination, size, source, plane, `GEN_TILELINE`, `GEN_LINEMAP` (`GEN_QKDEST/QKA/QKB` = `GENRAM+$4F4-$4FD`). Invalidated by: pre-converted rows (`GenQueueEntry_mgo`), BG3 maps, prepared DMAs (`GenVblExec`), `GenTilemapClears`, `GenSetPlan`, pause backup/restore (`CODE_C04A39`/`CODE_C04A6C`), forced blank, init. Result: menu open in ~64 frames (SNES 55, was 170+); 60 ticks/s while open (cursor, page moves) like the SNES.
  - Checks: `rendercmp.py` old vs new with a script that opens the menu, moves the cursor, closes it and runs (Freeze Man): 1,070 paired ticks, 0 screen mismatches; parity `no divergence`; six covs `TRAP_ADDR=0`; perf 191.
- **Stage 4 (Turbo Man) sky/clouds** lilac/teal on the Genesis: background plan issue, present before these changes.
- **Open owner requests:** sprite flicker; removing the black side borders ("show the whole stage"): see chat (H32 mode trade-off vs flicker; wider view would change game logic).

## Sprite flicker: 32x16 merge (2026-12-14)
- `GenSprMerge` (src/genvram.asm, after GenTilePass) runs when the list has more than
  80 - MARGIN_SPRITES entries. It joins two consecutive 16x16 entries with the same y,
  attributes and SNES palette, x 16 apart and tiles 4 apart (GenObjPermTab puts SNES
  blocks T and T+2 in consecutive Genesis tiles), into one 32x16 sprite. H-flipped
  pairs use the right piece's tile. The pixels and the order against other sprites stay the same.
  The pass keeps GEN_FMARK, GEN_FHUD, GEN_FCOUNT and the GEN_SPRHIST band tallies in step and
  never merges across the HUD boundary.
- A reused list (no build this tick) may hold 32x16 entries: GenFuseRetally (8 cells),
  GenTilePass and GenObjSharedL1 (SNES tiles +2,+3,+18,+19) handle size bit 3.
- cov1, 12,000 frames: ticks over 80 sprites 6051 -> 3841; flicker ticks 947 -> 461;
  line > 20 sprites 530 -> 333. Perf 191 -> 184 (the pass costs ~7k cycles a tick
  when it runs). Parity no divergence; six covs TRAP=0, satbad 0. rendercmp vs the
  previous ROM: 2,492 of 11,945 ticks differ. The one inspected (frame 560) has the same list,
  tiles and CRAM; only the SAT and split differ, so the change is the old ROM dropping sprites.
- `CODE_C0015B` call in c0_gfxload.asm is now always jsr (out of bsr range).
- Next: recolour on upload (Roll's hair), Light lab cutscene BG colours (user
  screenshot: Wily on the monitor), stage select (Wave 2 portraits, colour-math tint).

## New sprite tiles recoloured on upload (2026-12-14)
- Roll's hair (intro tank ride) went pale on new animation frames. A tile not yet drawn
  has OBJ_TILEPAL = 255, so GenObjWantKey uploaded it plain, and GenTilePass fixed it
  up to 8 frames later. `GenTilePalGuess` (objrecolor.asm) now takes the palette of a drawn
  neighbour (t^1, t^16, t^17, t-2, t+2) for such tiles; GenTilePass still confirms.
  Screenshots at frames 600-1000 of cov1: pale-hair frames gone in most samples.
- Perf 186. Parity no divergence; six covs TRAP=0, satbad 0.

## Stage Select colours: new plan 9 (2026-12-14)
- The screen is BG2, plus BG1 for the Wave 2 corner portraits, and the OBJ palette 0 cursor.
  BG3 and colour math ($BC=$02, $BD=$7F) change no pixel (checked with the
  snes9x layer/transparency options off). CGRAM is the same on all three layouts (Wave 1,
  Wave 2, Wily). All BG tiles come from set 26 (loaded only by unit159, right after GenSetPlan(9)).
- `tools/stagesel_plan.py` reads SNES snapshots (`snes.sh -f 1500 -i build/run/in_fm_boot.txt
  -poke 0-1100:0B73:1 -poke 0-1100:0B79:0 [-poke 0-1100:0B7A:1 -poke 0-1100:0B7B:1
  [-poke 0-1100:0B7C:1]] -r X.ram -v X.vram`). It assigns each tile a line and a slot remap
  (k-means over tiles and line colours; line 3 slots 1-6 hold the cursor). Writes
  build/plans/plan9.json and plan9.asm. gfxconv VARIANTS: (9, $FFFE = any stage, 26, $1100);
  CODE_C01637 accepts stage $FFFE. The old tl9.bin path is removed.
- Mean abs pixel diff vs Snes9x: Wave 1 63 -> 10.8, Wave 2 12.4. Genesis pokes for Wave 2:
  -poke 0-1100:8B7B:1 -poke 0-1100:8B7A:1 (SNES $0B7A/$0B7B, address ^ 1).
- Parity no divergence; six covs TRAP=0.
- Next: same method for PLAN_LAB (Weapon Get / Light's lab: user screenshots show the BG
  badly wrong), the Freeze Man mid-boss colours, and a colour audit of every stage.

## Stage map renderer: tools/stagemap.py (2026-12-14)
- Static whole-stage colour check, SNES vs Genesis, no playing through. `python3 tools/stagemap.py all`
  (or `STAGE [CP ...]`, `--rom`, `-o`, `--snap`). Boots both ROMs into each stage/checkpoint with the
  vis_compare pokes, dumps RAM + VRAM, and rebuilds the full BG1/BG2 level from RAM: screen grids
  $7E:2000/$2400 (size from ROM DATA_809195/DATA_8091B1, bank $81), screens $7E:2800 + s*$200,
  16x16 blocks from the ROM table at [$E7] (TL, TR, BL, BR words). Genesis colours follow GenMapWord
  (GEN_TILELINE, solid table at +1024, GEN_LINEMAP) with Genesis VRAM and CRAM.
- Output in build/run/stagemap (not committed): `STcC_snes.png`, `STcC_gen.png`, `STcC_cmp.png`
  (SNES / Genesis / red diff, half size) and the worst screens by mean |diff|.
- Only tiles loaded for that checkpoint's section are valid; compare the section around the
  camera. Genesis RAM holds the SNES level data at offset ($8000 + addr) & $FFFF; the core's CRAM
  dump is little-endian 9-bit BBBGGGRRR. Checked against real screenshots at the camera (Freeze cp0).
- Not covered yet: sprites/enemies (needs spawn tables + metasprites) and BG3.

## Cloud Man fixes; stagemap checks (2026-12-15)
- **Screen flash stuck white** (Cloud Man's lightning, any SNES fixed-colour flash): GenPaletteSlots
  applied the colour math in GEN_CRAMBUF and only rebuilt slots whose CGRAM changed, so when the
  flash ended the tinted colours stayed (600+ frames of white-grey, sprites invisible). Now any
  change of ($BD,$BE,$BF,$C0) invalidates the cache and rebuilds every slot.
- **Hang at Cloud Man checkpoint 1** (pre-existing, not from GenSprMerge): GenSprWrite's pad loop
  ran until d4 == s0 exactly; with s0 below MARGIN_SPRITES (span count from GenSprChooseH negative,
  inferred, not traced) it wrote 65536 placeholder entries through RAM ($0300-$0AFF trashed,
  $CB = $B9, GenVramQueue then loops forever). GenSprPartition clamps a negative span count to 0
  and the pad loop stops at d4 >= s0. Open: why the band count goes negative.
- stagemap.py: scores screens near the camera (the loaded section) and all level screens
  separately; warns when SNES and Genesis snapshots differ in section, camera (> 256 px) or level
  data; retries later frames while the Genesis is fading/flashing, else rebuilds full-brightness
  colours from GEN_SLOTSRC + snes2gen_pal.bin; Wily 3 ($C) has 3 checkpoints, not 4.
- Checks: parity no divergence; six covs TRAP 0, satbad 0.

## Debug menu: checkpoint / boss select (2026-12-15)
- Debug ROM menu: Left/Right = stage, Up/Down = START / CHECKPOINT n / BOSS (the stage's last
  checkpoint: the corridor before the boss door; table DbgCpMax: intro 1, stages 1-8 2, museum 0,
  Wily 1/2/4 3, Wily 3 2). Kept in `$7F:FBBF` (bit 7 = pending); `GenDebugCp` (hooked under
  `if DEBUG` at the end of CODE_C00C81 in unit101, after it clears `$0B74`) sets `$0B74` once.
- Checked: menu -> Freeze Man -> BOSS starts at the boss corridor, TRAP 0. Normal ROM unchanged.
- Fix (same day): bosses never appeared in the debug build. Owning weapon slot n ($0B83+2n bit 7)
  means stage n's boss is beaten (CODE_C03530), and GenDebugCheat gave every slot. The cheat now
  skips the current stage's slot (stages 1-8) and takes it back if it gave it earlier
  (`DBG_GAVE`, `$7F:FBBC` word, cleared by the menu); a weapon won from the boss is kept.
  Checked: Freeze Man and Cloud Man appear and fight from the BOSS start.
- stagemap.py now draws sprites (enemies, bosses, Mega Man) at the camera from each console's own
  sprite table: SNES OAM buffer $0700/$0900 with OBJ tiles at VRAM byte $C000 (sizes 8/16);
  Genesis GEN_SATCUR buffer (table 1 link chain + table 2), x - 160. Writes `STcC_view.png`
  (camera view SNES | Genesis | diff), a sprite-only score, and `index.html` (all checkpoints,
  worst first). The two snapshots can be a frame apart, so the sprite score is approximate.

## PLAN: unified baked colour palette (owner's request, 2026-12-15; full permission, mapper allowed)
Owner: "a predefined list of colours that characters, backgrounds, enemies and all sprites and tiles
pull from, baked in, not on the fly; visuals only need to be close enough, the game must feel the same".
Hardware limit: 4 lines x 15 colours = 60 on screen, one line per 8x8 cell / per sprite. So the list is
**one fixed 60-colour palette per stage section** (SNES $0B7E), chosen offline, and every tile (BG and
sprite) is baked to it. Status: phases below; tick them off here as they land.

Design
- Slot kinds (per section, all 64 slots fixed by the plan): `live` = a SNES CGRAM index (keeps BG
  palette animation and Mega Man's weapon colours), `fixed` = a constant colour (sprite colours, which
  the game reloads per enemy type into OBJ CGRAM and so must not be live). Generalises objfix.asm
  (which already pins line 1 to 15 constants per section) to any slot.
- Line roles stay: line 0 = Mega Man's live palette (other sprites/BG may share its colours), line 2
  HUD slots pinned, line 3 text slots 1-3/14/15 pinned. Every other slot is planned jointly for BG and
  sprites: no runtime refit (GenObjSharedL1) and no sprite borrowing of lines picked at runtime.
- BG: already baked per tile (tileplan.py -> plan json -> gfxconv VARIANTS); the planner now sees the
  sprite colours too and may use line 1.
- Sprites, baked by tile content: from the SNES recordings (/tmp/mm7_replan/flatST: RAM+VRAM every 60
  frames, bots x checkpoints; regenerate with tools/replan_all.py) take every on-screen OBJ (tile data +
  its palette's colours), pick a line per sprite cell group and a pixel remap, and emit a per-stage table
  hash(packed tile) -> (line, remap). GenObjTileUp (the single OBJ tile upload point) looks the tile up,
  writes the remapped tile and records OBJ_TILELINE[tile]; GenSprites takes the line from it. Tiles never
  seen (rare: some boss frames) fall back to the existing runtime LUT, restricted to the fixed lines.
- Mega Man's streamed frames: identity on line 0 (his own live colours).
- ROM: baked copies are tables, not graphics copies, so ROM growth is small; a mapper (SSF2-style
  bank switching) only if it passes 4 MB.

Phases
1. tools/objbake.py: collect (tile, palette colours, section) from the recordings; report coverage.
2. tools/unipal.py: per stage section, joint 60-colour plan (BG tiles + sprite cells), live/fixed slots;
   emits plan + section tables + sprite bake table; replaces tileplan/objline outputs.
3. Runtime: slot table per section (fixed colours), OBJ bake lookup in GenObjTileUp, per-tile line in
   GenSprites, fixed-line fallback LUT; remove GenObjSharedL1 refit and line borrowing.
4. All stages + menus/cutscenes plans; stagemap.py all, parity, six covs, perf; debug ROM; HANDOFF.

### Status 2026-12-15: baked sprite tiles landed (phases 1-3 for sprites, all 14 stage plans)
What was built (simpler than the design above; the design above stays as the longer-term plan for BG):
- The "predefined list" for sprites is each stage plan's fixed line 1 (objline<N>.asm, 15 colours per
  section, unchanged). `tools/objbake.py collect ST` gathers every on-screen OBJ tile from the SNES
  recordings; `tools/objbake.py bake all` writes `build/plans/objbake<N>.asm`: per section, tile
  content hash -> remap (colour index -> line-1 slot, nearest colour by planner.dist), from the
  majority palette the tile was drawn with. Excluded: contents ever drawn with palette 1 (Mega Man) or
  3 (HUD), flash palettes. ~114 KB ROM for all plans (ROM now 3.99 MB; still under 4 MB, no mapper).
  build.sh collects them into objbakes.asm / GenPlanObjBake; GenSetPlan sets GEN_OBJBAKE ($7F:FBB8).
- Runtime (src/objbake.asm, hooks in objrecolor.asm): GenObjWantKey looks an uploaded tile up
  (tiles >= 32, palette not 1/pinned); a hit returns key $80|section and the remap, and
  GenObjTileUp / GenObjStageTile upload it remapped with no pool copy. Baked tiles are never
  recoloured by the runtime path (GenTilePass skips them, GenRecolorQueue converts them only when the
  section changes, through the plan's section-to-section slot table). Tiles not in the table keep
  the runtime LUT path. With a bake table, objfix's "palette identical to line 0" shortcut is off
  (baked tiles hold line-1 slots).
- Effect: steady-state colours are the same as the runtime LUTs gave (stagemap.py sweep: sprite and
  BG scores unchanged within noise; the sprite score there is dominated by timing / position
  differences, not colour). What changes: new animation frames and spawns show final colours on the
  first frame (no plain-then-recoloured frame), tiles shared by two palettes no longer flip, and the
  128-slot recolour pool is no longer exhausted by enemy tiles. 120-270 tiles baked per stage at once.
- Known gap: the white hit flash (OBJ palette 0 = white) does not show on baked tiles. Possible fix:
  blink the sprite (skip it in GenSprites on alternate frames) while palette 0 is the flash palette.
- Checks: parity no divergence; six covs TRAP 0 / satbad 0; perf 185 vs 184 game ticks / 300 frames.
- Regenerate after re-planning objline: `python3 tools/objbake.py bake all` (needs
  build/run/objbake/obsST.pkl from `collect`, which needs /tmp/mm7_replan recordings).
- Also fixed: tools/stagemap.py crashed in the mid-fade branch (name clash `cg`).

### 2026-12-15 (later): weapon-switch colours, background animation, BG on the shared sprite row
Owner reports: switching weapons changed colours on tiles and enemies; backgrounds not animated;
colours wrong on ladders etc. Owner gave permission for the work.
- **Weapon switch (fixed).** Mega Man's palette (CGRAM $90-$9F, Genesis line 0) changes in indices 4-9
  with the weapon and while charging (checked on the SNES: $94-$99 change, $91-$93/$9A-$9F do not). The
  BG planner let background tiles use every line-0 slot, so scenery changed with the weapon. tileplan.py
  now gives BG tiles only line-0 slots 1-3 and 10-15. Verified on the Genesis: cycling weapons changes
  CRAM slots 4-9 only (plus the stage's own palette animation).
- **BG on line 1 (the shared fixed set).** tileplan.py reads the plan's fixed sprite line 1
  (objline<N>.asm) and lets BG tiles use it as constant colours (source ids 256+j). This made up for
  the 6 lost line-0 slots (Freeze Man: same total error, 125 BG tiles moved onto line 1).
- **Background animation (partly fixed).** Palette animation (SNES CGRAM cycling: water, lights) ran in
  the SNES copy but almost never reached CRAM: the planner gave the few-pixel cycling colours a static
  nearby source. It now finds cycling indices (CGRAM entries that change between states of one section,
  at most 12 at a time; bigger changes are reloads/flashes) and weights them so they carry ~15-25% of
  the cost (cap x12-x24, env ANIM_T / ANIM_CAP / ANIM_W). Per stage the plan with the best combined
  error (static + 3x animated) was kept: plans 4, 20 at ANIM_T 0.15; 15, 21 unweighted (animation cost
  too much static accuracy there; 21's cycling colours were already close); the rest ANIM_T 0.25 cap 24.
  Result: CRAM now cycles on Freeze, Shade, Wily 4 where nothing moved before. Tile animation (VRAM tile
  swaps) already worked (Junk Man checked). Logs print static vs animated exact% / mean error.
- **Bug found and fixed while doing this:** slots_for() left line-0 slots 4-9 unset (Mega Man black).
  Line 0 is now always $91-$9F in the plan record.
- **Cost:** stagemap.py all, sum of all-level-screen BG diff 799 -> ~827 (+3.5%); some stages better,
  some worse (Cloud Man c2 25 -> 32). The 6 weapon slots are the main loss. Possible next step: plan line
  1 jointly for enemies + BG (objline.py with BG pixels), then re-bake objbake.
- **Speed (no change made):** intro profile per game tick (68k cycles): SNES game code 56k, Genesis-side
  94k (GenMetaWalkF ~24k, sprites/merge/copy ~20k, palette slots ~4k), busy ~151k vs ~128k per frame,
  so ticks often take 2 frames (185/300). Full speed needs ~24k fewer cycles per tick: a structural
  change (sprite conversion), not a tweak. GenPaletteSlots is already per-slot cached.
- Checks: parity no divergence; six covs TRAP 0 / satbad 0; perf 185/300 (unchanged).
- Rerun all plans: `ANIM_T=.. python3 tools/tileplan.py /tmp/mm7_replan/flatST ST PLAN outdir` (stage 7 /
  plan 7 takes ~40 min), copy plan<N>.asm/_sec.asm/.json to build/plans, ./build.sh.

### 2026-12-15: speed, baked-tile fast path in GenTilePass
- New `OBJ_BAKECUR` (SRAM7F+$FBB1) = $80|current section, set once per pass by `GenObjBakeCur`.
- GenTilePass fast path: a sprite whose tiles are all already in the current baked state is skipped; `GenTilePass_bk` compares with OBJ_BAKECUR instead of calling `GenObjBakeStale` (now unused).
- Busy 68k cycles per tick (intro profile): 151.6k → 147.3k. Parity: no divergence. Six covs: TRAP 0, satbad 0.
- GenSprMerge compaction loop and GenSprCopy rewritten (bounds check hoisted out of the copy loop; merge pair test reads with (a0)+). Busy 147.3k → 145.1k per tick. Parity no divergence, six covs TRAP 0 / satbad 0; RAM at frame 6000 of cov1/3/5 identical to the old build except for code addresses (+38).
- Tried and reverted: precomputed band offsets in reuse-cache records (12-byte entries). Hits got 2.7k faster but GenRcStore got 1.7k slower (many misses): net 0.6k, not worth the extra RAM.
- Where the time goes now (68k cycles per tick, intro): busy ~145k vs ~128k per frame. Translated SNES game code ~56k; GenMetaWalkF 24k (cache-hit copy ~10k, miss loop ~6k); merge+try+drop ~10k; GenSprites 5.7k; GenSprCopy 4.9k; GenMetaWalk 4.6k; GenPaletteSlots 4.3k; GenObjStageTile 3.2k; GenDma 3.1k. Full speed needs ~17k more off every busy tick.
- **GenFMerge** (rcache.asm): each GenMetaWalkF call merges its own side-by-side 16x16 pairs into 32x16 at GenMetaWalkF_end, before GenRcStore, so reuse-cache hits copy merged entries. Pairs merged go to GEN_FMERGE (SRAM7F+$FBB2) and into the record's +26 word; GenMetaWalkF_en adds them back so $DC and the area tally still count unmerged entries (parity). The global GenSprMerge stays for >76 entries (slow-path objects) but now rarely runs. Busy 145.1k → 136.8k per tick; 190 → 202 ticks per 300 frames. Parity no divergence; six covs clean; screenshots at frames 1500/2500 of cov1/3/5 identical to the old build.

## Auto's shop: own plan 22 (2026-12-15)
- `tools/scene_plan.py [--mm=P] [--prio] PLAN NAME SNAPSHOT...`: stage-style plan for a one-screen scene (line 0 Mega Man exact, line 1 dynamic sprites, lines 2-3 per-tile BG k-medoids, line 3 slots 1-3 text / 14 box white / 15 black). Plans >= 13 get GEN_DYNOBJ, so sprites are recoloured as in stages.
- Shop snapshots: `snes.sh -f 1800|2800 -i build/run/in_fm_boot.txt -poke 0-1100:0B73:1 -poke 0-1100:0B79:0 -trigger DF:4,AD:F -i2 shop3.txt -r X.ram -v X.vram` (shop3 = in_cov_shop.txt's first 12 lines). BG tiles = set 127 at $1100; gfxconv VARIANTS (22, $FFFE, 127, $1100), so loading set 127 switches to plan 22. Built with `--mm=0 --prio`; mean error 0.07.
- In the shop Mega Man is OBJ palette 0 (Eddie is 1): new `GEN_MMPAL` (GENRAM+$1FA, set in GenSetPlan: 1, or 0 for PLAN_SHOP) replaces the hard-coded palette 1 in GenObjWantKey, GenObjDyn and GenObjSharedL1 step 6.
- Text box at the top (rows 0-7) for PLAN_SHOP: `GEN_BOXUP` (SRAM7F+$FBB7); window $9208; BG3 hidden copy goes to window rows 8-27 (GenMapAddr_dbox); compose to rows 0-7.
- Priority: tile-line byte bit 2 = high priority (GenMapWord now `andi #7` before `ror #3`, so it lands in bit 15 at no cost). Shop BG1 is all high; GenObjAttrBuild for PLAN_SHOP puts SNES OBJ priority 1-3 in front and 0 behind, so the slot-machine reels are masked as on the SNES.
- Left: Eddie and the reels are approximated (dynamic line 1 follows Auto). Parity no divergence; six covs clean; cov1/3/5 screenshots identical to the previous build.
- PLAN_LAB (12) is never selected by any code; the lab is not reached by the coverage inputs (needs a Robot Master kill). Next: lab, password screen, Wily castle.

## Password screen: plan 23; sprites on BG lines in scene plans (2026-12-15)
- Password screen: BG set 124 at $1100 -> gfxconv VARIANTS (23, $FFFE, 124, $1100); `scene_plan.py --obj=1 23 ...` from SNES snapshots of the default grid and a grid with every face (input: title -> PASS WORD, then SNES Y cycles a cell; on the Genesis mdrun 'b' does it). The faces use OBJ palettes 0-4 (Mega Man 1).
- `scene_plan.py --obj=W`: the non-Mega-Man sprite palettes' pixel colours are fitted into lines 2-3 with the BG. Runtime: `GenObjSceneLine` (objrecolor.asm, plans >= PLAN_SHOP only) tries lines 2 and 3 besides shared line 1 for each recoloured palette and keeps the lowest GenObjLutLW error. Shop re-planned with `--mm=0 --prio --obj=1` (Eddie red, reels orange).
- Parity no divergence; six covs clean; cov1/3/5 stage screenshots identical to before.
- Old hand-made plan 10 is still used by the title (unit116) until the password set loads.
- Intro (In the year 20XX story): done, see the next section.

## Intro story: plans 24-29 (2026-12-15)
- `tools/intro_plan.py SNAPDIR` (SNES dumps every 50 frames: `tools/snes.sh -f 9000 -i in.txt -every 50 DIR`, in.txt = start at 300 and 390, nothing more) writes plans 24-29 with `scene_plan.py`, Mega Man OBJ palette 0 (GEN_MMPAL 0). Scenes and tile sets (SNES frames): 24 Wily + globe (950-1350), 25 ship (1350-1900), 26 trial (1900-2350), 29 newspaper (2350-2650), all BG set 155; 27 Wily's lab / capsules / robots launch (3100-5650, set 161); 28 burning city (6150-7650, set 167). The "In the year" / "But..." text screens (set 132) stay on PLAN_TITLE.
- Plans of one tile set share the tile -> line union (a tile belongs to one scene). gfxconv VARIANTS: set 155 -> 24, 161 -> 27, 167 -> 28 recolour tiles; `dest None` entries are plan switches only (map set 158 -> 25, 159 -> 26: the record is the set's own GenSetTable record).
- `scene_plan.py --exact=P:L[,P:L]`: SNES BG palette P on line L slot for slot (identity remap, live colours). Lab: palette 2 (all the scene art; it changes per scene) on line 2. Trial/newspaper: the newspaper photo reuses 45 trial tiles (crowd, Wily's face) with palette 2 where the trial has palette 3, so trial 3 -> line 2 and newspaper 2 -> line 2 (identity in both); trial also 4 -> line 0, its OBJ palette 0 sprites on line 1 (GEN_MMPAL 7). `layers=1`: the trial is fitted on BG1 only.
- GenWindowPrepare: intro plans switch 26 <-> 29 on TM $16 (BG1 off = newspaper); newspaper window $9280 (whole screen) hides plane A like TM; any intro plan with $DF != 2 goes back to PLAN_TITLE (intro over or skipped). Captions: intro plans skip the dialogue box and use the plan window $9294 (rows 20-27).
- Fixed-colour maths (camera flashes, trial tint) now also with $C5 set for plans >= PLAN_INTRO; CRAM entry 0 (backdrop = letterbox) is kept.
- Checks: parity no divergence; six covs TRAP 0 / satbad 0; cov1/3/5 stage screenshots identical; title after the intro identical to the boot title.
- Open: (1) the SNES camera-flash sprites in the trial are not drawn on the Genesis (no OAM entries; also before this change). (2) sprites crossing the picture's bottom edge show over the captions (SNES masks them with a window; Genesis would need opaque high-priority window cells). (3) the trial crowd is grey-brown, the SNES shows it browner.

## Speed: cache-hit loop, palette key (2026-12-16)
- rcache.asm GenMetaWalkF_hl: band table biased once before the loop (`lea -112*16(a5),a0`), so each entry indexes it with the Genesis y directly (no subi/lea per entry). objrecolor.asm GenPalSum (OBJ palette cache key for GenObjSharedL1) sums 16 colour words instead of 32 bytes.
- Busy per tick 137.1k -> 136.1k; 204 ticks per 300 frames (was 201). Parity no divergence; six covs TRAP 0 / satbad 0; cov1/3/5 screenshots identical.
- Tick lengths in the perf section (frames 900-1200 of in_play): 115 ticks of 1 frame, 80 of 2, 8 of 3. Rendering is ~80k of the 136k (sprite pipeline ~47k), game logic ~55k (block lookup CODE_C1070E family ~10k). Remaining wins in single routines are ~1k each; see the frameskip question below.
- Open decision for the owner: skip the sprite build (fused walk + SAT) on ticks that run late, so the game logic keeps 60 ticks/s and sprites update at 30 Hz in heavy scenes. Not done.

## Speed: native hot paths in translated code (2026-12-16, owner's permission)
- unit117 CODE_C106DE (block probe at object + ($27,x , $28,x), via C106CE/C106D4): native fast path that builds X/Y bytewise with ADDX (no byte-swap rotates, no re-reads of $00-$03) and joins the original code at the new label CODE_C1070E_map. Same RAM ($00-$05, $0C-$0F) and registers. Direct entries C106EB/C10703/C1070E keep the original code.
- unit107 CODE_C02AA7 (16x16 block -> 4 tile words into the ($18)/($1C) VRAM-update buffers while scrolling): native loop with the pointers in registers and 2-byte copies; final $02/$0E/$18/$1C and A/X/Y as before (d5-d7/a2-a3 saved).
- unit112 CODE_C03EE0: object X/Y minus camera with SUB/SUBX on bytes.
- Busy per tick 136.1k -> 132.2k; 209 ticks per 300 frames (was 204). Parity no divergence; six covs TRAP 0 / satbad 0; cov1/3/5 screenshots identical; stages 1/5/9/C at 1500/2500 frames: same scenes (1/5 differ only by timing, the faster ROM is further along).
- Next candidates (k cycles/tick): the object-class runners in unit139 (C3074A/C30770/C307FD/C30819/C30886/C308B4, ~4.6 together: per-slot TCD/TDC and width masks), C1044D 1.2, C0093E 1.0, C105F0 1.0, C03C9E 0.8, C021A3 0.7, C0243A 0.6.

## Translucent water: palette split (2026-12-16, owner's choice over a checkerboard)
- SNES: Burst Man (stage 7) water is BG3 (mode 1 with BG3 priority, in front of all layers and sprites), half-added to the subscreen (CGWSEL $02, CGADSUB $74). The 32x64 BG3 map has rows 32-34 as the wavy surface and rows 35-63 as solid colour 2 of palette 4 (CGRAM 18), so the top of the water is screen line 256 - (BG3 V scroll + 1). The level moves (V scroll $3A-$B6 seen). Before this change the Genesis showed no water at all.
- Checkerboard rejected (mock-up compared with the owner): the only free layer is the window plane, which replaces plane A, so the submerged platforms/walls would disappear; sprites would cost the per-line sprite budget.
- `src/water.asm`: below the waterline every CRAM colour becomes (colour + water)/2 (3-bit channels), except backdrop colour 0 and line 3 colour 15 (black screen borders).
  - GenWaterPrep (end of GenPalPrepare, main loop): stage 7 or $C, $DF = 6, TM BG3, CGADSUB half+BG3, CGWSEL subscreen, $C6 BG3 priority, full brightness -> GEN_WATY (line; 0 = whole screen; -1 = none) and GEN_WATC. GEN_BG3SC does not follow the SNES $2109 in these stages, so it is not checked.
  - GenWaterNrm (after the CRAM DMA in GenPalUpload): copy of the uploaded colours to GEN_CRAMNRM; tint and restores use it, never GEN_CRAMBUF (the main loop may be rewriting it during a lag frame).
  - GenWaterVbl (CODE_C0040A, every v-blank, lag frames too): builds GEN_CRAMWAT in v-blank only, writes the tint for a whole-screen water, otherwise restores normal colours if the H-int tinted CRAM.
  - GenHIntArm (end of GenSatDma) replaces the old H-int setup and schedules up to 4 fires: the sprite table split and the water line. Register 10 written in a handler only applies one fire later, so two events a < b use fires at F = (a-1)/2 and 2F that only reprogram the counter. Events within 3 lines share one fire at the sprite line. A handler acts only once the beam has reached its line (never early). HInt reads the fire list (GEN_HON/GEN_HSTEP/GEN_HFIRE).
  - RAM: GENRAM+$23E6-$23FF; GEN_CRAMNRM/GEN_CRAMWAT at $7F:DF00-$DFFF (rcache region 1 now ends at $DF00).
- Checks: parity no divergence; six covs TRAP 0 / satbad 0; cov1/3/5 screenshots identical. Burst Man cp1 frames 1300-1850 (every 5) against a no-water build: game identical, every frame pixel-identical above the waterline (also in frames with sprite split at line 88 and water at 196, i.e. the 4-fire chain); below it every pixel is the tint of the same pixel, with a 3-4 line transition at the line (CRAM is written during the display; on real hardware those lines may show CRAM dots).
- Not verified: Wily stage C (same water engine) — its water stayed off-screen in cp1-3 at frames 1000-2200, nothing changed there. The surface highlights (BG3 colours 1/3) are not drawn.

## Dr. Light's lab and weapon get: plans 12/30, layer hide, debug entry (2026-12-16)
- Found: the lab and the weapon get ran on the title plan (11; the old hand plan 12 was never selected), and the Genesis drew BG1 and BG2 although the SNES TM turns one off (lab TM $16: BG1 off; weapon get TM $15: BG2 off), so the portrait overlapped the lab.
- Layer hide (`GenScroll`, video.asm): on `$DF` = 6, BG mode 1, non-stage plans (no GEN_DYNOBJ) or plans 12/30, when exactly one of BG1/BG2 is on, the hidden plane's name table register points at the other plane's map ($8238 / $8406) with the same scroll: the same pixels drawn twice, the hidden map kept in VRAM. Pause menu (TM $03) is not affected.
- Plans: `tools/lab_plan.py SNAPDIR` (SNES dumps of a stage clear, command in its docstring) runs `scene_plan.py --obj=1` on the TM $16 frames (plan 12, lab) and the TM $15 frames (plan 30, weapon get, window $9280 = BG3 whole screen). Both scenes use BG tile set 142 at $1100: gfxconv VARIANTS (12, $FFFE, 142, $1100); one joined tile table, plan 30 uses plan 12's (`alias` in gfxconv). Plan 12 is a dynamic-sprite plan with `GenObjSceneLine` (as plans >= 22). `GenWindowPrepare` switches 12 <-> 30 on TM $15; entering 30 sets `GEN_WINCLR` (GENRAM+$23EF): `GenWindow` clears window rows 0-27, columns 4-35 (the lab's bubble and text box).
- Follow-up fixes (same day, after owner review "still looks wrong", "text illegible on the intro and weapon get"):
  - `scene_plan.py`: solid tiles 0-15 get one unit per SNES palette they are used with (key `SOL + p*16 + t`); before, only the most common palette had an entry and the others fell back to the palette's line (black squares in the lab).
  - `scene_plan.py --textpal` (`textpal=` in `main`): line 3 slots 1-3 show BG3 palette P (CGRAM 4P+1..3). The weapon get and the intro captions use BG3 palette 1 (CGRAM 5-7); palette 0 there made the text dark and dotted. Intro plans 24-29 regenerated with `textpal=1`.
  - `scene_plan.py` mm=None: no Mega Man line, line 0 all BG colours (empty-line cost guard added).
  - Lab plan 12: Mega Man is OBJ palette 4 (Dr. Light 5): `mm=4`, GEN_MMPAL 4 in GenSetPlan.
  - Weapon get plan 30: static (no GEN_DYNOBJ), line 0 BG, line 1 = OBJ palette 7 slot for slot (the MEGA MAN VII logo sprites), line 3 slot 14 text-box white as the planner assumes.
  - Maps are converted when their set loads, with the plan active then: sets 181 (BG1 portrait map) and 143 (BG2 lab map) are switch-only VARIANTS to plan 12, so they are converted with the joined tile table; the solid-tile tables of 12 and 30 are joined too (lab BG2 uses palettes 0, 2-5, portrait BG1 0, 6, 7).
- Known differences: the lab text stays in the bottom box (SNES: white bubble at the top); the weapon get backdrop is black (SNES: black-to-blue HDMA gradient). Shop (22) and password (23) were re-planned with the new scene_plan.py and rejected: their text uses BG3 palette 0 (shop) or none (password), so --textpal changes nothing; the shop gained 2 solid-tile entries with no visible effect but its slot-machine reels turned white (SNES and the old plan: orange); the password plan gained nothing. Both keep their old plans.
- Debug ROM: stages 1-8 have a "LIGHT LAB - WEAPON GET" entry after BOSS (Down past the boss); it starts the stage and sets `$E0` = 4 (stage clear: lab, weapon get, password).
- Post-stage password faces (not fixed): up to 16 portraits in 6 SNES OBJ palettes (51 colours) share about 15-20 Genesis colours, so the fit depends on which faces are shown; a fix needs per-row palette changes (H-int) or a new layout.
- Checked: parity no divergence, six covs TRAP 0 / satbad 0, cov1/3/5 screenshots identical.

## Stage colours: joint enemy+BG line 1 tried, not adopted (2026-12-16)
- Question: can stage BG colours improve? Findings: tiles drawn with more than one palette are rare
  (0% on most stages, 4.4% stage 4, 3.4% stage A), so per-tile/per-section tables would barely help.
  The limit is the colour budget (Junk Man cp0: 47 distinct SNES colours on screen vs ~37 on the Genesis).
- Tried: line 1 (the fixed enemy line) chosen jointly from enemy and BG pixels. `tools/objline.py` env
  `BGW` (BG weight relative to sprites, default 0 = unchanged); `tools/tileplan.py` env `OBJLINE`
  (path of the objline file, default build/plans/objline<N>.asm). Both default off: ROM unchanged.
- Results at BGW 0.25 (BGW 0.5/1.0 gave no more BG gain and cost more sprite accuracy; 0.1 gave none),
  static/animated BG mean error, base -> joint, and enemy sprite exact %:
  only Junk Man (plan 6) is a clear win on the numbers (static 0.86 -> 0.51, sprites 99.0 -> 97.8%).
  Plans 3, 5, 7, 14, 18, 20 gain less on BG than they lose on sprites; 4, 15, 16, 21 get worse; 13, 17, 19 ~equal.
- Junk Man in-game check (cp0-2 vs SNES): floor stripe closer, trucks still not green, but the cp0 crusher
  window gets an orange blotch and the cp2 boss-room purple pipes turn grey. Not adopted.
- Baseline re-runs (stage's ANIM settings from the re-plan section) reproduce the committed plans byte for byte.

## Speed: sprite frameskip (2026-12-17, owner's choice)
- Owner chose the open "skip the sprite build on late ticks" option. `GenSprTick` (fuse.asm, called from
  CODE_C000D3 in place of GenSprites): if the beam is already on line `SPRSKIP_LINE` (150, macros.asm) to 223
  when the tick reaches the sprite conversion, GenSprites is skipped and the last sprite table stays on
  screen; never two ticks in a row (GEN_FLAGS bit 7). Render only: game state is untouched (parity no
  divergence). The fused list built in a skipped tick is still converted by the next tick if it builds none.
- perf.sh 207 -> 218 ticks/300 frames (threshold 120: 219, 170: 214, 190: 207; skipping every other tick
  regardless: 221; no GenSprites at all: 244). Most of the tick is before the conversion (game logic ~55k,
  fused walker ~28k), so this lever is limited; full speed needs the walker cost cut as well.
- Not caught by the usual checks: covs and rendercmp run overclocked, where no tick is late. Checked at
  normal speed: Shade Man cp0 frames 1700-1711 and the intro highway 1040-1051, no garbled sprites.
- Checks: parity no divergence; six covs TRAP 0 / satbad 0.
- Cov screenshots at frame 1500 (intro highway, overclocked) now show the sprites one tick old: a skip
  fires there even at 400% (background identical, nothing garbled). Reference shots updated.

## Shade Man's castle overlay: palette split (2026-12-17)
- SNES (stage 6, cp2 castle/boss room): CGWSEL $02, CGADSUB $7F, TM $17, TS $15. BG2 is a screen-fixed
  (V scroll 0) dark gradient over lines 16-93 (black, then greys up to ~(114,80,114)); the main screen is
  half-added to a subscreen without BG2, so there the room shows darkened; elsewhere main = subscreen
  (no visible change). The Genesis drew BG2 opaque: a black band over the top of the room.
- Now (water.asm GenShadeMode, used by GenScroll and GenWaterPrep): plane B shows plane A's map
  (hidden), and the water machinery runs inverted: from the top of the screen down to SHADE_LINE (94)
  every colour is (c + SHADE_TINT)/2 (one colour for the whole gradient), normal colours below (H-int).
  GEN_WATC bit 15 marks the inverted mode. Line 2's HUD colours (SNES source >= $80) stay untinted.
- Trade-off (owner may want it changed): stage palette lines are shared (line 0 = Mega Man's OBJ palette,
  line 1 = the fixed enemy line, both also used by the room), so Mega Man / Shade Man also darken while
  in the top band (the SNES keeps sprites bright), and the frame border's top rows (0-15) are tinted.
  Mean pixel error vs SNES in lines 16-93: old 20.6, plane hidden only 15.8, BG-only slots tinted 13.7,
  this 10.1 (the unchanged lower room: 15.2).
- Checks: parity no divergence; six covs TRAP 0 / satbad 0; cov1/3/5 shots unchanged by this change;
  perf 218/300.

## Speech bubbles at the top (2026-12-17)
- SNES dialogues on the intro highway, the Wily stages and in Dr. Light's lab are a white bubble at the
  top: fixed colour (white, ramping as it opens) added inside the colour window (CGWSEL bits 4-5 = 1,
  CGADSUB add with backdrop). The Genesis showed the text box at the bottom (rows 20-27).
- `GenBubbleUp` (textbox.asm): Z when that maths setup is on; GenWindowPrepare then uses the top box
  (rows 0-7, GEN_BOXUP), as already done for Auto's shop. The colour is not checked (it ramps).
  The box is a full-width rectangle, not the SNES rounded bubble; the health bar sprite draws over its
  left edge on the intro highway.
- Checks: parity no divergence; six covs TRAP 0 / satbad 0; cov1/3/5 shots unchanged. Lab checked on the
  debug ROM (box at the top, the lab floor now visible), intro highway cp0 frames 1350/1650.

## Boss intro screen (2026-12-17)
- Before: after choosing a boss the Genesis showed the stage-select grid behind a light-blue band; the SNES shows a navy band over a scrolling starfield.
- `GenScroll4` (video.asm, stage select $DF=4): BG1 off -> plane A shows plane B's map (Wave 1 hides BG1 here; the old drop of plane-A map writes in `GenQueueEntry` / `GenPrep0500` is removed). Per-line hscroll ($8B03, 224 lines at $FC00) when an HDMA slot has mode $02 -> BG1HOFS from a bank-0 table (band wipe) or mode $42 -> BG2HOFS from DATA_809365 (star speeds; copy in `GenStarHdma`). BG2 32x64 flag (GEN_FLAGS bit 6, set in unit159 at $2108=$5A, cleared in unit160 at $59): V bit 8 -> plane B H + 256.
- `GenStarMirror` (CODE_C035CA, after `GenSetPlan(PLAN_STAGE)`; unit160 no longer clears plane B there): copies plane B columns 32-63 to 0-31 (no grid on the wrapped half); in plane A columns 32-63 moves the navy solid tile (tile 3 on line 0, from plan 9) to line 3; sets slot sources line 2 = CGRAM $40-$4F (BG palette 4: stars, band edges), line 3 = $10-$1F with slot 3 = $1B (navy). Lines 0-1 stay plan 2's (boss sprites). The next `GenSetPlan` (stage load) restores the plan.
- Checks: Freeze Man intro matches the SNES in colour and motion (band, stars, text); parity no divergence; covs 1-6 TRAP 0 / satbad 0; cov 1/3/5 shots identical; perf 218 unchanged.
- Wipe over the grid (same day): plan 9 stays on through the wipe; `GenBandNavy` (CODE_C035CA) moves the band's navy tile to line 3 and shows $1B in line 3 slot 3 (a cursor slot; no cursor then). `GenSetPlan(PLAN_STAGE)` + `GenStarMirror` moved to CODE_C036A9 (stars on, white flash). `GenScroll4` scans the HDMA slot flags instead of $C7 and reads the band table at $098A (the NMI copies it to $094A before that frame shows): no BG1 portrait flash on the wipe's first frame.
- Checked: Wave 1 Freeze Man and Wave 2 (pokes $0B7A/$0B7B) Freeze Man and Spring Man intros against the SNES; parity no divergence; covs 1-6 TRAP 0 / satbad 0; cov 1/3/5 shots identical; perf 218.
- Known difference: while the boss walks in over the grid (~15 frames before the flash) its sprite has plan 9 colours (dark/red).
