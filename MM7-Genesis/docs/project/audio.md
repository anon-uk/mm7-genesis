# Audio

The 68000 forwards commands to a Z80 driver. The driver plays FM, PSG, and DAC audio through the Genesis sound hardware.

| Stage | Start here |
| --- | --- |
| Game-side command queue | [apu.asm](../../src/apu.asm), beginning at `CODE_C0315A`. |
| Genesis startup and mailbox | [sound.asm](../../src/sound.asm), including `SoundInit`, `SoundCheckSong`, and `SoundCmd`. |
| Generated driver | [z80drv.py](../../tools/z80drv.py) supplies the Z80 driver and layout constants. |
| Conversion | [musicconv.py](../../tools/musicconv.py) reads the SNES reference data. [sfxbuild.py](../../tools/sfxbuild.py) wraps it for the port build and writes the filenames expected by the assembly. |
| Reference and past results | [SNES SPC700 code](../../../MM7-Disasm/MM7/SPC700) and [audio handoff notes](../../HANDOFF.md#65-audio-done--accuracy-verified-2026-11-23). |

When tracing a sound issue, identify the song or effect ID and reproduce its triggering event. Check the game-side command, mailbox, and playback separately. The headless runner supports WAV capture. For a reference comparison, align captures around the same event and record the ROM revision, input, and audio window. See [verification](verification.md).
