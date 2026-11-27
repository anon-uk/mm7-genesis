# unit835 notes
- CODE_D8A413: the disassembly decodes `LDA.b #$B8 / TSB.w $0585` while REP #$20 is active. ROM bytes at $D8A43B are `A9 B8 0C 85 05 A9 80 00 85 08`, so with M=0 the CPU runs `LDA #$0CB8 / STA $05`. Translated per the bytes (stores $B8,$0C at $05/$06). Not run in the reference playthrough.
- CODE_D8A331/37E/3A5/3B9/59E/5E0: `LDA #DATA_xxxxxx` stored to $23/$2C as the 16-bit low address; d0 left holding the 16-bit value as the SNES would.
- CODE_D8A3E3: `LDA.w $0014,x` with X16 read from low RAM via base W; X = pointer in $34.
- CODE_D8A46D / CODE_D8A53A: JSL C30312 / C302D0 are assumed to return carry in the carry-return convention (bcs/bcc same sense).
- CODE_D8A49F: BMI relies on N from `LDA $03` (BNE path) or from `INC $03` (fall-through); both give correct N on 68k.
- CODE_D8A4D5: AND #$02 uses the A returned by C10301 (assumed in d0.b).
- No ADC/SBC in this unit.
