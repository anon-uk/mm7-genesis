# unit139 notes

- CODE_C305B1: relies on CODE_C30371 (unit138, not yet translated) returning its
  CMP-result carry in the project convention (68k C = SNES carry). If unit138
  leaves it as a raw 68k `cmp` borrow, the `bcc` here must become `bhs`.
- CODE_C305B1: `TDC : STA $0C8C` runs with A8 (C30371 ends with SEP #$20), so only
  the low byte of D is stored, while the earlier `CMP $0C8C` is 16-bit. Translated
  faithfully (byte store); looks like an original-game quirk. Path never ran in
  the reference playthrough.
- CODE_C305B1 / C305FC: carry + zero returned per convention (C305FC returns
  Z=1 from LDA #$00, C=0).
- CODE_C30606: `TYA` sits between `CMP $05` and `BCC`; the compare is done after
  the A=Y copy so the 68k carry survives. `CMP.b $05` / `$08` (16-bit) use D via a5.
- CODE_C30694 / C30740 / C307F3 / C3087C: loops change D (a5) and leave it at the
  last object address on exit, as on the SNES. `ADC #$xx` is done as plain add: carry
  is provably clear on every path (REP #$21, or the BCC loop branch).
- Dispatch tables DATA_C306DA_68k, DATA_C30779_68k, DATA_C30822_68k, DATA_C308BD_68k
  mirror the dw tables; they include small in-bank targets (CODE_C30718..C3073B,
  CODE_C30872, CODE_C30877) that are not in this unit and become stubs until ported.
  Callee is assumed to preserve D (a5), as the SNES TDC after the call requires.
- CODE_C3096A / C30971 / C30A2F / C30A42: PHP/PLP restore flags via `move sr,d7` /
  `move d7,ccr`; SEP #$30 clears d1/d2 high bytes (not undone by PLP, same as SNES).
