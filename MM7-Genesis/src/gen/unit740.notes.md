# unit740 notes (CODE_C378D7..CODE_C37B0D)

- `CODE_C379F1`: `REP #$20 : BIT $19 : BMI` tests bit 15 of the 16-bit word at `D+$19`, i.e. bit 7 of `$1A(a5)`. Translated faithfully as `btst #7, $1A(a5) / bne.s`.
- `CODE_C37A76`: `andi.w #$00FF, d1` for `SEP #$30` is hoisted before `cmpi.w #$0003, d0` so `bhs.s CODE_C37A9F` sees the exact carry flag from `CMP #$0003`.
- No direct hardware register pokes or traps in this unit.
