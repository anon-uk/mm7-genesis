# unit181 notes

- Jump tables populated from `../MM7-Disasm/MM7/Routine_Macros_MM7.asm`:
  - `DATA_C20F87_68k`: `CODE_C20F93`, `CODE_C20FC1`, `CODE_C20FE5`, `CODE_C21031`, `CODE_C21031`, `CODE_C21031`.
  - `DATA_C210C1_68k`: `CODE_C210C7`, `CODE_C21115`, `CODE_C212BA`.
  - `DATA_C21134_68k`: `CODE_C21168`, `CODE_C211FB`, `CODE_C211FB`, `CODE_C21266`, `CODE_C21287`.
- `CODE_C20F58`: `TDC` translated as `move.w a5, d0 / subi.w #$8000, d0`.
- `CODE_C210C7`: `LDA.w #DATA_80A82C` loads 16-bit SNES offset `$A82C` into odd DP `$23/$24`.
- `CODE_C21168` / `CODE_C211C4`: `CMP` followed by `ROL` (shifting SNES carry into bit 0) translated via `scc d4 / add.b d4, d4 / roxl.b #1, d0` to match SNES carry polarity.
