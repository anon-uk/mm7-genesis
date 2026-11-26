# unit400 notes (`CODE_C00497..CODE_C00F72`)

- `CODE_C00499`: Direct SNES hardware writes to `!REGISTER_MainScreenLayers` (`$212C`), `!REGISTER_HCountTimerLo` (`$4207`), and `!REGISTER_VCountTimerLo` (`$4209`) skipped cleanly; RAM side effect (`STZ $D7`) and IRQ epilogue (`a5/d2/d1/d0` pop + `rte`, matching `CODE_C0048D` in `unit167.asm`) preserved.
- `CODE_C00642..CODE_C006FB`: Sound Test screen; uses `DATA_808088` and `DATA_80808A` ROM tables directly.
- `CODE_C009E9`: Stores SNES 24-bit pointer `DATA_C4FA00` (`$FA00` LE at `$FC/$FD`, `$C4` at `$FE`).
- `CODE_C00F72`: Calls `CODE_C10893` (returns 16-bit slot index in `d1.w`, `A8`) and `CODE_D88B00` (returns `A16`).
