# unit690 notes

- **CODE_C36795**: `BVS` after `BIT $14` (A8) + REP + LDA: re-tested with `btst #6,$14(a5)` before the branch.
- **CODE_C366BA**: `JSL CODE_C30371 / BCC`: carry-return convention of the ported C30371. After it `STA $003B,x` etc use X16; `SEP #$10` clears high bytes (jmp CODE_C36718 is in an already-ported unit).
- **CODE_C367E3**: calls CODE_C36825 (also translated here); the C36825 allocator is CODE_C108C5 (A8 X16 exit, `SEP #$30` at C36864).
- **CODE_C36C9E**: `JSR CODE_C36D71` (unit691) returns Z clear always (`LDA #$01` after the loop), so the `BNE C36CF2` path is the normal one; the object-spawn path through `INC $003D,x` is dead in practice but translated.
