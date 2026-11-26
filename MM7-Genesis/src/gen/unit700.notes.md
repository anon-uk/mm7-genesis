# unit700 notes (`CODE_C343E9..CODE_C34620`)

- Clean translation of Bank `$C3` object routines (detached head/body sub-object and animation/helper routines). No direct PPU/APU hardware accesses.
- `CODE_C345C8`: `TDC` translated as `move.w a5, d0 / subi.w #$8000, d0` (recovers 16-bit SNES direct page from `a5 = $FFFF8000 + D`).
- `CODE_C3453E`: returns SNES carry in C/X (`andi #$EE, ccr` / `ori #$11, ccr`).
