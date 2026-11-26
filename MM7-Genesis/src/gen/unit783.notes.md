# unit783 notes (`CODE_C3C8D8`, `CODE_C3C965..CODE_C3CBEB`)

- Skips `CODE_C3C8E0..CODE_C3C956` (already ported in `unit145`/`unit146`/`unit219`).
- `CODE_C3C9D0`: `BIT $13` executes in A16 mode, so V tests bit 14 of the word at `$13/$14` = bit 6 of `$14(a5)`.
