# unit689 notes

- **CODE_C36261**: falls through into the already-ported CODE_C36293 (`jmp`).
- **CODE_C363B9**: the dead block at CODE_C363B5 (LSR x4, no reference to it: the code at C363AA ends with an unconditional BRA C363B9) is not emitted. The preceding sequence therefore ORs $F000 into A unconditionally, as in the ROM.
- **CODE_C363BE**: runs in A16 (`LDA $38 / AND #$00FF`) then `SEP #$20`, `REP #$10`; A16 comes from the REP #$20 at C36389 (the shard annotation said A8 at C363B9, corrected).
- **CODE_C36699**: `BVS` after LDA/LDX/CPX: V is still the one from `BIT $14` at C36689 (A8: bit 6 of $14); re-tested with `btst #6,$14(a5)` right before the branch.
- **CODE_C36333**: BPL/BEQ after `STA` use the N/Z left by the previous ADC; STW macro ends with a `ror.w` that sets N/Z of the restored value, so the branches see the same flags.
- **CODE_C36418**: `JSL CODE_C108EF` unless $0C02 == $28.

- Register-width tracking: the shard annotations in this region are all inferred (nothing ran), so widths were propagated by hand-checked flow instead. The allocators CODE_C1083B/C10889/C10893/C108C5 leave A8 and X16 on BOTH the success and the failure path (REP #$31 inside, SEP #$22/#$20 on exit), so STX/CPX/PHX after them are 16-bit and the next SEP #$10/#$30 gets `andi.w #$00FF,d1/d2`. CODE_C03C17, C03C3C, C03C9E, C3054F, C16384 exit A8 X8. All other JSL callees used here are PHP/PLP wrapped.
- `SEP #$10/#$30` emits `andi.w #$00FF,d1/d2`; where N/Z/C are live across the SEP (e.g. LDA / SEP #$10 / BPL, CMP / SEP / BCS) the flags are saved/restored with `move sr,d6 / move d6,ccr`.
- BIT.b $xx in A16 reads a word: N/V come from the HIGH byte ($xx+1), so `BVC/BVS` after it is `btst #6,$xx+1(a5)`; when flags were clobbered between BIT and BVC/BVS the btst is repeated right before the branch.
