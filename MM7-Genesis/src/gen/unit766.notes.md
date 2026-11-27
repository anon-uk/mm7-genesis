# unit766 notes

- **CODE_C3B2EC**: TCD (D = A = word at $0C) done as lea (W)+zero-extended A; PHD/PLD push/pop a5 as a long. TRB.b $14 with A=$0E: not+and. TSB: or.
- **CODE_C3B8DE**: Same routine as unit190 CODE_C27948. ROL:ROL (A16) -> lsl.w #2 (carry-in only reaches bits 0..1, dropped by XBA : AND #$07). Mode7 multiply regs: STA $211B x2 -> Hw211B, STZ $211C dropped (overwritten by the following STA $211C), STA $211C -> Hw211C, reads $2135/$2136 -> HW_2134+2/+1. Not run.
- ADC/SBC carry sources: every ADC/SBC in this unit follows an explicit CLC/SEC (or REP #$21/SEP #$01 + CLC/SEC shown in the comments), except the C3F306 case above.
- Callees not ported and not in the stub list (left as jsr/jmp -> trap stubs): CODE_C38D16 CODE_C39882 CODE_C3B01D CODE_C3BA3B CODE_C3E25E CODE_C3E292 CODE_C3E565 CODE_C3E598 CODE_C3E5DE CODE_C3F185 CODE_C3F1BD CODE_C3F361 CODE_C3F370 CODE_C3F3DC.
- All routines were "not run" in the reference playthrough, so widths come from REP/SEP flow and the annotation of callers (entry assumed A8 X8 unless annotated).
- Every `SEP #$10`/`#$30` emits andi.w #$00FF on d1/d2 (X8 invariant), with CCR saved in d6 when a flag-reading branch follows.
