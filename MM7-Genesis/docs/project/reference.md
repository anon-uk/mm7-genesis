# SNES reference and translated units

| Question | Source |
| --- | --- |
| What does this label do in the reference? | [Routine_Macros_MM7.asm](../../../MM7-Disasm/MM7/Routine_Macros_MM7.asm). Look up exact `CODE_` and `DATA_` symbols. |
| Where are original RAM names and ROM placement defined? | [RAM_Map_MM7.asm](../../../MM7-Disasm/MM7/RAM_Map_MM7.asm), [Misc_Defines_MM7.asm](../../../MM7-Disasm/MM7/Misc_Defines_MM7.asm), and [RomMap](../../../MM7-Disasm/MM7/RomMap). |
| Where are reference assets and assembly inputs? | The SNES tree's [MM7 folder](../../../MM7-Disasm/MM7) includes graphics, levels, tilemaps, audio, and [AsarScripts](../../../MM7-Disasm/MM7/AsarScripts). The surrounding [framework](../../../MM7-Disasm/Framework%20Readme.txt) documents the original assembly workflow. |
| Do we have an observed trace? | [record_coverage.sh](../../tools/record_coverage.sh) records reference execution and CPU context. [annotate.py](../../tools/annotate.py) associates it with disassembly. Start with the indexed [shards](../STUB_REVIEW.md) when a fresh capture is unavailable. |
| Is a port routine included? | Search [src/](../../src) and consult [accepted.txt](../../src/gen/accepted.txt). A definition in a unit can exist before that unit is included in the ROM. |

[callgraph.py](../../tools/callgraph.py) supports `block LABEL` and `reach ROOT`. Treat static reachability, recorded execution, and inferred CPU state as distinct evidence. See the [review quick reference](../REVIEW_QUICK_REFERENCE.md) for the review checklist and the [translation guide](../TRANSLATION_GUIDE.md) for ABI conventions.
