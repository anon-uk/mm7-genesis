# unit132 notes (CODE_C21409 .. CODE_C21675)

- All routines run with D = current object (D=????): direct page via `a5`; 16-bit direct-page accesses use byte moves since `a5` alignment is unknown.
- CODE_C21409: `LDA.w #DATA_80A845` stored as the literal `$A845` (SNES immediate), not the Genesis equate.
- CODE_C21417 / CODE_C21641: `JSR (DATA_C2142F,x)` / `JSR (DATA_C21647,x)` use new 68k tables `DATA_C2142F_68k` / `DATA_C21647_68k`.
- CODE_C21417: `BCC` after `JSL CODE_C100F0` uses the carry-return convention (68k C = SNES carry).
- CODE_C21460: `CMP $14 / STA $14 / BEQ` reordered: old $14 saved in d3, store first, then compare.
- CODE_C21556: `LDA #$FFFA / BCS` after `JSL CODE_C301B4` (carry return) split into two paths so `move.w` does not clobber C.
- CODE_C2156E: `BIT $13` in A16: V = bit 14 of the word = bit 6 of $14 -> `btst #6,$14(a5)`.
- CODE_C215B2: `BNE` after `ADC/STA/SEP` uses Z of the 16-bit sum (re-tested with `tst.w d0`).
- CODE_C215EF / CODE_C21632: X = $3E (16-bit object pointer) indexed via `a4 = W` with `d1.w`; assumes the pointer is < $8000 (low RAM object), as `d1.w` is sign-extended.
- CODE_C21604: relies on CODE_C30450 returning N/Z in 68k N/Z (BEQ then BPL).
- CODE_C21675: not in any unit (never executed in the reference run); translated from the disassembly (`JSL CODE_C108DE : RTS`).
- No hardware register accesses, no decimal mode.
