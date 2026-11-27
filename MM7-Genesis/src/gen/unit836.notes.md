# unit836 notes
- CODE_D8AB24 (not a stub, small helper): defined in unit837. Original returns N/V flags from `BIT.w $0037,x` and A = that byte; ported callers (D8A957, D8A976, D8A9B3, and in unit837) use d0.b: `tst.b d0` for N, `btst #6,d0` for V. Anyone porting other callers of D8AB24 must do the same.
- CODE_D8A6BD: `SEC / SBC #$0040 / CMP $08 / BCC` -> subi.w then cmp.w; blo = BCC. SBC has SEC before it.
- CODE_D8A75E: `REP #$21` also clears carry, so `ADC #$00B0` is a plain add.w. Odd-address word reads ($1DC5, $05) done byte-wise.
- CODE_D8A8BE: X16 loop over slots $0E80..$10C0 step $40; word loaded at (W+x) assumed even (slot aligned). SEP #$30 masks d1 to the low byte (as the CPU does) on both exits.
- CODE_D8A91A: SEP #$30 masking placed before the CMP (andi would clobber flags); same result.
- CODE_D8A801/D8A8E2/D8A906: `LDX $34` X16 pointer into low RAM; d1 masked after SEP #$10.
- CODE_D8A9B3: A16 `AND #$0001` on `$17` reads only bit0 of $17 (high byte masked) -> byte move + andi.w #1. `ADC` carry: REP #$31 clears C, so plain add.w.
- D8AAC7, D8AB42, D8AB70, D8ABA3, C-bank calls are plain `jsr`. Carry-returning JSLs are not used in this unit.
- Word access at `$08(slot)`, `$34(a5)`, `$18/$1A(a5)` assumed even-aligned (slots start on even addresses).
