# unit741 notes (CODE_C37B0E..CODE_C37D57)

- `CODE_C37B0E`: `$0C05` is an odd address; loaded byte-wise as 16-bit little-endian instead of `LDW`.
- `CODE_C37BB8`: `andi.w #$00FF, d1` for `SEP #$10` is placed before `move.b d0, $3E(a5)` so `bpl.s CODE_C37BC9` sees the exact N flag from `LDA.w $003E,x`.
- `CODE_C37BCA`: `TDC` computed as `a5 - $8000` (low 16 bits of `a5` minus `W & $FFFF`).
- `CODE_C37C57` / `CODE_C37CCC`: `$7EFD0D`, `$7EFE0D`, `$7EFD61`, `$7EFE61` mapped to `WRAM7E+$7D0D/$7E0D/$7D61/$7E61`.
- No direct hardware register pokes or traps in this unit.
