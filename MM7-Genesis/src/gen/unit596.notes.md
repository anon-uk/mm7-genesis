# unit596 notes

- Entry widths: the stub entry points are enemy/boss handlers reached through pointer tables (AI state tables) or JSR/JMP from A8 X8 code; where the shard has no [A..]/[X..] annotation the entry is taken as A8 X8, and widths follow REP/SEP from there. Jump tables are `DATA_xxxx_68k: dc.l` copies of the original `dw` tables (offset = X*2).
- **CODE_C2C856**: SBC/ADC reached with carry cleared by REP #$21 (path through LDA/BMI): carry-in 0. SBC with C=0 is folded as `subi #imm+1` (C2C856, C2C882); ADC C=0 plain.
- C2C882: SBC.w #$007F with carry-in 0 folded into the immediate
