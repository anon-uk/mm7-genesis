# unit864 notes (`CODE_D8C59E..CODE_D8C854`)

- Object-slot boss/sub-object routines (`D` in `a5`, `DB = $80`, `A8 X8` unless switched).
- `CODE_D8C5AC`: `TDC` computed via `move.l a5, d0 / subi.w #$8000, d0`.
- `CODE_D8C5E0`, `CODE_D8C638`: preserved Z flag across `SEP #$10`.
- `CODE_D8C72A`: `PHD`/`TCD`/`PLD` around `CODE_C302D0`; `movea.l (sp)+, a5` preserves CCR carry for `bcc`.
- No direct hardware register accesses.
