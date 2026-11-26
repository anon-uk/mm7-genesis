# unit142 notes

- CODE_C39060: `LDA.l $306000,x / INC / STA.l / CMP.l $306000,x` is an SRAM-presence probe (likely anti-copier). The cartridge has no SRAM at $30:6000, so it is translated as "no SRAM": the read is open bus ($30, the operand's bank byte as Snes9x emulates it), the store is dropped, the compare never matches, and `STZ $1FEC` runs (matches the reference run, where CODE_C39098 was never executed). A leaves as $31. CODE_C39098 (INC $1FEC) is kept but unreachable.
- CODE_C33BE2: reads `LDA.w $00F2` (absolute, $00F2) but increments `INC.b $F2` with D=$1A80 (i.e. $1B72). Translated literally as written; looks like an original-game quirk/bug, not a translation choice.
- CODE_C33B5B: `LDA ($0C),y` uses GenSnesPtr with bank DB=$80; pointer + Y computed as a 24-bit add (bank carry if it crosses $FFFF). B (high byte of d0) is preserved via d7.
- CODE_C35FA8: Y (from DATA_80C6DC) and X (from DATA_80C6D6 + offset) are bank-$80 pointers; resolved through local helper CODE_C35FA8_ptr (GenSnesPtr). Returns in A16 X16 (d1 holds a 16-bit pointer) like the original; CODE_C35F83 then calls CODE_C03C17 in that state.
- CODE_C35FA8: `PHY / PHP / JSL CODE_C03C3C / PLP / PLY` -> push/pop d2.w only (PLP restores X16).
- CODE_C36023: `PLA / PLA` drops the JSR.w return into CODE_C35F83 -> `addq.l #4,sp`, so the final RTS returns to C35F83's caller.
- CODE_C39344: the SBC $0000 / ADC DATA_80CC53,x / ADC $1A chain uses carries that survive CODE_C1023D (it does PHP/PLP). Carry is computed explicitly in d4 (0/1) with 32-bit arithmetic: first carry = bit 0 of DATA_80CC53+4,x (from the LSR), second = carry out of the SBC, third = carry out of the first ADC. Riskiest spot of the unit.
- CODE_C39344: `BIT $1B` (16-bit) -> `btst #7,$1C(a5)` (only N is used).
- CODE_C39339: jump table entries CODE_C393FB / CODE_C3942E are outside this unit (referenced via dc.l; stubs until ported).
- CODE_C35F83 / CODE_C39339: dw jump tables rebuilt as DATA_C35FA4_68k / DATA_C3933E_68k (dc.l).
