# unit212 notes

- `CODE_C37484`..`CODE_C376C4`: Freeze Cracker / ice floor & icicle projectile states and spawners.
- `CODE_C37D5C`..`CODE_C37DA7`: Boss shutter door init and player-collision trigger.
- Added 68k jump tables `DATA_C37496_68k`, `DATA_C374EB_68k`, `DATA_C374F3_68k`, `DATA_C3755A_68k`, `DATA_C3758A_68k`, `DATA_C37591_68k`, `DATA_C37D61_68k` from `Routine_Macros_MM7.asm`.
- `CODE_C374B0` and `CODE_C37D95`: Preserve carry return from `CODE_C30371`/`CODE_C10AC2` across `SEP #$10`/`SEP #$30` index masking using `move sr,d7` / `move d7,ccr`.
- `CODE_C37D95`: Branches to `CODE_C37DA8` (in `unit213`) via `bcs.s CODE_C37DA7 / jmp CODE_C37DA8`.
- No direct hardware register accesses in this unit.
