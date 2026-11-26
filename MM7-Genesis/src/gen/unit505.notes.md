# unit505 notes
- Covers `CODE_C2220B..CODE_C224DE` (stacked enemy routine).
- `CODE_C22247` / `CODE_C222F6`: reads `$7EFD25` / `$7EFE25` via `(WRAM7E+($FD25-$8000)).l` / `(WRAM7E+($FE25-$8000)).l`.
- `CODE_C223B7`: calls `CODE_C225B6` (in `unit506.asm`) in A16 mode with `d0.w = #$FA00`.
- `CODE_C22464`: `LDA $35 / ASL / TAX / REP #$20 / LDA DATA_80AA1C,x / ADC $08` — `$35` is 0..2 (already checked `!= 3`), so `ASL` leaves C=0 for `ADC $08`.
- No hardware register pokes in this unit.
