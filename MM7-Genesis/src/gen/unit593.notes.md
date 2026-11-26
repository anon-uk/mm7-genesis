# unit593 notes

- Entry widths: the stub entry points are enemy/boss handlers reached through pointer tables (AI state tables) or JSR/JMP from A8 X8 code; where the shard has no [A..]/[X..] annotation the entry is taken as A8 X8, and widths follow REP/SEP from there. Jump tables are `DATA_xxxx_68k: dc.l` copies of the original `dw` tables (offset = X*2).
- **CODE_C2C17D**: PLA : PLA (A8) -> `addq.l #4, sp` (drops the JSR into the handler; falls into CODE_C2C17F).
- **CODE_C2C24F**: PLA : PLA in A16 pops 4 bytes. Assumed to drop TWO JSR frames (JSR (DATA_C2C14C,x) from CODE_C2C132 into C2C156, then JSR (DATA_C2C217,x) into C2C21F) -> `addq.l #8, sp`. If the caller structure differs this is wrong (not run).
