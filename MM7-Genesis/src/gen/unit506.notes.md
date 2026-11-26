# unit506 notes
- Covers `CODE_C224DF..CODE_C227FF`.
- `CODE_C225B6`: entered in A16 (`d0.w` = clamp limit); compares `$1A` against `$0000` using signed N (`cmp.w d3, d0 / bpl`).
- `CODE_C22792`: `REP #$20 / LDA $1A / SEP #$20 / BPL`: tests bit 15 via `tst.w d0 / bpl`.
- No hardware register pokes in this unit.
