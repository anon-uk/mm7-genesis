# unit182 notes

- Jump tables populated from `../MM7-Disasm/MM7/Routine_Macros_MM7.asm`:
  - `DATA_C212C0_68k`: `CODE_C212C4`, `CODE_C21308`.
  - `DATA_C21739_68k`: `CODE_C2173D`, `CODE_C21760`.
- `CODE_C211FB` / `CODE_C213A5`: `CMP` followed by `ROL` (shifting SNES carry into bit 0) translated via `scc d4 / add.b d4, d4 / roxl.b #1, d0`.
- `CODE_C21287`: `LDA $18 / ASL / LDA $18 / ROR` is a signed arithmetic right shift by 1 (`asr.w #1, d0`).
- `CODE_C21333`: `BIT.b $13` in A16 mode tests bit 14 of the 16-bit LE word `($14 << 8) | $13`, i.e., bit 6 of `$14(a5)` (`btst #6, $14(a5)`). `TDC` translated as `move.w a5, d0 / subi.w #$8000, d0`.
