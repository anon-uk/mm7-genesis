# unit186 notes (`CODE_C241DD`..`CODE_C24510`)

- `CODE_C241DD` / `CODE_C2421E`: `TDC` translated as `move.w a5, d0 / subi.w #$8000, d0` (since `a5 = $FFFF8000 + D`). `INC.w $000B,x` executes in A16 mode so it increments the 16-bit LE word at `$000B,x`.
- `CODE_C2421E`: `BIT.b $13` runs in A16 mode, so `BVC` tests bit 14 of the 16-bit word at `$13..$14` (bit 6 of `$14(a5)`).
- `CODE_C242BB` / `CODE_C244C5` / `CODE_C244FA`: `LDA.w #DATA_80xxxx` stored as 16-bit SNES immediate (`#$ACA5`, `#$ACC0`, `#$ACC9`).
- `CODE_C24384`: `PLA / PLA` in A8 drops one 16-bit SNES return address; translated as `addq.l #4, sp`.
- `CODE_C244B2`: `DATA_C244BD_68k` jump table populated from `Routine_Macros_MM7.asm`.
- `CODE_C24510`: branches to `CODE_C2452C`/`CODE_C24532`/`CODE_C24537`/`CODE_C24541` (in `unit187`) using inverted short branches + `jmp` so CCR flags (V, Z, N) from `CODE_C15DB5` are preserved across checks.
