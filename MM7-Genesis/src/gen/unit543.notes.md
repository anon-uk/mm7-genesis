# unit543 notes (`CODE_C24BCB..CODE_C24DEB`)

- `CODE_C24C42`: A16 `BIT $0004 / BMI` tests bit 15 of `$0004..$0005`, i.e. bit 7 of `(W+$0005).w`; A16 `BIT $13 / BVC` tests bit 6 of `$14(a5)`.
- `CODE_C24D69`: preserves carry returned by `CODE_C10A7E` across `PLP` (X8 restore) via `move sr,d7` / `move d7,ccr`.
- `CODE_C24DC5`: exits with X16 (`SEP #$20` only), matching SNES behavior.
- No direct hardware register accesses in this unit.
