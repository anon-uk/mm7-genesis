# unit681 notes
- Branches to RTS labels already defined in unit676 (C325C5, C325FF) replaced by local `CODE_C3259B_rts` / `CODE_C32600_rts` (C32625 is defined here).
- **C32600**: `ADC.w #$0040` right after `JSR C32A6A` without CLC. C32A6A ends with `CLC / ADC.w #$0008` (carry out only on 16-bit overflow, assumed clear). Plain add. Code never ran.
- **C326C7**: `CMP.w #$0100 / SEP / BPL` -> `cmpi.w` + `bpl` (SEP keeps N).
- `JSR C32A11/C32A20` Z-flag results consumed with `bne` directly after `jsr` (callees must leave Z as the SNES code does).
- `BIT.b $17 / BVC` -> `btst #6,$17(a5)` / `beq`; `BIT.b #$02` -> `btst #1,d0`.
- C3280B/C32822/C3284D etc. (not in my list) untouched.
