# unit127 notes

- All routines run with D = $0C00 (player object): direct-page operands use `$xx(a5)` with byte-wise 16-bit access.
- CODE_C13242: not in any unit and never run in the reference playthrough; it is the small block right after CODE_C13240, so it is translated here.
- CODE_C130A3: relies on the CODE_C12EF7 port returning SNES N in the 68k N flag (16-bit SBC result sign) and on CODE_C12A59 returning SNES Z in the 68k Z flag (units 126/125, not written yet).
- CODE_C131A7: CODE_C12A76 (not in any unit, still a stub) must return the SNES carry (its final `CMP #$30`) in 68k C, the same convention unit121 assumes. SNES C=1 means A >= $30, so its port must end with C = X = (A >= $30), not the raw 68k `cmp` borrow.
- CODE_C131E9 (not run): CODE_C10893 (unit118) must return Z (set when a free slot is found) and X as a 16-bit slot address in d1.w. On the "no slot" path the SNES returns with X16 still set and X = $1DC0; the port passes d1 through unchanged (high byte not cleared), matching the SNES register value.
- CODE_C130CD: `LDA ($10),y` / `LDA ($10)` with DB = $C4 are computed as SNESROM+$040000+ptr(+y) (linear, so a carry into bank $C5 maps correctly under HiROM). Same structure as the CODE_C03C3C port in unit111.
- CODE_C1328A: `PLA : PLA` drops the caller's return address; translated as `addq.l #4,sp` (CODE_C1326E/C13274 must be reached by `bsr`/`jsr`, never `jmp`). The SNES leaves the return-address high byte in A; the port leaves A = the last loaded value. A is assumed dead at that return.
- CODE_C1322B (not run): `SEC : ROL $65` carry-out is dead (CODE_C13242 does REP #$21, then CLC), so it is not kept.
