# unit679 notes
- **TRB.b $14** (C34E69-ish, C34F37): A=#$0E: `move.b d0,d5 / not.b d5 / and.b d5,$14(a5)`; Z not used afterwards.
- **C34D94/C34DDF/C34EF1**: BVC/BVS after `BIT.b $14`: `btst #6` with Z saved/restored via d7 across the REP/LDA.
- **C34E3F**: `REP #$21` clears carry before `ADC.b $3B` (CLC), plain add.
- **C34E3F..C34E86**: loop `JSR C35029 / DEC.w $0000 / BNE` uses scratch RAM $0000 exactly as the original.
- Entry widths: all AI state routines A8 X8.
