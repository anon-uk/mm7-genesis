# unit863 notes (`CODE_D8C33B..CODE_D8C59D`)

- Object-slot boss state routines (`D` in `a5`, `DB = $80`, `A8 X8` unless switched).
- `CODE_D8C355`, `CODE_D8C52A`, `CODE_D8C552`: preserved Z flag across `SEP #$10` via `tst.b d0`.
- `CODE_D8C431`: preserved carry from `CODE_C30371` across `SEP #$10` via `move sr, d7` / `move d7, ccr`.
- No direct hardware register accesses.
