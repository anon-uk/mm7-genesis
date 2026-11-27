# unit763 notes

- **CODE_C38F8F**: Callers disagree on X width ((8,8) and (8,16)). Routine does PHP / SEP #$30 / PLP, so X/Y high bytes are cleared at the SEP (andi emitted) either way.
- **CODE_C39A11**: SEP #$30 then PLA x4 (A8) = drops two 2-byte JSR returns (CODE_C399DF and the state handler called from CODE_C39923 via JSR (DATA_C39942,x)) -> `addq.l #8, sp`; RTS then returns to the caller of CODE_C39923. If a handler is entered some other way this is wrong. Not run.
- **CODE_C39BDD**: ADC/SBC use carry from `REP #$21` (CLC) and `SEC` just before: plain add/sub.
- **CODE_C39C5D**: BIT.b $14 / REP #$20 / LDA.w #imm / BVC: V = bit 6 of $14 -> `btst #6,$14(a5)` with CCR saved in d7 across the LDA. Same at CODE_C39CBD.
- **CODE_C38F59**: Falls into already-ported CODE_C38F6F (jmp); same for C38F33, C38F3B, C38F4D which branch/jmp there.
- ADC/SBC carry sources: every ADC/SBC in this unit follows an explicit CLC/SEC (or REP #$21/SEP #$01 + CLC/SEC shown in the comments), except the C3F306 case above.
- Callees not ported and not in the stub list (left as jsr/jmp -> trap stubs): CODE_C38D16 CODE_C39882 CODE_C3B01D CODE_C3BA3B CODE_C3E25E CODE_C3E292 CODE_C3E565 CODE_C3E598 CODE_C3E5DE CODE_C3F185 CODE_C3F1BD CODE_C3F361 CODE_C3F370 CODE_C3F3DC.
- All routines were "not run" in the reference playthrough, so widths come from REP/SEP flow and the annotation of callers (entry assumed A8 X8 unless annotated).
- Every `SEP #$10`/`#$30` emits andi.w #$00FF on d1/d2 (X8 invariant), with CCR saved in d6 when a flag-reading branch follows.
