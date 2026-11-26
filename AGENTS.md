# Instructions for AI agents working in this repo

Several agents (Claude Code, Google Antigravity, others) work on this project.
Start with the [project map](MM7-Genesis/docs/project/README.md) and open the
guide for your task. For routine reviews, use the
[review quick reference](MM7-Genesis/docs/REVIEW_QUICK_REFERENCE.md). Consult the relevant sections of
`MM7-Genesis/HANDOFF.md`, `MM7-Genesis/CLAUDE.md`, and `MM7-Genesis/PORTING.md`
for project decisions, integration checks, and engine conventions. The project is a hand port of
Mega Man 7 (SNES) to the Sega Genesis in 68000 assembly; the SNES disassembly is
in `MM7-Disasm/`.

## Working together
1. **Sync before you start and before you push.** `git fetch` and merge what the
   other agents pushed. Never force-push, never rewrite history, never reset
   someone else's commits.
2. **Branches.** One branch per agent session. Do not push to another agent's
   branch. Claude's current branch: `claude/charming-curie-bffoc5`. Merge into
   the main line only when the owner asks.
3. **Claim before you create.** Translated routines live in `src/gen/unitNNN.asm`.
   Before using a unit number, check `src/gen/` and the claims table below. Claim a
   range by adding a row here (commit it first). An unclaimed number may already be
   in use on another branch.
4. **Never define a label twice.** Before defining any `CODE_xxxxxx` /
   `DATA_xxxx_68k` label, `grep -rn "^LABEL:" MM7-Genesis/src`. A clash breaks the
   build.
5. **Only integrate what passes.** A unit goes into `src/gen/accepted.txt` only after
   `tools/check_unit.sh` assembles it, `./build.sh` succeeds, and both checks in
   `CLAUDE.md` pass (RAM parity `no divergence`; the six `in_cov*` coverage runs end
   with `TRAP_ADDR = 0`). Files not in `accepted.txt` do not affect the ROM.
6. **Log every change in `MM7-Genesis/HANDOFF.md`** (status, decisions, todo), as the
   file says. Do not reopen a decision in its "Decisions" table without asking the owner.
7. **Don't commit** generated or machine-specific files: `tools/bin-linux/`,
   `build/run/*.ram`, `*.ramlog`, `__pycache__`. `build/mm7.bin` and `build/*.sym/lst`
   are committed; if two agents change them, rebuild after merging rather than hand-merging.
8. **Leave a clean tree.** Commit and push your work at every checkpoint so another
   agent never has to guess what state you left.

## Tools
- macOS: `MM7-Genesis/tools/bin`. Linux: run `MM7-Genesis/tools/setup_linux.sh`
  once; `build.sh` and the test scripts then use `tools/bin-linux` automatically.
- Windows or other: the same sources and patches are in `MM7-Genesis/tools/patches`
  and `tools/setup_linux.sh` documents the pinned upstream commits.

## Unit number claims
| Range | Owner | Purpose |
|---|---|---|
| `unit001`–`unit899` | Claude Code | Existing units + stub porting (see HANDOFF). Round-2 stubs still open: shards `c3b` (`unit752+`), `d8` (`unit828+`), `c1`/`c0` leftovers |
| `unit900`–`unit999` | unclaimed | Free for any other agent: claim a sub-range here first |
