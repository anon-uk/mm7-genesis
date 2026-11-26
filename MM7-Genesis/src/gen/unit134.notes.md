# unit134 notes

- All routines: D = current object (`D=????` or fixed `19C0`/`1A00`/...), always accessed through `a5`. 16-bit direct-page loads/stores use byte moves since a5 alignment is unknown.
- CODE_C2573A / CODE_C25761: `CODE_C100F0` returns carry per the unit convention (C = SNES carry), so `BCC` is translated as `bcc`. CODE_C25761 was never run.
- CODE_C25791: `CMP.w #$FA00 / BPL` tests only N of the subtraction (not a signed compare), translated as `subi.w` on a copy followed by `bpl`.
- CODE_C297DD / CODE_C297F2 / CODE_C298F7: jump tables `DATA_C297E2`, `DATA_C29802`, `DATA_C298FD` were rebuilt as `_68k` dc.l tables from the disassembly. Several targets (C299EE, C29BB3, C29CE5, C29C96, C29D5F, C29EDE, C299C4) live outside this unit and become stubs until they are ported.
- CODE_C2992C: `TDC` computed as `a5.w - $8000` (a5 = $FFFF8000 + D). `$1E37`, `$1E39` and `$1E43` are odd, so they use byte stores. The even `$1DFA`-`$1E00` stores use pre-swapped word immediates.
- CODE_C298CA: `TAX` in X8 is done with `moveq #0,d1 / move.b d0,d1` (the high byte of X stays 0).
- No hardware register access and no decimal mode in this unit.
