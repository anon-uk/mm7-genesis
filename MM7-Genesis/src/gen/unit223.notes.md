# unit223 notes

- `CODE_D88EEB`: hardware multiply (`!REGISTER_Multiplicand`/`!REGISTER_Multiplier`/`!REGISTER_ProductOrRemainderLo`/`Hi`) translated via `HW_4202` / `HwMul` / `HW_4216`.
- `CODE_D88F29`: Mode 7 hardware multiply (`!REGISTER_Mode7MatrixParameterA`/`B`, `!REGISTER_PPUMultiplicationProductLo`/`Mid`) translated via `Hw211B` / `Hw211C` / `HW_2134+2`.
- `CODE_D88ED4`: `REP #$31 / PHA / LDA #$005B / SBC $04` subtracts with C=0, yielding `$005A - $04`.
- `CODE_D8D2DC`: calls `CODE_D8D381` in `unit224`.
