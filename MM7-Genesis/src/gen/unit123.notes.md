# unit123 notes (CODE_C12466 .. CODE_C126B4)

- All routines run with D = $0C00; direct page goes through `a5` (caller must have a5 = W+$0C00).
- CODE_C124D7 / CODE_C125D2 / CODE_C12670: `JSR CODE_C12EF7 : BMI` -- C12EF7 ends with a 16-bit `SBC` then `SEP`, so N is the sign of A.w. I test `tst.w d0` after the call instead of relying on the callee's 68k flags (needs unit126 to leave the 16-bit result in d0.w, which faithful translation does).
- CODE_C124ED: `JSR CODE_C12A59 : BEQ` -- every exit of C12A59 sets Z from an 8-bit LDA, so `tst.b d0` after the call.
- CODE_C125CA (not run): `PLA : PLA` drops the caller's JSR return address -> `addq.l #4,sp`, then `jmp CODE_C1111F`. Only correct if C125B3 is entered with a single return address on the stack (as on the SNES).
- CODE_C1260A (not run): DB = $C4 inside (PHB/PLB, no code). `($10),y` and `($10)` read bank $C4 ROM at SNESROM+$040000 + pointer (+Y not wrapped to the bank, as on the 65816). The 8-bit PHA/PLY pair is a byte push/pop on the 68k stack (balanced, no stack-relative reads). TAX in X8 takes only the low byte of ($12 & $7F) << 1.
- CODE_C1265D: `BNE CODE_C126BA` targets a CLC/RTS in unit124 -> inverted branch + `jmp`.
- CODE_C12527/C12530: the DATA_809F02 / DATA_809F0B pointer bytes are written as literal constants ($02/$9F, $0B/$9F) since the DATA_ equates are Genesis addresses.
- No hardware register accesses in this unit.

## Review
- Checked every instruction against build/work/unit123.txt. Found no real bugs, so I left the code unchanged.
- C12EF7 (unit126) ends with `sub.w d3,d0`, so d0.w holds the 16-bit SBC result and `tst.w d0 / bmi` is correct. C12A59 (unit125) leaves A in d0.b on every exit, so `tst.b d0 / beq` is correct. C12F41 returns carry by the unit convention, so `bcs` is correct.
- C125B3 and C12594 are entered only via `jsr` (unit119 and unit120). The `addq.l #4,sp` at C125CA therefore drops exactly one 68k return address.
- C1260A: the byte PHA/PLY pair is balanced. a0 still points at SNESROM+$040000 when the final `($10)` and `($10),y` reads run. Y=2 and X=low byte of the table index both match the SNES. The B accumulator keeps the high byte of the pointer sum after SEP, as on the SNES.
- C12539: the 16-bit $1DC5/$1DC8 reads are at odd addresses, and the stores to $0C05/$0C08 go through a5. Both use byte moves, so neither can crash on an odd address.
