# unit204 notes

- Clean translation of `CODE_C2B258`..`CODE_C2E324` (bank `$C2` enemy/boss AI).
- No direct hardware register accesses.
- `CODE_C2B264`: `BIT.b $1B` in A16 mode sets N from bit 15 of `$1B..$1C`, i.e., bit 7 of `$1C`; translated as `btst #7, $1C(a5)`.
- `CODE_C2B285`: 16-bit bank `$80` ROM pointer in Y (`d2.w >= $8000`) is zero-extended to 32-bit (`andi.l #$FFFF, d2`) before indexing `(SNESROM).l` to avoid 68k signed word index extension.
- Jump tables `DATA_C2BFA6_68k`, `DATA_C2E229_68k`, `DATA_C2E236_68k`, and `DATA_C2E3F5_68k` constructed from `Routine_Macros_MM7.asm`.
