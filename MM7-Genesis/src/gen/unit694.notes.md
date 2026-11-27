# unit694 notes
- CODE_C32951/C329CD: after CODE_C108C5, X stays 16-bit until the final SEP #$30 (andi d1/d2). Stores use `off(a0,d1.w)` with STWB (odd offsets).
- CODE_C32981, C329FA: ADC without CLC; carry comes from `REP #$21` (clear) so plain `add`.
- CODE_C32A6A: returns the carry/Z/N of the last `ADC.w #8` (saved with `move sr`); unit681 callers assume carry clear and do not test it.
- CODE_C3363B: `ADC.w $0000` after two ASLs, carry is 0 ($38 < $1A). Y = $BB62+5*n is used as an unsigned offset into ROM $80:BB62 (SNESROM+Y) because d2.w would sign-extend.
- CODE_C32A38: BMI after CMP uses the 68k N flag (same as 65816 N).
- CODE_C32A11 return A=0/1; Z comes from the final LDA.
