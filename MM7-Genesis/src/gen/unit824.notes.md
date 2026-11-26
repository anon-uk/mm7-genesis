# unit824 notes (`CODE_D89ACE..CODE_D89CDD`)

- Versus Mode Mega Man projectiles (`CODE_D89ACE`, `CODE_D89B71`, `CODE_D89BE7`) and melee hitbox follower (`CODE_D89C8A..CODE_D89CDA`).
- `CODE_D89B8C` / `CODE_D89C04`: `REP #$11` clears carry before `JSR CODE_D89D8B`; emitted `andi #$EE, ccr`.
- Clean hand translation; no hardware pokes or traps.
