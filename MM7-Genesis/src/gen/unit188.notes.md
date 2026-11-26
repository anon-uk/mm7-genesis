# unit188 notes (`CODE_C26DDA`..`CODE_C2701A`)

- `CODE_C26E50`: `JSL CODE_C10893` returns X16 in `d1.w` and Z=0 when a slot is found; `TDC` translated as `move.w a5, d0 / subi.w #$8000, d0`.
- `CODE_C26EBF` / `CODE_C26F39` / `CODE_C2701A`: jump tables `DATA_C26EDD_68k`, `DATA_C26F9C_68k`, `DATA_C2708C_68k` populated from `Routine_Macros_MM7.asm`.
- `CODE_C26EE1`: `LDA.w #DATA_80AE8C` stored as literal `#$AE8C`. `DATA_80AE9D,x` and `DATA_80AEA7,x` read as 16-bit little-endian byte-wise.
- `CODE_C26F39`: carry from `CODE_C30371` preserved across `SEP #$10`, and carry from `CODE_C30163` preserved across `LDA/STA/LDX/LDY` via `move sr,d7` / `move d7,ccr`.
- `CODE_C2701A`: cross-unit branches to `CODE_C27047`, `CODE_C2704B`, `CODE_C27066`, `CODE_C27075` (in `unit189`) use `jmp`.
