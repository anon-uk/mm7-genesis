# unit209 notes

- `CODE_C30C39`..`CODE_C30DE1`: Player palette/velocity/wind-push helpers (DB = `$80`).
- `CODE_C30DB7` / `CODE_C30DBC`: 24-bit signed position offset addition (`$0C04..$0C06` += sign-extended 16-bit `$0000`). Preserves 16-bit add carry in 68k X flag across `STW`, `tst.b`, and `move.b #$FF, d0` (replacing `DEC` of 0) into `addx.b`. Returns SNES carry in C/X.
- `CODE_C33C28`..`CODE_C33D8D`: Floating enemy object (D = `$1A00` in `a5`, DB = `$80`).
- Added 68k jump tables `DATA_C33C2E_68k` and `DATA_C33CB2_68k` from `Routine_Macros_MM7.asm`.
- `CODE_C33C32`: `LDA.w #DATA_80BC22` stored as 16-bit SNES offset `#$BC22` into `$23(a5)`.
- No direct hardware register accesses in this unit.
