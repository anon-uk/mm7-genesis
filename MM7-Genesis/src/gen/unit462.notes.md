# unit462 notes (C1 handlers, shard c1)
Labels: CODE_C14391, CODE_C146CF (+C146DE C146F4 C146F7 C14707), CODE_C1471A (+C14748 C14753 C14757 C1475A C14765 C14787), CODE_C14788 (+C147AD C147BC C147CC C147E5 C147F5 C1481B C1483E), CODE_C1484C (+C14869 C14888), CODE_C14889 (+C1489E C148D0). Entry A8 X8, D = object (a5).
- **CODE_C146FC**: `PHD / PEA $0C00 / PLD / JSL C12A72 / PLD / BCS`: a5 temporarily = `W+$0C00`; carry returned by C12A72 survives the PLD (movea does not touch flags).
- **CODE_C14788**: the `BVC` at C147A7 uses V from `BIT.w $0C14` (bit 6 of `$0C14`); nothing between modifies V, so it is re-tested with `btst #6,(W+$0C14).w` (Z set = V clear). `LDX.w $0C02` / `CPX.b #$10` are 8-bit (X8; CODE_C14E20 returns X8).
- **CODE_C147FF / C14820**: divisions. `STA.w $4204` -> `move.w d0,(HW_4204).l`, `STA.w $4206` -> `jsr HwDiv` (divisor $12), `LDA.w $4214` -> `move.w (HW_4214).l,d0`. The PHA/PLA delay pairs were dropped.
- **CODE_C1484C**: the 16-bit `SBC.b $1D` at C14859 leaves its carry live through `STZ/BIT/BPL/DEC` into the 8-bit `SBC.w $0000` at C1486B (multi-byte subtraction). Kept as the 68k X flag: `sub.w` then `subx.b`; the `DEC.w $0000` of a known 0 is written `move.b #$FF` so X is not touched.
- **CODE_C148B2/C148C1**: `SBC.w #$0002` after `REP #$21` has carry 0, written `subi.w #$0003`.
- CMP/BCS/BCC translated as bhs/blo (carry inversion); the JSL/JSR callees that return a carry (C12A72) use the carry convention (bcs = bcs).
