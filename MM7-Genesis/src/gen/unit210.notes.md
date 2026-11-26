# unit210 notes

- `CODE_C33D8E`..`CODE_C33E13`: Floating enemy states/helpers (D = `$1A00`). `CODE_C33D9E` decrements 16-bit LE word at odd offset `$33(a5)` in A16 mode.
- `CODE_C35B0E`..`CODE_C35C44`: Enemy/projectile object (D = object slot in `a5`). Added `DATA_C35B16_68k`, `DATA_C35B44_68k`, `DATA_C35B8F_68k`, `DATA_C35B9D_68k`, `DATA_C35BCA_68k`, `DATA_C35C06_68k` jump tables from `Routine_Macros_MM7.asm`.
- `CODE_C36961`..`CODE_C36A82`: Projectile & debris spawner (D = `$0EC0`). Added `DATA_C36975_68k` and `DATA_C369CD_68k` jump tables.
- `CODE_C36A60`: `AND #$03 / TAY` in A8 X16 zero-extends `d0.b` into `d2.w` to index the 4-byte `DATA_80C7DD` table.
- `CODE_C36A7C`: Branches to `CODE_C36A85` (in `unit211`) via inverted branch + `jmp`.
- No direct hardware register accesses in this unit.
