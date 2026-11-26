# unit453.notes.md (CODE_C11B85..CODE_C11E72)

- `CODE_C11C0A`: `$1DE1` is an odd address; loaded via `LDWB`. `tst.w d0` emitted after `STW` before `bmi`/`bpl` because `STW`'s trailing `ror.w #8` modifies N/Z.
- `CODE_C11DBC`: `DATA_C11DC5_68k` dispatches into `CODE_C11E73` (in `unit454.asm`).
- `CODE_C11DD6`: Odd `$05(a5)` loaded via `LDWB`.
