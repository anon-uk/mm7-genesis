#!/usr/bin/env python3
"""Convert Mega Man 7's SNES SPC700 music (37 songs), SFX (121 effects),
instruments, and BRR drum samples into Sega Genesis Z80 driver + ROM data.

Usage:
  python3 tools/musicconv.py <MM7.sfc path> <out dir>

Outputs:
  <out>/z80drv.bin   Z80 FM + PSG + DAC audio driver (loaded to $A00000)
  <out>/audio.bin    32 KB bank-aligned audio ROM data (placed at AUDIO_BASE = $300000)
  <out>/audio.asm    Equates & metadata for src/sound.asm
"""
import os, struct, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from z80drv import (
    AUDIO_BASE, BANK0,
    B0_PATCHES, B0_DAC_DIR, B0_SONG_DIR, B0_SFX_DIR, B0_SFX_BANK,
    build_z80_driver,
)

DAC_RATE = 10140  # Hz, exact match to Z80 DacSample 353-cycle loop (3579545/353)

# Carrier bitmasks per YM2612 algorithm (bits 0..3 = ops 1..4 in slot order 1,3,2,4 -> reg +0,+8,+4,+12)
# Note: our patch stores ops in register order [op0($30), op1($38=S2), op2($34=S3), op3($3C=S4)]
# Wait: in YM2612 datasheet:
#   +0 = Op1 (M1), +4 = Op3 (M2), +8 = Op2 (C1), +12 = Op4 (C2)
# Our TblFmRegList writes indices 0,1,2,3 to offsets +0,+8,+4,+12 = Op1, Op2, Op3, Op4!
# So bit0=Op1, bit1=Op2, bit2=Op3, bit3=Op4.
# Carriers per algorithm:
#   Alg 0: Op4 (bit3 = 0x08)
#   Alg 1: Op4 (0x08)
#   Alg 2: Op4 (0x08)
#   Alg 3: Op4 (0x08)
#   Alg 4: Op2, Op4 (0x0A)
#   Alg 5: Op2, Op3, Op4 (0x0E)
#   Alg 6: Op2, Op3, Op4 (0x0E)
#   Alg 7: Op1, Op2, Op3, Op4 (0x0F)
ALG_CARRIERS = [0x08, 0x08, 0x08, 0x08, 0x0A, 0x0E, 0x0E, 0x0F]


def fm_patch(oct_shift, fb, alg, dtmul, tl, rsar, amd1r, d2r, d1lrr, psg_decay=0):
    """Build a 32-byte dual FM+PSG patch (ops in Op1, Op2, Op3, Op4 order)."""
    b = bytearray(32)
    b[0] = 0  # type = FM/PSG melodic
    b[1] = oct_shift & 0xFF
    b[2] = ALG_CARRIERS[alg]
    b[3] = ((fb & 7) << 3) | (alg & 7)
    for i in range(4):
        b[4 + i]  = dtmul[i] & 0x7F
        b[8 + i]  = tl[i] & 0x7F
        b[12 + i] = rsar[i] & 0xDF
        b[16 + i] = amd1r[i] & 0x9F
        b[20 + i] = d2r[i] & 0x1F
        b[24 + i] = d1lrr[i] & 0xFF
    b[28] = psg_decay & 0xFF
    return bytes(b)


def psg_noise_patch(noise_cmd, decay_rate):
    """32-byte PSG noise patch (noise_cmd: $E4..$E7)."""
    b = bytearray(32)
    b[0] = 2
    b[1] = 0
    b[2] = 0
    b[3] = noise_cmd & 0xFF
    b[28] = decay_rate & 0xFF
    return bytes(b)


def dac_patch(dac_id):
    """32-byte DAC drum patch."""
    b = bytearray(32)
    b[0] = 3
    b[1] = 0
    b[2] = dac_id & 0x0F
    return bytes(b)


# ============================================================================
# Curated Sega Genesis YM2612 FM + PSG + DAC Patch Bank (64 slots)
# ============================================================================
# Patch IDs 0..49 correspond to base MM7 instruments $00..$31 (or FM/PSG variants).
# Patch IDs 50..63 correspond to MM7 extra pack instruments ($40..$4D).

# Core FM timbres (Op1, Op2, Op3, Op4 order!)
# Bass patches: punchy 2nd-harmonic bite with controlled fundamental TL (0x12..0x16)
# so bass matches SNES Oct-2 energy (~33%) without drowning out guitar/synth leads!
P_SLAP_BASS = fm_patch(
    0, fb=6, alg=4,
    dtmul=[0x02, 0x01, 0x32, 0x02],
    tl   =[0x18, 0x14, 0x1E, 0x18],
    rsar =[0x1F, 0x1F, 0x1F, 0x1F],
    amd1r=[0x12, 0x0A, 0x10, 0x0C],
    d2r  =[0x06, 0x05, 0x06, 0x05],
    d1lrr=[0x48, 0x38, 0x58, 0x38],
)
P_SYNTH_BASS = fm_patch(
    0, fb=7, alg=4,
    dtmul=[0x01, 0x01, 0x32, 0x02],
    tl   =[0x16, 0x14, 0x1C, 0x16],
    rsar =[0x1F, 0x1F, 0x1F, 0x1F],
    amd1r=[0x0E, 0x08, 0x10, 0x09],
    d2r  =[0x04, 0x04, 0x06, 0x04],
    d1lrr=[0x38, 0x28, 0x48, 0x38],
)
P_PICK_BASS = fm_patch(
    0, fb=5, alg=4,
    dtmul=[0x02, 0x01, 0x03, 0x02],
    tl   =[0x18, 0x14, 0x20, 0x18],
    rsar =[0x1F, 0x1F, 0x1F, 0x1F],
    amd1r=[0x0E, 0x08, 0x0C, 0x09],
    d2r  =[0x05, 0x04, 0x05, 0x04],
    d1lrr=[0x47, 0x27, 0x37, 0x37],
)
P_ROCK_GUITAR = fm_patch(
    0, fb=7, alg=4,
    dtmul=[0x01, 0x01, 0x72, 0x01],
    tl   =[0x12, 0x0A, 0x18, 0x0C],
    rsar =[0x1F, 0x1F, 0x1F, 0x1F],
    amd1r=[0x08, 0x05, 0x08, 0x05],
    d2r  =[0x02, 0x02, 0x02, 0x02],
    d1lrr=[0x27, 0x27, 0x27, 0x27],
)
P_DIST_GUITAR0 = fm_patch(
    0, fb=7, alg=4,
    dtmul=[0x01, 0x01, 0x73, 0x01],
    tl   =[0x10, 0x0A, 0x16, 0x0C],
    rsar =[0x1F, 0x1F, 0x1F, 0x1F],
    amd1r=[0x09, 0x05, 0x08, 0x05],
    d2r  =[0x03, 0x02, 0x02, 0x02],
    d1lrr=[0x27, 0x27, 0x27, 0x27],
)
P_BRASS = fm_patch(
    0, fb=6, alg=4,
    dtmul=[0x31, 0x01, 0x71, 0x01],
    tl   =[0x14, 0x0B, 0x16, 0x0B],
    rsar =[0x1C, 0x1E, 0x1B, 0x1E],
    amd1r=[0x05, 0x03, 0x05, 0x03],
    d2r  =[0x02, 0x01, 0x02, 0x01],
    d1lrr=[0x17, 0x17, 0x17, 0x17],
)
P_STRINGS = fm_patch(
    0, fb=5, alg=4,
    dtmul=[0x31, 0x71, 0x02, 0x01],
    tl   =[0x1C, 0x0C, 0x20, 0x0C],
    rsar =[0x1D, 0x1F, 0x1D, 0x1F],
    amd1r=[0x04, 0x02, 0x04, 0x02],
    d2r  =[0x01, 0x01, 0x01, 0x01],
    d1lrr=[0x17, 0x17, 0x17, 0x17],
)
P_EP_GUITAR = fm_patch(
    0, fb=4, alg=4,
    dtmul=[0x03, 0x01, 0x71, 0x01],
    tl   =[0x1E, 0x08, 0x24, 0x0A],
    rsar =[0x1F, 0x1F, 0x1F, 0x1F],
    amd1r=[0x0C, 0x07, 0x0A, 0x06],
    d2r  =[0x04, 0x03, 0x03, 0x03],
    d1lrr=[0x47, 0x27, 0x37, 0x27],
    psg_decay=4,
)
P_BELL_12 = fm_patch(
    12, fb=3, alg=5,
    dtmul=[0x07, 0x01, 0x03, 0x71],
    tl   =[0x1E, 0x0C, 0x14, 0x0C],
    rsar =[0x1F, 0x1F, 0x1F, 0x1F],
    amd1r=[0x0E, 0x0A, 0x0C, 0x09],
    d2r  =[0x05, 0x04, 0x05, 0x04],
    d1lrr=[0x56, 0x36, 0x46, 0x36],
    psg_decay=3,
)
P_BELL_0 = fm_patch(
    0, fb=3, alg=5,
    dtmul=[0x07, 0x01, 0x03, 0x71],
    tl   =[0x1E, 0x0C, 0x14, 0x0C],
    rsar =[0x1F, 0x1F, 0x1F, 0x1F],
    amd1r=[0x0E, 0x09, 0x0B, 0x08],
    d2r  =[0x04, 0x03, 0x04, 0x03],
    d1lrr=[0x56, 0x36, 0x46, 0x36],
    psg_decay=3,
)
P_ORGAN = fm_patch(
    0, fb=4, alg=5,
    dtmul=[0x01, 0x01, 0x02, 0x04],
    tl   =[0x20, 0x0C, 0x12, 0x18],
    rsar =[0x1F, 0x1F, 0x1F, 0x1F],
    amd1r=[0x02, 0x02, 0x02, 0x02],
    d2r  =[0x00, 0x00, 0x00, 0x00],
    d1lrr=[0x08, 0x08, 0x08, 0x08],
)
P_FLUTE_0 = fm_patch(
    0, fb=2, alg=4,
    dtmul=[0x02, 0x01, 0x01, 0x01],
    tl   =[0x28, 0x0C, 0x2A, 0x0C],
    rsar =[0x19, 0x1B, 0x19, 0x1B],
    amd1r=[0x04, 0x02, 0x04, 0x02],
    d2r  =[0x01, 0x01, 0x01, 0x01],
    d1lrr=[0x17, 0x17, 0x17, 0x17],
)
P_FLUTE_12 = fm_patch(
    12, fb=2, alg=4,
    dtmul=[0x02, 0x01, 0x01, 0x01],
    tl   =[0x28, 0x0C, 0x2A, 0x0C],
    rsar =[0x19, 0x1B, 0x19, 0x1B],
    amd1r=[0x04, 0x02, 0x04, 0x02],
    d2r  =[0x01, 0x01, 0x01, 0x01],
    d1lrr=[0x17, 0x17, 0x17, 0x17],
)
P_SYNTH_SQUARE = fm_patch(
    0, fb=5, alg=4,
    dtmul=[0x03, 0x01, 0x73, 0x01],
    tl   =[0x1A, 0x0A, 0x1C, 0x0A],
    rsar =[0x1F, 0x1F, 0x1F, 0x1F],
    amd1r=[0x05, 0x03, 0x05, 0x03],
    d2r  =[0x01, 0x01, 0x01, 0x01],
    d1lrr=[0x18, 0x18, 0x18, 0x18],
)
P_SYNTH_SQUARE_SLOW = fm_patch(
    0, fb=5, alg=4,
    dtmul=[0x03, 0x01, 0x73, 0x01],
    tl   =[0x1A, 0x0A, 0x1C, 0x0A],
    rsar =[0x14, 0x15, 0x14, 0x15],
    amd1r=[0x03, 0x02, 0x03, 0x02],
    d2r  =[0x00, 0x00, 0x00, 0x00],
    d1lrr=[0x18, 0x18, 0x18, 0x18],
    psg_decay=0,
)
P_SYNTH_SQUARE_MED = fm_patch(
    0, fb=5, alg=4,
    dtmul=[0x03, 0x01, 0x73, 0x01],
    tl   =[0x1A, 0x0A, 0x1C, 0x0A],
    rsar =[0x18, 0x1A, 0x18, 0x1A],
    amd1r=[0x04, 0x02, 0x04, 0x02],
    d2r  =[0x01, 0x00, 0x01, 0x00],
    d1lrr=[0x18, 0x18, 0x18, 0x18],
    psg_decay=0,
)
P_SYNTH_SAW = fm_patch(
    0, fb=7, alg=4,
    dtmul=[0x31, 0x01, 0x71, 0x01],
    tl   =[0x14, 0x0A, 0x16, 0x0A],
    rsar =[0x1F, 0x1F, 0x1F, 0x1F],
    amd1r=[0x06, 0x04, 0x06, 0x04],
    d2r  =[0x02, 0x02, 0x02, 0x02],
    d1lrr=[0x27, 0x27, 0x27, 0x27],
)
P_SYNTH_TRI = fm_patch(
    12, fb=1, alg=4,
    dtmul=[0x03, 0x01, 0x01, 0x01],
    tl   =[0x2E, 0x0A, 0x32, 0x0A],
    rsar =[0x1F, 0x1F, 0x1F, 0x1F],
    amd1r=[0x04, 0x03, 0x04, 0x03],
    d2r  =[0x01, 0x01, 0x01, 0x01],
    d1lrr=[0x17, 0x17, 0x17, 0x17],
)
P_SYNTH_SINE = fm_patch(
    0, fb=0, alg=7,
    dtmul=[0x01, 0x01, 0x01, 0x01],
    tl   =[0x0E, 0x7F, 0x7F, 0x7F],
    rsar =[0x1F, 0x1F, 0x1F, 0x1F],
    amd1r=[0x04, 0x00, 0x00, 0x00],
    d2r  =[0x01, 0x00, 0x00, 0x00],
    d1lrr=[0x18, 0x0F, 0x0F, 0x0F],
)
P_SYNTH_HARSH = fm_patch(
    0, fb=7, alg=0,
    dtmul=[0x01, 0x02, 0x05, 0x01],
    tl   =[0x12, 0x14, 0x18, 0x08],
    rsar =[0x1F, 0x1F, 0x1F, 0x1F],
    amd1r=[0x0A, 0x0A, 0x0A, 0x06],
    d2r  =[0x04, 0x04, 0x04, 0x03],
    d1lrr=[0x37, 0x37, 0x37, 0x27],
)

# DAC IDs (0..5)
DAC_KICK    = 0
DAC_SNARE   = 1
DAC_TOM     = 2
DAC_CRASH   = 3
DAC_ORCHHIT = 4
DAC_PERC    = 5

# Build the 64-entry patch bank
def build_patch_bank():
    patches = [P_SYNTH_SQUARE] * 64
    # Base instruments $00..$31:
    # $00: soft saw / organ
    patches[0x00] = P_ORGAN
    # $01..$03: 25% pulse (dual FM+PSG; $01 med-slow attack, $02 slow attack, $03 fast; all full sustain)
    patches[0x01] = P_SYNTH_SQUARE_MED
    patches[0x02] = P_SYNTH_SQUARE_SLOW
    patches[0x03] = P_SYNTH_SQUARE
    # $04..$06: bright saw
    patches[0x04] = P_SYNTH_SAW
    patches[0x05] = P_SYNTH_SAW
    patches[0x06] = P_SYNTH_SAW
    # $07..$09: classic saw
    patches[0x07] = P_SYNTH_SAW
    patches[0x08] = P_SYNTH_SAW
    patches[0x09] = P_SYNTH_SAW
    # $0A..$0C: pure sine
    patches[0x0A] = P_SYNTH_SINE
    patches[0x0B] = P_SYNTH_SINE
    patches[0x0C] = P_SYNTH_SINE
    # $0D..$0F: 50% square (PSG-friendly + FM square; $0E slow attack, full sustain)
    patches[0x0D] = P_SYNTH_SQUARE
    patches[0x0E] = P_SYNTH_SQUARE_SLOW
    patches[0x0F] = P_SYNTH_SQUARE
    # $10..$12: triangle (+12 st)
    patches[0x10] = P_SYNTH_TRI
    patches[0x11] = P_SYNTH_TRI
    patches[0x12] = P_SYNTH_TRI
    # $13..$15: SFX white noise (pitch-mapped via $E7 -> $E4/$E5/$E6 by note!)
    patches[0x13] = psg_noise_patch(0xE7, 2)
    patches[0x14] = psg_noise_patch(0xE7, 1)
    patches[0x15] = psg_noise_patch(0xE7, 0)
    # $16..$18: 12.5% pulse (dual FM+PSG; $16 med-soft attack, $17 slow attack, $18 fast; all full sustain)
    patches[0x16] = P_SYNTH_SQUARE_MED
    patches[0x17] = P_SYNTH_SQUARE_SLOW
    patches[0x18] = P_SYNTH_SQUARE
    # $19..$1B: high metallic SFX tone
    patches[0x19] = P_BELL_12
    patches[0x1A] = P_BELL_12
    patches[0x1B] = P_BELL_12
    # $1C..$1F: DAC Drums (Kick, Snare, Snare2, Tom)
    patches[0x1C] = dac_patch(DAC_KICK)
    patches[0x1D] = dac_patch(DAC_SNARE)
    patches[0x1E] = dac_patch(DAC_SNARE)
    patches[0x1F] = dac_patch(DAC_TOM)
    # $20..$24: Hi-hats & Cymbals (PSG noise!)
    patches[0x20] = psg_noise_patch(0xE4, 4)  # crash / open hat
    patches[0x21] = psg_noise_patch(0xE4, 2)  # short crash
    patches[0x22] = psg_noise_patch(0xE4, 4)  # open hi-hat / crash
    patches[0x23] = psg_noise_patch(0xE4, 1)  # closed hi-hat (crisp!)
    patches[0x24] = psg_noise_patch(0xE5, 5)  # ride / splash cymbal
    # $25..$27: bright bell / chime
    patches[0x25] = P_BELL_12
    patches[0x26] = P_BELL_12
    patches[0x27] = P_BELL_12
    # $28..$2A: harsh synth / SFX
    patches[0x28] = P_SYNTH_HARSH
    patches[0x29] = P_SYNTH_HARSH
    patches[0x2A] = P_SYNTH_HARSH
    # $2B..$2D: pure flute / soft sine (verified loop=16, shift=0)
    patches[0x2B] = P_FLUTE_0
    patches[0x2C] = P_FLUTE_0
    patches[0x2D] = P_FLUTE_0
    # $2E: acoustic / electric guitar / piano
    patches[0x2E] = P_EP_GUITAR
    # $2F..$31: orchestral strings
    patches[0x2F] = P_STRINGS
    patches[0x30] = P_STRINGS
    patches[0x31] = P_STRINGS

    # Extra pack resolved patches ($32..$3F):
    patches[0x32] = P_SLAP_BASS     # Pack $40 (0 st)
    patches[0x33] = P_SYNTH_BASS    # Pack $41 (0 st)
    patches[0x34] = P_PICK_BASS     # Pack $42 (0 st)
    patches[0x35] = P_DIST_GUITAR0  # Pack $43 (0 st)
    patches[0x36] = P_BELL_12       # Pack $44 (+12 st)
    patches[0x37] = P_ROCK_GUITAR   # Pack $45 (0 st)
    patches[0x38] = dac_patch(DAC_ORCHHIT) # Pack $46
    patches[0x39] = P_BRASS         # Pack $47 (0 st)
    patches[0x3A] = P_ORGAN         # Pack $48 (0 st)
    patches[0x3B] = P_BELL_0        # Pack $49 (0 st)
    patches[0x3C] = P_EP_GUITAR     # Pack $4A (0 st)
    patches[0x3D] = P_FLUTE_12      # Pack $4B (+12 st, verified!)
    patches[0x3E] = dac_patch(DAC_PERC) # Pack $4C
    patches[0x3F] = P_BELL_0        # Pack $4D (0 st)
    return patches


# Map (pack_id -> dict of snes_inst -> genesis_patch_id)
PACK_INST_MAP = {
    0x40: {0x32: 0x32},
    0x41: {0x32: 0x33},
    0x42: {0x32: 0x34},
    0x43: {0x33: 0x35, 0x34: 0x35, 0x35: 0x35, 0x36: 0x35},
    0x44: {0x33: 0x36, 0x34: 0x36, 0x35: 0x36, 0x36: 0x36},
    0x45: {0x37: 0x37, 0x38: 0x37, 0x39: 0x37, 0x3A: 0x37},
    0x46: {0x3C: 0x38, 0x3D: 0x38},
    0x47: {0x37: 0x39, 0x38: 0x39, 0x39: 0x39, 0x3A: 0x39, 0x3B: 0x39},
    0x48: {0x3B: 0x3A},
    0x49: {0x3C: 0x3B, 0x3D: 0x3B},
    0x4A: {0x3C: 0x3C, 0x3D: 0x3C},
    0x4B: {0x3C: 0x3D, 0x3D: 0x3D},
    0x4C: {0x3C: 0x3E, 0x3D: 0x3E},
    0x4D: {0x33: 0x3F, 0x34: 0x3F, 0x35: 0x3F, 0x36: 0x3F},
}

# ============================================================================
# SNES ROM & BRR Decoding Helpers
# ============================================================================
def load_upload_set(rom, set_id):
    base = 0x050000
    off = rom[base + set_id*3] | (rom[base + set_id*3 + 1] << 8) | (rom[base + set_id*3 + 2] << 16)
    if off == 0 and set_id > 0:
        return []
    pos = base + off
    blocks = []
    while True:
        sz, dst = struct.unpack_from("<HH", rom, pos)
        pos += 4
        if sz == 0:
            break
        blocks.append((dst, rom[pos:pos+sz]))
        pos += sz
    return blocks


def decode_brr(aram, start):
    samples = []
    p = start
    s1 = s2 = 0
    for _ in range(2000):
        if p + 9 > len(aram):
            break
        hdr = aram[p]
        shift = hdr >> 4
        filt = (hdr >> 2) & 3
        end = hdr & 1
        for i in range(8):
            b = aram[p + 1 + i]
            for nib in (b >> 4, b & 0xF):
                if nib >= 8:
                    nib -= 16
                s = ((nib << shift) >> 1) if shift <= 12 else (-2048 if nib < 0 else 0)
                if filt == 1:
                    s += s1 + ((-s1) >> 4)
                elif filt == 2:
                    s += (s1 << 1) + ((-((s1 << 1) + s1)) >> 5) - s2 + (s2 >> 4)
                elif filt == 3:
                    s += (s1 << 1) + ((-(s1 * 13)) >> 6) - s2 + ((s2 * 3) >> 4)
                s = max(-32768, min(32767, s))
                samples.append(s)
                s2, s1 = s1, s
        p += 9
        if end:
            break
    return samples


def brr_to_dac_pcm(samples, src_rate=16000, max_bytes=3200):
    """Resample 16-bit BRR samples to 8-bit unsigned PCM at DAC_RATE, normalized."""
    if not samples:
        return bytes([0x80] * 16)
    peak = max(abs(x) for x in samples) or 1
    scale = 112.0 / peak
    step = src_rate / float(DAC_RATE)
    n = min(max_bytes, int(len(samples) / step))
    out = bytearray()
    for i in range(n):
        j = int(i * step)
        k = max(j + 1, int((i + 1) * step))
        win = samples[j:k] or [0]
        v = sum(win) / len(win)
        out.append(max(8, min(247, int(v * scale) + 128)))
    # Trim trailing near-silence
    while len(out) > 64 and abs(out[-1] - 128) < 3:
        out.pop()
    return bytes(out)


def extract_dac_drums(rom, aram_base):
    """Extract 6 real MM7 BRR drum samples as compact 8-bit PCM."""
    drums = {}
    def get_brr(aram, inst_idx):
        srcn = aram[0x3AF8 + inst_idx * 6]
        s_start, _ = struct.unpack_from("<HH", aram, 0x3A00 + srcn * 4)
        return decode_brr(aram, s_start)

    drums[DAC_KICK]  = brr_to_dac_pcm(get_brr(aram_base, 0x1C), src_rate=30000, max_bytes=1400)
    drums[DAC_SNARE] = brr_to_dac_pcm(get_brr(aram_base, 0x1D), src_rate=31000, max_bytes=2400)
    drums[DAC_TOM]   = brr_to_dac_pcm(get_brr(aram_base, 0x1F), src_rate=38000, max_bytes=2000)
    drums[DAC_CRASH] = brr_to_dac_pcm(get_brr(aram_base, 0x20), src_rate=32000, max_bytes=2800)

    for dac_id, pack_id, rate in [(DAC_ORCHHIT, 0x46, 45000), (DAC_PERC, 0x4C, 32000)]:
        tmp = bytearray(aram_base)
        for dst, data in load_upload_set(rom, pack_id):
            tmp[dst:dst+len(data)] = data
        drums[dac_id] = brr_to_dac_pcm(get_brr(tmp, 0x3C), src_rate=rate, max_bytes=2400)
    return drums


# ============================================================================
# Capcom Sequence Converter (SNES ARAM -> Z80 Genesis Bytecode)
# ============================================================================
OP_LEN = {
    0x00: 0, 0x01: 0, 0x02: 0, 0x03: 0,
    0x04: 1, 0x05: 2, 0x06: 1, 0x07: 1,
    0x08: 1, 0x09: 1, 0x0A: 1, 0x0B: 1,
    0x0C: 1, 0x0D: 1,
    0x0E: 3, 0x0F: 3, 0x10: 3, 0x11: 3,
    0x12: 3, 0x13: 3, 0x14: 3, 0x15: 3,
    0x16: 2, 0x17: 0,
    0x18: 1, 0x19: 1, 0x1A: 2, 0x1B: 2,
    0x1C: 1, 0x1D: 1, 0x1E: 1, 0x1F: 1,
}

# MM7 volume curve DATA_0C6B (maps 0..127 -> 0..127)
VOL_CURVE = [0x00,0x0C,0x19,0x26,0x33,0x40,0x4C,0x59,0x66,0x73,0x80,0x8C,0x99,0xB3,0xCC,0xE6,0xFF]

def map_vol(v):
    v = max(0, min(127, v))
    idx = v >> 3
    frac = v & 7
    val = VOL_CURVE[idx] + ((VOL_CURVE[idx + 1] - VOL_CURVE[idx]) * frac) // 8
    return max(0, min(127, val >> 1))

def map_pan(p):
    # SNES $18 pan: $00=center, positive=right, negative=left (added to $80 in Engine.asm)
    sp = p - 256 if p >= 128 else p
    if sp < -36:
        return 0x80  # Left
    elif sp > 36:
        return 0x40  # Right
    return 0xC0      # Center

def scale_tempo(hi, lo):
    # SNES runs sequencer at 62.5 Hz; Genesis Z80 runs at 60.0 Hz.
    t = (hi << 8) | lo
    t_gen = max(1, min(0xFFFF, int(round(t * 62.5 / 60.0))))
    return (t_gen & 0xFF, (t_gen >> 8) & 0xFF)


def trace_reachable(aram, start_addrs):
    """Find all reachable bytecode instruction addresses and instruments used per start."""
    per_ch_insts = []
    all_addrs = set()
    for start in start_addrs:
        insts = set()
        if start == 0 or aram[start] == 0x17:
            per_ch_insts.append(insts)
            continue
        q = [start]
        vis = set()
        while q:
            pc = q.pop(0)
            while pc not in vis and pc < 0xFF00:
                vis.add(pc)
                all_addrs.add(pc)
                b = aram[pc]
                pc += 1
                if b >= 0x20:
                    continue
                if b == 0x17:
                    break
                n = OP_LEN[b]
                args = [aram[pc + i] for i in range(n)]
                pc += n
                if b == 0x08:
                    insts.add(args[0])
                elif b == 0x16:
                    t = (args[0] << 8) | args[1]
                    if t not in vis: q.append(t)
                    break
                elif 0x0E <= b <= 0x15:
                    t = (args[1] << 8) | args[2]
                    if t not in vis: q.append(t)
        per_ch_insts.append(insts)
    return per_ch_insts, sorted(all_addrs)


def convert_stream(aram, start_addrs, inst_map, base_z80_addr, is_sfx=False):
    """Two-pass conversion of reachable SNES sequence bytecode into Z80 ROM window bytes."""
    _, addrs = trace_reachable(aram, start_addrs)
    addr_set = set(addrs)

    # Pass 1: emit instructions with placeholder targets, recording SNES_addr -> out_offset
    out = bytearray()
    addr_to_off = {}
    fixups = []  # (out_pos, snes_target)

    # Emit in ascending SNES address order (preserves fall-throughs!)
    # Walk contiguous runs cleanly
    i = 0
    while i < len(addrs):
        pc = addrs[i]
        addr_to_off[pc] = len(out)
        b = aram[pc]
        if b >= 0x20:
            out.append(b)
            i += 1
            continue
        if b == 0x17:
            out.append(0x17)
            i += 1
            continue
        n = OP_LEN[b]
        args = [aram[pc + 1 + k] for k in range(n)]
        if b in (0x1B, 0x1C, 0x1E, 0x1F):
            # Strip SNES echo opcodes (if another instruction jumps here, addr_to_off still points to next!)
            pass
        elif b == 0x1D:
            # Preserve key-off release rate ($08..$1F -> YM2612 carrier RR 4..15)
            out.extend([0x1D, args[0]])
        elif b == 0x05:
            lo, hi = scale_tempo(args[0], args[1])
            out.extend([0x05, lo, hi])
        elif b == 0x07:
            out.extend([0x07, map_vol(args[0])])
        elif b == 0x08:
            gpatch = inst_map.get(args[0], args[0] & 0x3F)
            out.extend([0x08, gpatch])
        elif b == 0x18:
            out.extend([0x18, map_pan(args[0])])
        elif b == 0x19:
            out.extend([0x19, map_vol(args[0])])
        elif b == 0x16:
            target = (args[0] << 8) | args[1]
            out.append(0x16)
            fixups.append((len(out), target))
            out.extend([0, 0])
        elif 0x0E <= b <= 0x15:
            target = (args[1] << 8) | args[2]
            out.extend([b, args[0]])
            fixups.append((len(out), target))
            out.extend([0, 0])
        else:
            out.append(b)
            out.extend(args)
        i += 1

    # Pass 2: resolve all 16-bit LE Z80 ROM window targets
    for pos, snes_t in fixups:
        assert snes_t in addr_to_off, f"unresolved target ${snes_t:04X}"
        zaddr = base_z80_addr + addr_to_off[snes_t]
        out[pos] = zaddr & 0xFF
        out[pos + 1] = (zaddr >> 8) & 0xFF

    mapped_starts = []
    for s in start_addrs:
        if s == 0 or aram[s] == 0x17:
            mapped_starts.append(0)
        else:
            mapped_starts.append(base_z80_addr + addr_to_off[s])
    return bytes(out), mapped_starts


TBL_OCT = [0, 12, 24, 36, 48, 60, 72, 84, 24, 36, 48, 60, 72, 84, 96, 108]


def _s8(v):
    return v - 256 if v >= 128 else v


def compute_channel_min_notes(aram, start_addrs, inst_map, patches):
    """Return the lowest melodic MIDI note played on each channel (or 127 if none)."""
    min_notes = []
    song_gtrans = 0
    for start in start_addrs:
        if start == 0 or aram[start] == 0x17:
            min_notes.append(127)
            continue
        mn = 127
        # Queue of (pc, flags, trans, gtrans, ptype, poct)
        q = [(start, 0, 0, song_gtrans, 0, 0)]
        vis = set()
        steps = 0
        while q and steps < 8192:
            pc, flags, trans, gtrans, ptype, poct = q.pop(0)
            while pc < 0xFF00 and steps < 8192:
                key = (pc, flags & 0x0F, trans, gtrans, ptype, poct)
                if key in vis:
                    break
                vis.add(key)
                steps += 1
                b = aram[pc]
                pc += 1
                if b >= 0x20:
                    pitch = b & 0x1F
                    if pitch != 0 and ptype == 0:
                        note = TBL_OCT[flags & 0x0F] + pitch - 1 + gtrans + trans + poct
                        if note < mn:
                            mn = note
                    continue
                if b == 0x17:
                    break
                n = OP_LEN[b]
                args = [aram[pc + k] for k in range(n)]
                pc += n
                if b == 0x03:
                    flags ^= 0x08
                elif b == 0x04:
                    flags = (flags & 0x97) | (args[0] & 0x68)
                elif b == 0x08:
                    gp = inst_map.get(args[0], args[0] & 0x3F)
                    ptype = patches[gp][0]
                    poct = _s8(patches[gp][1])
                elif b == 0x09:
                    flags = (flags & 0xF8) | (args[0] & 0x07)
                elif b == 0x0A:
                    gtrans = _s8(args[0])
                    song_gtrans = gtrans
                elif b == 0x0B:
                    trans = _s8(args[0])
                elif b == 0x16:
                    t = (args[0] << 8) | args[1]
                    q.append((t, flags, trans, gtrans, ptype, poct))
                    break
                elif 0x0E <= b <= 0x15:
                    t = (args[1] << 8) | args[2]
                    t_flags = ((flags & 0x97) | (args[0] & 0x68)) if b >= 0x12 else flags
                    q.append((t, t_flags, trans, gtrans, ptype, poct))
        min_notes.append(mn)
    return min_notes


def assign_song_hw_channels(ch_insts, inst_map, ch_min_notes=None):
    """Assign each of the 8 SNES channels to a Genesis hardware voice (0..4=FM, 5=DAC, 6..8=PSG, 9=NOISE)."""
    hw = [0xFF] * 8
    used = set()
    if ch_min_notes is None:
        ch_min_notes = [127] * len(ch_insts)

    def patch_type(i):
        p = inst_map.get(i, i & 0x3F)
        if p in (0x1C, 0x1D, 0x1E, 0x1F, 0x38, 0x3E):
            return "DAC"
        if p in (0x13, 0x14, 0x15, 0x20, 0x21, 0x22, 0x23, 0x24):
            return "NOISE"
        if p in (0x32, 0x33, 0x34):
            return "BASS"
        if p in (0x01, 0x02, 0x03, 0x0D, 0x0E, 0x0F, 0x10, 0x11, 0x12, 0x16, 0x17, 0x18):
            return "PSG"
        return "FM"

    # Pass 1: Pure percussion DAC channel (DAC or DAC+NOISE only; melodic+DAC stays on FM/PSG!)
    for c, ins in enumerate(ch_insts):
        if not ins: continue
        types = {patch_type(x) for x in ins}
        if "DAC" in types and types <= {"DAC", "NOISE"} and 5 not in used:
            hw[c] = 5; used.add(5)

    # Pass 2: Pure PSG Noise hi-hat/cymbal channel
    for c, ins in enumerate(ch_insts):
        if hw[c] != 0xFF or not ins: continue
        types = {patch_type(x) for x in ins}
        if types == {"NOISE"} and 9 not in used:
            hw[c] = 9; used.add(9)

    # Pass 3: Bass -> FM0
    for c, ins in enumerate(ch_insts):
        if hw[c] != 0xFF or not ins: continue
        types = {patch_type(x) for x in ins}
        if "BASS" in types and 0 not in used:
            hw[c] = 0; used.add(0)

    # Pass 3b: Low-pitch melodic channels (min_note < 45, below SN76489 A2 floor) -> FM 0..4 first!
    # Sorted by lowest min_note so deepest bass/accompaniment never octave-wraps on PSG.
    low_chs = [
        c for c, ins in enumerate(ch_insts)
        if hw[c] == 0xFF and ins and ch_min_notes[c] < 45
    ]
    low_chs.sort(key=lambda c: ch_min_notes[c])
    fm_low_pool = [0, 1, 2, 3, 4]
    for c in low_chs:
        for f in fm_low_pool:
            if f not in used:
                hw[c] = f; used.add(f); break

    # Pass 4: FM instruments -> FM1..FM4 (or FM0 if free)
    fm_pool = [1, 2, 3, 4, 0]
    for c, ins in enumerate(ch_insts):
        if hw[c] != 0xFF or not ins: continue
        types = {patch_type(x) for x in ins}
        if "FM" in types:
            for f in fm_pool:
                if f not in used:
                    hw[c] = f; used.add(f); break

    # Pass 5: Remaining channels (PSG waves or overflow FM) -> PSG0..PSG2, then any free FM, then NOISE
    rem_pool = [6, 7, 8, 1, 2, 3, 4, 0, 9]
    for c, ins in enumerate(ch_insts):
        if hw[c] != 0xFF or not ins: continue
        for r in rem_pool:
            if r not in used:
                hw[c] = r; used.add(r); break
    return hw


def assign_sfx_hw_channels(ch_insts):
    """Assign 1..3 SFX channels to borrow Genesis hw voices (preferring PSG2/1/0, NOISE, FM4/3, DAC)."""
    hw = []
    used = set()
    for ins in ch_insts:
        if not ins:
            hw.append(0xFF); continue
        if any(i in (0x13, 0x14, 0x15, 0x20, 0x21, 0x22, 0x23, 0x24) for i in ins) and 9 not in used:
            hw.append(9); used.add(9)
        elif any(i in (0x1C, 0x1D, 0x1E, 0x1F) for i in ins) and 5 not in used:
            hw.append(5); used.add(5)
        elif any(i in (0x04, 0x05, 0x06, 0x07, 0x08, 0x09,
                       0x19, 0x1A, 0x1B, 0x25, 0x26, 0x27,
                       0x28, 0x29, 0x2A, 0x2B, 0x2C, 0x2D,
                       0x2E, 0x2F, 0x30, 0x31) for i in ins):
            for c in (4, 3, 8, 7, 6):
                if c not in used:
                    hw.append(c); used.add(c); break
        else:
            for c in (8, 7, 6, 4, 3):
                if c not in used:
                    hw.append(c); used.add(c); break
    return hw


def main(rom_path, out_dir):
    os.makedirs(out_dir, exist_ok=True)
    rom = open(rom_path, "rb").read()

    # Build base ARAM (sets 0, 1, 2)
    aram_base = bytearray(65536)
    for s in (0, 1, 2):
        for dst, data in load_upload_set(rom, s):
            aram_base[dst:dst+len(data)] = data

    # Parse song table (DATA_809221 -> DATA_809231)
    song_packs = {}
    for sid in range(0x10, 0x36):
        off = rom[0x009221 + (sid - 0x10)]
        pos = 0x009231 + (off - 0x10)
        seq_set = rom[pos]
        packs = []
        pos += 1
        while rom[pos] != 0xFF:
            packs.append(rom[pos])
            pos += 1
        song_packs[seq_set] = packs

    # ----------------------------------------------------------------
    # Bank 0 ($300000): Patches + Directories + BRR-decoded DAC drums
    # ----------------------------------------------------------------
    bank0 = bytearray(0x8000)

    # 1. Patch bank ($8000..$87FF)
    patches = build_patch_bank()
    for idx, p in enumerate(patches):
        bank0[idx * 32:(idx + 1) * 32] = p

    # 2. Extract & pack 6 real MM7 DAC drums starting at $8E00 (offset $0E00 in bank0)
    drums = extract_dac_drums(rom, aram_base)
    dac_off = 0x0E00
    for dac_id in range(6):
        pcm = drums[dac_id]
        assert dac_off + len(pcm) <= 0x8000, "Bank 0 DAC overflow"
        bank0[dac_off:dac_off + len(pcm)] = pcm
        dir_pos = (B0_DAC_DIR - 0x8000) + dac_id * 6
        struct.pack_into("<HHH", bank0, dir_pos, BANK0, 0x8000 + dac_off, len(pcm))
        dac_off += len(pcm)

    # ----------------------------------------------------------------
    # Bank 1+ ($308000+): SFX bank + all 37 Songs (32 KB bank-aligned)
    # ----------------------------------------------------------------
    banks = [bank0]
    cur_bank = bytearray()

    def ensure_space(needed):
        nonlocal cur_bank
        if len(cur_bank) + needed > 0x8000:
            cur_bank.extend(b"\x00" * (0x8000 - len(cur_bank)))
            banks.append(cur_bank)
            cur_bank = bytearray()

    def cur_bank_num():
        return BANK0 + len(banks)

    # Pack all 121 SFX into Bank 1
    sfx_bank_num = cur_bank_num()
    struct.pack_into("<H", bank0, B0_SFX_BANK - 0x8000, sfx_bank_num)
    sfx_cnt = aram_base[0x1CA2]
    sfx_packed = 0
    for sfx_id in range(min(128, sfx_cnt)):
        ptr = (aram_base[0x1CA4 + sfx_id*2] << 8) | aram_base[0x1CA5 + sfx_id*2]
        if ptr == 0:
            continue
        prio = aram_base[ptr]
        raw_ch = []
        for c in range(8):
            cp = (aram_base[ptr + 1 + c*2] << 8) | aram_base[ptr + 2 + c*2]
            if aram_base[cp] != 0x17:
                raw_ch.append(cp)
        if not raw_ch:
            continue
        raw_ch = raw_ch[:3]  # max 3 channels per SFX
        ch_insts, _ = trace_reachable(aram_base, raw_ch)
        hw_chs = assign_sfx_hw_channels(ch_insts)
        hdr_size = 2 + len(raw_ch) * 3
        hdr_zaddr = 0x8000 + len(cur_bank)
        stream_zaddr = hdr_zaddr + hdr_size
        stream_bytes, mapped_ptrs = convert_stream(aram_base, raw_ch, {}, stream_zaddr, is_sfx=True)
        assert len(cur_bank) + hdr_size + len(stream_bytes) <= 0x8000, "SFX bank overflow!"
        # Write SFX header: prio, num_ch, then (hw_ch, ptr_lo, ptr_hi) * num_ch
        cur_bank.append(prio)
        cur_bank.append(len(raw_ch))
        for hc, mp in zip(hw_chs, mapped_ptrs):
            cur_bank.append(hc)
            cur_bank.extend(struct.pack("<H", mp))
        cur_bank.extend(stream_bytes)
        struct.pack_into("<H", bank0, (B0_SFX_DIR - 0x8000) + sfx_id * 2, hdr_zaddr)
        sfx_packed += 1

    sfx_total_bytes = len(cur_bank)

    # Pack all 37 Songs ($11..$35)
    songs_packed = 0
    song_total_bytes = 0
    for sid in range(0x11, 0x36):
        blks = load_upload_set(rom, sid)
        if not blks:
            continue
        aram = bytearray(aram_base)
        for dst, data in blks:
            aram[dst:dst+len(data)] = data
        inst_map = {}
        for pk in song_packs.get(sid, []):
            inst_map.update(PACK_INST_MAP.get(pk, {}))
        starts = []
        for c in range(8):
            cp = (aram[0x0DB4 + c*2] << 8) | aram[0x0DB5 + c*2]
            starts.append(cp if aram[cp] != 0x17 else 0)
        ch_insts, _ = trace_reachable(aram, starts)
        ch_min_notes = compute_channel_min_notes(aram, starts, inst_map, patches)
        hw_chs = assign_song_hw_channels(ch_insts, inst_map, ch_min_notes)
        # First pass to measure exact size
        hdr_size = 8 * 3
        dummy_bytes, _ = convert_stream(aram, starts, inst_map, 0x8000 + hdr_size, is_sfx=False)
        need = hdr_size + len(dummy_bytes)
        ensure_space(need)
        bnum = cur_bank_num()
        hdr_zaddr = 0x8000 + len(cur_bank)
        stream_bytes, mapped_ptrs = convert_stream(aram, starts, inst_map, hdr_zaddr + hdr_size, is_sfx=False)
        for hc, mp in zip(hw_chs, mapped_ptrs):
            cur_bank.append(hc if mp else 0xFF)
            cur_bank.extend(struct.pack("<H", mp))
        cur_bank.extend(stream_bytes)
        struct.pack_into("<HH", bank0, (B0_SONG_DIR - 0x8000) + sid * 4, bnum, hdr_zaddr)
        songs_packed += 1
        song_total_bytes += need

    if cur_bank:
        banks.append(cur_bank)

    audio_bin = b"".join(banks)
    z80_bin = build_z80_driver()

    open(os.path.join(out_dir, "z80drv.bin"), "wb").write(z80_bin)
    open(os.path.join(out_dir, "audio.bin"), "wb").write(audio_bin)
    with open(os.path.join(out_dir, "audio.asm"), "w") as f:
        f.write("; generated by tools/musicconv.py\n")
        f.write(f"AUDIO_BASE\tequ\t${AUDIO_BASE:06X}\n")
        f.write(f"SFX_BASE\tequ\t${AUDIO_BASE:06X}\n")

    dac_bytes = sum(len(v) for v in drums.values())
    print(f"MM7 Genesis audio built cleanly:")
    print(f"  Z80 driver : {len(z80_bin):6d} bytes")
    print(f"  DAC drums  : {dac_bytes:6d} bytes (6 BRR-decoded MM7 samples @ {DAC_RATE} Hz)")
    print(f"  SFX data   : {sfx_total_bytes:6d} bytes ({sfx_packed} effects)")
    print(f"  Song data  : {song_total_bytes:6d} bytes ({songs_packed} songs)")
    print(f"  audio.bin  : {len(audio_bin):6d} bytes ({len(banks)} x 32 KB banks, saves ~{830862 - len(audio_bin):,} bytes vs old sfx.bin!)")


if __name__ == "__main__":
    rom_arg = sys.argv[1] if len(sys.argv) > 1 else "../MM7-Disasm/MM7/AsarScripts/MM7.sfc"
    out_arg = sys.argv[2] if len(sys.argv) > 2 else "build/audio"
    main(rom_arg, out_arg)
