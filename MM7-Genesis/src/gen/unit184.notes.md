# unit184 notes

- Jump tables populated from `../MM7-Disasm/MM7/Routine_Macros_MM7.asm`:
  - `DATA_C2296F_68k`: `CODE_C22986`, `CODE_C22A11`, `CODE_C22A31`, `CODE_C22A36`, `CODE_C22979`.
  - `DATA_C22D86_68k`: `CODE_C22D8E`, `CODE_C22DB6`, `CODE_C22E0E`, `CODE_C22E62`.
  - `DATA_C24066_68k`: `CODE_C243DE`, `CODE_C24411`, `CODE_C2442D`.
- `CODE_C22A60`: included local exit `CODE_C22A99` (`PLP / SEC / RTS`, not run in trace, not in any other unit) from `../MM7-Disasm/MM7/Routine_Macros_MM7.asm`. Preserved carry from `CODE_C30371` across `PLX` (`move sr, d7 / move.w (sp)+, d1 / move d7, ccr`).
- `CODE_C23033`: returns SNES carry polarity (`A >= M` -> C=1, `A < M` -> C=0) in 68k C and X (`ori #$11, ccr` / `andi #$EE, ccr`).
- `CODE_C23F14`: branches to `CODE_C23F5A`, `CODE_C23F4C`, `CODE_C23F48` in `unit185` via inverted branch + `jmp`.
- `CODE_C22D8E`: `LDA.w #DATA_80AABD` loads 16-bit SNES offset `$AABD` into odd DP `$23/$24`.
