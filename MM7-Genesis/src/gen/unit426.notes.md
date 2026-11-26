# unit426 notes (`CODE_C05CA6` .. `CODE_C05F4C`)

- `CODE_C05CB1`, `CODE_C05D66`, `CODE_C05DCF`: Indirect/indexed reads from `$9CDA`/`$9D32`/`$9D8A` and `($3D)` access bank `$80` ROM directly via `SNESROM`.
- `CODE_C05E5D`: `REP #$21 / LDA $36 / ADC #$0007 / STA $36 / SEP #$20 / BMI` branches on bit 15 of the 16-bit result (preserved via `tst.w d0 / bmi`).
- No hardware register pokes in this unit.
