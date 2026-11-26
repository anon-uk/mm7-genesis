# unit190 notes (`CODE_C2729C`..`CODE_C27C04`)

- `CODE_C27948`: Mode 7 hardware multiply (`$211B`/`$211C`/`$2135`/`$2136`) translated via `Hw211B`, `Hw211C`, and `HW_2134+2`/`HW_2134+1`. The dead `STZ $211C` immediately overwritten by `STA $211C` is omitted. `ROL / ROL / XBA / AND #$07` extracts bits 10..8 of `$36` (16-bit LE) cleanly with `lsl.w #2 / ror.w #8 / andi.b #$07`.
- `CODE_C27A7A` / `CODE_C27BAF` / `CODE_C27BD5`: jump tables `DATA_C27B45_68k`, `DATA_C27BBD_68k`, `DATA_C27BDA_68k` populated from `Routine_Macros_MM7.asm`.
- `CODE_C27B4B`: `LDA.w #DATA_81C481` / `#DATA_80B092` stored as literal 16-bit SNES addresses (`#$C481`, `#$B092`).
