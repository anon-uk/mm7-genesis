# unit684 notes

- **CODE_C35117 / C35174 / C35197**: after `JSL CODE_C10889` X is 16-bit. `STX.b $3E` at C35195 therefore stores a WORD ($3E/$3F) (`ror/move.w`), and C35197 `SEP #$30` clears the high bytes.
- **CODE_C352D5 (in unit685)**: called with A8 from C351C7 and with A16 (`LDA.w #$0032`) from C351D6. The callee's first instruction is `STA.w $0000`; on the A16 path it also writes $0001 = 0. Done by emitting `clr.b (W+$0001).w` before the `jsr` at C351D6; the callee itself does the byte store.
- **CODE_C3522E**: `BIT.b $3A` in A16: V = bit 14 of the word at $3A = bit 6 of $3B -> `btst #6,$3B(a5)`.
- **CODE_C3521A**: `REP #$21` clears C for the later `ADC #$001D` (plain add). C35199 reached by fall-through from C35197 and as a jump/branch target.
- **CODE_C35053 / C35077 / C35117 / C35199**: not run, no caller seen with the entry widths; A8 X8 assumed (C35117 follows `LDA.w $0BA3 / BPL`).

- Register-width tracking: the shard annotations in this region are all inferred (nothing ran), so widths were propagated by hand-checked flow instead. The allocators CODE_C1083B/C10889/C10893/C108C5 leave A8 and X16 on BOTH the success and the failure path (REP #$31 inside, SEP #$22/#$20 on exit), so STX/CPX/PHX after them are 16-bit and the next SEP #$10/#$30 gets `andi.w #$00FF,d1/d2`. CODE_C03C17, C03C3C, C03C9E, C3054F, C16384 exit A8 X8. All other JSL callees used here are PHP/PLP wrapped.
- `SEP #$10/#$30` emits `andi.w #$00FF,d1/d2`; where N/Z/C are live across the SEP (e.g. LDA / SEP #$10 / BPL, CMP / SEP / BCS) the flags are saved/restored with `move sr,d6 / move d6,ccr`.
- BIT.b $xx in A16 reads a word: N/V come from the HIGH byte ($xx+1), so `BVC/BVS` after it is `btst #6,$xx+1(a5)`; when flags were clobbered between BIT and BVC/BVS the btst is repeated right before the branch.
