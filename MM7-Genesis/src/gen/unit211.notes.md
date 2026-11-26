# unit211 notes

- `CODE_C36A85`: Return stub for `unit210`.
- `CODE_C36FC3`..`CODE_C3706B`: Enemy projectile object. `CODE_C36FC3` clears `d1`/`d2` high bytes before testing `d0` so `SEP #$10` does not clobber Z.
- `CODE_C3725E`..`CODE_C37483`: Freeze Cracker / Freeze Man ice projectile & freeze-player states (D = `$0EC0`).
- Added 68k jump tables `DATA_C36FD6_68k`, `DATA_C37263_68k`, `DATA_C37270_68k`, `DATA_C372D6_68k`, `DATA_C372F8_68k`, `DATA_C37346_68k`, `DATA_C373BB_68k`, `DATA_C3740F_68k`, `DATA_C37443_68k`, `DATA_C3744A_68k` from `Routine_Macros_MM7.asm`.
- `CODE_C3729E`: Preserves `CODE_C30371` carry return in `d7` (`move sr,d7` / `move d7,ccr`) across `SEP #$10` index masking.
- `CODE_C3745D`: Branches to `CODE_C37484` (in `unit212`) via inverted branch + `jmp`.
- No direct hardware register accesses in this unit.
