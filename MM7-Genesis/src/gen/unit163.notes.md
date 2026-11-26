# unit163 notes (`CODE_C32D92`..`CODE_C330CD`)

- `DATA_C32DCE_68k` / `DATA_C330CE_68k`: populated from `../MM7-Disasm/MM7/Routine_Macros_MM7.asm`. All `DATA_C330CE_68k` targets (`CODE_C330DE`..`CODE_C332E5`) belong to `unit164`+.
- `CODE_C32F45`: `REP #$31` clears carry (`C=0`), so `SBC #$0041` subtracts `$0042` (`subi.w #$0042, d0`).
- `CODE_C32FF8`: placed `andi.w #$00FF, d1/d2` at `CODE_C3305F` so that a failed `CODE_C108C5` (`BNE CODE_C3305F` while in X16) still restores the X8 high-byte=0 invariant on exit.
