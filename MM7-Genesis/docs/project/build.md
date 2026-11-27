# Build and workspace

Run port commands from `MM7-Genesis/`. On Linux, `tools/setup_linux.sh` builds the pinned assembler and emulator tools into `tools/bin-linux/`. It needs a network connection to fetch upstream sources and lists host dependencies at the top of the script. macOS uses the supplied binaries in `tools/bin/`. [Linux setup](../../tools/setup_linux.sh)

```sh
./build.sh
```

| Stage | What to inspect |
| --- | --- |
| Graphics and palette inputs | `build/gfx/`, `build/mm7_patched.sfc`, `build/plans/`, and `build/snes2gen_pal.bin`. Palette plan regeneration can require external `ref/` captures. Some regeneration decisions depend on file timestamps. |
| Audio inputs | `build/sfx/`, produced through [sfxbuild.py](../../tools/sfxbuild.py). |
| Unit includes | [accepted.txt](../../src/gen/accepted.txt) drives the generated `units.asm` and `units_w2.asm` include lists. |
| Assembly glue | [gen_stubs.py](../../tools/gen_stubs.py) generates `build/stubs.asm`, `build/labels.asm`, and `build/codemap.asm`. |
| Output | The assembler reads [main.asm](../../src/main.asm) and writes `build/mm7.bin`, `build/mm7.sym`, and `build/mm7.lst`. Confirm a successful exit before using these files as evidence. |

The checkout includes generated inputs as well as historical ROMs, work files, and test captures. The `ref/` directory is stored separately. For a reproducibility check, use a scratch checkout and record the toolchain and input files used. Preserve the checked-in generated inputs if regeneration requires captures you lack. See the [build script](../../build.sh) for current input paths and the [repository rules](../../../AGENTS.md) for what belongs in Git.
