# unit140 notes

- CODE_C30E73 / C30EA6 / C30EB0 / C30EC4 / C30EE7: `PHP ... PLP : RTL`. The port does not restore the caller's flags at PLP (no caller is known to test flags after these RTLs). If one does, save SR at entry.
- CODE_C30FBA / C30FC2: the `SEP #$30` clears the high bytes of X and Y on the SNES, and they stay clear after `PLX/PLY/PLP`, even for X16 callers (C30EE7 runs X8/16). The port does the same (`andi.w #$00FF` before the pushes, then restores the cleared words). The return carry follows the convention: 68k C = X = SNES carry.
- CODE_C30FBA: pushes and pops A/X/Y as words, so A's high byte is restored as well. That has no effect on the result because 8-bit ops never change it.
- CODE_C33685 / C33697 / C336A1 / C33729 / C337EA: indirect jump tables were rebuilt as `DATA_C3368B_68k`, `DATA_C336AB_68k` and `DATA_C33750_68k` (33 entries, copied from the disassembly). `DATA_C33750` has an entry at index $20, but C33729 indexes it with no bound check. Values of $00F2 above $20 would run off the table, on the SNES as well.
- CODE_C336B1: `TDC` -> `a5 - $FFFF8000` (D). It depends on `CODE_C10889` returning X16 in `d1.w` and Z = found (as written in unit118). `STA $18` (16) is written as two byte stores (D alignment is not assumed).
- CODE_C33729: `$0C05` is 16-bit at an odd address, so it uses byte stores.
- External targets that are not ported yet: CODE_C3380E, C3397A, C33A7E, C33B23, C337F7 (unit141); CODE_C30A2F, C30A42 (unit139).
