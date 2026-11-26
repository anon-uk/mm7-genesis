# unit611 notes

- Entry widths: the stub entry points are enemy/boss handlers reached through pointer tables (AI state tables) or JSR/JMP from A8 X8 code; where the shard has no [A..]/[X..] annotation the entry is taken as A8 X8, and widths follow REP/SEP from there. Jump tables are `DATA_xxxx_68k: dc.l` copies of the original `dw` tables (offset = X*2).
- **CODE_C2F940**: Disassembly decodes C2F940 as `LDX.w #$2000 / STA.b [$FD] / BCC`, but the ROM bytes are `A2 00 20 87 FD 90 03` = LDX.b #$00 / JSR CODE_C2FD87 / BCC (X is 8-bit there). Translated from the real bytes.
- C2F8D8: CPY.b #$0C width annotation (16, 8) vs immediate suffix (using immediate)
