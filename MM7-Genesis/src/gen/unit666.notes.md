# unit666 notes
- CODE_C32ECF/C332AC: A8 X8 assumed (entry via state dispatch); TAX done as zero-extend into d1.
- CODE_C32F50, CODE_C33128 (CODE_C3312D): PLA / PLA PLA drop the SNES JSR return, so `addq.l #4,sp` (one 68k return address), then jsr C108EF / rts.
- CODE_C32F50 begins REP #$31 (A16 X16); CODE_C33134 returns with A16 (no SEP) as in the original.
- CODE_C331E4: after REP #$30 it jumps to CODE_C331C1 (unit164) with 16-bit modes; no register fixups needed.
- CODE_C33128/C32E84: CODE_C32E84 reloads a0 itself since it is also a label entry point.
- Jump tables DATA_xxxx_68k copy the contiguous `dw` run after each DATA_ label; the real table length is unknown (may include entries of a following table).
- CODE_C32EA4 calls CODE_C30E73 with A16 = $0070.
