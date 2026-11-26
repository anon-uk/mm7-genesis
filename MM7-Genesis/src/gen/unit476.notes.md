# unit476 notes (`CODE_C157E8..CODE_C159DD`)

- `CODE_C1593B`: original SNES code has `ADC.b $3D` without a preceding `CLC`; translated as `add.w d3, d0` (angle delta addition).
- `CODE_C159DD`: reloads `a0` after `CODE_C1023D` calls since scratch registers do not survive calls.
