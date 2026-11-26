# unit131 notes

- CODE_C16788: `REP #$21 / SBC #$01FF` with the carry clear subtracts $0200. The following 8-bit `SBC #$00` on $09 takes the borrow from the 16-bit `SBC $1A`, which the X flag carries through the byte stores (`subx.b`).
- CODE_C167A3: `PLA : PLA` drops the 2-byte near-JSR return on the SNES and becomes `addq.l #4,sp`. This assumes CODE_C16788 is always reached by a near `JSR` (68k `jsr`/`bsr`) from its caller. The SNES leaves A = the high byte of that return address. The port leaves A as CODE_C108EF returns it. Nothing after the return seems to use A, but nobody has checked that.
- CODE_C20000: the dispatcher sets D per slot ($19C0..$1D80 step $40) with `lea (W).w,a5 / adda.w d0,a5`. TDC reads it back as `a5 - $8000`, so every handler in DATA_C20046 must return with a5 unchanged (the SNES relies on D the same way). The `SEP #$10` at CODE_C20033 is emitted as `andi.w #$FF` on d1 and d2 in case a handler returns in X16.
- CODE_C20000: the carry before `ADC #$0040` is clear on every path (from the `REP #$21`, or after the `BCC` loop branch), so it is a plain `addi.w`.
- DATA_C20046: 99 entries copied into `DATA_C20046_68k`. Most targets live in other units and stay stubs until those units are ported. The index is `$0A*2` computed in 8 bits, as on the SNES.
- CODE_C201ED: `CODE_C30450` (unit138) is assumed to return the SNES N, Z and C flags in the 68k N, Z and C flags (the house convention), because it is followed by `BEQ / BCS / BPL`. This is the riskiest spot. If unit138 doesn't return N exactly as the SNES does, the `bpl` will misroute.
- CODE_C2025C / CODE_C2020A: `CODE_C301B4` and `CODE_C100F0` return the SNES carry in 68k C, so `bcc` keeps the same sense.
- CODE_C201C5 / CODE_C213E2: `LDA #DATA_80A74A` and `#DATA_80A83C` are written as the literal low 16 bits ($A74A and $A83C), because `DATA_` labels are Genesis ROM equates. `DATA_80A746` is likewise written as the bytes $46 and $A7.
- CODE_C20229: `LDA.l $7EFD06` / `$7EFE06` map to `WRAM7E+$7D06` / `WRAM7E+$7E06` (the bank rotated by $8000).
- CODE_C2032F: the loop relies on CODE_C1077E preserving Y (d2), as on the SNES.
- CODE_C213E2: the `BMI CODE_C21409` target is in unit132, so it is reached through `jmp`. `CODE_C216B3` is external, so it is called with `jsr`.
- No hardware registers and no decimal mode in this unit.
