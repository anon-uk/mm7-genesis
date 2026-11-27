# Verification and debugging

Run from `MM7-Genesis/`. Use [CLAUDE.md](../../CLAUDE.md) for integration gates and [the handoff run section](../../HANDOFF.md#4-run-and-test) for runner options and scenarios.

| Question | Check and evidence |
| --- | --- |
| Does the candidate assemble in isolation? | Run `tools/check_unit.sh` with explicit unit paths. Record the paths and exit status. Calls to absent routines can resolve to generated traps. |
| Does it build in the full ROM? | Run `./build.sh` on the intended unit set. Record the accepted set, revision, status, and output. |
| Does RAM match in the reference playthrough? | Run the documented `syncdiff.py` parity command. Record the trigger frames and unmatched-frame count alongside the verdict. A `no divergence` message alone can hide isolated mismatches. |
| Do the coverage scripts end without traps? | Use the six tracked `build/run/in_cov*_r.txt.gen` scripts described in [CLAUDE.md](../../CLAUDE.md). Record frames, trap address, and observed routine coverage when available. |
| Does stock-clock performance change? | Run [perf.sh](../../tools/perf.sh) for game ticks over 300 video frames and routine costs. Record both builds' results with the same input and emulator settings. |

The Linux runner and Genesis core are under `tools/bin-linux/`. [mdrun.c](../../tools/mdrun.c) implements the command line, and [snes.sh](../../tools/snes.sh) selects Snes9x and the reference ROM. The patched cores live under [tools/patches](../../tools/patches). Use RAM and screenshots to pinpoint a bad frame, `MM7_PCHIST` with [pcsym.py](../../tools/pcsym.py) for recent execution, and [ramcmp.py](../../tools/ramcmp.py) for RAM differences and trap decoding. For visual comparisons, [cmpshot.py](../../tools/cmpshot.py) compares captured frames.

To check that the two cores can load their ROMs and advance frames on Linux, run

```sh
tools/bin-linux/mdrun tools/bin-linux/genesis_plus_gx_libretro.dylib build/mm7.bin -f 120
tools/snes.sh -f 120
```

Keep scratch outputs separate from candidate source. Report checks that were skipped or blocked and whether the scenario reached the changed routine. Record commands and observed results in the handoff when they affect the next review.
