# unit754 notes (shard c3b, C3A590..C3B196)
- CODE_C3A590 (C3A5AB..): after `JSL CODE_C10831` the allocator returns A8 (SEP #$22), X16; the scaffold's inferred "A16" is wrong there (LDA.b #imm is 2 bytes in the disassembly), so the three slot-init blocks use byte stores. Only the `TDC / STA.w $000C,x` parts are 16-bit (REP #$20 explicit).
- CODE_C3A95B: `PHA / JSL CODE_C302A5 / PLA` uses the 68k stack (callee may clobber scratch regs). `LDA/STA $1D` is a word at odd dp (byte-wise).
- CODE_C3B196: `PHD / TCD / ... / PLD`: TCD = `lea (W).w,a5 / adda.l d3,a5` with the zero-extended A; PLD pops a5.
- CODE_C3B1BB: `TRB.b $14` as `not/and` (Z unused).
- CODE_C3AF8A / C3AFA0: PHP..PLP. C3AFA0 calls a table target that may leave X16 (C3AFAC does REP #$30), so d1/d2 high bytes are cleared before RTS (PLP restores X8 assumed from the active-stub caller).
- CODE_C3AA45/C3AA8A/C3AAF0: `TSB.b $14` Z unused; emitted `or.b d0,$14(a5)`.
- Tables DATA_C3A816_68k, C3A86A, C3A905, C3A98B, C3AA4E, C3AAA7, C3AAFD, C3AFA8 are new; targets outside this unit are left as stubs.
- Unverified: CODE_C3A670 `BEQ` at C3A68D relies on Z left by `LDA $17` (flags untouched by BPL).
