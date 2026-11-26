# unit623 notes (`CODE_C2D44C..CODE_C2D76F`)

- `CODE_C2D455`: `LDX $0BDF` (odd address) via `LDWB`; A8 `BIT $0014,x` saved in `d4` before 16-bit loads so `BVS` tests bit 6 of `$14(a0,d1.w)`.
- `CODE_C2D597`, `CODE_C2D6D1`, `CODE_C2D751`: `TDC` translated as `move.w a5, d0 / subi.w #$8000, d0`.
