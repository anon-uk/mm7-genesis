# unit154 notes

- **CODE_C04A6C** (`$C04A6E`): direct PPU/DMA write in game code. Sets VMAIN `$80`, DMA0 mode `$01` to `$2118`, source `$7F:8100`, size `$2000`, VRAM word address `$5000`, and triggers `$420B = $01`. Stubbed with `TRAP_ADDR = $00C04A6E` + `jmp Trap` for the integrator to handle.
- **CODE_C04C97**: small local exit (`SEP #$10 / RTS`) branched to by `CODE_C04C78` (`not run`) that was omitted from `unit154.txt` and not present in any other unit; translated inline from `Routine_Macros_MM7.asm`.
- **CODE_C04C6C / CODE_C04C78**: `LDA.w $0000,y` reads from bank `$80` ROM via `Y` (loaded from `DATA_8096EE`); zero-extended `d2.w` into `d3.l` and indexed off `SNESROM` to avoid 68k signed-word index sign-extension.
- **CODE_C04BA3**: `PHP`/`PLP` only preserves M/X widths (returns to A8 X8); `andi.w #$00FF,d1/d2` emitted at exit.
