# unit609 notes

- Entry widths: the stub entry points are enemy/boss handlers reached through pointer tables (AI state tables) or JSR/JMP from A8 X8 code; where the shard has no [A..]/[X..] annotation the entry is taken as A8 X8, and widths follow REP/SEP from there. Jump tables are `DATA_xxxx_68k: dc.l` copies of the original `dw` tables (offset = X*2).
- **CODE_C2F5E0**: ADC.b $05 without CLC: carry is 0 on the success path of CODE_C1083B (C10886 does SEP #$22 after CPX/BCC or REP #$31): taken as 0.
