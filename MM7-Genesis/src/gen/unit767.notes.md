# unit767 notes

- **CODE_C3E168**: ADC.w #$0180 / STA / BCC: carry kept in d7 across the store (move sr,d7 / move d7,ccr). Same for C3E418, C3E51C, C3F11D.
- **CODE_C3BEC5**: CMP #$08 / SEP #$10 / BEQ: the SEP emits andi.w on d1/d2 (clears Z), so CCR is saved in d6 around them.
- **CODE_C3B9EC**: JMP (DATA_C3B9F1,x): DATA_C3B9F1_68k (2 entries); targets CODE_C3B9F5/CODE_C3BA14 defined here too (table targets, not in the stub list).
- **CODE_C3BA20**: Falls into already-ported CODE_C3BA29 (jmp).
- ADC/SBC carry sources: every ADC/SBC in this unit follows an explicit CLC/SEC (or REP #$21/SEP #$01 + CLC/SEC shown in the comments), except the C3F306 case above.
- Callees not ported and not in the stub list (left as jsr/jmp -> trap stubs): CODE_C38D16 CODE_C39882 CODE_C3B01D CODE_C3BA3B CODE_C3E25E CODE_C3E292 CODE_C3E565 CODE_C3E598 CODE_C3E5DE CODE_C3F185 CODE_C3F1BD CODE_C3F361 CODE_C3F370 CODE_C3F3DC.
- All routines were "not run" in the reference playthrough, so widths come from REP/SEP flow and the annotation of callers (entry assumed A8 X8 unless annotated).
- Every `SEP #$10`/`#$30` emits andi.w #$00FF on d1/d2 (X8 invariant), with CCR saved in d6 when a flag-reading branch follows.
