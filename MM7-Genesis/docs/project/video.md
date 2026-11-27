# Graphics and video

Game code updates SNES-format shadows and queues. Genesis-side code prepares transfers and consumes them through the video interrupt pipeline.

| Concern | Entry points |
| --- | --- |
| Tile conversion and palette plans | [gfxconv.py](../../tools/gfxconv.py) converts graphics and builds variants. [tileplan.py](../../tools/tileplan.py) generates section plans from captures. [c0_gfxload.asm](../../src/c0_gfxload.asm) handles runtime graphics loading. |
| Backgrounds and scrolling | [genvram.asm](../../src/genvram.asm) contains palette, tilemap, and scroll handling. Use the [stage colours notes](../../HANDOFF.md#how-stage-colours-work-read-before-touching-palettes) to trace a stage plan. |
| Sprites | [fastmeta.asm](../../src/fastmeta.asm) builds SNES-format OAM entries. `GenSprites` and `GenSprPartition` in [genvram.asm](../../src/genvram.asm) map and partition the Genesis sprite list. [objrecolor.asm](../../src/objrecolor.asm) handles recolouring. |
| DMA and timing | `GenVblPrepare` stages work and `GenVblExec` runs queued transfers. [video.asm](../../src/video.asm) owns the interrupt-side sequence. Check [handoff timing notes](../../HANDOFF.md#63a-real-hardware-efficiency-findings-measured-2026-11-22-v-blank-fixed-2026-11-23) before changing DMA scheduling. |
| Dialogue and side margins | [textbox.asm](../../src/textbox.asm) handles the bottom dialogue box. [test/](../../test) contains separate previews and experiments, including border and stage-view work. Check the handoff decision table for the active margin design. |

For a visual issue, record stage, frame or input sequence, and emulator settings. Compare captures at the same gameplay point. For a timing change, record stock-clock throughput and relevant interrupt timing alongside the visual result.
