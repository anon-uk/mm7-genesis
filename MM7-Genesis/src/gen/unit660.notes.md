# unit660 notes (`CODE_C30086..CODE_C3091F`)

- `CODE_C30086`: Uses SNES hardware multiply (`$4202`/`$4203` -> `HW_4202`/`HwMul`, product read from `HW_4216` big-endian word). `d1.w` is zero upon exit at `CODE_C3010B`, preserving the `X8` invariant for 8-bit index callers.
- `CODE_C3010E`: `SEP #$22` sets the Z flag on return when `$17(a5)` is non-negative (`ori #$04, ccr`); `CODE_C30115` returns with `d0.b = 1` (Z=0).
- `CODE_C30189`, `CODE_C30203`, `CODE_C30312`, `CODE_C30339`: Return SNES carry in both C and X (`ori #$11, ccr` / `andi #$EE, ccr`).
- `CODE_C3090B`: Tail-jumps to `CODE_C30EB6` (both use `PHP`/`PLP` only for register-width tracking, so no stack entry is pushed on 68k).
