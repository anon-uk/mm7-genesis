# unit620 notes (`CODE_C2CC02..CODE_C2CE16`)

- `CODE_C2CE03` and `CODE_C2CE1D..CODE_C2CE40` are skipped (already ported); `CODE_C2CE0F`/`CODE_C2CE16` jump to `CODE_C2CE22`.
- `CODE_C2CCBD`, `CODE_C2CD77`, `CODE_C2CDB8`: 16-bit `BIT.b $13` tests bit 14 (V) of the word at `($13,$14)` = bit 6 of `$14(a5)`.
- `CODE_C2CCBD`: hardware divider `$4204/$4206/$4214` translated via `HW_4204`, `HwDiv`, `HW_4214`.
- `CODE_C2CC96`: `PLA / PLA / RTS` drops the 4-byte 68k return address (`addq.l #4, sp / rts`).
