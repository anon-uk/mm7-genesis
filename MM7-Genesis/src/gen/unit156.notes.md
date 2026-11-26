# unit156 notes

- `CODE_C10AB1`: entered from `CODE_C10A7E` (in `unit155`). `PHP`/`PLP` is treated as width-only (restoring A8 X8 via `andi.w #$00FF, d1/d2` before `CLC` / `RTS`).
- `CODE_C10AC2`: object hitbox pointers in `$23(a5)` and `$0023,x` are 16-bit ROM addresses in bank `$80`; zero-extended into `d3.l` and added to `SNESROM` to avoid 68k signed-word indexing issues.
- `CODE_C13040`: `PLA : PLA` drops the SNES 16-bit return address, translated as `addq.l #4, sp` (68k 32-bit return address).
