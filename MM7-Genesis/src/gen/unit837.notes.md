# unit837 notes
- Defines helpers not in the stub list but called by the stubs: CODE_D8AA61, AA80, AAB3 (table targets between stub labels), AAC7, AB24, AB42, AB70, AB9F, ABA3. Checked no other definition exists.
- CODE_D8AB24: original returns A = parent byte at $0037,x plus N/V from BIT. Port returns d0.b (and Z/N via tst.b); callers do `btst #6,d0` for V. V is NOT set in the 68k flags.
- CODE_D8AAD2: PHP/PLP around `LDA $3D` kept with `move sr,d7` / `move d7,ccr`. Relies on CODE_C30450 returning N/Z/C in the 68k flags (it does, see unit138).
- CODE_D8A9F3: `AND #1 / EOR #$FFFF / INC / CLC / ADC $0008,x` = add.w of neg.w(bit0). REP #$31 clears C, so `CLC` is moot.
- CODE_D8AA80: `TDC / STA $0C,x / XBA / STA $0D,x` with A8 stores D low then D high. `INC.w $0000,x` is an 8-bit memory inc (A8).
- CODE_D8AA61: after `SEP #$20` X stays 16-bit; d1 is not masked on that path (matches the CPU).
- CODE_D8AB42/AB70: relies on C10889/C108C5 returning slot in d1 and Z flag (unit118). AB70 `ADC $05` carry: `REP #$21` clears C so plain add.w; second add is preceded by CLC.
- CODE_D8AB70: `PHA`/`PLA` as byte push/pop (68k pads to a word; balanced).
- Word accesses at x+$34/x+$2C/x+$08/x+$0A assumed even (slots are $40 aligned); odd ones ($05) use byte moves.
