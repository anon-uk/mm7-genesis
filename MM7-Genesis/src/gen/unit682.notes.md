# unit682 notes
- **C33406**: `REP #$21` clears carry, then `SBC.w #$001F` without SEC => result A-$20 (`subi.w #$0020`). `PHA/PLA` as word push/pop of d0.w. Writes to $0C/$0E scratch via absolute W+.
- **C33E54**: `LDA.w #DATA_80BC74` -> literal `#$BC74` (SNES 16-bit address stored in $23); `ADC.w #$FFD0` after `REP #$21` is a plain add. Branch target C33E9D defined here as RTS.
- **C34021/C3411C**: jump tables `DATA_C34026_68k`, `DATA_C34121_68k` built from the disassembly tables (targets are other units or stubs).
- **C33440**: ends in `jmp CODE_C3363B` (unported callee).
- **C32A20**: returns A=0 (Z set) when $0C02==$2C, else A=1 after side effects; matches SNES.
- No PPU/DMA hardware accesses in this unit.
