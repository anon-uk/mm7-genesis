# unit604 notes

- Entry widths: the stub entry points are enemy/boss handlers reached through pointer tables (AI state tables) or JSR/JMP from A8 X8 code; where the shard has no [A..]/[X..] annotation the entry is taken as A8 X8, and widths follow REP/SEP from there. Jump tables are `DATA_xxxx_68k: dc.l` copies of the original `dw` tables (offset = X*2).
- **CODE_C2E9E8**: CMP.w #$0400 at C2E9E8: its carry is still live at the ADC.w #$0040 at C2E9F5 (REP #$21 was before the CMP). Carry kept as `scc d6` after the cmp and turned into X with `neg.b d6` before an `addx.w` (d6 not touched in between).
