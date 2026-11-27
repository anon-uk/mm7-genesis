# unit843 notes
- Tables DATA_D8DD7B / DDB4 / DE7D rebuilt as `_68k` dc.l tables (entries reproduced from the disassembly: DDB4 has 8 entries; DE7D = DE83, DEBE, DF86).
- Defines D8DF86 (rts), D8DF87, D8DFE4, D8E02A, D8E055 (not stub labels but called/dispatched by the stubs; grep-checked unique at write time).
- D8DE78 table is referenced by unit834's D8DE6F dispatcher.
- Every `ADC` here follows `REP #$21` or `CLC` (carry clear): plain add.w. `SBC` follows `SEC`. D8DEEF second compare also uses `CLC : LDA : ADC`.
- D8DEBE/DF70: `INC.b $08`/`DEC.b $08` only touch the low byte of $08 (8-bit ops), as in the original.
- JSL C10893 / C1083B return the slot in d1 (X16) and Z; `STA.w $0000,x` with the literal 1 stored via d0.
- ROM word reads (DATA_80E813, C19A, C19E) are byte-wise little-endian.
- D8DDD6: loop `DEC $32 / BPL` -> subq.b / bpl; JSR D8E055 clobbers d0 each time (original reloads A each pass).
