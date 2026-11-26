# unit179 notes

- `CODE_C20AB5` (`$C20AD0`): the disassembly mis-decoded bytes `29 F1 05 38` as `AND.w #$05F1 / SEC` (assuming A16), whereas in A8 mode this is `AND.b #$F1 / ORA.b $38` (restoring the boss palette bits from `$38(a5)`). Translated faithfully as `andi.b #$F1, d0 / or.b $38(a5), d0`.
- Jump tables populated from `../MM7-Disasm/MM7/Routine_Macros_MM7.asm`:
  - `DATA_C20A5E_68k`: `CODE_C20A64`, `CODE_C20A64`, `CODE_C20A98`.
  - `DATA_C20BF1_68k`: `CODE_C20C01`, `CODE_C20C83`, `CODE_C20D4F`, `CODE_C20E07`, `CODE_C20CA3`, `CODE_C20EB8`, `CODE_C20C61`, `CODE_C20F14`.
- `CODE_C20A64`: `LDA.w #DATA_80A7D9` loads 16-bit SNES offset `$A7D9` into odd DP `$23/$24`.
- `CODE_C20A98`: `STA.b $01` and `STZ.b $02` run in A16, writing `$01/$02` and clearing `$02/$03`.
