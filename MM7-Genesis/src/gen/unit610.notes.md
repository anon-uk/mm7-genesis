# unit610 notes

- Entry widths: the stub entry points are enemy/boss handlers reached through pointer tables (AI state tables) or JSR/JMP from A8 X8 code; where the shard has no [A..]/[X..] annotation the entry is taken as A8 X8, and widths follow REP/SEP from there. Jump tables are `DATA_xxxx_68k: dc.l` copies of the original `dw` tables (offset = X*2).
- **CODE_C2F81D**: PLA : PLA (A8) -> `addq.l #4, sp`, then JSL C108EF / RTS.
- **CODE_C2F6B7**: ADC after four ASL of a value <= $FF: carry-in is 0.
- **CODE_C2F75A**: SBC after `CMP / BCC` not taken: carry-in 1 (plain sub). Same at C2F771. ADC at C2F830 follows `CMP / BCS` not taken: carry 0.
- **CODE_C2F7B7**: ADC.w #$0008 at the jump-table targets C2F7B3 / C2F7D4 has no CLC: the carry comes from whatever the caller loop (C2F744) left. Taken as 0. UNCERTAIN (not run).
- C2F74F: BCC.b CODE_C2F753 flag C saved via d7 across ['STA']
- C2F766: BCC.b CODE_C2F76A flag C saved via d7 across ['STA']
- C2F771: SBC.w #$0168 carry-in taken as constant 1 by analysis
- C2F7D8: ADC.w #$0008 carry-in taken as constant 0 by analysis
- C2F830: ADC.w #$003C carry-in taken as constant 0 by analysis
