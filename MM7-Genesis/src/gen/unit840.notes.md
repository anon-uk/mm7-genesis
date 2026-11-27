# unit840 notes
- Defines CODE_D8B8E8 (small helper called by D8BA6B, not in stub list; checked unique).
- PHP/PLP in CODE_D8B974 / CODE_D8BA3F only save/restore REP/SEP widths; flags are not used by the callers (JSR then BRA), so no code. Because PLP restores the caller's X width, CODE_D8B974 masks d1/d2 only on the path that executes `SEP #$30` (caller is X8 anyway).
- CODE_D8B913/D8BA6B: `JSL C1083B` leaves X16 (REP #$31 in callee); `INC.w $0000,x`, `STA.w $0005,x` use the 16-bit slot in d1. SEP #$30 at exit masks d1/d2.
- CODE_D8B913: the `ADC $05`/`SBC` chain: `CLC` before ADC, `SEC` before SBC. `STA.w $0005,x` is an odd address -> byte stores.
- CODE_D8BA3F: `LDA #$0040 / TSB $14` is a 16-bit TSB: only bit 6 of $14 is set ($15 unaffected since the high byte of A is 0).
- CODE_D8BA3F: `STA $18` keeps N from `INC`; translated as tst.w d0 after the store.
- CODE_D8B974: `LDX.w $0BEA / BEQ` then TAX overwrites X; Z flag from the byte load.
- CODE_D8B956/D8B9C1: straightforward.
