# unit130 notes

- General: `BIT.b $13` runs with A16 in C1504A, C15055, C15115/C15130, so it reads the word $13/$14: V = bit 6 of `$14`, N = bit 7 of `$14`. Translated as `btst #6/#7, $14(a5)`.
- CODE_C150B7: the disassembly writes `JSR.w CODE_C04FCD`, but a `JSR.w` in bank C1 goes to `$C1:4FCD` = CODE_C14FCD (in this unit). The trace agrees (C14FCD runs with D=0CC0, the same as C150B7). Translated as `bsr CODE_C14FCD`. The same disassembly label comes up again at disasm line 37479, so someone should check that call too.
- CODE_C15055: `LDA.w $0000,x` with DB=$80 indexes a bank-$80 ROM table (DATA_809F82 + 2*$37). A local helper (`CODE_C15055_xpt`) maps X < $8000 to low RAM and X >= $8000 to ROM.
- CODE_C15017 / C1503E: return the carry with the 68k C and X flags equal to the SNES carry (pilot convention). C1508A uses `bcc` with the same sense.
- CODE_C150A9 / CODE_C150B6: never run in the reference run and not in the input. I translated them from the disassembly because they are entry 2 of DATA_C150A3. `PLA : PLA` drops the 2-byte JSR return address, which is `addq.l #4, sp` on the 68k.
- CODE_C15DB5 (not run): it starts with `BEQ`, which tests the caller's Z flag. It returns the caller's flags with V set (`SEP #$40`) when it spawned a child and V cleared (`REP #$40`) when it did not. It assumes CODE_C10854 returns A8 X16 with Z=1 when it finds a slot (as unit118 implements it). It clears the high bytes of X and Y on exit, because the caller is X8.
- CODE_C15144 (not run): it assumes CODE_C03C3C returns in A8, because the `INC`s that follow are byte INCs, as they are after the other C03C3C calls in the trace.
- CODE_C16763: the borrow from the 16-bit `SBC $1A` is carried into `SBC #$00` on $09 through the 68k X flag (`subx`). STWB, move.b and moveq all leave X untouched.
- DATA_C150A3 / DATA_C16735: rebuilt as 68k long tables (`*_68k`). CODE_C16788 (entry 2 of DATA_C16735) lives in unit131.
- No hardware register access, APU access or decimal mode in this unit.
