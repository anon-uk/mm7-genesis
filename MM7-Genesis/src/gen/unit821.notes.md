# unit821 notes (`CODE_D88F9E..CODE_D8937A`)

- Versus Mode (2P Mega Man vs Bass) fighter main dispatcher (`CODE_D88F9E`) and fighter states `0..7` (`CODE_D89111..CODE_D8937A`).
- `CODE_D8930E` / `CODE_D8934B`: 16-bit `BIT $13 / BVC` tests bit 14 of the little-endian word at `$13(a5)` = bit 6 of `$14(a5)` (OAM H-flip).
- Clean hand translation; no hardware pokes or traps.
