# unit119 notes

- All blocks: D=$0C00 (player object), direct page mapped as `$xx(a5)`; assumes the caller has a5 = W+$0C00 (even), so even offsets use LDW/STW and odd ones ($05, $47) use byte moves.
- CODE_C10EFC: `LDA.w #DATA_81B89B` stored to $2C as the literal SNES low word `$B89B` (the DATA_ label is a Genesis equate, so its value can't be used). A ends as $FA06 when CODE_C008F4 is called (high byte from the earlier `LDA #$FA00`), kept faithfully.
- CODE_C10EF1 / CODE_C10FA0 / CODE_C110C6: jump tables rebuilt as `DATA_xxxx_68k` dc.l tables. DATA_C110D7 has 36 entries; only CODE_C1111F and CODE_C111BA are in this unit, the rest are external (stubs until ported).
- CODE_C1111F (C12594), CODE_C11163 (C12BD5), CODE_C1117A (C12B98), CODE_C111DB (C125B3), CODE_C111EA (C12B98): assume the carry-return convention (68k C = SNES C). CODE_C1117A assumes C13063 returns 68k Z = SNES Z.
- CODE_C111EA: conditional branches to CODE_C11204 / CODE_C11201 / CODE_C1121B (in unit120) done as inverted branch + jmp.
- CODE_C1119A: `JMP CODE_C132E3` from inside a JSR'd subroutine kept as jmp (the callee's RTS returns to CODE_C1113E right after its `bsr CODE_C1119A`, as on the SNES).
- CODE_C111BA: `BIT $14 / BVC` → `btst #6`; X16 stretch ends with SEP #$10 → d1/d2 high bytes cleared.
- No hardware register access, no decimal mode.

## Review
- Went through every instruction against unit119.txt and the disassembly. No bugs found and no code changed.
- The three jump tables match the disassembly entry for entry (DATA_C10EF6: 3, DATA_C10FA5: 3, DATA_C110D7: 36). X is already a byte offset into a word table, so `add.w d3,d3` indexes the dc.l tables correctly.
- Callee return conventions checked against their translations. C12594, C125B3, C12BD5 and C12B98 (units 123 and 125) return the SNES carry in 68k C/X via `ori/andi ccr`. C13063 (unit126) returns the SNES Z from `andi.b` or `move.b #imm`. All the branches here have the right sense.
- C125B3's not-run path drops its caller's return address (`addq.l #4,sp`) and jumps to C1111F. That matches the SNES `PLA/PLA` because C111DB reaches C125B3 with a plain `jsr`.
- Widths and alignment: $05 (1DC5) and $47 are odd and use byte moves. $08, $18, $1A, $70, $72, $0000 and $0002 are even and use LDW/STW. STW/STWB swap the register back, so d0 keeps the hidden B byte (A=$FA06 before C008F4 and $F80E before C03205, as on the SNES). STX $18 with X=$FF00 writes $18=$00, $19=$FF, and SEP #$10 then clears d1.
- The carry-in for ADC #$0080 and ADC #$0013 comes from REP #$21 (C=0), so plain `addi` is right.
- The labels this unit reaches in unit120 (C11201, C11204, C1121B) exist there. C111EA ends in `jmp`, so nothing falls through.
