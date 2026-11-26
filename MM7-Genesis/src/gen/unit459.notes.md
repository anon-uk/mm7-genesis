# unit459 notes
- CODE_C14AFA: `SBC #$00FF` without SEC uses the carry returned by CODE_C03C3C (C/X by convention); captured with move sr,d6 before the clr and borrow applied explicitly. Carry out of the SBC is unused.
- CODE_C14614: `REP #$21` clears carry, so ADC #$0018 is a plain add; BMI uses N of the sum, CMP $1DC8 / BCC -> blo.
- CODE_C14630: LDX/STX in X16 done with d1 words; SEP #$10 emitted after STX $18; BIT $14 -> btst #6.
- CODE_C14E20: LDX $05 (odd) via LDWB, CPX $0C05 via LDWB, BCS -> bhs.
- CODE_C14EB4: LDX $0C13 is X8 (assumed; no REP #$10 in the block).
- CODE_C152CC / PLA PLA -> addq.l #4,sp (drops one JSR return address; assumes caller used JSR).
- Dispatch tables DATA_C145C5/C146BF/C149BB/C14AF0 converted to dc.l. Targets defined here: C145CF, C145DC, C145E4, C14607, C14614, C14AFA. Left as stubs (not translated): C146CF.., C149C3, C149D8, C149EB, C14A0C, C14B17, C14B50, C14B63, C14C2B.
