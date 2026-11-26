# unit748 notes (shard c3b, C3B30B..C3DA10)
- Indirect jump tables as in unit747 (`DATA_xxxx_68k`).
- CODE_C3D9A3 (UP/LEFT scroll) : `SBC #$0180 / STA $0C00,x / BCS` - the store clobbers 68k C, so CCR is saved (`move sr,d7`) after the sub and restored before `bhs`. `INC.b $02` runs in A16 (16-bit INC of $02/$03) as in the original; `STZ.b $02` later in A8.
- CODE_C3B9A0, CODE_C3BDAA: `SEP #$10` sits between a flag-setting load/compare and its branch; flags saved/restored around the andi that clears d1/d2 high bytes.
- CODE_C3D6AF/D719/D783: CCR save/restore pair around `CMP.w` is redundant but harmless.
- CODE_C3B8AD is `JSR + RTL`; ported as `jsr / rts`.
- CODE_C3D2EC falls through into CODE_C3D2F1 (both stubs, adjacent).
- CODE_C3D355: `SBC.w #$00B3` has a SEC just before it; result negated with EOR/INC (two's complement) and stored to $00AE.
- Unit is "not run"; widths come from static inference.
