# unit781 notes (`CODE_C3C17A..CODE_C3C56A`)

- Skips labels already ported in `unit218.asm`: `CODE_C3C2D1..C3C37A`, `CODE_C3C3D3`, `CODE_C3C411..C3C493`, `CODE_C3C4D4..C3C4FB`, `CODE_C3C50A..C3C531`.
- `CODE_C3C218`: `ADC $05` has no preceding `CLC`; assumes C=0 after `CODE_C03C3C` (matches standard MM7 anim setter exit).
- `CODE_C3C3B3`: `SBC $05` has no preceding `SEC`, so it uses the live carry out of `ADC #$001C`; both C=0 and C=1 paths are handled explicitly.
