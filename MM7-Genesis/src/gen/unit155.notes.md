# unit155 notes

- **CODE_C04D9D** (`$C04DAF`): uses 65816 decimal mode (`SED` / `ADC` / `CLD`) to convert 10-bit binary `$0BA6` into 4-digit packed BCD in `$0002..$0003` via `DATA_80973C`. Translated faithfully using 68000 `abcd` across low then high bytes (clearing X via `andi #$EF, ccr` before the low byte).
- **CODE_C04F24 / CODE_C04F2B**: `LDA.w $0000,y` reads 16-bit LE words from bank `$80` ROM via `Y` (loaded from `DATA_809750`); zero-extended `d2.w` into `d3.l` and indexed off `SNESROM` to avoid 68k signed-word index sign-extension.
- **CODE_C10A7E**: branches on miss to `CODE_C10AB1` (in `unit156.asm`). Per sync with `unit156`, `PHP`/`PLP` is treated as width-only (no `sr` pushed on stack), and `andi.w #$00FF,d1/d2` is emitted before `ori #$11,ccr / rts` on the hit exit.
