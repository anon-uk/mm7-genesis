# unit463 notes (C1 handlers + dispatcher stubs, shard c1)
Labels: CODE_C148D1 (+C148F9), CODE_C148FA (+C1490F C1491C), CODE_C149C3 (+C149D8 C149EA), CODE_C149EB (+C14A0B), CODE_C14A0C (+C14A17 C14A21 C14A28 C14A4F C14A59 C14A6C C14A8E C14A95 C14AAA), CODE_C14B17 (+C14B3D C14B49 C14B4F), CODE_C14B50, CODE_C14B63, CODE_C14C2B (+C14C3D), and the dispatchers CODE_C16F04, C170E0, C17130, C171B3, C1723D, C17881, C17938, C179CF.
- **Dispatchers** (`LDX.b $01 / JSR (DATA_xxxx,x) / RTL`): tables copied as `DATA_xxxx_68k: dc.l` (one long per `dw`). Their targets (C16F2D, C16F64, C1704B, C170EA, C17119, ...) are not ported here; they become stubs.
- **CODE_C148FA**: `PLA : PLA` (A8) drops the dispatcher's JSR return -> `addq.l #4,sp` (the caller's remaining JSLs are skipped, as on the SNES).
- **CODE_C14A0C**: entry A8, `REP #$10` makes X16. `LDY.w $0000,x` with X = $A3DA..$A3E0 and DB=$80 reads ROM `$80:X` (SNESROM + X), not WRAM. The X=0 path jumps over it (`BRA C14A59`).
- **CODE_C14A6C**: carry returned by `JSL C10A7E` is kept in d7 across `LDA #imm / STA.b $23 / LDA #imm` and tested at C14A8C (BCS).
- C14A9B/C14AA2: `SBC.w $0000` has C=1 (SEC just before); `CMP.w #$0100 / BCS` -> `bhs`.
- C14AB3: `CMP.w #$8000` then `SEP #$20` then BEQ (Z only); the BEQ-based far branches use inverted short branches + `jmp`.
- C14B17/C14B3D: `JSR C14C46` / `C14C8C` return the carry (bcs = bcs convention).
- C14AD9 / C14AD1 / C14C84 / C14E53 / C14E48 / C14E6D / C14E96 / C14C89 / C14F4E are ported elsewhere or stubs; only called.
