# unit128 notes

- CODE_C132A5..C132C9: run with D=$0C00 (object); translated with `$xx(a5)`, so a5 must be the object's DP like other D≠0 code.
- CODE_C132FE: `$1DC5`/`$1DDF` are odd addresses, so they use byte moves. It calls CODE_C134AC (unit129) in A16/X16 mode. PLP back to X8 clears the high bytes of d1/d2.
- CODE_C1332F: clears $7E:F000-$7E:F4FF through the WRAM port ($2181-$2183, then $0500 x STZ $2180). This is translated by meaning as a direct clear of WRAM7E+$7000, the same approach unit113 uses. No hardware access remains. On exit A = $F000 and X = 0, as on the SNES.
- CODE_C133C2: the disassembly shows `LDA.b #$00 / SBC.b $18,x` at $C133D3, but in A16 the bytes `A9 00 F5 18 65 02` execute as `LDA #$F500 / CLC / ADC $02`. I checked this against the ROM bytes and translated the executed form. The "not run" SBC never executes.
- CODE_C133C2 returns with the carry clear (its BCC exit is always taken), and the caller's `ADC #$0008` (no CLC) relies on that. The caller uses a plain `addq`, and the routine also does `andi #$EE,ccr` on exit.
- CODE_C13348: `($10),y` (DB=$81) is resolved once through GenSnesPtr into a3, because $10 does not change inside the loop. DATA_81D2F5 is read byte-wise.
- CODE_C133E5 / CODE_C13464: `($14),y` always points at $7E:F500 (stored just before with DB=$7E), so it is accessed through a4 = WRAM7E+$7500 (set in C133E5) without rereading $14. C13464 depends on a4 still being set from C133E5.
- CODE_C133A2: `ADC #$F500` uses the carry from `ASL` of $00. It is translated with `addx`, with X = carry from `lsl`.
- All indexed accesses to $7EF000/$7EF200/$7EF300/$7EF500 use byte moves. Indices stay below $8000, so the sign-extension of `d1.w`/`d2.w` is safe.
