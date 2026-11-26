# unit214 notes

- `CODE_C391E6`..`CODE_C396D5`: Visual/effect objects (debris, splashes, boss/enemy attachments).
- Added 68k jump tables `DATA_C391F0_68k`, `DATA_C3922A_68k`, `DATA_C3945E_68k`, `DATA_C394E0_68k`, `DATA_C3964B_68k`, `DATA_C3967D_68k` from `Routine_Macros_MM7.asm`.
- `CODE_C394BD`: `PLA / PLA` (dropping the 2-byte SNES `JSR` return address from `CODE_C39450`) translated as `addq.l #4, sp` (4-byte 68k return address).
- `CODE_C39251` and `CODE_C39637`: Mask `d1`/`d2` high bytes for `SEP #$10` before `cmpi.b`/`tst.b` so Z flag is preserved for the following branch.
- `CODE_C39685`: Branches to `CODE_C396D9` (outside unit214) via inverted branch + `jmp`.
- No direct hardware register accesses in this unit.
