# unit691 notes

- **CODE_C36D71**: `STX.b $32,y` (X16, DP indexed by Y) stores a word at D+$32+Y (byte stores through `lea $32(a5),a0`). `BIT.b $13` in A16 / `BVC`: V = bit 6 of $14 (`btst`). The ADC at C36D98 has C=0 (REP #$21). It returns with `LDA #$01` as the last flag-setting instruction; `SEP #$10` is emitted BEFORE the LDA so the returned Z is clear.
- **CODE_C36DC3**: hand written block C36DC3..C36E54: 16-bit divide by 6 (`$4204/$4206`) via `move.w d0,(HW_4204).l` / `jsr HwDiv` (d0 = divisor), quotient `$4214` read as `move.w (HW_4214).l,d0` (same pattern as unit176 CODE_C16D82). The STX $4206 loads d0 from d1 (A is reloaded before it is used again). `ADC.w $0005,y` carry-in is 0 (REP #$31). `BIT $13 / BVS` -> `btst #6,$14(a5)`.
- **CODE_C36E5D**: `JSR (DATA_C36E8D,x)`: table DATA_C36E8D_68k (C36E95, C36EC2, C36EC2, C36E95), X = 0/2/4/6 byte offset.
- **CODE_C370CE..C37111**: `BIT.b $0A` in A16: V = bit 6 of $0B. `TSB.b $14` in A16 with A = Y (0 or $40): `or.w` on the swapped word.
