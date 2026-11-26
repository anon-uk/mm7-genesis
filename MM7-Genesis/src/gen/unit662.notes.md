# unit662 notes (`CODE_C30C85..CODE_C31021`)

- `CODE_C30DEE`: Preserves live carry (`X` flag) from the 16-bit odd-address `$0C07` addition across sign-extension of `$0001` (`move.b #$FF, d0` instead of `subq.b #1, d0` so `X` is not clobbered before `addx.b` into `$0C09`).
- `CODE_C30F35`: After `CMP $0C08 / BCC CODE_C30FB1` falls through, SNES carry is `1`, so `ADC #$0028` adds `#$0029`.
- `CODE_C31016`: Writes to `$7F:E000` (`SRAM7F+$E000`); odd-address 16-bit stores at `$7FE0C1` and `$7FE0D1` use `STWB`.
