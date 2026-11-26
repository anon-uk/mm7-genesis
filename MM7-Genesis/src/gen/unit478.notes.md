# unit478 notes (`CODE_C15C33..CODE_C160DD`)

- `CODE_C15C37..CODE_C15E3E`: skipped (already ported in `unit173.asm` and `unit130.asm`).
- `CODE_C15E49`, `CODE_C15F66`: jump tables `DATA_C15E87_68k` and `DATA_C15FA9_68k` added.
- `CODE_C15F5E`, `CODE_C15F81`, `CODE_C15F85`: `PLA : PLA` drops 16-bit SNES JSR return address (`addq.l #4, sp` on 68000).
