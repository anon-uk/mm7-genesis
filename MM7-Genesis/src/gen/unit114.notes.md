# unit114 notes

- Gap entries translated here: `CODE_C06559`, `CODE_C06590`, `CODE_C065BA`, `CODE_C065EB` (and their local labels C06567, C0658F, C065B9, C065C7, C065EA, C065FB, C06616). They are targets of `DATA_C062E4` (this unit) but are in no work unit (never run in the reference). If unit115 also translates them, one copy must be dropped (duplicate labels).
- `DATA_C062E4_68k`: 68k copy of the `DATA_C062E4` dispatch table (12 entries). `CODE_C06410`, `CODE_C064D6` are in unit115.
- CODE_C04312: all OAM writes use `(W+$0700)` + `d1.w` (X8, so X <= $FF). `CODE_C0436C` / `CODE_C04391` bodies were "not run"; `SEC : SBC #$08 : BCC` → `subq.b` / `bcs`.
- CODE_C043DF: `TYA : SEC : SBC #$04 : TAY` done with byte ops so Y wraps at 8 bits (keeps d2 high byte 0) before indexing `DATA_809669,y`. PHX/PHY pushed as words.
- CODE_C050BD: entry D is unknown (pushed/restored via a5). Writes $2C = $1637 (SNES code address, resolved by the scheduler) and calls `CODE_C0015B` with X = $60, then yields until $0090 (16-bit) is 0.
- CODE_C050E2: `STA $EF` (A16) is at an odd address, so written as two byte moves.
- CODE_C062BE: `PHP/PHD ... JSL CODE_C30740 ... PLD/PLP` → save/restore a5 only (C30740 returns with A16; PLP restores widths, no code).
- CODE_C063C8: relies on `CODE_C1083B` returning 68k Z = SNES Z and X16 object address in d1 (same convention as unit100). `SEP #$30` at CODE_C063E1 masks d1/d2.
- CODE_C06399: A16 negate path (`EOR #$FFFF : INC`) keeps the full d0.w so B = $FF afterwards, as on the SNES.
- No hardware registers, APU access or decimal mode in this unit.

## Review

Every SNES instruction was checked against the 68k code. No bugs were found and nothing was changed. `check_unit.sh` prints "OK: assembles".
- OAM builder (C04312..C0441D): every compare/branch pair maps correctly (`BCC` after `CMP` → `blo`, `SBC #8 / BCC` → `subq / bcs`). X and Y adds use byte ops, so they wrap at 8 bits as in X8. PHX/PHY are pushed as words. Y−4 wraps before indexing `DATA_809669`. The final A (X+4 or X+8) matches the SNES.
- CODE_C050BD: CODE_C0015B (sched.asm) copies the $2C/$2D bytes into slot $60, so storing $1637 little-endian is correct. The loop waits on $0090/$0091, which are the state and sleep bytes of slot $60 ($30+$60).
- CODE_C050E2: the XBA and the 16-bit store to odd $EF write $EF = X high (0) and $F0 = X low, and A = $xx00 is passed to CODE_C017E3. This is correct.
- DATA_C062E4_68k matches the disassembly's 12 entries in order. The handlers' X ($E0) is even, and the index is ×2 for the longword table.
- CODE_C063C8 / CODE_C1083B: in unit118, the failure path returns Z=0 (from `move.b #1,d0`) with C=1, and the success path (CODE_C10886) returns Z=1 with C=0. d1 is an object address in $10C0-$15A0, which is positive, so `(a0,d1.w)` from W works.
- Gap entries C06559..C06616 were compared line by line with ../MM7-Disasm and match. unit115 does not define them, so there are no duplicate labels at present.
- All callees exist: C007B5 (unit100), C017E3 (unit104), C01625 (unit103), C03D68/C03D7B (unit111), C039A0/C039A6/C039EB/C008E8/C0015B/C00114 (hand-written), and the rest are in their units.
