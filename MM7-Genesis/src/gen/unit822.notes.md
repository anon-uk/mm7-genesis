# unit822 notes (`CODE_D8937B..CODE_D89657`)

- Versus Mode fighter states 8..15 (`CODE_D8937B..CODE_D8953D`) and hitbox/palette/special-move trigger helpers (`CODE_D8953E..CODE_D89657`).
- `CODE_D894EF`: `REP #$21 / LDA $1A / SBC #$001F` clears carry before `SBC`, so it subtracts `$0020` (`subi.w #$0020, d0`), followed by 16-bit `BPL`.
- Clean hand translation; no hardware pokes or traps.
