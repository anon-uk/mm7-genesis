# unit686 notes

- **CODE_C357E2 / C3580C / C357CE / C357C7**: PHP/PLP wrapped; flags restored with `move (sp)+,ccr`. C357E2 returns carry (CLC/SEC) in 68k C+X as per the guide; callers use `bcs/bcc` unchanged. C357E2 has callers with A8 and A16 but does `REP #$30` itself.
- **CODE_C3577E**: reached with X16 (from C35735/C35759 after REP #$10) and X8 (C35769); nothing before the first JSL C03C17 depends on the width. C35828's `SEP #$30` emits andi (flags not live there).
- **CODE_C357CE**: `ADC.b $1D` after `CLC` (no carry issue). It calls CODE_C03C3C which clobbers d1/d2 as on the SNES (X/Y).
- **CODE_C35609**: `BIT #$40` (A8) is `btst #6,d0` (only Z used).
