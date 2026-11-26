# unit668 notes
- CODE_C36587: ends with `PLA PLA` (A8) -> `addq.l #4,sp` then rts when CODE_C30371 returns carry set. Bit tests: TRB/BIT/TSB $13/$18 with A=$4000 translated to byte ops on $14 / $19 (bit 6 / bit 7 of the high bytes).
- CODE_C36526: INC.b $01 twice in A16 is a 16-bit increment of $01/$02 (carry into $02 kept). ADC N flag tested before STA (tst.w after STW).
- CODE_C36A86: leaves X16 (d1 = object pointer, high byte not cleared) on the CODE_C36AC0 path, as the original (no SEP #$10).
- CODE_C36F06: A16 AND #$000F; `ADC #DATA_80C80A` uses the 16-bit value $C80A.
- CODE_C36035: CLC before JSL CODE_C3054F becomes `andi #$EE,ccr`; C3054F returns C/Z in 68k flags (as other ported units).
- CODE_C3724D ends RTL with A8 (SEP is implicit); CODE_C36424/C36035 use C100F0 carry return convention.
- Tables DATA_C36608_68k etc: contiguous dw runs; real lengths unknown. DATA_C3686C has duplicate-looking entries C368FD/C368FE (as in ROM).
