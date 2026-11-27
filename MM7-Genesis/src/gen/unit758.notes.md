# unit758 notes (shard c3b, C3E06F-C3E954)
- CODE_C3E121, C3E397, C3E49A, C3E679: jump tables DATA_C3E126_68k (3), DATA_C3E39C_68k (4), DATA_C3E49F_68k (4), DATA_C3E68C_68k (3 entries listed; targets not in this unit).
- CODE_C3E06F is a shared exit used by C3E07A (branch target, defined here). C3E07A: `SBC.w $0C05 / CMP.w #$0009 / SEP / BPL` uses N of the CMP.
- CODE_C3E1E4: `LDX.b $0B` runs in A16 but X8 (only REP #$20), so byte load; Z from LDX.
- CODE_C3E82B: after JSL C10893 X is 16-bit (index of free slot); SEP #$30 at C3E8AE clears d1/d2 high bytes. `LDX.b $0E` at C3E860 is X8.
- CODE_C3E82B reads/writes absolute $000E / $0000-$0004 as scratch (not direct page).
- All ADC/SBC have explicit CLC/SEC. No hardware register writes.
