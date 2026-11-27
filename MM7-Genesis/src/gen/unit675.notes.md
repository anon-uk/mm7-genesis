# unit675 notes
- **C31E89**: `ADC.w #$0100` has no CLC. Carry comes from the `ADC.w #$0018` at C31E72 (after REP #$21 = CLC) on the first-frame path; INC/DEC/SEP/REP do not alter it. That ADC adds to $1DFC (screen X), cannot carry, so carry-in taken as 0. On the BNE-from-C31E67 path the carry is whatever the caller left (unknown; taken as 0).
- **C31E16/C31E65**: end in RTL in the source; ported as `rts` (called with jsr).
- **C31CBB**: `LDA.w #$FFC0 / STA.b $1D` at odd address, written bytewise.
