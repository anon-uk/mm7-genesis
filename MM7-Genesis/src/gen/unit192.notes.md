# unit192 notes (`CODE_C27E87`..`CODE_C280C8`)

- `CODE_C27E87` / `CODE_C27F06` / `CODE_C27F56` / `CODE_C28064`: jump tables `DATA_C27E8C_68k`, `DATA_C27F0B_68k`, `DATA_C27F5C_68k`, `DATA_C2806A_68k` populated from `Routine_Macros_MM7.asm`.
- `CODE_C27EA0` / `CODE_C2806E`: `TDC` translated as `move.w a5, d0 / subi.w #$8000, d0`.
- `CODE_C27FA2`: `LDX $3D` (odd, X16) uses `LDWB` followed by `tst.w d1` so `bpl.s` tests the 16-bit sign bit.
