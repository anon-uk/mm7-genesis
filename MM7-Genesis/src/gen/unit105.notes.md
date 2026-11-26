# unit105 notes (CODE_C02277 .. CODE_C0243A)

- All routines except CODE_C0243A assume D = $1DC0 (a5, even). Odd direct-page words ($05, $1F, $21) use LDWB/STWB byte moves; even ones use LDW/STW, which relies on a5 being even (true for D = $1DC0 / $1E10).
- CODE_C02277: SNES returns carry from `ADC $30`; CCR is saved around the STW (whose `ror` would clobber C), so on return C = X = SNES carry. It is reached by BMI/BPL from CODE_C02260 (unit104); no caller is known to test the carry. Clobbers d7.
- CODE_C0227D / C022C0: X8 counters loaded with `move.b` into d1 (high byte assumed 0 per the X8 invariant). C0228E/C022A6 were not run in the reference.
- CODE_C02304: BMI/BPL after 16-bit CMP translated as 68k `bmi`/`bpl` (N only, same as SNES, no overflow correction). Sections for $36/$38 (C02378..C023DE) were never run.
- CODE_C02401: `BEQ / BCC` after CMP folded into `bls`; `BCS` after CMP -> `bhs`.
- CODE_C0243A: entered in A8 with D unknown; PHD/PLD as push/pop a5. `LDA #$1E10` is kept in d0.w (overwritten right after). JSR (DATA_C02468,x) / (DATA_C02480,x) use new 68k tables DATA_C02468_68k / DATA_C02480_68k (dc.l, 12 entries each, same order as the disassembly). Targets CODE_C02498..CODE_C0258B, CODE_C025FB, CODE_C027B6, CODE_C027DB and CODE_C0260E are outside this unit (jsr/table, absolute). X index ($01) is assumed even and < $18, as in the original.
- No hardware registers, APU, or decimal mode in this unit.

## Review
- Adversarial pass over every instruction: no bugs found, no code changed.
- Checked: flags between each SNES flag-setter and its branch (stores via `move.b` keep Z from DEX/INX; `cmp`/`sub` immediately precede every bmi/bpl/beq/bls/bhs); `BEQ/BCC` -> `bls` and `BCS` -> `bhs` after CMP in C02401 are correct unsigned senses; C02277 keeps C = X = SNES carry across STW (ror does not touch X; CCR restored).
- Widths: every A16 load/store is 16-bit; `AND #$00FF` of $2A/$25 is done as a zero-extended byte load; X8 counters use `.b` on d1, with the high byte zero by invariant (LDX #imm via moveq also clears it).
- Alignment: odd words $05/$1F/$21 (both D = $1DC0 and $1E10) and $0C05/$0C1F/$0C21 use LDWB/STWB; $0C08, $00B2, $00B4 and all other even words use LDW/STW. DB=$80 with addresses < $2000 maps to W+.
- Jump tables DATA_C02468_68k / DATA_C02480_68k match the disassembly entry for entry (12 each); X8 index from $01 is doubled for dc.l. A at dispatch equals the $08 value, as on the SNES (STWB restores d0).
