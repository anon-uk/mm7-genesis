# unit137 notes

- CODE_C29F75: `STA $2131` (color math select/enable, value $12) is a direct PPU write in game code. It is trapped (`TRAP_ADDR = $C29F7D`). The rest of the block follows at `CODE_C29F75_hw` so the integrator can resume there. This path runs in the reference playthrough.
- CODE_C29F64: the routine branches on the N/Z flags that CODE_C30450 (unit138) returns (`BEQ`/`BPL`). This depends on the 68k port of C30450 leaving N/Z the way the SNES LDA/RTL does.
- CODE_C29F9C / CODE_C29FCA: these rely on CODE_C10889 / CODE_C1083B (unit118) returning Z=1 when a slot is found, with X = slot (d1.w). That matches unit118 (`CODE_C10886` sets Z).
- CODE_C29F9C: PHA/PLA are word pushes, and PLA restores only d0.b. The high byte of A is whatever C10889 left, as on the SNES.
- CODE_C2A01E: returns Z/N from `LDA.w $0000,x`. A `tst.b d0` after the SEP #$10 `andi`s rebuilds the flags.
- CODE_C30163: the TSB/TRB Z flag is not reproduced, because no known caller uses it. CODE_C30173 is only reached from C30163 in the disassembly.
- CODE_C301B4: returns SNES carry (X >= |$05-$0C05|) in 68k C and X, and Z = equal, following the carry-return convention. The SEP #$30 index clears happen after the CPX, and the flags are saved with `move sr`.
- CODE_C3024A / CODE_C30278: the PLP at the end restores the caller's flags on the SNES, so the flags at return are not meaningful. Callers (unit131 and unit134) don't use them. CODE_C30278 is also entered from CODE_C302A5 (unit138) by BRA, with X (d1.w) and Y (d2.w) set. It reloads a1 itself. The `$7EFE00,x` / `$7EFD00,x` long reads map to `WRAM7E+$7E00` / `+$7D00`.
- D=1A80 / 19C0 annotations are treated as `a5` (D = current object) throughout.
