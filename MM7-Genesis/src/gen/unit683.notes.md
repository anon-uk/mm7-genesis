# unit683 notes
- **C34289/C343BB**: jump tables `DATA_C3428E_68k`, `DATA_C343C0_68k` copied from the disassembly.
- **C34F6E**: `REP #$21` then `ADC.w $1DFC` / `ADC.w $1E00` are plain adds (carry clear; second one has explicit CLC). `LDA.w $0000 / AND.w #$00FF` uses a byte read of $0000.
- **C34FBD/C34FDB**: `TDC` -> `move.w a5,d0 / subi.w #$8000,d0` stored to $000C,x.
- SEP #$30 exits clear high bytes of d1/d2 (andi.w).
- No hardware register accesses in this unit.
