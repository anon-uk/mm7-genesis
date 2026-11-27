# unit678 notes
- **C33EC6..C33EFA**: `LDA.w $003B,x / SEP #$10 / BEQ` : Z must survive the `andi` that clears d1/d2, so a `tst.b d0` was added. C33EF6 is also reached from X16 (the CMP/BEQs), so it clears d1/d2 high bytes itself.
- **C33F3D/C33FA4**: first `BIT.w $0014,x` has no consumer (V is overwritten by the second BIT before BVS at C33FCD); dropped. Second BIT: `btst #6` + Z saved in d7 across LDA/EOR/INC/STA, `bne CODE_C33FCD` (V set = bit 6 set).
- **C34D81, C34DB7 ...**: BVC/BVS after `BIT.b $14` use the same `btst #6 / move sr,d7 / restore` pattern.
- **C33E28, C33E9E, C34357, C3437B**: `JSR (DATA_xxxx,x)` dispatchers; tables are DATA_xxxx_68k copies. C33E9E falls through JSR into code with the original flag use unchanged.
- **C3437B**: `JML CODE_C108EF` as `jmp`.
- C33E9E..C34015 and C3438A..C343B2 local blocks pulled in as branch targets (not in the stub list).
