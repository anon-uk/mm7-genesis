# unit770 notes

- **CODE_C3F2AC**: BVC after `JSR CODE_C3F427`: CODE_C3F427 (defined here) returns V in the 68k V flag (BIT.w $001A,x, A8: bit 6) and the caller saves CCR in d7 around REP/LDA. ADC.w #..,$1DFA/$0C04 after CLC: plain add. The ADC.w $0C06 (A8) at C3F306 uses the carry out of the 16-bit ADC at C3F2F6: kept in the 68k X flag (add.w ... ror/move.w/tst.b/move.b leave X alone; `DEC` of 0 written as move.b #$FF; `addx.b`). BIT.w $0001 (A8) -> tst.b (only N used). Not run.
- **CODE_C3F427**: Not in the stub list: defined here because its V-flag return needs care (callers CODE_C3F2AC..). Returns 68k V = bit 6 of byte $1A,x; N/Z not set.
- **CODE_C3F4D0**: Returns Z from `LDA $0F / CMP #$01` (C is the inverted 68k borrow; callers only use BEQ/BNE). `STA.l $7E0000,x` is a plain (W)+x store (x is a RAM pointer < $2000).
- ADC/SBC carry sources: every ADC/SBC in this unit follows an explicit CLC/SEC (or REP #$21/SEP #$01 + CLC/SEC shown in the comments), except the C3F306 case above.
- Callees not ported and not in the stub list (left as jsr/jmp -> trap stubs): CODE_C38D16 CODE_C39882 CODE_C3B01D CODE_C3BA3B CODE_C3E25E CODE_C3E292 CODE_C3E565 CODE_C3E598 CODE_C3E5DE CODE_C3F185 CODE_C3F1BD CODE_C3F361 CODE_C3F370 CODE_C3F3DC.
- All routines were "not run" in the reference playthrough, so widths come from REP/SEP flow and the annotation of callers (entry assumed A8 X8 unless annotated).
- Every `SEP #$10`/`#$30` emits andi.w #$00FF on d1/d2 (X8 invariant), with CCR saved in d6 when a flag-reading branch follows.
