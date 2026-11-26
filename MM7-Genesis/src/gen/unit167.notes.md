# unit167 notes

- `CODE_C0041D`: End of SNES NMI handler (joypad polling + RTI). Skipped wait loop on `$4212` (`!REGISTER_HVBlankFlagsAndJoypadStatus`) and treated hardware reads from `$4218`/`$421A` (`!REGISTER_Joypad1Lo`/`!REGISTER_Joypad2Lo`) as `0`; on Genesis, joypad polling is handled in `src/nmi.asm`.
- `CODE_C0045F`: SNES IRQ handler. Skipped hardware read of `$4211` (`!REGISTER_IRQEnable`). Uses `DATA_C00479_68k` jump table (10 entries: `CODE_C0048D`, 8x `CODE_C00497`, `CODE_C00499`).
- `CODE_C02BC8`: `$7EE000` inline VRAM DMA queue flush. Skipped DMA/VRAM hardware register writes (`$2115-$2117`, `$4300-$4306`, `$420B`) while preserving queue traversal and clearing `$CD`. (On Genesis, `GenInlineQueueE000` in `src/genvram.asm` handles actual VDP transfers.)
- `CODE_C02C83`/`CODE_C02C9C`/`CODE_C02CB5`: `PHP`/`PLP` only preserve width flags (annotated A16 X16 throughout); no CCR preservation emitted.
