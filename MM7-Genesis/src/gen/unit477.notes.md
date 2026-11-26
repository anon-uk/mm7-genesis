# unit477 notes (`CODE_C15A12..CODE_C15C32`)

- `CODE_C15AFC`: jump table `DATA_C15B1E_68k` added.
- `CODE_C15B10`: `PLA : PLA` drops 16-bit SNES JSR return address (`addq.l #4, sp` on 68000).
- `CODE_C15B2D`: `CODE_C30371` returns carry (C/X) and A8/X8 before `CODE_C15B59`.
