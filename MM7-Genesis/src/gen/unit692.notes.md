# unit692 notes

- **CODE_C3711E**: `ADC.b $1D` has no CLC: its carry-in is whatever C03C17 / C10257 return (both preserve the caller's carry). The carry is captured with `move sr,d6` after the calls and applied with `addx.w`. The caller's carry is unknown (not run); UNCERTAIN.
- **CODE_C37762 / C3779F**: `ADC.b #$10` after two `ASL`: carry-in is the carry of the second ASL, done with `addx.b` (X from `lsl.b`). Uses `JSL CODE_C30371 / BCC` carry-return convention.
- **CODE_C37833**: reached with A8 (BNE) or A16 (fall-through) but starts with JSL CODE_C03C17 (SEP #$30), so the width is A8 either way.
- **CODE_C37858**: `BIT.b $13` in A16: V = bit 6 of $14.
- **CODE_C3789C**: `JSR CODE_C37C22 / BEQ` uses the Z flag returned by C37C22 (not ported, outside the shard: becomes a stub). C37B86, C37B91, C37BB8, C37BCA are also unported callees outside this shard's text (stubs).
- **CODE_C371BA**: `JSL CODE_C30371 / SEP #$10 / BCC`: carry saved across the andi.

- Register-width tracking: the shard annotations in this region are all inferred (nothing ran), so widths were propagated by hand-checked flow instead. The allocators CODE_C1083B/C10889/C10893/C108C5 leave A8 and X16 on BOTH the success and the failure path (REP #$31 inside, SEP #$22/#$20 on exit), so STX/CPX/PHX after them are 16-bit and the next SEP #$10/#$30 gets `andi.w #$00FF,d1/d2`. CODE_C03C17, C03C3C, C03C9E, C3054F, C16384 exit A8 X8. All other JSL callees used here are PHP/PLP wrapped.
- `SEP #$10/#$30` emits `andi.w #$00FF,d1/d2`; where N/Z/C are live across the SEP (e.g. LDA / SEP #$10 / BPL, CMP / SEP / BCS) the flags are saved/restored with `move sr,d6 / move d6,ccr`.
- BIT.b $xx in A16 reads a word: N/V come from the HIGH byte ($xx+1), so `BVC/BVS` after it is `btst #6,$xx+1(a5)`; when flags were clobbered between BIT and BVC/BVS the btst is repeated right before the branch.
