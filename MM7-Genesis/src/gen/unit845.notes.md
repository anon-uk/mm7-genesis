# unit845 notes
- CODE_D8E796 / CODE_D8E5FE: D8E60E does `LDA $05 : SBC.w $0C05` WITHOUT SEC. The live carry is the carry left by D8E796's `CMP.w $0C05` (LDA/AND/EOR do not touch C; TSB.w does not either). Port: D8E796 returns Z from the final EOR and C = SNES carry of the CMP; D8E5FE saves C with `scs d6` right after the beq, then does sub.w and an extra `subq.w #1` when C was clear. N of the SBC result tested with tst.w before BPL. This is the riskiest bit of the unit.
- CODE_D8E785: returns SNES carry of `CMP #$0100` (A >= $0100) in C/X; callers (D8E445, D8E69A) use bcs/bcc only.
- `BIT.b $13` with A16 (D8E621) reads the 16-bit word at $13/$14: V = bit 14 = bit 6 of $14 -> btst #6,$14(a5). The other `BIT.b $14` (D8E6CD, A8) is a real byte test.
- CODE_D8E6C8: `REP #$21` clears C, so `ADC $05` is a plain add (the INC in the EOR/INC negation does not reintroduce a carry on the 65816). `CLC` precedes the second ADC.
- CODE_D8E6C8/E71F/E761: `STA.w $0005,x`, `$001D,x`, `$0037,x` are odd addresses -> byte stores.
- CODE_D8E74D: `INC.w $0000` twice with A8 = byte inc.
- E785 uses `REP #$21` then `ADC` (C=0) and `SEC / SBC`.
- Tables DATA_D8E56E / E5D6 / E687 rebuilt as `_68k` dc.l tables.
