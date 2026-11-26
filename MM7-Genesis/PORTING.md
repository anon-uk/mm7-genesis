# MM7 → Genesis porting conventions

Hand-written 68000 translation of Yoshifanatic1's Mega Man 7 disassembly
(`../MM7-Disasm/MM7/Routine_Macros_MM7.asm`). Goal: the core game behaves like
the SNES original, verified by comparing RAM against Snes9x.

## Labels
Every ported routine keeps its disassembly label (`CODE_C00114`, `DATA_80E993`).
Searching for a label finds both the original and the port. Comments note the
SNES routine's job once it's understood.

## Memory map
| SNES | Genesis | Notes |
|---|---|---|
| `$7E:0000-7FFF` (incl. low RAM `$0000-$1FFF`) | `$FF8000-$FFFFFF` | reachable with short absolute addressing |
| `$7E:8000-FFFF` | `$FF0000-$FF7FFF` | the 64 KB bank is rotated by `$8000` |
| `$7F:0000-FFFF` | `$200000-$20FFFF` | 64 KB cartridge SRAM, 16-bit wide |

RAM keeps the SNES **little-endian byte layout**, byte for byte, so a Genesis
RAM dump can be diffed directly against a Snes9x dump (`tools/ramcmp.py`).
16-bit values are loaded and stored with the `LDW`/`STW` macros
(`move.w` + `ror.w #8` on even addresses, two byte moves on odd ones).

Genesis-only state lives in WRAM that MM7 never writes (measured across all
14 stages): `$7E:111A-19BF` and `$7E:2568-29FF`. See `src/ram.asm`.

## Registers
| 65816 | 68000 |
|---|---|
| A | `d0` (low byte in 8-bit mode, low word in 16-bit mode) |
| X | `d1` |
| Y | `d2` |
| D (direct page) | `a5` = Genesis address of the SNES direct page (only when D isn't 0) |
| carry for ADC/SBC chains | `X` flag via `addx`/`subx`, or explicit |
| scratch | `d3-d7`, `a0-a4` |

The 8/16-bit mode (REP/SEP) is tracked by hand while translating, so it
produces no code. Code that depends on flags (BCC after CMP, etc.) keeps the
same compare semantics: SNES carry after CMP is the inverse of 68k borrow, so
`BCS` after `CMP` becomes `bhs`, and `BCC` becomes `blo`.

## Scheduler (CODE_C000A0 ...)
MM7 runs seven cooperative tasks (slots at `$30,x`, x = 0..$60 step $10):
`+0` state (0 free, 1 start, 2 sleep, 3 running), `+1` sleep frames,
`+2` entry, `+4` saved SP, `+6` initial SP. The port keeps the same slot bytes
in RAM. Each task gets its own 68k stack in Genesis-only RAM; the SNES SP fields
hold the matching 68k stack addresses (low 16 bits).

## Video
Game code never touches video hardware mid-frame; it fills shadow buffers that
the NMI applies. The port keeps that: translated code writes the same buffers,
and only the NMI (`src/nmi.asm`) is Genesis-specific.

| Buffer | SNES meaning | Genesis handling |
|---|---|---|
| `$0300` (512 B, flag `$C9`) | CGRAM | palette plan maps SNES palettes to the 4 lines |
| `$0700` / `$0900` | OAM + high table | converted to the Genesis sprite table, after the 14 border sprites |
| `$AE-$B9` | BG scroll | plane scroll, +32 px for the centered 256 px playfield |
| `$0500` queue (`$CB`) | VRAM DMA | address-translated DMA of pre-converted graphics |
| `$0600` queue (`$CC`) | small VRAM writes | map-word translation |
| `$CA` | tilemap clears | plane clears |
| `$0920` | HDMA channels | H-int line effects (per effect) |

Graphics are converted at build time (planar → packed 4bpp; compressed data is
decompressed, converted and recompressed with MM7's own LZ scheme), so nothing
is converted pixel by pixel at run time.

## Controls (6-button pad; 3-button falls back)
| SNES | Genesis |
|---|---|
| B (jump) | C |
| Y (shoot) | B |
| A | A |
| X | Y |
| L / R (weapon switch) | X / Z |
| Start | Start |
| Select | Mode |

## Unported code
`build.sh` scans the source for referenced `CODE_xxxxxx` labels that aren't
written yet and generates stubs. A stub stores its SNES address at `TRAP_ADDR`
and halts, so running the ROM always shows the next routine to port.

## Sound
Silent for now. `CODE_C0315A` (the APU command queue) is ported with the APU
assumed to accept each command at once, so RAM stays comparable.
