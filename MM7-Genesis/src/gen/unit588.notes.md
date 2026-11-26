# unit588 notes

- Entry widths: the stub entry points are enemy/boss handlers reached through pointer tables (AI state tables) or JSR/JMP from A8 X8 code; where the shard has no [A..]/[X..] annotation the entry is taken as A8 X8, and widths follow REP/SEP from there. Jump tables are `DATA_xxxx_68k: dc.l` copies of the original `dw` tables (offset = X*2).
- **CODE_C2B5D4**: callers disagree on entry widths [(16, 8), (16, 16)]; first taken (the routine does PHP/SEP/REP itself and does not use X in a width-dependent way).
- **CODE_C2B69D**: callers disagree on entry widths [(8, 8), (8, 16), (16, 8), (16, 16)]; first taken (the routine does PHP/SEP/REP itself and does not use X in a width-dependent way).
