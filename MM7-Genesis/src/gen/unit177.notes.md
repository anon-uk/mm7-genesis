# unit177 notes

- Jump tables populated from `../MM7-Disasm/MM7/Routine_Macros_MM7.asm`:
  - `DATA_C205B7_68k`: `CODE_C205BB`, `CODE_C205C9`.
  - `DATA_C2067B_68k`: `CODE_C2067F`, `CODE_C206FD`.
  - `DATA_C20726_68k`: `CODE_C2072C`, `CODE_C207BC`, `CODE_C208F6`.
  - `DATA_C2075D_68k`: `CODE_C20763`, `CODE_C20779`, `CODE_C207A4`.
  - `DATA_C207C1_68k`: `CODE_C207C9`, `CODE_C207F0`, `CODE_C207F7`, `CODE_C208B7`.
- `CODE_C205CD`: jumps to external `CODE_C205AD`.
- `CODE_C205FA`: returns carry in 68k C and X (`ori #$11, ccr` / `andi #$EE, ccr`).
- `CODE_C2067F`: `TDC` translated as `move.w a5, d0 / subi.w #$8000, d0` (since `a5 = W + D`, `W = $FFFF8000`). `LDA.w #DATA_80A763` loads 16-bit SNES address `$A763` into odd DP `$23/$24`.
