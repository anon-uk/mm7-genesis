# unit466 notes (shard c1, round 2)
Labels: C16F2D, C16F64 (+C16F67 C16FA9 C16FAF C16FB7 C16FB8 C16FBE C16FC2), C16FC9 (+C16FE8 C16FF0 C17000 C1700F), C17018 (+C17042), C1704B, C17054 (+C1706D), C1706E, C17077, C170B0 (+C170C9 C170DB), C170EA (+C17107), C17119 (+C17122 C17127), C1713A, C1715F, C17175, C17188 (+C17197 C171A1 C171A6), C171BD (+C171CE), C171F4, C17211, C1721B (+C17223), C17225 (+C1722B C17230 C17234), C17247, C17271. Local helper CODE_C16FC9_vel (shared body of C16FC9/C17018), tables DATA_C16FC3_68k, C17050, C17073, C17171, C1720B, C17277.
- **Carry on ADC**: C16F2D (REP #$21), C17107 (REP #$21), C1713A (REP #$21, ADC #0 left out: value unchanged), C16FC9/C17018 vel code (REP #$21, then CLC): all carry-clear, so plain `add`.
- **C16F64**: JSL C30371 returns carry; SEP #$10 clearing d1/d2 would destroy C, so CCR is saved in d7 and restored before `bcc`.
- **C17271**: DATA_C17277_68k lists 9 targets (C17289 C1733F C17383 C173DB C17484 C1753A C175DB C176B4 C1775E), NOT ported (about 650 instructions, a separate state machine); they become stubs.
- **C171BD**: `BIT.b $14` right before `LDA $34 / ASL / TAX` only sets V; V is never read afterwards, so it is dropped.
- **C170EA**: `LDA $34 / ASL / TAX` result is overwritten by `LDX.b $34` (kept faithfully, d1 ends = $34).
- C17247 STA $2C stores $D2B5 (DATA_81D2B5 address) as a literal word; C008F4 called with d1.b=$40.
- C3054F return Z used at C16FB8 (`beq`), C100F0 carry return at C17000/C17225 (`bcc`).
