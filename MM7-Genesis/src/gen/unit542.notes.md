# unit542 notes (`CODE_C24970..CODE_C24BC6`)

- `CODE_C24A87`: A16 `BIT $14 / BVS` tests bit 14 of 16-bit `$14..$15`, i.e. bit 6 of `$15(a5)`.
- `CODE_C24B70`: `SEP #$20` leaves X16 until `CODE_C24D07` executes `SEP #$30`.
- `DATA_C24C7F_68k` jump table placed in `unit542.asm` alongside its only caller `CODE_C24B20`.
- No direct hardware register accesses in this unit.
