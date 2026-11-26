# unit504 notes
- Covers `CODE_C21F71..CODE_C2220A`.
- `CODE_C220DC`: `LDA $0000,x / SEP #$30 / BNE`: tests 16-bit Z flag (`tst.w d0`) after clearing X8 high bytes.
- `CODE_C22112`: returns Z flag to callers (`move.w #$0000, d0` on success, `move.b #$01, d0` on failure after `andi.w #$00FF, d1/d2`).
- `CODE_C221BB`: `PLA / PLA` drops 68k return address (`addq.l #4, sp`).
- `CODE_C221C2`: A16 `BIT $13` tests bit 6 of `$14`; `REP #$31` clears C for `ADC $05`, and carry out rides in X across `STWB`/`LDW` into `addx.w` for `ADC $08`.
- No hardware register pokes in this unit.
