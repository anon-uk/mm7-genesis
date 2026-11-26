# unit820 notes (`CODE_D88BAF..CODE_D88E6A`, `CODE_D88F1D`)

- `CODE_D88BAF`: Builds rotating-rectangle HDMA window tables in `$7F:C000-$7F:C3FF` and toggles HDMA channel descriptors at `$0920/$0923/$0927/$092A`. Uses `HwDiv` (`HW_4204`/`HW_4214`) for SNES `$4204-$4206`/`$4214` hardware division; `NOP #8` delay dropped.
- `CODE_D88E74..CODE_D88EFB` and `CODE_D88F29..CODE_D88F7C` are already ported in `unit223.asm` and skipped here.
- `CODE_D88F1D`: `JSL` wrapper around `CODE_D88EFB` with `D = $0000` and saved `SR`/`D`.
