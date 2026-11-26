# unit669 notes (c3a)
- All routines: entry widths not annotated (not run); assumed A8 X8 (D=current object), except CODE_C31670/C31708 (X16, Y = other object pointer; TYX = move.w d2,d1) and CODE_C3196F (A16 X16, x = new object).
- CODE_C31670..C31788, C3171B: object pointers (x/Y) assumed even so word fields at even offsets use word access; odd fields ($05) use byte moves.
- CODE_C316D9/C31737/C317AE: `STA.l $7FEEFE`, `LDA.l $7FEE00/$7FEF00` -> (SRAM7F+...).l word access (even addresses).
- CODE_C31AA1: `LDX.b $38` (X16) then `SEP #$10` truncates x to 8 bits (faithful: andi.w #$00FF,d1).
- CODE_C31AC8: `INC.b $08` in A16 = 16-bit increment of LE word (LDW/addq/STW).
- CODE_C31AE3: JSR (DATA_C31B21,x) -> DATA_C31B21_68k table (targets CODE_C31B37.. become stubs).
- No ADC/SBC without CLC/SEC in this unit.
