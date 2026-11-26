# unit458 notes
- CODE_C105C8: caller's X width unknown (annotated only A16); assumed X8, so `LDX $2C` is a byte load and `$08,x` = D+8+X byte-composed.
- CODE_C13FBA: `ADC $05` has no CLC; relies on carry=0 from CODE_C10854 success path (ported: clears C). Plain add used. Also BIT $13 in A16 reads word $13/$14, V = bit 6 of $14, translated as btst #6,$14(a5).
- CODE_C13FBA: X after CODE_C10854 is a 16-bit slot address; high bytes cleared at CODE_C13FF4 (SEP #$30), the DEC $79 early-exit path leaves d1/d2 untouched.
- CODE_C1403D: LDA $46 / LSR / LDA #$78 / BCS translated as btst #0,$46(a5) (carry must survive the LDA).
- CODE_C14099, CODE_C140B4, CODE_C140E0: use A / X as passed in by the caller (INC A on incoming A, INX INX on incoming X; addq.b #2,d1 on X8).
- DATA_C13EAD/C13EEE/C13F17/C14139 tables converted to dc.l; table targets CODE_C13EB5..C13ED7, C13EF6..C13F0A, C13F1D defined here (they were unported). Targets C14143, C141EA, C14226, C14293, C1431A stay stubs (large, not translated). DATA_C13F17 entries C11F19/C10FD7 already ported elsewhere.
- CODE_C14127: SEP #$30 after the table call emitted as andi on d1/d2 (callee may leave X16).
