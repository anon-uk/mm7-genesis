# unit701 notes (`CODE_C34647..CODE_C34942`)

- Clean translation of Slash Man boss AI main entry, initialization, and intro sequence. No direct PPU/APU hardware accesses.
- `CODE_C34647`: `CODE_C30450` returns Z/C/N in CCR; translated `BEQ`/`BCS`/`BPL` directly as `beq`/`bcs`/`bpl`.
