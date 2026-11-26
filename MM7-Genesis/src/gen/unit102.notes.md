# unit102 notes

- CODE_C0125E: `LDA #DATA_818156>>16` is written as `#$81`. The `DATA_` equates point into the embedded ROM (`SNESROM+$018156`), so `>>16` of the equate would give `$11`, not the SNES bank that `[$78]` needs.
- CODE_C0125E (`$C01285`) and CODE_C01387 (`$C01389`): game code writes `STA $2109` (BG3SC, the BG3 tilemap address/size: `$0A` at text start, `$09` at text end). Both are stubbed with `TRAP_ADDR` + `jmp Trap` as the guide says. The code after each trap (C0125E's setup is already done; C01387's `STZ $B6/$B8` + `JMP CODE_C00198`) is kept, unreachable, for the integrator. The integrator has to handle these because the text printer cannot run until they are resolved.
- CODE_C0125E_ptr78: local helper that builds the 24-bit `[$78]` pointer and calls `GenSnesPtr` (a0). It keeps all data registers. In the C01326 copy loop the pointer is resolved once, because `$78-$7A` does not change inside the loop.
- CODE_C01293 / CODE_C012E1: `JSR CODE_C01611` / `CODE_C0161B` are followed by BNE/BEQ. This assumes those routines return 68k Z = SNES Z (the unit convention).
- CODE_C00E50: returns its result in Z (`LDA #$00`, `INC $0BD9`, or `LDA $0BD9` non-zero), and CODE_C00E40 tests it with `bne`.
- CODE_C01350: `JMP (DATA_C0135B,x)` goes through the 68k table `DATA_C0135B_68k` (22 entries, CODE_C01387..CODE_C01606). The handlers return to the C01288 loop with RTS.
- CODE_C012F4..CODE_C0134D (not run): the `STA $7EExxx,x` 16-bit stores use byte moves because X has unknown alignment. The `$F5 += $00` path has no `AND #$07FF`, which matches the original.
- CODE_C00E26: the code after `JSR CODE_C06739` was not run in the reference run (C06739 may not return). It is translated anyway.

## Review
- Checked every instruction against unit102.txt. No new bugs found; the file was not changed.
- Jump table `DATA_C0135B_68k` matches the disassembly's `DATA_C0135B` (22 entries, same order).
- CODE_C01611 / CODE_C0161B (unit103) end on `LDA`/`AND` or a `BEQ` taken on Z=1, so 68k Z = SNES Z holds for the `bne`/`beq` in CODE_C01293 / CODE_C012E1.
- The bank `$81` fix is correct: GenSnesPtr maps `$81xxxx` (xxxx >= $8000) to `SNESROM+$01xxxx`, the same place `DATA_818000` points to.
- CODE_C012F4 path: `TYA` in A8/X16 copies only the low byte (`move.b d2,d0`), `CPY $00` is 16-bit (`cmp.w` / `blo`), and `INC $78` in A16 carries into `$79` but not `$7A`. All of these match the original.
- `$7EE000,x` uses `(a1,d1.w)` with a sign-extended index. This is fine as long as `$CD` stays below `$8000`, which the buffer size guarantees in practice.
