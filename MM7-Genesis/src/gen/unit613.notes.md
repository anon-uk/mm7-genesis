# unit613 notes

- Entry widths: the stub entry points are enemy/boss handlers reached through pointer tables (AI state tables) or JSR/JMP from A8 X8 code; where the shard has no [A..]/[X..] annotation the entry is taken as A8 X8, and widths follow REP/SEP from there. Jump tables are `DATA_xxxx_68k: dc.l` copies of the original `dw` tables (offset = X*2).
- **CODE_C2FCD8**: BVS: V comes from different places depending on the jump into C2FCD6 (BIT.b $1B at C2FC76 on the main paths; unknown after the JSL at C2FCD2). Assumed bit 6 of $1B: `btst #6,$1B(a5)`. UNCERTAIN.
- **CODE_C2FDA8**: REP #$03 / SEP #$23 are used to return carry+zero: C2FDA8 returns C=0,Z=0 (`andi #$EA,ccr`), C2FDAB returns C=1,Z=1 (`ori #$15,ccr`).
- **CODE_C2FD3A**: callers disagree on entry widths [(8, 8), (8, 16)]; first taken (the routine does PHP/SEP/REP itself and does not use X in a width-dependent way).
- **CODE_C2FDAE**: callers disagree on entry widths [(8, 8), (8, 16)]; first taken (the routine does PHP/SEP/REP itself and does not use X in a width-dependent way).
