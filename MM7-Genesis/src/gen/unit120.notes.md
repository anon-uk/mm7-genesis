# unit120 notes

- All routines: D=$0C00 (Mega Man object), so direct page is `$xx(a5)` with a5 = W+$0C00 assumed set by the caller (as in unit104). 16-bit DP values are accessed byte-wise (LDWB/STWB).
- CODE_C1132B: entry 4 of DATA_C11321, never run and in no unit; translated by hand from the disassembly (LDA #$0400 : STA $1A : STZ $4C : BRA CODE_C1134B).
- CODE_C11204/C11276/C112E8/C1138C/C1141A: rely on CODE_C13063 returning SNES Z in 68k Z and its A value in d0.b (later `BIT #$02` tests d0). CODE_C12B98/C125B3/C125F0/C12603/C1265D/C126BC/C12BD5/C12594 return SNES carry in 68k C.
- CODE_C1121E: `BIT $17` V flag is kept across LDA/AND/DEC/STA/LDX by saving $17 in d3 and testing bit 6 at the BVC.
- CODE_C1127E / C112FA / C11391: `LDX.w #$FE80/$0180` in X16 then `STX $18` (16-bit) then `SEP #$10`; d1 is masked to $00FF afterwards (d2 masked too, harmless).
- CODE_C117D4: block runs in X16 and branches into CODE_C117E8 / CODE_C117F2 (unit121) with d1.w full 16-bit and A = $41 in d0.b; those do `SEP #$10` themselves.
- Dispatch tables DATA_C1123E, DATA_C11321, DATA_C117B1 have 68k copies (`_68k`); X = $03 is already a word offset, so the long-table index is X*2. Entries CODE_C1180C / CODE_C117FF live in unit121.
- No hardware registers, no decimal mode.

## Review
- I checked every block against unit120.txt and the disassembly, including the three dispatch tables (entries and order match, and $03 values of 0/2/4/6/8 are used as X*2 long offsets). I found no bugs and changed no code.
- CODE_C1137A: LDWB ends in `move.b`, so its Z flag covers only the low byte. The added `tst.w d0` is needed and correct. CMP $47 then BCS becoming `cmp.w d3,d0` / `bhs` is correct.
- CODE_C13063 (unit126) returns d0.b = 0, 1 or 2, and Z comes from the final `move.b`/`andi.b`, so the `btst #1,d0` after it matches the SNES `BIT #$02`.
- CODE_C12594 (unit123) returns carry with `ori`/`andi` on the CCR, so the `bcc` is correct.
- CODE_C117D4: X still holds its X8 value when the BVS goes to CODE_C117E8. That is fine because CODE_C117E8 loads X before using it.
- Still a stub: CODE_C132D2 (reached only from the not-run paths in CODE_C1125C and CODE_C113F4).
