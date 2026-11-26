# unit823 notes (`CODE_D89658..CODE_D89AC5`)

- Versus Mode special-move input parsers (`CODE_D89658`, `CODE_D896BB`, `CODE_D8971E`), charge shot/sparkle spawner (`CODE_D8985B..CODE_D89989`), movement/attack helpers (`CODE_D89991..CODE_D89A68`), and state transition setters (`CODE_D89A74..CODE_D89AC5`).
- `CODE_D897C2`: restores X8 high-byte invariant (`andi.w #$00FF, d1`) after `CODE_C1083B` (which returns 16-bit slot in `d1.w`).
- Clean hand translation; no hardware pokes or traps.
