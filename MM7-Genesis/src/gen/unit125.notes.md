# unit125 notes

- All routines: D = $0C00 (player object) per annotations; direct page accessed as `$xx(a5)`. Assumes callers have a5 = W+$0C00 and that `CODE_C106D4`, `CODE_C03205`, `CODE_C30D9E` preserve a5 (C106D4 does PHD/PLD on the SNES).
- CODE_C129BD: returns Z (SNES Z from the last `CMP #$33`, or `LDA #$00` on the $39 path); caller CODE_C1298F uses BNE.
- CODE_C12A59: returns Z/N from A. The not-run `JSR CODE_C13001 / LDA #$01 / BCS` path branches on the returned carry before loading A (68k move clears C).
- CODE_C12ACD: X16 write of $FE80/$0180 to $4C; the final `SEP #$10` is `andi.w #$00FF,d1` (Y untouched, already 8-bit clean).
- CODE_C12ADE: `REP #$21 ... SBC #$000C` with carry clear subtracts $0D; translated as `sub.w #$0D`. ADC #$000D at C12AF8 also has carry clear (from REP #$21).
- CODE_C12B2D: `BIT $13` in A16 → V = bit 14 = bit 6 of $14; translated as `btst #6,$14(a5)`.
- CODE_C12B90 / CODE_C12B94: `ROL $4B` result carry is returned in C and X (CCR saved across the store), in case a caller uses it.
- CODE_C12B98 / CODE_C12BD5: callers use BCS on return. Exit paths set C=X explicitly (`ori #$11,ccr` for a hit, `andi #$EE,ccr` when the last CMP fell through). CODE_C12BCE's ORA/STA would otherwise clear the 68k carry.
- CODE_C12BF6: SNES shared RTS; in the port C12BD5 no longer reaches it (its exits return carry explicitly); C12BF7's early-outs branch to it as a plain RTS. C12BF7 did not depend on carry.
- CODE_C12C9A (unit126) is a lone RTS: branches to it go to a local `CODE_C12BF7_rts` RTS instead of jumping out.
- External targets left as jsr/jmp (trap stubs until ported): CODE_C30D9E, CODE_C128EC, CODE_C13001, CODE_C132B7, CODE_C132C0 (unit128), CODE_C12C77, CODE_C12D16 (unit126), CODE_C12C9B.

## Review
- Checked every SNES instruction against its 68k equivalent. No bugs found, no changes made.
- Return flags checked against the real callers: C129BD Z (unit124 BNE), C12A59 Z (unit123 BEQ), C12B98/C12BD5 carry (unit119/120 BCS). All exits set C=X explicitly; N/Z kept from the CMP/ORA as on the SNES.
- 16-bit $4C/$18 accesses use byte moves (little-endian); `SBC #$0C` with carry clear = `sub #$0D`; `BIT $13` (A16) V = bit 6 of $14; ROL $4B uses X as the bit shifted in (SEC via `ori #$10,ccr`).
- X8/Y8 high bytes: SEP #$10 in C12ACD clears d1; TAY/TAX/LDY are byte moves onto registers whose high bytes are clear on entry.
- Still trap stubs: C30D9E, C128EC, C13001, C132B7, C132C0, C12C77, C12D16, C12C9B.
