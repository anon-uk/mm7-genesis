# unit129 notes

- CODE_C134AC: `($10),y` with DB=$7E goes through the local helper `CODE_C134AC_ind10y`, which maps bank-$7E addresses ($0000-$7FFF to W, $8000-$FFFF to WRAM7E). It ignores a carry from ptr+Y into bank $7F. The $7EF000/$7EF200/$7EF300 tables are read with byte moves.
- CODE_C134AC exit (PLP): the routine always clears the high bytes of d1/d2, as it would if the caller were in X8. One caller (CODE_C01856) is X8. The other (CODE_C13312, unit128) is X16, but it restores X with PHX/PLX and goes back to X8 on its own exit, so clearing Y there has no effect. If a new X16 caller needs Y kept, this has to be revisited.
- CODE_C134AC second half (CODE_C1354F .. CODE_C135D3): never run in the reference run. It was translated from the code: the SEP #$21 8-bit SBC sets Z for the BEQ after REP; the ASL leaves C=0 for ADC #$F500; REP #$21 leaves C=0 at CODE_C135BB.
- CODE_C135D7: relies on CODE_C1080B (unit118) returning Z=1 when it finds a free slot (X = slot) and Z=0 when it doesn't. a0 is recomputed after the call because C1080B clobbers it.
- CODE_C13619 / CODE_C136E4: the ADC step carry is 0 on every path (REP #$21, or the BCC that loops back). TDC is `a5 - $8000`. Handlers are assumed to keep a5 (D).
- CODE_C1369D..CODE_C136C0: dispatch wrappers (JSL bank $D8 : RTS) written as tail `jmp`s. They are table entries 23-30 of DATA_C1365F. They never ran, so the bank-$D8 targets will be trap stubs until someone ports them.
- CODE_C14F36: uses the carry-return convention from CODE_C15017 (unit130), so BCC becomes `bcc`.
- CODE_C14F41: reached by a BMI/BNE from CODE_C14FA6, which runs as a DATA_C14F5D handler under C14F36's `jsr (a0)`. PLA : PLA drops that 4-byte 68k return address (`addq.l #4,sp`).
- No hardware register access, no APU, no decimal mode in this unit.
