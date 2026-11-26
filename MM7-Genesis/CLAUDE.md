# MM7 Genesis port — instructions for AI agents

**Several agents work on this repo: read `../AGENTS.md` (sync, branch and unit-number rules) before anything else.**
Read `HANDOFF.md` first (status, decisions, todo), then `PORTING.md` and
`docs/TRANSLATION_GUIDE.md`. Keep `HANDOFF.md` current with every change.

## How porting is done (owner's rule, 2026-11-26)
- **One orchestrator, several workers.** The orchestrator (the main session)
  splits the work, hands each worker a self-contained task, reviews every
  worker's output, and sends back exact corrections when something is off.
  Workers never integrate their own work.
- **Workers run on Sonnet. At most 4 workers at a time.** The number of
  workers follows the workload, but never more than 4 in parallel.
- **Worker task:** translate the assigned routines from the annotated source
  (`build/work_all/shard_*.txt`, or `build/workN/unitNNN.txt`) into new
  `src/gen/unitNNN.asm` + `unitNNN.notes.md` files, following
  `docs/TRANSLATION_GUIDE.md`, until `tools/check_unit.sh` passes. Workers do
  not edit any other file, do not touch `src/gen/accepted.txt`, and do not
  commit.
- **Orchestrator review before integration:** spot-check the translation
  against the 65816 source (flags/carry, widths, little-endian word access,
  stack balance, register conventions), check no label is defined twice,
  then add the units to `accepted.txt`, `./build.sh`, and run:
  - parity: `OC=400 TRIGGER=DF:6,AD:F PLAY=build/run/in_play_t.txt TICKS=D1 python3 tools/syncdiff.py 2200 build/run/in_start.txt`
    (must print `no divergence`);
  - coverage: the six 30,000-frame `build/run/in_covN_r.txt.gen` runs must end
    with `TRAP_ADDR` (RAM offset `0x4D90`) = 0 (see HANDOFF §4).
  Any regression goes back to the worker that wrote the unit.

## Environment
- macOS: tools in `tools/bin`. Linux (cloud sessions): run
  `tools/setup_linux.sh` once; it builds `tools/bin-linux` (git-ignored), which
  `build.sh` and the test scripts pick automatically on Linux.
- The SNES ROM and disassembly are in `../MM7-Disasm`.
