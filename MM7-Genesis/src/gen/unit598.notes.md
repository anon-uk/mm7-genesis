# unit598 notes

- Entry widths: the stub entry points are enemy/boss handlers reached through pointer tables (AI state tables) or JSR/JMP from A8 X8 code; where the shard has no [A..]/[X..] annotation the entry is taken as A8 X8, and widths follow REP/SEP from there. Jump tables are `DATA_xxxx_68k: dc.l` copies of the original `dw` tables (offset = X*2).
- **CODE_C2CC96**: PLA : PLA (A8) -> `addq.l #4, sp` (drop the JSR return, then RTS returns to the caller of the caller).
- C2CB1A: BCS.b CODE_C2CB21 flag C saved via d7 across ['STA']
