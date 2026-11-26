# unit193 notes (`CODE_C280C9`..`CODE_C28319`)

- `CODE_C280C9` / `CODE_C281D1` / `CODE_C28213`: jump tables `DATA_C280E2_68k`, `DATA_C281D7_68k`, `DATA_C28226_68k` populated from `Routine_Macros_MM7.asm`.
- `CODE_C2818B`: `BIT.b $13` runs in A16 mode, so `BVS` tests bit 14 of `$13..$14` (bit 6 of `$14(a5)`).
