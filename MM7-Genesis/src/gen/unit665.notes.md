# unit665 notes
- All routines assume D = current object (a5), A8 X8 unless the code does REP/SEP; widths for unannotated routines inferred from code.
- CODE_C319C3: X width unannotated; assumed X8 (LDX.b $38, $38 is a byte index stepping by 2). Stores to $7FEE00/$7FEF00,x done bytewise.
- CODE_C31A37: `JMP (DATA_C31A3C,x)` with X8 from $01; table DATA_C31A3C_68k lists 4 entries (the dw run before the next label).
- CODE_C31640: JSR (DATA_C31662,x), 7 entries; X from byte $02 of the object at ($34).
- CODE_C319E4: ends with REP #$21 effect, so I clear carry (`andi #$EE,ccr`) before rts; unused callers probably.
- CODE_C3180D / C31859: leave through CODE_C31856 (SEP #$30 -> clear d1/d2 high bytes).
- CODE_C31A05 / C31897: 16-bit INC/DEC of memory ($2A, $34) done with LDW/addq/STW (LE).
- External branch targets (CODE_C315A6, C31400, C31263, C312BC, C31267, C3196F) are `jmp`/`jsr` to other units.
