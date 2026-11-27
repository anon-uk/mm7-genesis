# unit467 notes (shard c1, round 2)
Labels: C17891, C178A7 (+C178C0), C178C1 (+C178FE), C178FF (+C17905 C17914), C17915 (+C1791E C17937), C17948 (+C17959), C1795F (+C1796E C17985), C17986 (+C17992), C17993 (+C1799B C179A5 C179B4), C179B5 (+C179BC C179CE), C179E1 (+C179EA C179F6 C17A09 C17A13), C17A14 (+C17A1D C17A2F C17A44 C17A4E), C17A4F (+C17A58 C17A66 C17A81), C17A82 (+C17A8B C17A97 C17AAC C17AB6), C17AB7 (+C17AC0 C17AD2 C17AE5 C17AF2), C17AF3 (+C17AFC C17B04 C17B14). Tables DATA_C179E6/C17A19/C17A54/C17A87/C17ABC/C17AF8 _68k.
- **TSB/TRB**: C178A4 `TSB.w $0C14` (bytes 0C 14 0C) -> `or.b d0,(W+$0C14).w`; C17930 `TRB.w $0C14` (1C 14 0C) -> `andi.b #$F3` (mask $0C).
- **C178FF/C17905**: Z from `LDA $32 / BEQ` or `DEC $32` reaches `BNE`; label placed before the bne so both paths see their own Z.
- **C1795F / C17993**: `CMP.w $0BEC` with `BCC` -> `blo`, `BPL` -> `bpl` (N of the subtraction, as `cmp.b mem,d0`).
- **$00BC-$00C0 / $0050 / $0000 / $0001 absolute** are WRAM (DB=$80, address < $2000), written as (W+x).w.
- A is passed to CODE_C0265B (A=$C0/$C2/$40) and X = d1.b; C17C80 (ported in unit468) clears d1/d2 high bytes.
- No ADC/SBC with carry coming from elsewhere (all CLC/SEC).
