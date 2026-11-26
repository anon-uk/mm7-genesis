# unit172 notes

- `CODE_C152DB`: Uses `DATA_C152E6_68k` jump table (2 entries: `CODE_C152EA`, `CODE_C15326`).
- `CODE_C15339`: `PLA / PLA` drops the 65816 return address to `CODE_C152DB`; translated as `addq.l #4,sp`.
- `CODE_C1534B`: Uses `DATA_C15366_68k` jump table (5 entries: `CODE_C15370`, `CODE_C15399`, `CODE_C153CE`, `CODE_C153FB`, `CODE_C15453`).
- `CODE_C154EA`: Uses `DATA_C154F6_68k` jump table (2 entries: `CODE_C154FA`, `CODE_C155C7`).
- No direct SNES hardware register accesses in this unit.
