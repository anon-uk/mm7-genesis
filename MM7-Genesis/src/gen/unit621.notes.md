# unit621 notes (`CODE_C2CE43..CODE_C2D129`)

- `CODE_C2CFDA`: preserved carry returned by `CODE_C30371` across `SEP #$10` (`andi.w #$00FF, d1/d2`) via `move sr, d7` / `move d7, ccr`.
- `CODE_C2D081`/`CODE_C2D093`: preserved live carry from `CMP.w #$FA00` into `ADC.w #$0060` (no `CLC` between them in SNES code) via `shs d4`.
- `CODE_C2D0BC`: 16-bit `STZ.b $1D` at odd address translated as two byte clears (`$1D(a5)`, `$1E(a5)`).
