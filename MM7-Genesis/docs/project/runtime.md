# Runtime and memory

| Concern | Start here |
| --- | --- |
| Reset and boot | The reset vector in [main.asm](../../src/main.asm) points to `CODE_C00000` in [sched.asm](../../src/sched.asm). For original boot tasks, see [c0_boot_task.asm](../../src/c0_boot_task.asm). |
| Task scheduling | [sched.asm](../../src/sched.asm) maintains seven cooperative task slots and their 68000 stacks. Distinguish a game tick from a video frame when tracking progress. |
| Interrupts and input | [video.asm](../../src/video.asm) contains `VInt`, `HInt`, controller handling, and `Trap`. [PORTING.md](../../PORTING.md#controls-6-button-pad-3-button-falls-back) defines the controller mapping. |
| RAM and pointers | [ram.asm](../../src/ram.asm) defines live addresses. [macros.asm](../../src/macros.asm) contains endian-aware access macros. [helpers.asm](../../src/helpers.asm) contains `GenSnesPtr` and `GenCodePtr`. |
| Exceptions | [main.asm](../../src/main.asm) holds the exception vectors. Start from the address in [TRAP_ADDR](../../src/ram.asm#L12), then use the [verification guide](verification.md) to distinguish a stub from a CPU exception. |

The port preserves SNES byte order in mirrored RAM. Low SNES work RAM is addressed via `W`; the full bank is rotated in Genesis work RAM. SNES bank `$7F` is backed by 64 KB of cartridge SRAM. The embedded reference image supplies data via `DATA_` equates. Keep SNES addresses, Genesis CPU addresses, and dump offsets explicit when sharing evidence. Use the [translation guide](../TRANSLATION_GUIDE.md) for register, flag, memory, and stack conventions.
