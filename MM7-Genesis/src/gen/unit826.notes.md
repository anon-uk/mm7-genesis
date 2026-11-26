# unit826 notes
- Widths are mostly un-annotated ("not run"); assumed A8 X8 at entry, X16 after spawn calls (C1083B/C10889/C10893 return d1 = slot).
- CODE_D8CACC: SEP #$10 mask emitted before `LDA $1B` so BPL sees N of the byte load.
- CODE_D8CC64: returns carry (CLC/SEC) as C+X in 68k.
- CODE_D8CC82: LDA.w DATA_80BE3C,x done under REP #$21 so carry is clear for ADC.w $0000.
- CODE_D8CCC3: `ADC #$FFD0` with C=0 (REP #$21).
- CODE_D8CD2B: `CMP.b $35` is 16-bit at odd offset: byte loads.
- Table loads from DATA_80BE4A/5A/6A/3C/AA via lea a1 + byte indexing; DATA_80BE6A+2 word at +2/+3.
- Jump table DATA_D8CB9B_68k / DATA_D8CE47_68k targets are not ported (become stubs).
- CODE_D8CDDD and CODE_D8CDEF are identical copies, kept as separate labels.
