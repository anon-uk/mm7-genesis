# unit580 notes (`CODE_C275A1..CODE_C27831`)

- `CODE_C27719`: On SNES, `BNE CODE_C27719` branches out of `CODE_C276BF` before `SEP #$10` (while X is still 16-bit), then jumps to `CODE_C27706` which calls `CODE_C03C17`/`CODE_C03C9E`/`CODE_C27A0A`/`CODE_C27A3C`. Added `andi.w #$00FF, d1` / `andi.w #$00FF, d2` in `CODE_C27719` to preserve the Genesis X8 invariant.
