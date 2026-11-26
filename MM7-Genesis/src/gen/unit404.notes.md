# unit404 notes (`CODE_C01FEA..CODE_C0294A`)

- `CODE_C01FF8` / `CODE_C0203F`: Dev-kit demo recorder writes to SNES `$30:6000` SRAM (not present on retail SNES or Genesis) are skipped cleanly while preserving all WRAM state (`$1FEA`, `$1FE1`, `$1FE3`, `$1FE6`, `$1FE7`).
- `CODE_C02868`: `PHP`/`PLP` restores X8 invariant (`andi.w #$00FF, d1/d2`) on return.
- `CODE_C0294A`: Branches to already-ported `CODE_C028EB` via `bne.s` + `jmp CODE_C028EB`.
