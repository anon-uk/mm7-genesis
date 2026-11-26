# unit597 notes

- Entry widths: the stub entry points are enemy/boss handlers reached through pointer tables (AI state tables) or JSR/JMP from A8 X8 code; where the shard has no [A..]/[X..] annotation the entry is taken as A8 X8, and widths follow REP/SEP from there. Jump tables are `DATA_xxxx_68k: dc.l` copies of the original `dw` tables (offset = X*2).
- **CODE_C2CA07**: BVC at the start of a label: V is bit 6 of $17 (BIT.b $17 at C2C9EC just before the BPL that jumps here); re-tested with `btst #6,$17(a5)`.
- C2C88C: ADC.w #$0080 carry-in taken as constant 0 by analysis
