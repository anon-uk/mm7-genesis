# unit166 notes

- `CODE_C001AD`..`CODE_C00403`: SNES NMI handler. On Genesis, VBlank is implemented separately in `src/nmi.asm`. All RAM side effects (`$D3`, `$D7`, `$CF`, `$C9`, `$CA`, `$CB`, `$CC`, `$C7`, `$0920` flags, `$098A`→`$094A` 64-byte MVN copy, `$D0`) are preserved.
- `CODE_C001AD`: Skipped direct SNES PPU/CPU register writes to `$2100` (`!REGISTER_ScreenDisplayRegister`), `$420C` (`!REGISTER_HDMAEnable`), `$4207` (`!REGISTER_HCountTimerLo`), `$4209` (`!REGISTER_VCountTimerLo`).
- `CODE_C001E4`: Skipped OAM and CGRAM DMA register writes (`$2102-$2104`, `$2121`, `$4300-$4306`, `$420B`).
- `CODE_C0022B`..`CODE_C00318`: Skipped direct PPU scroll, layer, color math, window, BG mode, mosaic, and VRAM clear DMA register writes (`$2105-$2132`, `$2115-$2117`, `$4300-$4306`, `$420B`).
- `CODE_C0031A`..`CODE_C003AB`: Skipped VRAM DMA queue register writes (`$2115-$2117`, `$4300-$4306`, `$420B`) while preserving queue index loops and clearing `$CB`/`$CC`.
- `CODE_C003B1`: Skipped HDMA channel register writes (`$4310-$4367`) while preserving `$0920,x` bit-7 marking and `$C7` enable mask.
- `CODE_C00403`: Falls through to `CODE_C0040A` via explicit `jmp CODE_C0040A`.
