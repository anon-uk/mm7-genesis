# unit838 notes
- Also defines small local blocks that stubs branch/fall into: CODE_D8AE02, AE13, AE2D, AE4D, AE67, AE9A (checked: not defined elsewhere).
- These routines are jump-table targets that return A = animation id to the dispatcher (e.g. CODE_D8AE2E -> JMP CODE_D8B9C1). X width at the return can be X16: CODE_D8AE50 (C1083B returns X16), CODE_D8AE75 (REP #$10), CODE_D8B0AC (C1083B returns X16), CODE_D8B0AC/B115 path. d1 is left as the 16-bit value in those paths, exactly as on the SNES; CODE_D8B9C1 (unit-dependent) must cope with X8 or X16.
- CODE_D8AE50/D8B0AC: `JSL C1083B` returns slot in d1 and Z in flags (unit118). Z=0 means no free slot.
- CODE_D8B035: `STX.w $0BE8` with X8 stores one byte. `LDA.b $3B / AND #$00FF` done as moveq/move.b. Odd-address 16-bit reads ($05, $0C05, $1DC5) are byte-wise. `SBC` always preceded by SEC; `BPL` after SBC uses 68k N of the sub result. `EOR #$FFFF / INC` = neg.w.
- CODE_D8B0AC: `PHX/PHP ... PLP/PLX` around C30EB0: only X is pushed (word); flags are not needed afterwards (next op is LDA/SEC).
- CODE_D8B0AC: `LDY $05` is Y16 (REP #$20 only shown, but X16 from C1083B), `CPY.w $0C05` -> cmp.w d3,d2; BCC -> blo.
- CODE_D8AE75: JSL C30163 return value ignored.
- CODE_D8AE75: `BIT $14 / BVS` -> btst #6,$14(a5) / bne.
