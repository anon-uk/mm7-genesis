# unit831 notes (CODE_D8B13E..CODE_D8B9DE)

- Object code, D = a5. Widths: several routines run A16 X16 (B3DF, B489, B52F, B625, B6C6 part, B753 start, B786 part).
- CODE_D8B6C6: `SBC.w $1DC5` carry is SET: preceding `CMP #$0002 / BNE` fell through (A==2 => C=1); INC/LDX/LDA/TRB do not touch C. Used plain `sub.w`.
- CODE_D8B6C6: SNES divide: `AND #$00FF / XBA / STA DividendLo` -> HW_4204 high byte = value (low byte of dividend $4204 = 0, $4205 = value); HwDiv then `move.w HW_4214,d0` (big-endian word = numeric quotient). Please check HW_4204 byte order against helpers.asm (I used `move.b d0,(HW_4204).l` for the high byte, `clr.b (HW_4204+1).l` for the low).
- CODE_D8B786: `ADC.b #$2A` after C1023D: carry is CLEAR (CMP #$0040 / BCS not taken; C1023D does PHP/PLP so C survives). Implemented as `addi.b #$2A`.
- CODE_D8B489: `INC.w $0000,x` in A16 is a 16-bit INC; implemented with a carry into the second byte (slot flag was 0 anyway).
- CODE_D8B5CE `INC.b $3A` right after `STZ.b $3A` (A16) -> plain `addq.b`.
- CODE_D8B8A7 `INC.b $3A` twice in A16 -> `addq.b #2` (state byte is small; no wrap handled).
- CODE_D8B753: SEP #$30 emitted before the CMP/BCS so the `andi` does not clobber C.
- JSL C108C5 / C1083B: callee does REP #$31 and returns with X16 (slot in d1); no PHP/PLP.
- Jump-table targets left unported: DATA_D8B1A1 (B1BB, B1C6, B1C3, B1F3, B201, B24A, B2CD, B31C, B378, B3A1, B3C6, plus AE50/AE69), DATA_D8B84F (B0AC, B11A). B857/B8A7/B8A0 are translated here.
- Left as jsr: D8B956, D8B8F6, D8B913, D8BA3F, D8BA6B, D8B9C1.
- CODE_D8B15A / PLA PLA RTL -> `addq.l #4,sp / rts`.
