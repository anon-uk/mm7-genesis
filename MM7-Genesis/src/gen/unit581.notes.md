# unit581 notes (`CODE_C27832..CODE_C27944`, `CODE_C27A0A..CODE_C27A79`)

- Skipped already-ported `CODE_C27948..CODE_C27A06`.
- `CODE_C278B8`: `BIT.b $13` executes in A16 mode; bit 14 (V flag) is bit 6 of `$14(a5)` (`btst #6, $14(a5)`).
- `CODE_C27A0A`: Preserved Carry from `CODE_C30371` across `SEP #$10` (`andi.w #$00FF, d1/d2`) via `move.w sr, d7` / `move.w d7, ccr`.
- `CODE_C27A66`: Preserved N flag of `BIT.w $0037,x` across `SEP #$10` by testing `d3` after clearing high bytes of `d1`/`d2`.
