# unit428 notes (`CODE_C061F8` .. `CODE_C06DC6`, skipping already-ported `CODE_C062BE`..`CODE_C06BFA`)

- `CODE_C06C82`: `TDC` computes 16-bit direct page `D` from `a5` via `move.w a5,d0 / subi.w #$8000,d0` (`a5 = W + D = $FFFF8000 + D`).
- `CODE_C06D8C`: `$7EFE0D` and `$7EFD0D` mapped to rotated WRAM `(WRAM7E+$7E0D).l` and `(WRAM7E+$7D0D).l`.
- No hardware register pokes in this unit.
