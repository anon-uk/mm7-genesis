# unit191 notes (`CODE_C27C05`..`CODE_C27E86`)

- `CODE_C27C18` / `CODE_C27D2B` / `CODE_C27E15`: jump tables `DATA_C27C1D_68k`, `DATA_C27D35_68k`, `DATA_C27E1A_68k` populated from `Routine_Macros_MM7.asm`.
- `CODE_C27C7A`: `ADC.w #$00B0` has no preceding `CLC`; uses `addx.w` with the live carry in X returned by `CODE_C28592`.
- `CODE_C27E45`: `JSL CODE_C1083B` returns X16 in `d1.w` and Z=0 when found; `TDC` translated as `move.w a5, d0 / subi.w #$8000, d0`. The SNES routine only executes `SEP #$20` (not `SEP #$30`) before `RTS`, so `d1.w` is left intact.
