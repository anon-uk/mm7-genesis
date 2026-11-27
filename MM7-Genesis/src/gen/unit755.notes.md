# unit755 notes (shard c3b, C3B1C4..C3B7DD)
- CODE_C3B3B4 (C3B3FE..C3B417): writes to $2131 (ColorMathSelect) and $2132 (FixedColorData) trapped with the SNES address (TRAP_ADDR $00C3B403 / $00C3B417) per the guide. Code after each trap is unreachable until the integrator handles it.
- TCD (C3B21C, C3B246, C3B262, C3B26F, C3B289): `move.w d0,d3 / andi.l #$FFFF,d3 / lea (W).w,a5 / adda.l d3,a5`; each paired with PHD/PLD (a5 pushed/popped as a long).
- CODE_C3B1C4: `REP #$20 / DEC.b $1A / SEP #$20 / BNE`: 16-bit DEC; Z comes from the DEC result (STW macro keeps it). `JSL CODE_C10893` allocator: A8, X16 on return; `STA.w $000A,x` etc. index with d1.w.
- CODE_C3B493 / C3B4A8: `LSR / ADC.w #imm` without CLC uses the carry out of the LSR (68k X after lsr) -> `lsr.w #1,d0 / addx.w`. In C3B4B7 every ADC has an explicit CLC; SBC has SEC.
- CODE_C3B450 `AND #$07` has no size suffix in the disassembly (8-bit, A8).
- CODE_C3B4EB: `LDX.b #$00 / STX.w $0BEF` in A16/X8 stores one byte.
- CODE_C3B41E: `LDX.b $0B` (X8) sets Z for the `BNE` that follows in A16 - done with move.b to d1.
- Tables: none new in this unit (only dispatch via other units).
