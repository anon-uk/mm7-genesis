# unit117 notes

- CODE_C10165: callers come in both index widths. Most are X8 ($C201F7, $C21629, $C2166C, $C29F21, $C3A7D7), but CODE_C10111 ($C10116) calls it in X16 and then uses X as the new object. PLP restores that width, so:
  - `CODE_C10165` emulates an X8 caller: it clears the X/Y high bytes on return and keeps the carry.
  - `CODE_C10165_X16` is a Genesis-only second entry that leaves X16 intact.
  - **Whoever ports CODE_C10111 (unit116) must call `CODE_C10165_X16`.**
- CODE_C10179 / CODE_C10185 (the shared tail): they return without touching the X high byte, which is the X16 behaviour. CODE_C10155 (`BRA CODE_C10179`, entered with X16) gets the right result. CODE_C101BC (`BPL`/`BRA CODE_C10185`) does too if it is entered in X16. If it is entered in X8, its porter must clear d1/d2 high bytes after the tail returns.
- CODE_C10222 and CODE_C1077E assume X8 callers: on exit they clear the d1/d2 high bytes, as PLP to X8 does. All callers seen are X8 or not run.
- CODE_C10222: PLP also restores the caller's flags. The translation returns flags from the last instruction instead, on the assumption that no caller uses them.
- CODE_C106AD/C106C4/C106CE/C106D4 → C1075B: PHP is emulated by pushing a mask word: $00FF for the X8 entries (C106AD, C106C4, C106D4) and $FFFF for the X16 entry (C106CE). The common exit applies it to d1/d2. Changing an entry's caller width requires changing its mask.
- CODE_C1070E:
  - `LDA.l $7E2800,x`: X can be up to $FFFF, so the address is built as a 24-bit value and resolved byte by byte with GenSnesPtr. This handles the $7E:7FFF/$8000 split and the wrap into bank $7F.
  - `LDA.l $7E2000,x`: X is at most $3FF, so it uses the W base directly.
  - `LDA [$EA],y`: uses GenSnesPtr with a full 24-bit add. Only the low byte is read because of `AND #$FF`.
  - The `ADC $04` after `LSR x3` uses add with carry-in 0. The shifted-out bit is provably 0.
- CODE_C1075B: PLD's N/Z flag effect is not reproduced. The callers seen (C105F0, unit020 C1044D/C1052A) don't use flags after the call.
- CODE_C105F0: a 64-entry 68k jump table, DATA_C1060B_68k, was built from DATA_C1060B in the disassembly.
- CODE_C107BC (PLP/CLC/RTL, not in any work unit) was translated here because it is the BNE target of C1077E.
- CODE_C1028F: tail-jumps to CODE_C102D0 in unit020, which expects carry clear (it is) and a5 = D.

## Review
- CODE_C1028F (fixed): the `CLC` before `BRA CODE_C102D0` was not emitted. The last `ror.w #8,d0` leaves 68k C = bit 15 of the $1A result, and X still holds the carry of the `$1A` add, while C102D0 starts with `LDA $04 / ADC $18` (carry-in must be 0). Now emits `andi #$EE,ccr` before the jmp.
- Checked every other block instruction by instruction: carry chains in C10257/C10270 ride correctly in X (move/clr/tst/ror keep X; addx/subx consume it), C1068E/C106DE..C1075B widths and indexing, the 64-entry DATA_C1060B_68k table (index 0, 11-15 = C1068B; 1-10, 16-48 = C104F3; 49-63 = C1068E) matches the disassembly, C105F0's PHP/LDX/PLP flag pass-through, C1077E/C107BC carry return. Caller survey: C106C4 callers (unit119/143) are X8, C106AD/C106D4 callers X8, C10222/C1077E callers X8 and don't read flags beyond the documented carry.
