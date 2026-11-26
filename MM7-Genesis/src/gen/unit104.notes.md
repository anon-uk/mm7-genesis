# unit104 notes

- CODE_C017E3: Y = $CB (DMA queue offset) can be odd, and $ED/$EF are odd, so every 16-bit access uses byte moves (LDWB/STWB). Table indices into DATA_80F6A1 are used as signed 16-bit `(a0,d1.w)` offsets; assumed < $8000 (table lies in $80F6A1..$80FFFF).
- CODE_C017E3: `LDA #$00 : XBA : TYA : ADC #$08 : TAY` (X16) is d0.w = $00:(Y+8 low byte); the high byte of Y is 0 as on the SNES (wraps within the byte).
- CODE_C017E3: `BIT.w DATA_80F6A1-1,x` translated as btst #6 (BVS) then tst.b (BPL) on the byte.
- CODE_C01856: the called routines (C136C5, C13619, C136E4, C3087C, C20000, C30694, C30740) leave D changed (annotations show D=0C80/0E80/16A0/...); the port just keeps whatever a5 they return, PHD/PLD saved/restored as a5 on the stack.
- CODE_C01856: `STA $0C08` at $C018C4 was never run; translated straight.
- CODE_C0212A: record pointers from DATA_808D1F used as signed `(a0,d1.w)` offsets (bank $80 table, < $8000 from base). Ends with SEP #$10 -> high bytes of d1/d2 cleared.
- CODE_C021A3: `JSR (DATA_C021D4,x)` -> local DATA_C021D4_68k table (X = 0/2). CODE_C027B6 is called with A8 (after C021D8) or A16 (after C02221); width handling is up to its translation (unit107).
- CODE_C02253: not in the input unit and has no known caller; translated from the disassembly anyway since it sits between C0224D and C02260 (no other unit defines it).
- CODE_C02260: BMI/BPL to CODE_C02277 (unit105) done as inverted branch + jmp.

## Review

Adversarial pass over every SNES instruction; no bugs found, no code changed.
- Macros checked: LDWB ends in `move.b` (flags from low byte only) and LDW/STW/STWB end in `ror.w`; no branch in this unit reads flags from them (all branches follow `move.b`/`sub.w`/`cmp.w`/`btst`/`tst.b`), so nothing is clobbered.
- CODE_C017E3: B accumulator matches on both exits (BEQ path: B = high byte of the list offset; loop exit: A = $00:Y). TYA in A8/X16 copies only the low byte, then ADC #8 wraps in 8 bits, TAY copies $00:lo; translation matches. BIT -1,x: only N/V used; order BVS then BPL preserved.
- Signed `(a0,d1.w)` offsets are provably safe: DATA_80F6A1 at $F6A1 and DATA_808D1F at $8D1F leave < $8000 bytes to the end of bank $80, so any in-bank offset is a positive 16-bit index.
- CODE_C018A0/C018B8: BCS after CMP -> bhs, BMI after CMP -> bmi (N of the 16-bit difference), STA from either path stores the right A. Odd $1DC5/$0C05 use byte moves; even $1DC8/$0C08/$D8/$DA/$AE/$B0 use LDW/STW.
- CODE_C021D8: final A = $0001 (B = 0 from `LDA #$0003`) matches `move.w #3` then `move.b #1`. STZ $29 (16-bit) clears $2A before it is set to 1, as on the SNES.
- CODE_C02253 verified against Routine_Macros_MM7.asm (LDA $0C1F / SBC $0C05 / ADC $2E / STA $2E).
- DATA_C021D4 has exactly two entries in the disassembly (C021D8, C02221); the 68k table matches.
