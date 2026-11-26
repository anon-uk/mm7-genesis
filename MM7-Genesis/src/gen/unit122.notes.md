# unit122 notes (CODE_C12226 .. CODE_C12463)

- All routines run with D = $0C00 (player object); direct page is `$xx(a5)`, caller must have a5 = W+$0C00.
- CODE_C12347 / CODE_C123A9 / CODE_C12417 / CODE_C1242E: `REP #$21` clears carry, so `SBC #n` really subtracts n+1 (C12347: -7, C123A9: -$0A, C12417: -$16). The second `SBC #$000D` in C12347 runs with carry set by the preceding CMP (BCC not taken), so it is a plain -$0D.
- CODE_C12417 / CODE_C1242E: `CMP $0BE2` carry shifted into $68/$69 with `ROL`; done with `shs d4 / add.b d4,d4` (X = SNES carry) then `roxl.b`.
- CODE_C123E7 -> CODE_C123F8: 24-bit subtract; the borrow from `SBC $1A` (16-bit) rides in the 68k X flag across move/clr/ror stores into `subx.b` for `SBC $70`. `DEC $70` of a known 0 is written as `move.b #$FF` to keep X.
- CODE_C122FF: `BIT $14 / BVC` becomes `btst #6,$14(a5) / beq` after the table load (load does not change V on the SNES).
- CODE_C1223C: most of it is "not run"; the X16 object writes after CODE_C1083B use byte moves (object +5 / +8 words; object base $10C0+n*$20 is even, but byte moves are used anyway).
- CODE_C1083B (not yet ported here) is assumed to return Z = found and X16 = object in d1.w, keeping Y. A's high byte after it is clobbered on the SNES; the following code reloads A, so no dependency.
- CODE_C1023D assumed to keep d1/d2 (it is PHP/PLP + A only).
- CODE_C12226 ends with `jmp CODE_C12166` (outside unit); CODE_C123A6 calls `CODE_C132B7` (outside unit).
- No hardware register accesses in this unit.

## Review
- Checked every instruction against build/work/unit122.txt; no bugs found, no code changed.
- Carry-in: C12347 (-7, then -$0D after the CMP left carry set), C123A9 (-$0A), C12417 (-$16), C1242E (+$0C) all correct for `REP #$21`.
- C12417/C1242E: `shs`/`add.b` gives X = SNES carry from the CMP before `roxl.b`; the high byte of d0 (B) still holds the 16-bit compare value, as on the SNES.
- C123E7: X keeps the borrow across move/ror/clr/`move.b #$FF` into `subx.b`, which is correct.
- C122FF: V from `BIT $14` survives REP/LDA on the SNES, so `btst #6 / beq` after the load is equivalent.
- CODE_C1083B (disasm: REP #$31 ... found `SEP #$22`, not found `LDA #$01`) does return Z = found and X16 = object, and does not touch Y. That matches the assumption.
- Word accesses: $0BE2/$0BE4/$0C08/$0C1A/$0C5A are even (LDW/STW ok); $0C05/$0C07 and every indexed object access use byte moves.
