# unit862 notes (`CODE_D8C065..CODE_D8C338`)

- Object-slot boss state routines (`D` in `a5`, `DB = $80`, `A8 X8` unless switched).
- `CODE_D8C173`: preserved Z flag across `SEP #$10` via `tst.b d0`.
- `CODE_D8C2BA`: preserved carry from `CODE_C30371` across `SEP #$10`; preserved literal `ORA #$FF00` after 6x `LSR` at `CODE_D8C2FC`.
- No direct hardware register accesses.
