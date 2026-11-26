# unit115 notes

- CODE_C06410 / CODE_C064D6: `JMP (DATA_C06415,x)` / `JMP (DATA_C064DB,x)` became 68k tables `DATA_C06415_68k` / `DATA_C064DB_68k` (4 entries each, taken from the disassembly). $E1 is assumed to be 0/2/4/6; any other value jumps off the table, just as it would on the SNES.
- CODE_C06455 / CODE_C066CE: assume CODE_C1083B (unit118) returns 68k Z = SNES Z, d1.w = object address (X16), and keeps d2 (Y). The code after the call indexes RAM with `(a0,d1.w)`, where a0 = W.
- CODE_C066CE: the Y index into DATA_809E75 is a 16-bit value read from the table itself. It is used as a signed `d2.w` index, so it is correct only while Y < $8000. The table is small, so this should hold.
- CODE_C0664F / CODE_C066A5: INX in X8 is `addq.b` on d1 (wraps at 8 bits). PHX/PLX push and pop words, as the pilot lessons require.
- CODE_C0671F: $00A1 is an odd address, so it is read with two byte moves. $0C40/$0C42/$0C44 are even, so they use LDW/STW.
- CODE_C06436: `TRB $BA` with A=1 became `bclr #0`. No branch reads the Z result, so it is not reproduced.
- No hardware registers, no decimal mode, and no APU access in this unit.

## Review
- Checked every instruction against build/work/unit115.txt. I found no bugs, so the .asm is unchanged.
- Both jump tables match the disassembly order (DATA_C06415 / DATA_C064DB). The offset $E1*2 into 4-byte entries equals the SNES byte offset $E1 into 2-byte entries.
- The CODE_C1083B contract is confirmed against src/gen/unit118.asm. On found, CODE_C10886 sets Z=1 and C=0. On not-found, `move.b #1,d0` plus `ori #$11` leaves Z=0. d1.w holds the slot and d2 is never touched. It clobbers d0/a0, and this unit reloads both after the call.
- SEP #$30 at C06482, C06672 and C06702 clears the high bytes of d1/d2. The hidden B is kept in C066CE (move.b leaves the high byte from the 16-bit TAY load in place, as on the SNES). C0671F leaves the full 16-bit result in d0, as the SNES leaves A/B.
- The flag paths hold. The Z for the BNE in C0648E/C06511 comes from the last move.b of the DEC value, and that equals the SNES Z from DEC. There is no carry-dependent code in this unit.
