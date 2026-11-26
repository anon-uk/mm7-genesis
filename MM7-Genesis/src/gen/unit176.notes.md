# unit176 notes

- `CODE_C16D30`: uses SNES hardware divider (`$4204-$4206` / `$4214-$4215`) via `HW_4204`, `HwDiv`, and `HW_4214`.
- Jump tables populated from `../MM7-Disasm/MM7/Routine_Macros_MM7.asm`:
  - `DATA_C16E2E_68k`: `CODE_C16E36`, `CODE_C16E63`, `CODE_C16E63`, `CODE_C16E36`.
  - `DATA_C204D3_68k`: `CODE_C204D7`, `CODE_C2051A`.
  - `DATA_C20524_68k`: `CODE_C2052C`, `CODE_C20572`, `CODE_C205B2`, `CODE_C205D8`.
  - `DATA_C20531_68k`: `CODE_C20535`, `CODE_C20550`.
- `CODE_C204D7`: `LDA.w #DATA_80A75A` loads the 16-bit SNES address `$A75A` into odd DP `$23/$24`.
- `CODE_C20535`: `BIT $14` followed by `LDA #$00C0 / BVS` translated with `btst #6, $14(a5)` after the load so 68k `move.w` does not clobber V.
