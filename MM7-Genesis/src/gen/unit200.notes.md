# unit200 notes

- Clean translation of `CODE_C29478`..`CODE_C29709` (bank `$C2` boss/enemy AI).
- No direct hardware register accesses.
- `CODE_C29570`: `ADC.w $0002` after `JSR CODE_C27948` has no preceding `CLC`; translated as `add.w` (assuming C=0 from `CODE_C27948`).
- Jump tables `DATA_C2947D_68k`, `DATA_C29497_68k`, `DATA_C2952C_68k`, `DATA_C2958E_68k`, `DATA_C2960A_68k`, and `DATA_C29644_68k` constructed from `Routine_Macros_MM7.asm`.
