# unit585 notes (`CODE_C2A699..CODE_C2AA47`)

- Clean hand-port; no hardware pokes or unusual flags.
- `CODE_C2A8AB`: indexed long reads from `$7EFD00,x` / `$7EFE00,x` map to `(WRAM7E+$7D00).l` / `(WRAM7E+$7E00).l`.
