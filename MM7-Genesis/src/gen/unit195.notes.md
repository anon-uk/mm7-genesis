# unit195 notes (`CODE_C28623`..`CODE_C28915`)

- `CODE_C28623`: `STZ.w $0018,x`, `$001A,x`, `$001D,x` execute in A16 mode, clearing 2 bytes each via byte `clr.b`.
- `CODE_C2868D`: `TDC` translated as `move.w a5, d0 / subi.w #$8000, d0`.
- `CODE_C286E0` / `CODE_C2881E` / `CODE_C28842` / `CODE_C28897` / `CODE_C28915`: jump tables `DATA_C287B9_68k`, `DATA_C2882C_68k`, `DATA_C28847_68k`, `DATA_C2889C_68k`, `DATA_C28937_68k` populated from `Routine_Macros_MM7.asm`.
- `CODE_C28915`: cross-unit branches to `CODE_C28925` and `CODE_C28932` (in `unit196`) use `jmp`.
