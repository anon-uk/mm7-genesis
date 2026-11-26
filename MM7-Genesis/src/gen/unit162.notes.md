# unit162 notes (`CODE_C32AFF`..`CODE_C32D84`)

- `DATA_C32B9C_68k` / `DATA_C32BB8_68k`: populated from `../MM7-Disasm/MM7/Routine_Macros_MM7.asm`. Table targets `CODE_C32E6A`, `CODE_C32EA4`, `CODE_C32ECF`, and `CODE_C32F50` are not present in `unit162`/`unit163` (not executed in the reference run) and will resolve to trap stubs until ported.
- `CODE_C32D1A`: returns in X16 mode (matching the SNES `REP #$10` with no `SEP #$10` before `RTS`); its caller `CODE_C32BBC` returns to `CODE_C32B23` which immediately executes `SEP #$30`.
- `CODE_C32D79`: `LDA.b $06 / STA.w $0006,x` (16-bit) is translated literally as in the SNES ROM even though it overlaps `$06` written by the preceding `STA.w $0005,x`.
