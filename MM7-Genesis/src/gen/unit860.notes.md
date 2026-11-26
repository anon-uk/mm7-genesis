# unit860 notes (`CODE_D8BAB3..CODE_D8BD47`)

- All routines are object-slot handlers (`D` in `a5`, `DB = $80`, `A8 X8` unless switched by `REP`/`SEP`).
- `CODE_D8BBB7`, `CODE_D8BC3B`: preserved carry from `CODE_C30371` across `SEP #$10` (`andi.w #$00FF, d1/d2`) via `move sr, d7` / `move d7, ccr`.
- No direct hardware register accesses.
