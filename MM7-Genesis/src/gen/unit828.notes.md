# unit828 notes (CODE_D89CFF..CODE_D8A07A)

- Versus-mode fighter-state code, D = a5 = $0C00/$19C0, widths inferred (all "not run").
- Also defined (not in stub list, reached from the stubs/table): CODE_D89D1F, CODE_D89D65, CODE_D89D81, CODE_D89D86, CODE_D89E85, CODE_D89E8E, CODE_D89E93, CODE_D89EB5, CODE_D89EBC, CODE_D89ECC, CODE_D89F0F.., CODE_D89F4A, CODE_D89F5F, CODE_D89F85, CODE_D89FBA, CODE_D89FDF (jump-table targets of CODE_D89F02), CODE_D89FEF, CODE_D8A07A.
- CODE_D89E85 `SBC.w $0031,x` has no SEC: carry is CLEAR. Both paths in (fall-through after BIT/BVS, and CODE_D89EBC after DEC) come after `JSL CODE_C30602`, which ends in CLC (`INC`, `BIT`, `DEC` keep C). Implemented as `A - M - 1` (`sub.b` then `subq.b #1`).
- CODE_D89D6B `PLA/PLA` = drop the caller's JSR return address -> `addq.l #4,sp`; then `jmp CODE_D89ADE`.
- CODE_D89E65: after `JSL C30371` the BCC uses the carry-return convention.
- CODE_D89FEF: TAY in X16 copies the hidden B too, but only the low byte of Y is used afterwards, so only `move.b d0,d2`. `TDC` = `a5 - $FFFF8000`.
- CODE_D89FEF `LDA $0C05 ... STA.w $0004` etc. use odd addresses (byte moves).
- CODE_D89F02 jump table DATA_D89F07 -> DATA_D89F07_68k (4 entries).
- ADC without CLC: none other than the above.
