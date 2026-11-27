# unit464 notes (C1 dispatchers + C0 stage-select handlers)
Labels: CODE_C17B15, C17C29, C17CC6 (+C17CD9 C17CDD C17CE6), C17D3E (+C17D63 C17D6C C17D70), C17E44 (+C17E5A C17E67), CODE_C056A1 / C056A5 (+C056AA C056E3 C05702 C05717 C05719 C0571B).
- Dispatchers: tables copied as `DATA_xxxx_68k: dc.l`; targets not ported here (C17B1F, C17B39, C17C31, C17D2F, C17D32, C17D79, C17DA0, C17E6C, C17E8A) become stubs. C17CC6 uses `JSL C03C98` (never returns normally, ported in unit111).
- **CODE_C17D3E**: `JSL C30450` returns Z/N (A = result); `BEQ`/`BPL` read the flags the port of C30450 leaves (N/Z of the returned A). `TRB.b $14` with A=$0E written as `and` with the complement.
- **CODE_C17CDD / C17E49**: `BIT.w $0BEC`: BPL -> `tst.b`, BVS -> `btst #6`.
- **C0 handlers (CODE_C056A1/A5)**: jump-table targets of unit407's DATA_C054C3_68k; D = $19C0 object (a5), A8 X8. `X` comes from CODE_C05A4E (`TAX` of $0923); `STA.l $7FC00x,x` -> `(SRAM7F+$C00x).l` indexed by d1.w (X <= $FF).
- CODE_C056A5 calls CODE_C05AF1 first (ported in unit425). `CMP.w $0000` is 8-bit (A8) -> `cmp.b`.
- C056E8: `ASL / CLC / ADC.b $0B` = `$0B*3` (carry 0 from CLC); Y is 8-bit.
