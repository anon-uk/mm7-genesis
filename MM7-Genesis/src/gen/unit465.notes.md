# unit465 notes (shard c1, round 2)
Labels: CODE_C14B7B, C14B91 (+C14BB6 C14BC7), C14BC8 (+C14BD8 C14BF4 C14BFE), C14BFF (+C14C0C C14C1E), C14C1F (+C14C2A), C14C46 (+C14C4B C14C6B C14C76), C14C8C (+C14C94 C14CA2 C14CA4 C14CAC), C14DF9 (+C14E1D).
- No hardware writes. No ADC/SBC without CLC/SEC.
- **C14C46**: runs A16 X16 and returns A8 X8. Two exits: found -> `CLC` (after SEP #$30), none -> `SEP #$31` = SEC. Carry-return convention (C and X). TRB/TSB $14 verified against ROM bytes (A9 40 14 14 = TRB dp).
- **C14C8C**: `BIT.b $14 / BVC` -> `btst #6,$14(a5) / beq`. Carry return: CLC at C14CA2, SEC at the end.
- **C14B91 / C14BFF**: call CODE_C14CBC / CODE_C14DB5, which are not ported (not in my list); they stay stubs.
- **C14B91**: `BIT.w DATA_80A3FC,x / BVC` -> `btst #6,(a0,d1.w)` on ROM.
- **C14DF9**: C10854 returns X16 in d1.w and Z = slot found; slot bytes written byte-wise (odd addresses). Ends with SEP #$30 (d1/d2 high cleared) on both exits.
