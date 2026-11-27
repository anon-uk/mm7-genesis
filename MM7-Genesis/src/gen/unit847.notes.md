# unit847 notes
- Table targets of CODE_D8ED98 (DATA_D8EDA9: EDB1, EDFB, EE36, EE53) and CODE_D8EE70 (DATA_D8EE79: EEC1, EE93, EE9F, EE87), plus helper D8EECA and the local rts labels D8EE35/D8EE52 (checked unique).
- CODE_D8EDC4: `PHX ... PLY` as word push/pop (X8 invariant); d1 reloaded after.
- CODE_D8EECA: `LDA.w DATA_80C62D,y / BEQ` tests the whole 16-bit word (tst.w). ROM words read byte-wise; `STA $05` to odd address uses byte stores. Both `CLC / ADC` pairs are plain adds.
- CODE_D8EDFB: `BIT #$03` / `BIT #$50` tests are on a copy of A (BIT #imm only sets Z).
- Callees of C03C3C may clobber d2 (Y): `LDY $0B` is reloaded in D8EECA after the JSL as in the original.
