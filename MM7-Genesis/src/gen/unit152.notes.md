# unit152 translation notes

- `CODE_C03F63`, `CODE_C03F80`, `CODE_C03FD4`, `CODE_C03FF4`: skipped as instructed (already translated inside `src/gen/unit112.asm` as part of `CODE_C03F36` / `CODE_C03FA4`).
- `CODE_C0441E`, `CODE_C0455E`, `CODE_C0459C`: added 68k jump tables `DATA_C0442E_68k`, `DATA_C04598_68k`, `DATA_C045A1_68k` matching `../MM7-Disasm/MM7/Routine_Macros_MM7.asm`.
- `CODE_C04442`: `STZ.b $05` in A16 mode writes to an odd address (`$0005-$0006`), translated as two `clr.b` instructions. The `MVN $7F, $00` at `$C04485` backs up `$00:0300-$04FF` (CGRAM buffer) into `$7F:A100-$A2FF` (`SRAM7F+$A100`).
- `CODE_C04442` (`$C0445E`): calls `CODE_C04A39` (in `unit153.asm`), which performs a direct VRAM-to-WRAM DMA and currently traps for integrator handling.
