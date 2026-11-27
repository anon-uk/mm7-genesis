# unit688 notes

- **CODE_C35EEC**: `REP #$21` clears C, then two ADCs where the second has no CLC: the carry out of the first `add.w` is kept in d6 (`move sr,d6`) and restored into X with `move d6,ccr / addx.w`.
- **CODE_C35EFF**: `ADC #DATA_80C6A2` without CLC follows two ASLs of (A & 3): carry-in is 0 (plain add).
- **CODE_C35F10**: `LDA #$00 / XBA / LDA $1C / BPL ... XBA/DEC/XBA` is a sign-extension into the hidden B byte; translated literally with `ror.w #8` (B kept in d0 high byte), then 16-bit adds.
- **CODE_C361AE**: `LDA.w $0035,x / SEP #$10 / BPL`: N must survive the SEP, so flags are saved around the andi. Dispatch table DATA_C361C5_68k (4 entries: C361CD, C361E3, C36207, C3622A) defined at the end of this unit.
- **CODE_C35F2E**: `PHA` / `JSL CODE_C108C5` / `PLA` on both exit paths; the stack balance is preserved (byte push = 2 bytes on the 68k, the callee is a normal subroutine).
- **CODE_C35E39..C35E9A, C35EBC, C35EC7**: straight translations; C35E9A `BIT.b $17 / BPL` is `tst.b $17(a5)`.

- Register-width tracking: the shard annotations in this region are all inferred (nothing ran), so widths were propagated by hand-checked flow instead. The allocators CODE_C1083B/C10889/C10893/C108C5 leave A8 and X16 on BOTH the success and the failure path (REP #$31 inside, SEP #$22/#$20 on exit), so STX/CPX/PHX after them are 16-bit and the next SEP #$10/#$30 gets `andi.w #$00FF,d1/d2`. CODE_C03C17, C03C3C, C03C9E, C3054F, C16384 exit A8 X8. All other JSL callees used here are PHP/PLP wrapped.
- `SEP #$10/#$30` emits `andi.w #$00FF,d1/d2`; where N/Z/C are live across the SEP (e.g. LDA / SEP #$10 / BPL, CMP / SEP / BCS) the flags are saved/restored with `move sr,d6 / move d6,ccr`.
- BIT.b $xx in A16 reads a word: N/V come from the HIGH byte ($xx+1), so `BVC/BVS` after it is `btst #6,$xx+1(a5)`; when flags were clobbered between BIT and BVC/BVS the btst is repeated right before the branch.
