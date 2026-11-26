# unit185 notes

- Jump tables populated from `../MM7-Disasm/MM7/Routine_Macros_MM7.asm`:
  - `DATA_C2404E_68k`: `CODE_C2406C`, `CODE_C240B9`, `CODE_C240E6`, `CODE_C2410E`, `CODE_C2412F`, `CODE_C24145`, `CODE_C2415B`.
  - `DATA_C2405C_68k`: `CODE_C242BB`, `CODE_C242EA`, `CODE_C24314`, `CODE_C2433D`, `CODE_C2437B`.
- `CODE_C23F6D`: `BVS CODE_C23F14` branches to `unit184` via `btst #6, $0B(a5)` + `jmp`.
- `CODE_C2406C`: `LDA.w #DATA_80AC9C` loads 16-bit SNES offset `$AC9C` into odd DP `$23/$24`.
- `CODE_C2417A`: `BIT.b $13` in A16 mode tests bit 14 of `($14 << 8) | $13` = bit 6 of `$14(a5)`. `TDC` translated as `move.w a5, d0 / subi.w #$8000, d0`.
