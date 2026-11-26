# unit742 notes (CODE_C37E96..CODE_C37FEA, CODE_C380E7..CODE_C3820F)

- `CODE_C37E96`: sub-handlers (`CODE_C37EBF`, `CODE_C37F33`, `CODE_C37F8F`, `CODE_C37FC9`) return with `X16`; `d1`/`d2` high bytes are masked after `jsr (a0)` before calling `CODE_C03C17` to preserve the X8 invariant.
- `CODE_C380EC`: `REP #$31` clears carry before `SBC #$001F`, so `A - $001F - 1 = A - $0020` (`subi.w #$0020, d0`).
- `CODE_C381D1`: `CODE_C1083B` returns `X16`; `d1`/`d2` are masked at `CODE_C3820F` before `CODE_C03C9E`.
- No direct hardware register pokes or traps in this unit.
