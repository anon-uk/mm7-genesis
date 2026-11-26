# unit751 notes (shard c3b, C3F73B..C3FE6C)
- CODE_C3F84D: `PLA / PLA / RTS` drops the 16-bit JSR return of this routine so the RTS returns to the caller's caller. Ported as `addq.l #4,sp / rts` (assumes this routine was entered by jsr and its caller too). A / N,Z after the pops are not emulated.
- CODE_C3F73B: `BEQ.b CODE_C3F73A` targets an already-ported label in another unit: inverted skip + `jmp`.
- CODE_C3F73B falls into CODE_C3F74E (a separate stub); both defined here in order.
- CODE_C3FD77: 16-bit ROM load `DATA_80E00B,x` with BMI (N from the word).
- CODE_C3FE0C: `CMP.w #$0100 / SEP #$20 / BEQ` - SEP emits no code so Z survives.
- Unit is "not run"; widths come from static inference.
