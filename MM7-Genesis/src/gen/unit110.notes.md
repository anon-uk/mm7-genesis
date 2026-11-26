# unit110 notes

- CODE_C030C5 / C030F1: call CODE_C03015 (SPC700 music/sample upload, busy-waits on APU ports). It is not ported, so it is a trap stub. Whoever ports it should make it skip the APU handshakes (as src/apu.asm does) while keeping its RAM effects: $0B50/$0B51 cleared, $7EFFFE = 1, and $10-$12 = the pointer.
- CODE_C0318D / CODE_C03193: these are the tail of CODE_C0315A. The work file shows C03193 falling into C031AB, which is an extraction artifact; the disassembly falls into CODE_C0319E (RTS), and the port follows the disassembly. The APU port writes ($2140-$2143) are dropped. The port of C0315A in src/apu.asm doesn't branch here at present, so these labels are currently unreachable.
- CODE_C0394E / C03969 write task entries $3934 / $393E to $2C and start slot $10 via CODE_C0015B. `TaskEntries` in src/sched.asm only knows $04B5 and $1637, so the integrator has to add $3934 -> CODE_C03934 and $393E -> CODE_C0393E, or the scheduler traps.
- CODE_C0394E / C03969: STX/STY $0049/$0048 run in A16 X8, so they store one byte each, as the SNES does.
- CODE_C031DA: reads the 16-bit value at $05 through a5 (D = the calling object; 1A80 was seen). It uses byte reads because the alignment is unknown. The pan clamp uses signed N tests (BPL/BMI), the same as on the SNES.
- CODE_C03AA0: LDA.w $0000,x with DB=$81 and X = ($13*2 + $2C) is resolved through GenSnesPtr with bank $81. The frame-list pointer ($10, DB=$81) is converted to a1 once, because the loop never changes $10. All 16-bit reads from that list are byte-wise.
- CODE_C03AA0: $0000/$0006/$0010 are written as absolute low RAM while D is still the object's page. That matches the SNES `.w` addressing.
- CODE_C03A25: after PLP returns to X8, XH is forced to 0. The port emits `andi.w #$FF,d1`, so X = $FC on exit, as on the SNES.
- CODE_C03B43: never ran in the reference run (the VRAM wrap split). SBC $02 runs with carry known set, so it is a plain `sub`.
- CODE_C0320C: the carry set by SEP #$31 is never read before PLP, so it is not emulated.

## Review
- Checked every instruction against the annotations and against the disassembly (CODE_C0315A tail and CODE_C03015). Carry and N/Z handling holds for C031DA (signed BPL/BMI on the 16-bit sub/cmp), C03AA0 (LSR $14 carry via btst; the ADC $2C carry-in is 0 because ASL of a byte value can't carry), C03B33 (CMP/BCC -> blo) and C03B43 (ADC/BCC/BEQ; SBC with carry known set). DB=$81 low addresses ($0000/$0006/$0010/$05xx/$CB) map to W+, which is correct.
- CODE_C0318D/C03193: confirmed that the disassembly falls into CODE_C0319E (RTS), so the port's `rts` is right.
- Fixed a minor issue in CODE_C030C5: PHA/PLA in A8 now push and pop a byte, so B is not restored on PLA. This had no visible effect, because C03015 does AND #$00FF.
- For whoever ports CODE_C03015: it starts with REP #$30, so the PHY in C030F1 pushes X8 Y while Y=$F9. It ends with SEP #$30 / LDA #$01 / STA $7EFFFE and returns in X8. The word push/pop in the port matches that.
- Not emulated, judged harmless: after PLP in CODE_C0320C, PLY/PLX set N/Z from X. The port leaves the flags from the final `move.w (sp)+,d1`, which gives the same N/Z only in X16. No caller appears to branch on them.
