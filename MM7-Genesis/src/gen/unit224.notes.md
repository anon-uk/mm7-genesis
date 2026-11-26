# unit224 notes

- No hardware register accesses.
- `CODE_D8D373` (`$D8D37E`): `PLA / PLA` in A8 mode drops the 2-byte SNES `JSR` return address to `CODE_D8D2C2`; translated as `addq.l #4, sp`.
- `CODE_D8D381` / `CODE_D8D46C`: `#DATA_81B89B` (`$B89B`) and `#DATA_81D0B2` (`$D0B2`) stored as 16-bit SNES offsets in `$2C(a5)..$2D(a5)`.
