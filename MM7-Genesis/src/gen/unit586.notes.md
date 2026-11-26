# unit586 notes

- Entry widths: the stub entry points are enemy/boss handlers reached through pointer tables (AI state tables) or JSR/JMP from A8 X8 code; where the shard has no [A..]/[X..] annotation the entry is taken as A8 X8, and widths follow REP/SEP from there. Jump tables are `DATA_xxxx_68k: dc.l` copies of the original `dw` tables (offset = X*2).
- **CODE_C2AC04**: PLA : PLA (A8) drops the caller JSR return -> `addq.l #4, sp`, then jmp CODE_C2AA8B. Also done at C2C17D, C2CC96, C2F81D.
- **CODE_C2ABA6**: ADC without CLC after `ADC.w #$0000` (which cannot carry): carry-in taken as 0.
