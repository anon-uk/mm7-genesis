# unit769 notes

- **CODE_C3E6C0**: BIT.w $0C13 in A16 / BVC,BVS: V = bit 14 of word at $0C13 = bit 6 of $0C14 (btst #6,(W+$0C14).w). Carry out of `CLC/ADC/CMP`: compares are plain cmp.
- ADC/SBC carry sources: every ADC/SBC in this unit follows an explicit CLC/SEC (or REP #$21/SEP #$01 + CLC/SEC shown in the comments), except the C3F306 case above.
- Callees not ported and not in the stub list (left as jsr/jmp -> trap stubs): CODE_C38D16 CODE_C39882 CODE_C3B01D CODE_C3BA3B CODE_C3E25E CODE_C3E292 CODE_C3E565 CODE_C3E598 CODE_C3E5DE CODE_C3F185 CODE_C3F1BD CODE_C3F361 CODE_C3F370 CODE_C3F3DC.
- All routines were "not run" in the reference playthrough, so widths come from REP/SEP flow and the annotation of callers (entry assumed A8 X8 unless annotated).
- Every `SEP #$10`/`#$30` emits andi.w #$00FF on d1/d2 (X8 invariant), with CCR saved in d6 when a flag-reading branch follows.
