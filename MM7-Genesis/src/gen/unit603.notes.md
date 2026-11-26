# unit603 notes

- Entry widths: the stub entry points are enemy/boss handlers reached through pointer tables (AI state tables) or JSR/JMP from A8 X8 code; where the shard has no [A..]/[X..] annotation the entry is taken as A8 X8, and widths follow REP/SEP from there. Jump tables are `DATA_xxxx_68k: dc.l` copies of the original `dw` tables (offset = X*2).
- C2E671: BVS.b CODE_C2E676 flag V saved via d7 across ['LDA', 'STZ', 'STZ', 'REP', 'STZ']
- C2E6DF: BVS.b CODE_C2E6E4 flag V saved via d7 across ['LDA', 'REP']
