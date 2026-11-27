# unit461 notes (C1 boss/enemy state handlers, shard c1)
Labels: CODE_C14143 (+C14168 C141A4 C141C4 C141D5), CODE_C141EA (+C14200 C14202 C1420E C14215 C14219 C1421D C14225), CODE_C14226 (+C14236 C1426C C14277 C14292), CODE_C14293 (+C142A2), CODE_C142B0 (+C142BC C142EB C142ED C1430C C1430E), CODE_C1431A (+C14361 C1437B C14388). All are dispatch targets via `JSR (DATA_C14139,x)`-style tables; entry A8 X8, D = object (a5).
- **CODE_C142B0**: not in the stub list; translated because C14143 calls it and it sits in the same range. It returns A16 X16 (no width reset), so C14190.. continue in 16-bit (`LDA.b $3E` is a word load).
- **CODE_C141A4**: reached with A8 from `BEQ` at C1418E (when `$0B == 0`) and with A16 from the other two paths. The two `STZ.b` therefore differ in width; split into `CODE_C141A4` (clr.w) and `CODE_C141A4_a8` (clr.b), both joining at the new label `CODE_C141A8` (JSL C10854, which returns A8 X16).
- **CODE_C141A4..C141C4**: `STX.b $3A` and `TAX` run with X16 (C10854 returns X16), not X8.
- **CODE_C141EA**: `BIT.b $35` / `BIT.b $1D` run in A16 so N/V come from bytes `$36` / `$1E` (bit 7 / bit 6). The ADC uses carry 0 (REP #$21). Carry of that ADC is kept in d7 across the BIT/STA and re-tested at C14200 and the BCS.
- **CODE_C1426C**: `LDA.w #$4000 / TRB.b $13 / BIT.b $18 / TSB.b $13` in A16: TRB/TSB of bit 14 of the word at `$13` = `bclr/bset #6,$14(a5)`. `ASL.b $18/$1A` are 16-bit.
- **CODE_C14293**: `PLA : PLA` (A8) drops the dispatcher's JSR return -> `addq.l #4,sp`, then `jmp CODE_C14F4E`.
- **CODE_C142E3**: `CMP.w $0005,x` carry survives the `BIT.b $13` (V = bit 6 of `$14`, tested with btst which leaves C); after the CMP the SNES C is the inverse of the 68k C, so BCS -> `bhs` at both C142E7 and C142EB.
- **CODE_C14363**: the disassembly shows `LDA.w #$14E0 / SEC / LDA.b $38`, but M=8 here, so the real bytes execute as `LDA #$E0 / TRB $38 / LDA $38` (the `14 38` pair is TRB dp). Translated from the bytes: `$38 &= $1F` then `LDA.b $38`.
- **CODE_C1437B**: 16-bit TRB/TSB of `$0040` on `$14` = `bclr/bset #6,$14(a5)`; `BIT.b $18` N = bit 7 of `$19`.
- **CODE_C14388**: `DEC.b $02` is 16-bit (A16).
- C14292 returns A8 X16 from the BCC path and A8 X8 from the fall-through path; callers follow with SEP #$30.
