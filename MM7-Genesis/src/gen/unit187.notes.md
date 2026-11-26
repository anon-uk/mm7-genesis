# unit187 notes (`CODE_C2452C`..`CODE_C26DC3`)

- `CODE_C24532` / `CODE_C26C48` / `CODE_C26C59` / `CODE_C26D64`: jump tables `DATA_C24546_68k`, `DATA_C26C4D_68k`, `DATA_C26D07_68k`, `DATA_C26D69_68k` populated from `Routine_Macros_MM7.asm`.
- `CODE_C2457E` / `CODE_C245B6`: `STZ.b $03` executes in A16 mode, clearing both `$03(a5)` and `$04(a5)`.
- `CODE_C245B6`: `ADC.w #$0100` has no preceding `CLC`; uses `addx.w` with the live carry in X returned by `CODE_C102CD`. Also returns in A16 on SNES (missing `SEP #$20` before `RTS`).
- `CODE_C26C59`: `CODE_C30371` carry return is preserved across `SEP #$10` via `move sr,d7` / `move d7,ccr`. `LDA.w #DATA_80AEFB` stored as literal `#$AEFB`.
- `CODE_C26D0B`: `LDA.l $7EFE0F` / `$7EFD0F` mapped to `(WRAM7E+$7E0F).l` / `(WRAM7E+$7D0F).l`. `LDA.w #DATA_80AF04` stored as literal `#$AF04`.
