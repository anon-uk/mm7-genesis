# unit146 notes

- All routines run with D = current object (`a5`); DB = $80. 16-bit direct-page accesses use byte moves (D alignment not guaranteed).
- `CODE_C3D0B5` / `CODE_C3D0E0`: `JMP (DATA_C3D0BA,x)` uses the new 68k table `DATA_C3D0BA_68k` (19 entries from the disassembly). Entries from `CODE_C3D218` on are outside this unit; they are stubs until ported.
- `CODE_C3D7B6`: `DATA_C3D7BB_68k` with 3 entries; `CODE_C3D861` is outside this unit.
- `CODE_C3D7C1`: `ADC DATA_80D233,x` has no CLC. The carry comes from the third `ASL` of `($0B & $7F)`, and that carry is always 0, so the code uses a plain `add`. In X8, `TAX` keeps only the low byte of `($0B73 & $FF) * 2`, as the SNES does.
- `CODE_C3D182`: the `CMP #$10 / LDA #$0E / BCC` sequence was reordered so the compare runs after the `move` that loads A. The result in A and the branch are unchanged.
- `CODE_C3D7F5`: its far targets `CODE_C3D854` and `CODE_C3D860` are in unit147. They are reached with an inverted branch and a `jmp`.
- `CODE_C3D608` / `CODE_C3D67C`: `CMP $1DC5` and `CMP $0C05` read odd addresses, so they are done with byte moves.
- `CODE_C3D637` / `CODE_C3D6A4`: `CODE_C100F0` is used with the carry-return convention: `bcc` has the same sense as the SNES branch.
- Not-run paths (`$0B` bit 7 set in `CODE_C3D7C1` / `CODE_C3D7F5`, and `LDY #$14` in `CODE_C3C93C`) were translated from the code. No run has checked them.
- `CODE_C3FF6B` (called from `CODE_C3D69D`) is not ported yet and is a stub.
- This unit has no hardware register accesses and no decimal mode.
