# unit460 notes
- CODE_C16E63: no REP/SEP in the block; assumed A16 X16 like its sibling CODE_C16E36 (called from the same dispatcher in unit176, which reloads X/Y and does SEP #$30 afterwards). Y loaded as word ($36, $38).
- CODE_C16655 / C166AB / C169F6: return in A16 (and X16 for C16655/C169F6); no code emitted for width; callers must account for it.
- CODE_C166D6: X16 throughout (REP #$10); never restored to X8 on exit, like the original. LDX $0B read as odd-aligned word.
- CODE_C1666A / CODE_C166C8: PLA PLA -> addq.l #4,sp (assumes the handler was entered via JSR/dispatch).
- DEC.w/INC.w $0BFA treated as little-endian 16-bit counter.
- CODE_C1667D: X from CODE_C10854 is a 16-bit slot address; INC.w $0000,x is an 8-bit increment (A8).
- CODE_C169F0 jumps to CODE_C169E2 (already ported in unit174).
- Dispatch tables DATA_C16EF0 (10 entries) and DATA_C17CB8 (7 entries) converted; all their targets (C16F04, C170E0.., C17CC6, C17D3E, C17E44) remain stubs, not translated. CODE_C17F4A defined here (callee of C17F46).
