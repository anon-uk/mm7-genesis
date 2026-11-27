# unit756 notes (shard c3b, C3B810..C3BDC5)
- CODE_C3B810: `REP #$21` clears carry: first `ADC.b $0C` is a plain add. Its carry-out stays live (STA/AND/SEP/JSR do not touch it; CODE_C3B8DE does PHP/PLP) and feeds `ADC.w $0002` at C3B832 (no CLC). Emulated by saving SR on the 68k stack across the call and `move d7,ccr / addx.w`. The following `CLC / ADC.w $0004` is plain add. If CODE_C3B8DE is later ported without preserving carry across, behavior matches the SNES because we restore it ourselves.
- CODE_C3B8DE (uses Mode 7 multiply $211B/$211C) is not in this unit.
- CODE_C3BD32: `TSB.b $14` Z unused. `LDY.b` / `TYA` in X8 via d2.
- CODE_C3BD6C: REP #$10 then reads at $0000,x etc. via d1.w; SEP #$30 clears d1/d2 high bytes.
- Tables DATA_C3B9B9_68k, DATA_C3BA68_68k are new; targets C3B9BF/C3B9EC/C3BA20/C3BA6E/C3BA84/C3BA9D live outside this unit.
