# unit425 notes (`CODE_C059EB` .. `CODE_C05C83`)

- `CODE_C059EB`: Direct PPU writes `STA $2107` (`!REGISTER_BG1AddressAndSize`, `#$52`) and `STA $2108` (`!REGISTER_BG2AddressAndSize`, `#$5A`) skipped as hardware-only register pokes; all RAM side effects preserved.
- `CODE_C05AF1`: Preserved original SNES quirk where `DEC $3A / BPL ... / CMP #$FD` compares accumulator A (which holds `$00D2 & $7F == 0`) rather than `$3A`.
