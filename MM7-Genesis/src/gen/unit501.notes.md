# unit501 notes
- Covers `CODE_C21803..CODE_C21A6F` (first half of enemy state machine `CODE_C21803`).
- `CODE_C218EB`: SBC carry out is live across `STA $35`, `SEP #$20`, `BIT $14`, `REP #$20`, `BVC`, `LDA $35`; saved in `d4` via `scs d4` right after `sub.w` (`d4 != 0` = borrow = SNES C=0).
- `CODE_C21897` / `CODE_C21937`: odd 16-bit writes to `$1D` use byte stores (`clr.b`/`STWB`).
- No hardware register pokes in this unit.
