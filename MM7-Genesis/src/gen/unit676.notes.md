# unit676 notes
- **C320B4**: `LDA.w #DATA_81C5F0 / STA.b $2C` stores the low word $C5F0 (task/AI entry written as SNES address, bank byte $2E cleared by STZ.b $2E earlier).
- **C31F4C/C31F5D**: N/Z/C come from the callee CODE_C30450 (BEQ/BPL/BCS right after the JSL); relies on the callee's carry/zero return convention.
- **C325C6** (`BIT.b $14 / BVS`): V = bit 6 of $14; test with `btst #6`, Z saved via `move sr,d7` across the LDA/STA and restored before `bne CODE_C325EA` (bit set = V set).
- **C31FA3**: CODE_C1083B returns X16 (slot pointer); `SEP #$30` at C31FD5 clears high bytes of d1/d2.
- **C322EC, C32381, C32633, C32784, C3284D**: `JMP (DATA_xxxx,x)` dispatchers; tables copied as `DATA_xxxx_68k` (one dc.l per dw). X = $03 (even byte offset).
- Entry widths for C325C6 differ between callers ((8,8) and (8,16)); taken as A8 X8, X is not used width-dependently.
