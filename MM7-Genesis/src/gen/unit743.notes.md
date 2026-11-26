# unit743 notes (CODE_C38214..CODE_C38519)

- `CODE_C382B4` / `CODE_C383D0`: `$0C05` and `$1DC5` are odd addresses; read byte-wise as 16-bit LE.
- `CODE_C3847E`: `SEC / SBC $08 / BCS CODE_C38486` translated as `sub.w d3, d0 / bhs.s CODE_C38486` (inverted borrow).
- No direct hardware register pokes or traps in this unit.
