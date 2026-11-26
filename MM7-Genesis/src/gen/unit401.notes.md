# unit401 notes (`CODE_C01003..CODE_C01559`)

- `CODE_C01071`: `PLA : PLA : RTS` drops the 16-bit return address of `JSR (DATA_C0104B,x)` in `CODE_C01003` to return directly to `CODE_C00F5C`; translated as `addq.l #4, sp / rts`.
- `CODE_C011BD` / `CODE_C0120E`: Calls `CODE_C1083B` (object slot allocator; returns Z=1 if found with X16 slot in `d1.w`, Z=0 if full).
- `CODE_C01559`: Writes directly to SNES `$7E:E000` tilemap queue at `WRAM7E+$6000` using 32-bit zero-extended `d1.l` index.
