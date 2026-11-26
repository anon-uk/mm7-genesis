# unit427 notes (`CODE_C05F5E` .. `CODE_C061EA`)

- `CODE_C061C3`: `CODE_C10893` returns `d1.w` = 16-bit allocated object slot address (`$19C0..$1D80`) and `Z=1` on success; `PLP` restores caller's X8 invariant (`andi.w #$00FF,d1/d2`).
- No hardware register pokes in this unit.
