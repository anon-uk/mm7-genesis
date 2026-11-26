# unit145 notes

- All routines: D = current object (`D=????`), direct page uses `a5`; DB=$80, so absolute `$00BE`, `$00F1`, `$0070`, `$1E02-$1E04`, `$1DF2,x` are low RAM (`W+`), not direct page.
- CODE_C3A7F1: returns the SNES carry from `CMP.b $05` (16-bit) using the C/X return convention (`ori #$11` / `andi #$EE`); CODE_C3A7D2 tests it with `bcs`. `LDA.w $0005,x` indexes low RAM with the 16-bit X from `$02`. `(W)(a0,d1.w)` is correct only for X < $8000 (object pointers, expected < $2000). `SEP #$30` clears d1's high byte before the compare, so the flags survive.
- CODE_C3A7B2: after `REP / LDA #$0200 / SEP`, the hidden B byte of A stays $02 (kept in d0.w).
- CODE_C3AD74 / CODE_C3C838: the jump tables are rebuilt as `DATA_C3AD79_68k` / `DATA_C3C840_68k`. Entries CODE_C3C8B8 and CODE_C3C93C belong to unit146.
- CODE_C3C838: emits `andi.w #$FF` on d1/d2 for its `SEP #$30`. This is harmless because the annotation shows it is always entered in X8.
- CODE_C3C91C: no unit has this label (never run). It was translated from the disassembly (`LDA #$08 / BRA CODE_C3C928`).
- CODE_C3AE41..C3AE89: writes to the `$7F:C000` buffer (SRAM7F) are indexed with 8-bit X/Y. INX x3 becomes `addq.b #3`, which wraps the same way.
- CODE_C3C894, the `$0B` bit-7 path of CODE_C3C878 with V set, and CODE_C3ADC5: never run in the reference playthrough.
