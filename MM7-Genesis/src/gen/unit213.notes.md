# unit213 notes

- `CODE_C37DA8`..`CODE_C37E95`: Boss shutter door opening, room scroll/player walk-through, and closing.
- `CODE_C37FEB`..`CODE_C380E6`: Rotating wheel/platform object.
  - `CODE_C37FFF` / `CODE_C380D9`: `BIT.b $0A` in A16 tests bit 15 of the 16-bit LE word at `$0A(a5)` (= bit 7 of `$0B(a5)`), translated as `tst.b $0B(a5)`.
  - `CODE_C38075`: 24-bit angle accumulation `$1C..$1E += sign_ext($28)` preserves carry in 68k X flag across `STW`/`move.b`/`tst.b`/`move.b #$FF,d0` into `addx.b`.
  - `CODE_C380D0`: Preserves carry from `CODE_C10A7E` across `PLX` using `move sr,d7` / `move d7,ccr`.
- `CODE_C39153`..`CODE_C391E0`: Effect/projectile object.
- Added 68k jump tables `DATA_C37FF9_68k`, `DATA_C39158_68k`, `DATA_C39166_68k`, `DATA_C391AE_68k` from `Routine_Macros_MM7.asm`.
- No direct hardware register accesses in this unit.
