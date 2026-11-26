# unit541 notes (`CODE_C24705..CODE_C24963`)

- Skipped already-ported labels `CODE_C2472C`, `CODE_C2473A`, `CODE_C24747`.
- `CODE_C2474A`: `SEP #$32` sets Z=1 as a success return convention; translated with `ori #$04,ccr`.
- `CODE_C24778`: preserves Z flag across `SEP #$30` (`andi.w #$00FF,d1/d2`) via `move sr,d7` / `move d7,ccr`.
- `CODE_C24878`: A16 `BIT $13 / BVS` tests bit 14 of 16-bit `$13..$14`, i.e. bit 6 of `$14(a5)`.
- No direct hardware register accesses in this unit.
