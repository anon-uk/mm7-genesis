# unit695 notes
- CODE_C34041: `ADC.w #$0050` has no CLC; carry is the CMP.w #$0500 carry (SNES C = NOT 68k borrow). Saved with `move sr,d4` and added in explicitly.
- CODE_C34137: `LDA.b $33` is a 16-bit load of $33/$34 (odd address, LDWB); TAX in X8 takes only the low byte. Table DATA_80BD09 read bytewise as SNESROM+$00BD09.
- CODE_C3453E/C3454B/C345C8/C302D0: callees not ported here; carry (BCS/BCC) and Z (BNE) conventions assumed per TRANSLATION_GUIDE.
- CODE_C340BC/C34177/C34230/C34251: `LDX.b $34` under REP #$10 reads $34/$35 (16-bit); SEP #$10 emitted as andi on d1/d2 before the flag test where a branch follows (CODE_C340CD).
