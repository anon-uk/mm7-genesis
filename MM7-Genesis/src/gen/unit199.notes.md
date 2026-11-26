# unit199 notes

- Clean translation of `CODE_C291BE`..`CODE_C2945D` (bank `$C2` boss/enemy AI).
- No direct hardware register accesses.
- `CODE_C29432`: `BIT.w $0013,x` in A16 mode sets V from bit 14 of the 16-bit word, i.e., bit 6 of `$0014,x`; translated as `btst #6, $14(a0,d1.w)`.
- Jump tables `DATA_C29218_68k`, `DATA_C29360_68k`, `DATA_C29397_68k`, and `DATA_C29414_68k` constructed from `Routine_Macros_MM7.asm`.
