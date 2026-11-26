# unit173 notes

- `CODE_C15C37`: Uses `DATA_C15C63_68k` jump table (2 entries: `CODE_C15C67`, `CODE_C15CFE`).
- `CODE_C15C67`: Disassembly writes `JSR.w CODE_C04FCD`, which in bank `$C1` is `$C1:4FCD` (`CODE_C14FCD`, same disassembly quirk noted in `unit130.notes.md`). Translated as `jsr CODE_C14FCD`.
- `CODE_C15D5F`: 16-bit `PLA` drops the 65816 return address to `CODE_C15C37`; translated as `addq.l #4,sp`.
- `CODE_C15E1A`: Preserves caller Z and C flags on entry, sets V flag (`ori #$02,ccr`) on matched exit, or jumps to `CODE_C15E16` (which clears V). Note `DEC $0BC9` at `$C15E41` executes in A16 mode (odd address `$0BC9`), translated with `LDWB`/`STWB`.
- No direct SNES hardware register accesses in this unit.
