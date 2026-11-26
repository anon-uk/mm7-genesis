# unit451.notes.md (CODE_C10BC5..CODE_C11942)

- `CODE_C10BC5`: A16 X16 solid-object pushout entry; branches to already-ported `CODE_C10BC4` (`unit156.asm`) or `CODE_C10BE4` (`unit170.asm`).
- `CODE_C10D2B`: Restores normal Mega Man sprite table (`DATA_81B89B` -> `$B89B` in `$2C/$2D`) and dispatches `DATA_C10D50_68k` (35 entries).
- `CODE_C10E8F`: Switches Mega Man into Super Adapter form (`DATA_81BD6A` -> `$BD6A` in `$2C/$2D`).
- `CODE_C118F5`..`CODE_C11942`: Uses `CODE_C13063` (returns Z-flag and direction bits in `d0.b`); `BIT #$0002` checks bit 1 of `d0`.
