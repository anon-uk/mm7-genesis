# unit144 notes

- All routines: a5 = W+D is assumed set by the caller (object direct page; D varies, `D=????` in some). All 16-bit direct-page accesses are byte-wise (LDWB/STWB), so alignment of D doesn't matter.
- CODE_C3A744: jump table DATA_C3A749 rebuilt as `DATA_C3A749_68k`; entries CODE_C3A7B2 / CODE_C3A7D2 live in unit145 (reached via the dc.l table, absolute).
- CODE_C3A556: SNES runs X16 here; X = 16-bit pointer from `$0C`, used as `$0000,x` with DB=$80 → assumed to be low RAM (< $2000), indexed off `W`. The `$0000,x == 0` path calls CODE_C108EF and returns still in A16/X16 (d1 keeps the full 16-bit pointer), exactly as the SNES does; the caller's PLP is presumed to restore widths. On the other path SEP #$30 clears d1/d2 high bytes.
- CODE_C3A783: `SEP #$30` emits no andi — X/Y high bytes are provably 0 (X8 on entry from the dispatcher, X not modified after REP #$30).
- CODE_C3A38D: reached in A16 (BCC path, d0 = $08 word) or A8 (d0 = $00B4); d0 passed to CODE_C03C9E as-is.
- CODE_C3A3C6: BEQ uses Z from `LDA $17` in CODE_C3A3A9 (move.b then bpl preserves Z).
- CODE_C3A516: CODE_C1023D is called in A16; assumed to return the random value in d0.w.
- CODE_C3A751: DATA_80CDA5 read little-endian byte-wise, index = `$0B*4` (X8).
- No hardware registers, no decimal mode.
