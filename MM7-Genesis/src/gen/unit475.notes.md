# unit475 notes (`CODE_C153FB..CODE_C157E1`)

- `CODE_C154EA..CODE_C156C3`: skipped (already ported in `unit172.asm` and `unit173.asm`).
- `CODE_C153FB`: `REP #$21` clears carry before `ADC #$0018`, translated as `addi.w #$0018, d0`.
- `CODE_C1545C`: `PLA : PLA` drops a 16-bit SNES JSR return address (`addq.l #4, sp` on 68000) before tail-jumping to `CODE_C14F49`.
- `CODE_C15462`, `CODE_C156C5`: jump tables `DATA_C15475_68k` and `DATA_C15726_68k` added.
