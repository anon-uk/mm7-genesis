# unit503 notes
- Covers `CODE_C21DC8..CODE_C21F70`.
- `CODE_C21E32`: `JSL CODE_C1023D / AND #$1F / ADC #$A0` has no preceding `CLC`; translated with `addx.b` using the live X flag from `CODE_C1023D`.
- `CODE_C21EA2`: `BIT $13` in A16 mode tests bit 14 of `$13..$14` = bit 6 of `$14` (`btst #6, $14(a5)`).
- `CODE_C21F45`: `ADC $05` carries across `JSL CODE_C10165` (which wraps `PHP/PLP`); preserved via `move sr, -(sp)` / `move (sp)+, ccr` + `addx.w`.
- No hardware register pokes in this unit.
