# Project map for agents

Choose the page that matches your task. Start with [repository rules](../../../AGENTS.md) for coordination and [handoff decisions](../../HANDOFF.md#1-decisions-do-not-reopen-without-asking-the-owner) for project choices you need to preserve.

| If you need to… | Read |
| --- | --- |
| Set up Linux, build the ROM, or diagnose missing inputs | [Build and workspace](build.md) |
| Follow boot, a game tick, input, memory, or traps | [Runtime and memory](runtime.md) |
| Investigate tiles, palettes, sprites, scrolling, or DMA | [Graphics and video](video.md) |
| Trace a sound command or regenerate audio data | [Audio](audio.md) |
| Find original SNES code, trace annotations, or the status of a unit | [SNES reference and units](reference.md) |
| Run checks, reproduce a fault, or measure performance | [Verification](verification.md) |
| Review a specific unresolved routine | [Review quick reference](../REVIEW_QUICK_REFERENCE.md) and [stub inventory](../STUB_REVIEW.md) |

The repository has two main trees. [MM7-Genesis](../..) contains the 68000 cartridge port, tooling, and generated build data. [MM7-Disasm](../../../MM7-Disasm) contains the SNES reference and its assembly framework. In the port, [src/main.asm](../../src/main.asm) defines the vectors, ROM layout, and source includes. [build.sh](../../build.sh) prepares its inputs. [HANDOFF.md](../../HANDOFF.md) records priorities, decisions, historical results, and open work.
