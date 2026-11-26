# unit406 notes
- CODE_C0470F returns carry (SEC/CLC) as 68k C+X (carry-return convention); C04703/C0492C use `bcs`.
- CODE_C048F9: `REP #$21` clears carry so SBC #$0007 subtracts 8 (subi.w #8).
- CODE_C04EC6/C04ECD: DB assumed $80. Y is a 16-bit pointer into bank $80 ROM (a4 = SNESROM, d2.l index, d2 high word cleared). Word access at X+$0601 / $0604 unknown alignment -> byte moves. STY.w $0002 uses X16 (REP #$10) so 16-bit store.
- CODE_C04ED8: `LDX.w $00CC` reads 16 bits ($CC,$CD) as in original.
- CODE_C04F08: `DEC.w $0000` done as 16-bit LE decrement.
- CODE_C0480E..: BIT #imm with multi-bit masks done via copy + andi.b.
- CODE_C050B9/C050DE: wrappers JSR C050BD/C050E2 + RTL -> jsr/rts.
