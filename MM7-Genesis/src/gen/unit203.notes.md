# unit203 notes

- Clean translation of `CODE_C2AFF5`..`CODE_C2B257` (bank `$C2` enemy AI).
- No direct hardware register accesses.
- `CODE_C2B169` / `CODE_C2B185`: `BIT.b $13` in A16 mode reads `$13..$14`, setting V from bit 6 of `$14` and N from bit 7 of `$14`; translated with `btst #6, $14(a5)` / `btst #7, $14(a5)`.
- Jump table `DATA_C2B201_68k` constructed from `Routine_Macros_MM7.asm`.
