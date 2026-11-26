# unit480 notes (`CODE_C16384..CODE_C16601`)

- `CODE_C16534..CODE_C165BA`: skipped (already ported in `unit173.asm` and `unit174.asm`).
- `CODE_C164B7`: translated SNES `$4202/$4203/$4216` hardware multiply using `HW_4202`, `HwMul`, and `HW_4216` while preserving intermediate write to `$0006`.
- `CODE_C164E8`, `CODE_C165C3`: jump tables `DATA_C164F2_68k` and `DATA_C165F5_68k` added.
