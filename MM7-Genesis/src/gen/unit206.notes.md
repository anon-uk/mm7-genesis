# unit206 notes

- `CODE_C2E5B9`..`CODE_C2EB90`: Cloud Man / boss AI states (D = `$19C0`, DB = `$80`).
- `CODE_C2E735`: Added `DATA_C2E73A_68k` 9-entry jump table from `Routine_Macros_MM7.asm`.
- `CODE_C2EB90`: Branches to `CODE_C2EB9A` (in `unit207`) via inverted branch + `jmp`. Returns Z=1 on direct `rts` (from `subq.b #1, d0`), Z=0 via `CODE_C2EB9A` (`move.b #$01, d0`).
- No direct hardware register accesses in this unit.
