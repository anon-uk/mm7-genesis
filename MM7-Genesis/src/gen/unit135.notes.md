# unit135 notes

- D is $19C0 throughout (an object slot); all direct-page accesses use `a5`, and 16-bit direct-page stores are byte-wise.
- **CODE_C29B84**: `REP #$20 : LDA $0C08 : SBC #$0008` has no `SEC`. On the SNES the carry here comes from far away: on later frames it is the carry at entry to `CODE_C299EE` (passed through `CODE_C10301`'s `PHP/PLP`), which comes from the object dispatcher `CODE_C297DD`'s caller; on the first frame it comes out of `CODE_C0265B`/`CODE_C031DA`. It can't be worked out statically. The port assumes carry is set (plain `-8`). If `$0C08` drifts by 1 per frame in this state, the carry was clear and this should be `-9`.
- CODE_C299EE / CODE_C29BB3: `JSR (DATA_C29A06,x)` / `JSR (DATA_C29BB9,x)` use 68k tables `DATA_C29A06_68k` / `DATA_C29BB9_68k`. `CODE_C29C41` (the second C29BB9 entry) is in unit136.
- CODE_C29A18: after `REP : LDA #$FE80 : SEP : LDA #$2B`, d0.w = $FE2B (the hidden B byte is kept) when it reaches `CODE_C031DA`. Likewise in C29A52 ($012B), C29AD9 ($0532) and C29BFE ($003E then the callee).
- CODE_C29BDF: the 16-bit `STA $29` / `ADC $08` block never ran in the reference run. It is translated as `CLC : ADC #2` (plain add).
- CODE_C29C20: the `BNE CODE_C29C39` target is in unit136 and is reached with `jmp`.
- CODE_C29B84: `$0C08` is an even absolute address, so it uses `LDW`/`STW`.
