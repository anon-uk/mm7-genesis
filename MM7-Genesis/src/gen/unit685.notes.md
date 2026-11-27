# unit685 notes

- **CODE_C352D5**: see unit684 note (A16 caller). The callee stores only the low byte. JSL CODE_C1083B leaves X16; `SEP #$30` at C352FD clears d1/d2 high bytes.
- **CODE_C353A5 / C353BA**: `JSL CODE_C100F0 / BCC` uses the carry-return convention of the ported C100F0 (68k C = SNES C).
- **CODE_C35508**: returns Z (CMP #$3D at C35533 path, or `LDA #$01` -> Z clear); callers C354C0/C354E9 do `JSR / BEQ`. `SEP #$20` between CMP.w #$08D8 and BCC emits no code (does not change C).
- **CODE_C35536**: allocates an object; `PHX / SEP #$10 ... REP #$10 / PLX` keeps the 16-bit X. Y high byte is cleared by SEP #$10 as on the SNES.
- **CODE_C353F6, C35439, C3547C, C354C0, C354E9, C354FE**: targets of DATA_C35395_68k (unit671).

- Register-width tracking: the shard annotations in this region are all inferred (nothing ran), so widths were propagated by hand-checked flow instead. The allocators CODE_C1083B/C10889/C10893/C108C5 leave A8 and X16 on BOTH the success and the failure path (REP #$31 inside, SEP #$22/#$20 on exit), so STX/CPX/PHX after them are 16-bit and the next SEP #$10/#$30 gets `andi.w #$00FF,d1/d2`. CODE_C03C17, C03C3C, C03C9E, C3054F, C16384 exit A8 X8. All other JSL callees used here are PHP/PLP wrapped.
- `SEP #$10/#$30` emits `andi.w #$00FF,d1/d2`; where N/Z/C are live across the SEP (e.g. LDA / SEP #$10 / BPL, CMP / SEP / BCS) the flags are saved/restored with `move sr,d6 / move d6,ccr`.
- BIT.b $xx in A16 reads a word: N/V come from the HIGH byte ($xx+1), so `BVC/BVS` after it is `btst #6,$xx+1(a5)`; when flags were clobbered between BIT and BVC/BVS the btst is repeated right before the branch.
