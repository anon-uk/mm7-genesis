# unit101 notes (CODE_C00AD1 .. CODE_C00D7A)

- CODE_C00BCA: `STA.l CODE_C00BD5+$01` writes to ROM; the SNES ignores it, so no code is emitted and CODE_C00BD5 always sleeps 1 frame.
- CODE_C00BCA / CODE_C00C94 / CODE_C00CF8: `JSR/JMP (DATA_xxxx,x)` dispatches use the 68k tables DATA_C00BDC_68k, DATA_C00C99_68k, DATA_C00D00_68k (index = X*2, since X is already a word-table byte offset).
- CODE_C00B17: `PHP/PHD ... PLD/PLP` around CODE_C30740 is a push/pop of a5; CODE_C30740 returns A16 X8, so X/Y high bytes are assumed already 0 (no clear emitted).
- CODE_C00B4D / CODE_C00B5C / CODE_C00E33: write 16-bit SNES task entries ($0F4C, $0BC2, $04B5) to $2C, then `jmp CODE_C00140` (scheduler resolves them).
- CODE_C00CCF: the ROM-mirror (anti-copier) check reads $00/$40/$80/$C0:8000+X. In HiROM all four are ROM offset $8000+X, so all four reads use SNESROM+$8000 and always match, exactly as on real hardware; $0BFF never increments.
- CODE_C00D60: branches to CODE_C00D7B / CODE_C00D8E (unit102) via inverted branch + `jmp`.
- Gap code translated here (not in any work unit): CODE_C00BB3 (called from CODE_C00B10 and from unit100), CODE_C00D27/D41/D42/D58 (DATA_C00D00 entry 2), CODE_C00D8F..CODE_C00E08 (DATA_C00C99 entry 2), CODE_C00E33 (DATA_C00BDC entry 5). If another unit later also defines any of these, drop one copy.
- CODE_C00D8F: hardware read `LDA $213F : AND #$10` (PAL region bit) dropped; the port behaves as an NTSC console, so the PAL path (`STZ $4200 : JML CODE_C00006`) is omitted. Integrator may want to review.
- CODE_C00C0F: X8 loop `DEX/DEX/BPL` ends with d1.b = $FE (high byte 0), as on the SNES.

## Review
- Checked every instruction of the 36 unit labels and of the gap code (C00BB3/BBF, C00D27..D58, C00D8F..E08, C00E33) against `Routine_Macros_MM7.asm`. All three 68k jump tables match the ROM tables entry for entry (DATA_C00BDC has 6 entries, ending in C00E26 and C00E33; the index is X*2 for 4-byte entries).
- Flags: every branch reads N/Z from the immediately preceding move/and/subq/addq, or reads C from a `cmp` with the inverted sense (`bhs` for BCS at C00AE3/C00DB2, `blo` for BCC at C00DF8). No live carry crosses a store.
- Widths: C00C0B's 16-bit STZ loop uses `clr.w` on even addresses ($0B82+even X); DEX/DEX/BPL in X8 is `subq.b #2` (exits at X=$FE, high byte 0). Index loads (`move.b ..,d1`) rely on the X8 high-byte-0 invariant, which holds at each entry (dispatch via `move.b` into d1, or after calls that return X8).
- C00BB3 / C00D8F / C00E33 and the other gap labels are defined only in this unit (checked src/ and src/gen/). C00D7B, C00D8E, C00E0F and C00E26 are defined in unit102.
- I agree with the translator's handling of C00D8F (NTSC only), C00BCA (ROM write ignored) and C00CCF (HiROM mirrors, so the check always passes). No code changes were needed. `check_unit.sh` prints "OK: assembles".
