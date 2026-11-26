# unit100 notes

- CODE_C00019 / C0002D / C0003A: boot PPU init-list walker (DATA_808000). Every
  `STA ($10)` targets a PPU/CPU register, so both stores trap ($C00030, $C00038).
  The port never reaches this: src/sched.asm runs VdpInit and falls into
  CODE_C00043. The LSR "wide entry" carry is kept in bit 0 of d7 across
  INX/INC/DEC. Code after the first trap is kept for completeness only.
- CODE_C00048: boot RAM-clear loop. Not reached in the port (sched.asm clears
  RAM itself and also calls GenRamInit, which this loop does not). It jumps
  into sched.asm's CODE_C00054 with a0 = DATA_808067 and a1 = W, as that code expects.
- CODE_C00113: the SNES `PLP` balances the `PHP` in CODE_C00109; the hand-written
  C00109 pushes nothing, so C00113 is just `jmp CODE_C00114`.
- CODE_C00640: unit001 only inlined it. It is defined here (`andi #$EE,ccr` = CLC).
- CODE_C0076F / C00791: `PHP : SEP #$30 : ... : PLP` clears the X/Y high bytes
  (andi at entry), as on the SNES.
- CODE_C007B5 / C00876: `DATA_80813A,x` with X16 is indexed with `d1.w`
  (signed). It is wrong if a table offset is ever >= $8000. These are bank $80
  ROM tables, so the offsets should be small.
- CODE_C00821: the palette source is bank C4 ROM (`SNESROM+$040000+Y`, Y
  zero-extended). ASL x5 before ADC leaves carry 0 (value <= $1FE0), so it is a
  plain add.
- CODE_C0094B: the jump table DATA_C00960 is mirrored as DATA_C00960_68k (X = $DF
  is already a word offset, so the long index = X*2).
- CODE_C00A49: assumes CODE_C1083B (unit118) returns 68k Z = SNES Z and X16 =
  the slot address in d1.w. `PHP/PHD ... PLD/PLP` around CODE_C30740 saves a5
  only. The SEP #$30 after it clears the X/Y high bytes.

## Review

- CODE_C007B5: `LDA $0BC5` was translated as `tst.b`, so A (d0) was not loaded.
  When $0BC5 != 0, or when no channel fires, the routine returns with A = $0BC5
  on the SNES. Fixed: `move.b (W+$0BC5).w,d0`.
- CODE_C00A42: `LDA $E0` loaded d0 only on the non-zero (JMP CODE_C00AD1) path.
  On the BEQ path into CODE_C00A49 (and CODE_C03D68), A must be 0. Fixed: load
  first, then branch.
- CODE_C00019: the A16 `LDA $0001,x` now also sets d0.w (B:A) before `STA $10`.
  This was cosmetic only, since the code traps right after.
- Checked with no change needed: carry from LSR kept in d7 bit 0; BCC after CMP
  maps to `blo`; the ASL x5 before ADC in C00821 leaves carry 0; PEA $80C4/PLB
  gives DB=$C4; C00821 pushes and pops X/Y as words; SEP #$30 clears the X/Y high
  bytes; the C00960 table matches the disassembly (5 entries); C1083B (unit118)
  returns Z and d1.w as assumed, and its found path leaves X16 (SEP #$22 only),
  so `d1.w` indexing in C00A49 is right; nothing else calls C00113 or C00048.
