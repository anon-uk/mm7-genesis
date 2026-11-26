# unit782 notes (`CODE_C3C589..CODE_C3C82F`)

- Skips `CODE_C3C66F`, `CODE_C3C695`, `CODE_C3C69E`, `CODE_C3C6A8`, `CODE_C3C6C1` (already ported in `unit218.asm`).
- `CODE_C3C5EB` and `CODE_C3C661`: `PLA / PLA` drops the 2-byte `JSR` return address (translated as `addq.l #4, sp`).
- `CODE_C3C73A` / `CODE_C3C7AE`: writes colour-math RAM mirrors `$00BC-$00C0` (`GenPaletteSlots` handles fixed-color fade).
