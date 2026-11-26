# unit215 notes

- No hardware register accesses.
- `CODE_C39E98`: original SNES code has `LDA #$40 / BIT $14` followed immediately by `LDA #$46` (no RAM effect, likely an original typo for `TSB $14`); preserved faithfully with no RAM modification.
- `CODE_C39EEC`: `ADC #$0008` at `$C39F21` has no preceding `CLC` because the preceding `CMP #$0010 / BCS` was not taken (guaranteeing C=0).
