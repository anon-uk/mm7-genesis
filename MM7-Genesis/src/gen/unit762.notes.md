# unit762 notes

- **CODE_C38E88**: TCD/PHD/PLA hand-fixed: D = X (new object); after PLP the width is A16/X16 (the shard annotation on PLP is the pre-PLP state), so `PHD : PLA : STA.w $0018,x` stores the parent D as a 16-bit value. Not run.
- **CODE_C38D9D**: PHP at C38DEF is reached with X16 (BCC from C38DB7) or X8 (via SEP #$30); PLP restores whichever was pushed. Carry/flags returned through PLP in the 68k CCR (C returned by the BCC test of CODE_C10A4A).
- ADC/SBC carry sources: every ADC/SBC in this unit follows an explicit CLC/SEC (or REP #$21/SEP #$01 + CLC/SEC shown in the comments), except the C3F306 case above.
- Callees not ported and not in the stub list (left as jsr/jmp -> trap stubs): CODE_C38D16 CODE_C39882 CODE_C3B01D CODE_C3BA3B CODE_C3E25E CODE_C3E292 CODE_C3E565 CODE_C3E598 CODE_C3E5DE CODE_C3F185 CODE_C3F1BD CODE_C3F361 CODE_C3F370 CODE_C3F3DC.
- All routines were "not run" in the reference playthrough, so widths come from REP/SEP flow and the annotation of callers (entry assumed A8 X8 unless annotated).
- Every `SEP #$10`/`#$30` emits andi.w #$00FF on d1/d2 (X8 invariant), with CCR saved in d6 when a flag-reading branch follows.
