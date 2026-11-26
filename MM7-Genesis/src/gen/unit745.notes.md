# unit745 notes (CODE_C387B0..CODE_C389F8)

- `CODE_C387B0`: `d1`/`d2` masked after `jsr (a0)` to preserve X8 invariant after `CODE_C387EC` (`REP #$30`) and `CODE_C388CA` (`CODE_C108C5`).
- `CODE_C38849`: `$0C05` is odd; loaded byte-wise into `d1.w`.
- `CODE_C389D5`: `DEC $18` is 16-bit LE in `A16`; `tst.w d0` before `bpl.s` preserves exact sign check after byte stores.
- No direct hardware register pokes or traps in this unit.
