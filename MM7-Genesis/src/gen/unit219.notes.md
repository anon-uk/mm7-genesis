# unit219 notes

- No hardware register accesses.
- `CODE_C3DB37`: `CMP / SEP #$20 / LDA #$00 / ROR` shifts SNES carry (= inverted 68k borrow) into bit 7 of A; translated via `scc d0 / andi.b #$80, d0`.
- `CODE_C3DB59`: branches to `CODE_C3DBC3` jump into `unit220`.
