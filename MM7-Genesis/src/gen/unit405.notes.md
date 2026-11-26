# unit405 notes
- CODE_C0297E: D assumed = current object (a5); LDA.b $1F/$05 are odd addresses (LDWB), $08 even.
- CODE_C03120: `STY.b $04` under REP #$20: Y width assumed 8-bit (X8 caller); stores one byte.
- CODE_C03130/C03141: `STA.l $7EFFFD` -> (WRAM7E+$7FFD).l.
- CODE_C03410/C037F8/C03761: `PEA $0000/PLD` -> lea (W).w,a5, `PEA $1DC0/PLD` -> lea (W+$1DC0).w,a5 (object D hard-coded as $1DC0 by the original).
- CODE_C03410, C03761, C037A5: CODE_C0397E/C039A0 called with D=0 as in original (C03761 path calls C03D7B with D=object, as original).
- CODE_C037C5: `DEC.b $34` under A16 = 16-bit LE decrement (LDW/STW).
- CODE_C03902: DB=$7F via PEA/PLB, so `STA.w $7FC000,x` = SRAM7F+$C000+x, written as two byte stores (SRAM may be 16-bit wide on Genesis; byte access assumed OK).
- CODE_C0374B: `JSR (DATA_C03759,x)` then PHD/JSL C30740/PLD: PHD pushes a5 long.
- CODE_C03948/C03963 (RTL wrappers, not stubs) not translated.
