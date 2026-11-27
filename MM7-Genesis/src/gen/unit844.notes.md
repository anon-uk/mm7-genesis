# unit844 notes
- Tables DATA_D8E20F / E273 / E312 / E3C9 / E45B rebuilt as `_68k` dc.l tables (entries from the disassembly). Targets all defined (also non-stub targets such as E215, E2A5, E3E2, E417, E4A3...).
- IMPORTANT (65816 detail): `BIT.b $13` executed with A 16-bit (E362, E4D2) reads the 16-bit word $13/$14, so V = bit 14 = bit 6 of the BYTE AT $14. Translated as `btst #6,$14(a5)`. (Other `BIT.b $14` with A8 are true byte tests.)
- CODE_D8E3F1: `BIT.b $14 / REP #$20 / LDA #$0180 / BVS`: V survives REP/LDA; translated by loading d0 then btst, bne on bit 6.
- CODE_D8E476: `CMP.w $0C05 ; SEP #$20 ; LDA #$20 ; BCS` -> the carry from CMP must survive the SEP/LDA; done by branching on bhs first and then loading $20/$E0.
- CODE_D8E4A3: `SEC / SBC #$0060 / CMP $08 / BCC` -> subi.w + cmp.w + blo.
- CODE_D8E4C0: `TXA` then `REP #$21 / AND #$00FF / ADC.w $1DFC` (C=0): plain add. `STX.w $1E39` with X16 stores 2 bytes (odd address, byte moves).
- CODE_D8E249: `STA.w $1E00` then `CLC / LDA.w $1E00 / ADC #$0066`: d0 already holds the value, so the reload is dropped.
- CODE_D8E32E: `LSR x3` on a byte (d0.b) -> lsr.b #3. `BIT #$0080` (A16) -> btst #7 on the zero-extended byte; the ORA #$FF00 sign-extends.
- Depends on unported CODE_D8E6C8, E785 (carry return). E6C8 is a stub in my list (next units).
