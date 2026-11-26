# unit865 notes (`CODE_D8C865..CODE_D8CAA9`)

- Object-slot boss/sub-object routines (`D` in `a5`, `DB = $80`, `A8 X8` unless switched).
- `CODE_D8C908`, `CODE_D8C99E`: preserved Z flag across `SEP #$10`.
- `CODE_D8CAA9`: inverted `BCC CODE_D8CACC` to `bcs.s` + `jmp CODE_D8CACC` (cross-unit branch to `unit866`).
- No direct hardware register accesses.
