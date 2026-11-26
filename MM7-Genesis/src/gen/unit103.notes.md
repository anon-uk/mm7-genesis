# unit103 notes

- CODE_C01395_ptr (local helper): builds the 24-bit script pointer [$78-$7A] and resolves it with GenSnesPtr (bank can be ROM or RAM). Used by every `LDA [$78]` in this unit; preserves d0-d7.
- CODE_C013FF: the carry from the 8-bit `CLC : ADC $7D` stays live across `STA/REP/LDA/AND/STA/LDA/AND` and feeds the 16-bit `ADC $B8`. Carried in the 68k X flag (only move/ror/andi/moveq in between) and consumed with `addx.w`. Check this one if $B8 drifts.
- CODE_C01426: `LDX $CD` / `STX $CD` (16-bit, odd address) use byte moves. The $7EE000 queue is indexed with d1.w as a signed offset, which is correct only while $CD < $8000.
- CODE_C01479: `INC.b $78` runs with A16, so it is a 16-bit increment of $78-$79.
- CODE_C01611 / CODE_C0161B return their result in Z (68k Z = SNES Z). The `$0C41` branches were not run in the reference playthrough.
- CODE_C01625 runs with D=????. `STA.w $002C` is absolute with DB=$80, so it goes to (W+$2C) and a5 is not used.
- CODE_C0174E: `LDA DATA_80EF48+2,y : ASL x4` then `LDA +3 : BCC` is written as `btst #4` on the +2 byte. The A high byte (B) carries over from the 16-bit `LSR x4`, the same as on the SNES.
- CODE_C0174E: `TAY` with A8/X16 copies the full 16 bits of d0. The high byte is 0 from `LDA #$0000`.
- CODE_C017E0 and CODE_C017E3 are in unit104 and are reached with jmp/jsr.
- No hardware registers, APU ports or decimal mode in this unit.

## Review
- Adversarial pass over every SNES instruction: no bugs found, no code changes.
- CODE_C013FF: checked that LDW/STW (move + ror), andi, moveq and move.b leave the 68k X flag alone, so the `addx.w` sees the carry from `ADC $7D`. Correct.
- CODE_C01426: the three `$7EE000` stores happen in SNES order (x/x+1, x+3/x+4, then x+1/x+2 overwrites x+1). PHY/PLY push words, so the high byte stays 0 for the 8-bit `DEY`. A = 0 on exit, as on the SNES.
- CODE_C01611/C0161B: Z comes from `move.b`/`andi.b` and survives `rts`. The callers use `bne`. Correct.
- CODE_C0174E: B (the high byte of d0) keeps the `LSR x4` result through the 8-bit loads, and the `btst #4` stands in for the ASL x4 carry. a4 is reloaded after every call. Correct.
- CODE_C01625/C01739: the absolute `$002C` and the D=0 direct page `$2C` both map to (W+$2C). Correct.
