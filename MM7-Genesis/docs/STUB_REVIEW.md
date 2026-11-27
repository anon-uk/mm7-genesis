# Stub review packet

Baseline `b168c4a`, 2026-11-26. The [generated list](../build/stubs.asm) contains 420 unique trap labels. Seven checked-in units define 92 of them. The remaining 328 have no matching definition in the checked-in units at this baseline. Use the exact stub label to open the relevant block in the shard. Line spans below are bounds for searching, and can contain other routines.

| Shard | Active stubs | Matching definitions in unaccepted units | Source bounds |
| --- | ---: | ---: | --- |
| C0 | 2 | 0 | [3070–3073](../build/work_all/shard_c0.txt#L3070-L3073) |
| C1 | 34 | 0 | [2762–7818](../build/work_all/shard_c1.txt#L2762-L7818) |
| C2A / C2B | 0 | 0 | [C2A](../build/work_all/shard_c2a.txt), [C2B](../build/work_all/shard_c2b.txt) |
| C3A | 121 | 0 | [2041–11363](../build/work_all/shard_c3a.txt#L2041-L11363) |
| C3B | 157 | 0 | [2262–11838](../build/work_all/shard_c3b.txt#L2262-L11838) |
| D8 | 106 | 92 | [2372–11745](../build/work_all/shard_d8.txt#L2372-L11745) |
| **Total** | **420** | **92** | |

## Existing D8 candidate

| Unit | Matching stubs | First and last defined code label | Notes |
| --- | ---: | --- | --- |
| [828](../src/gen/unit828.asm) | 7 | `D89CFF–D8A07A` | [Notes](../src/gen/unit828.notes.md) |
| [829](../src/gen/unit829.asm) | 16 | `D8A0AF–D8A57D` | [Notes](../src/gen/unit829.notes.md) |
| [830](../src/gen/unit830.asm) | 14 | `D8A7E2–D8B020` | [Notes](../src/gen/unit830.notes.md) |
| [831](../src/gen/unit831.asm) | 16 | `D8B13E–D8BA3C` | [Notes](../src/gen/unit831.notes.md) |
| [832](../src/gen/unit832.asm) | 9 | `D8CB9F–D8D141` | Source comments |
| [833](../src/gen/unit833.asm) | 23 | `D8D543–D8D914` | Source comments |
| [834](../src/gen/unit834.asm) | 7 | `D8DB15–D8E6C3` | Source comments |

Read the [annotated D8 source](../build/work_all/shard_d8.txt#L2372) at the corresponding label. Start with the assumptions in the unit notes, including inferred widths in unit828 and the hardware-divide byte-order question in unit831. The seven units have no duplicate `CODE_` definitions against the active source. A static scan of external `CODE_` references found 47 distinct targets defined in active source and 133 outside both active source and this group. These are textual references, including table entries. Their runtime reachability is pending.

| Check | Result |
| --- | --- |
| Isolated assembly | Passed on Linux. Command below returned exit 0 and `OK: assembles`. |
| Full build with the seven units included | Pending |
| RAM parity on the candidate | Pending |
| Six coverage runs on the candidate | Pending |

```sh
tools/check_unit.sh src/gen/unit828.asm src/gen/unit829.asm src/gen/unit830.asm \
  src/gen/unit831.asm src/gen/unit832.asm src/gen/unit833.asm src/gen/unit834.asm
```

## Remaining stub evidence

Candidate assembly, full build, parity, and coverage are pending for the 328 labels without a checked-in unit definition. For a review of one of those labels, record its shard location, callers or table references, and the coverage annotation at each relevant entry. Direct links to the [original disassembly](../../MM7-Disasm/MM7/Routine_Macros_MM7.asm) and the relevant [translation-guide section](TRANSLATION_GUIDE.md) keep the review focused.

To refresh the inventory, regenerate the list into a scratch directory and compare it with the committed list.

```sh
work=$(mktemp -d)
python3 tools/gen_stubs.py src "$work" && diff -u build/stubs.asm "$work/stubs.asm"
```
