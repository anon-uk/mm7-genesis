# unit583 notes (`CODE_C2A068..CODE_C2A38D`)

- `CODE_C2A28E`: `PLA / PLA` drops the 2-byte SNES return address; translated as `addq.l #4, sp` (4-byte 68000 return address).
- `CODE_C2A0FD`, `CODE_C2A23B`: `BIT.b $13` in A16 tests bit 14 (V flag) = bit 6 of `$14(a5)`.
- Odd 16-bit accesses (`$01`, `$05`, `$23`, `$0C25`) use `LDWB`/`STWB`.
