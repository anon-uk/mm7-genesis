#!/usr/bin/env python3
"""Z80 FM + PSG + DAC audio driver generator for MM7 Genesis.

Generates a self-contained Z80 binary (loaded to $A00000 at boot) that:
- Drives YM2612 FM channels 0-4 (5 full 4-op stereo FM voices)
- Streams YM2612 Ch6 DAC 8-bit PCM drum samples (~8.5 kHz) from Bank 0
- Drives SN76489 PSG channels 0-2 (tone) + channel 3 (noise)
- Runs 8 music tracks + 4 SFX tracks in MM7's Capcom sequence bytecode
- Handles priority-based SFX voice stealing & automatic music voice restore
- Syncs at 60 Hz via Genesis V-blank INT ($0038)
- Receives commands via a 16-byte ring buffer mailbox at $1FC0..$1FE3
"""
import math

AUDIO_BASE = 0x300000  # Genesis ROM address of audio.bin (32 KB aligned)
BANK0 = AUDIO_BASE >> 15  # 9-bit Z80 ROM bank for Bank 0

# Bank 0 Z80 window addresses ($8000..$FFFF)
B0_PATCHES  = 0x8000  # 64 patches * 32 bytes = $800 bytes ($8000..$87FF)
B0_DAC_DIR  = 0x8800  # 16 DAC entries * 6 bytes = 96 bytes
B0_SONG_DIR = 0x8900  # 64 song entries * 4 bytes (bank_lo, bank_hi, ptr_lo, ptr_hi)
B0_SFX_DIR  = 0x8C00  # 128 SFX entries * 2 bytes (ptr_lo, ptr_hi in SFX bank)
B0_SFX_BANK = 0x8D00  # 2 bytes: SFX bank_lo, bank_hi

# Z80 RAM layout
RAM_MUS_TRK = 0x1600  # 8 * 40 = 320 bytes ($1600..$173F)
RAM_SFX_TRK = 0x1780  # 4 * 40 = 160 bytes ($1780..$181F)
TRK_SIZE    = 40

RAM_HW_OWN  = 0x1840  # 10 bytes: 0=music, 1..4=SFX track index+1
RAM_HW_PRIO = 0x184A  # 10 bytes: active SFX priority on each hw_ch
RAM_MUS_MAP = 0x1854  # 10 bytes: which music track (0..7, $FF=none) owns each hw_ch

# Global state ($1860..$18BF)
V_VBL       = 0x1860
V_PAUSED    = 0x1861
V_PLAYING   = 0x1862
V_CUR_SONG  = 0x1863
V_TEMPO_LO  = 0x1864
V_TEMPO_HI  = 0x1865
V_TOFF_LO   = 0x1866
V_TOFF_HI   = 0x1867
V_SONG_VOL  = 0x1868
V_FADE_VOL  = 0x1869
V_FADE_DIR  = 0x186A  # 0=none, 1=out, 2=in
V_FADE_SPD  = 0x186B
V_FADE_ACC  = 0x186C
V_GTRANS    = 0x186D
V_POFF      = 0x186E
V_DAC_ON    = 0x186F
V_DAC_PTR   = 0x1870  # 2 bytes
V_DAC_LEN   = 0x1872  # 2 bytes
V_CUR_BK    = 0x1874  # 2 bytes (current ROM bank)
V_EFF_TMP   = 0x1876  # 2 bytes (effective tempo for current track)
V_TMP1      = 0x1878
V_TMP2      = 0x1879
V_TMP3      = 0x187A
V_TMP4      = 0x187B
V_SFX_BK    = 0x187C  # 2 bytes (cached SFX ROM bank)
V_PATCH_BUF = 0x1880  # 32 bytes ($1880..$189F)

# Mailbox ($1FC0..$1FE3)
MB_RING     = 0x1FC0  # 16 bytes (8 x (cmd, param))
MB_WIDX     = 0x1FE0  # 68k write index (0,2,4..14)
MB_RIDX     = 0x1FE1  # Z80 read index (0,2,4..14)
MB_LASTSONG = 0x1FE2  # 68k shadow of $7EFFFD
MB_STATUS   = 0x1FE3  # Z80 heartbeat

# Track struct offsets (via IX)
T_ACT     = 0
T_HWCH    = 1
T_PCLO    = 2
T_PCHI    = 3
T_BKLO    = 4
T_BKHI    = 5
T_FLAGS   = 6
T_DURLO   = 7
T_DURHI   = 8
T_GATELO  = 9
T_GATEHI  = 10
T_GRATIO  = 11
T_VOL     = 12
T_PATCH   = 13
T_PAN     = 14
T_TRANS   = 15
T_DETUNE  = 16
T_NOTE    = 17
T_FRAC    = 18
T_TGT     = 19
T_SLSPD   = 20
T_SLDIR   = 21
T_VDEP    = 22
T_VRATE   = 23
T_VPH     = 24
T_TMPLO   = 25
T_TMPHI   = 26
T_LOOP0   = 27
T_LOOP1   = 28
T_LOOP2   = 29
T_LOOP3   = 30
T_PENV    = 31
T_PATT    = 32
T_PRIO    = 33
T_ISSFX   = 34
T_POCT    = 35
T_KEYON   = 36
T_TRKIDX  = 37  # 1..4 for SFX, 0..7 for music
T_PTYPE   = 38  # 0=FM/PSG melodic, 2=PSG noise, 3=DAC
T_VSUB    = 39  # 8-bit vibrato sub-phase (T_VPH holds 2-bit quadrant)

# Patch struct (32 bytes in Bank 0):
# +0: type (0=FM, 1=PSG tone, 2=PSG noise, 3=DAC)
# +1: octave_shift (signed semitones)
# +2: carrier_mask (FM: bits 0..3 = which ops are carriers; PSG: env decay rate; DAC: dac_id)
# +3: fb_alg (FM $B0; PSG noise mode; DAC unused)
# +4..7:   DT/MUL (op0..3: $30,$38,$34,$3C)
# +8..11:  TL     (op0..3: $40,$48,$44,$4C)
# +12..15: RS/AR  (op0..3: $50,$58,$54,$5C)
# +16..19: AM/D1R (op0..3: $60,$68,$64,$6C)
# +20..23: D2R    (op0..3: $70,$78,$74,$7C)
# +24..27: D1L/RR (op0..3: $80,$88,$84,$8C)
# +28: vol_trim (signed attenuation adjustment)
# +29..31: reserved


class Z80Asm:
    """Minimal, exact Z80 assembler."""
    def __init__(self):
        self.code = bytearray()
        self.labels = {}
        self.fixups = []  # (kind, pos, label)

    def pc(self):
        return len(self.code)

    def emit(self, *bs):
        for b in bs:
            self.code.append(b & 0xFF)

    def org(self, addr):
        assert addr >= len(self.code), f"org ${addr:04X} < pc ${len(self.code):04X}"
        self.code.extend(b"\x00" * (addr - len(self.code)))

    def lab(self, name):
        assert name not in self.labels, f"duplicate label {name}"
        self.labels[name] = len(self.code)

    def w(self, val):
        return (val & 0xFF, (val >> 8) & 0xFF)

    def db(self, *bs):
        self.emit(*bs)

    def dw(self, *ws):
        for x in ws:
            if isinstance(x, str):
                self.fixups.append(("abs", len(self.code), x))
                self.emit(0, 0)
            else:
                self.emit(*self.w(x))

    # --- Jumps & Calls ---
    def jr(self, label):
        self.emit(0x18, 0)
        self.fixups.append(("rel", len(self.code) - 1, label))

    def jr_z(self, label):
        self.emit(0x28, 0)
        self.fixups.append(("rel", len(self.code) - 1, label))

    def jr_nz(self, label):
        self.emit(0x20, 0)
        self.fixups.append(("rel", len(self.code) - 1, label))

    def jr_c(self, label):
        self.emit(0x38, 0)
        self.fixups.append(("rel", len(self.code) - 1, label))

    def jr_nc(self, label):
        self.emit(0x30, 0)
        self.fixups.append(("rel", len(self.code) - 1, label))

    def djnz(self, label):
        self.emit(0x10, 0)
        self.fixups.append(("rel", len(self.code) - 1, label))

    def jp(self, label):
        self.emit(0xC3, 0, 0)
        self.fixups.append(("abs", len(self.code) - 2, label))

    def jp_z(self, label):
        self.emit(0xCA, 0, 0)
        self.fixups.append(("abs", len(self.code) - 2, label))

    def jp_nz(self, label):
        self.emit(0xC2, 0, 0)
        self.fixups.append(("abs", len(self.code) - 2, label))

    def jp_c(self, label):
        self.emit(0xDA, 0, 0)
        self.fixups.append(("abs", len(self.code) - 2, label))

    def jp_nc(self, label):
        self.emit(0xD2, 0, 0)
        self.fixups.append(("abs", len(self.code) - 2, label))

    def jp_m(self, label):
        self.emit(0xFA, 0, 0)
        self.fixups.append(("abs", len(self.code) - 2, label))

    def jp_p(self, label):
        self.emit(0xF2, 0, 0)
        self.fixups.append(("abs", len(self.code) - 2, label))

    def call(self, label):
        self.emit(0xCD, 0, 0)
        self.fixups.append(("abs", len(self.code) - 2, label))

    def call_z(self, label):
        self.emit(0xCC, 0, 0)
        self.fixups.append(("abs", len(self.code) - 2, label))

    def call_nz(self, label):
        self.emit(0xC4, 0, 0)
        self.fixups.append(("abs", len(self.code) - 2, label))

    def ld_hl_lab(self, label):
        self.emit(0x21, 0, 0)
        self.fixups.append(("abs", len(self.code) - 2, label))

    def ld_de_lab(self, label):
        self.emit(0x11, 0, 0)
        self.fixups.append(("abs", len(self.code) - 2, label))

    def ld_ix_nn(self, val):
        self.emit(0xDD, 0x21, *self.w(val))

    def ld_a_ix(self, off):
        self.emit(0xDD, 0x7E, off & 0xFF)

    def ld_ix_a(self, off):
        self.emit(0xDD, 0x77, off & 0xFF)

    def ld_ix_n(self, off, val):
        self.emit(0xDD, 0x36, off & 0xFF, val & 0xFF)

    def ld_b_ix(self, off): self.emit(0xDD, 0x46, off & 0xFF)
    def ld_c_ix(self, off): self.emit(0xDD, 0x4E, off & 0xFF)
    def ld_d_ix(self, off): self.emit(0xDD, 0x56, off & 0xFF)
    def ld_e_ix(self, off): self.emit(0xDD, 0x5E, off & 0xFF)
    def ld_h_ix(self, off): self.emit(0xDD, 0x66, off & 0xFF)
    def ld_l_ix(self, off): self.emit(0xDD, 0x6E, off & 0xFF)
    def ld_ix_l(self, off): self.emit(0xDD, 0x75, off & 0xFF)
    def ld_ix_h(self, off): self.emit(0xDD, 0x74, off & 0xFF)
    def ld_ix_e(self, off): self.emit(0xDD, 0x73, off & 0xFF)
    def ld_ix_d(self, off): self.emit(0xDD, 0x72, off & 0xFF)
    def ld_ix_c(self, off): self.emit(0xDD, 0x71, off & 0xFF)
    def ld_ix_b(self, off): self.emit(0xDD, 0x70, off & 0xFF)
    def inc_ix_d(self, off): self.emit(0xDD, 0x34, off & 0xFF)
    def dec_ix_d(self, off): self.emit(0xDD, 0x35, off & 0xFF)
    def bit_ix(self, bit, off): self.emit(0xDD, 0xCB, off & 0xFF, 0x46 | (bit << 3))
    def set_ix(self, bit, off): self.emit(0xDD, 0xCB, off & 0xFF, 0xC6 | (bit << 3))
    def res_ix(self, bit, off): self.emit(0xDD, 0xCB, off & 0xFF, 0x86 | (bit << 3))

    def finish(self):
        for kind, pos, label in self.fixups:
            assert label in self.labels, f"undefined label {label}"
            target = self.labels[label]
            if kind == "rel":
                d = target - (pos + 1)
                assert -128 <= d < 128, f"rel jump out of range: {label} ({d})"
                self.code[pos] = d & 0xFF
            else:
                self.code[pos] = target & 0xFF
                self.code[pos + 1] = (target >> 8) & 0xFF
        return bytes(self.code)


def build_z80_driver():
    a = Z80Asm()
    w = a.w

    # ================================================================
    # $0000: Reset vector
    # ================================================================
    a.emit(0xF3)                    # di
    a.emit(0xED, 0x56)              # im 1
    a.jp("Init")

    # ================================================================
    # $0038: V-blank INT handler (60 Hz)
    # Leaves INT disabled until end of MusicTick (>300 cycles, past the
    # 1-scanline /INT pulse) so every V-blank triggers exactly 1 tick!
    # ================================================================
    a.org(0x0038)
    a.emit(0xF5)                    # push af
    a.emit(0x3E, 0x01)              # ld a,1
    a.emit(0x32, *w(V_VBL))         # ld (V_VBL),a
    a.emit(0xF1)                    # pop af
    a.emit(0xED, 0x4D)              # reti

    # ================================================================
    # Init
    # ================================================================
    a.org(0x0050)
    a.lab("Init")
    a.emit(0x31, *w(0x1FC0))        # ld sp,$1FC0
    # Clear driver RAM ($1600..$18BF)
    a.emit(0x21, *w(0x1600))        # ld hl,$1600
    a.emit(0x11, *w(0x1601))        # ld de,$1601
    a.emit(0x01, *w(0x02BF))        # ld bc,$02BF
    a.emit(0x36, 0x00)              # ld (hl),0
    a.emit(0xED, 0xB0)              # ldir
    # Initialize MUS_MAP to $FF
    a.emit(0x21, *w(RAM_MUS_MAP))
    a.emit(0x06, 10)
    a.lab("init_mmap")
    a.emit(0x36, 0xFF, 0x23)        # ld (hl),$FF : inc hl
    a.djnz("init_mmap")
    # Default volumes & current bank sentinel
    a.emit(0x3E, 0x7F)
    a.emit(0x32, *w(V_SONG_VOL))
    a.emit(0x32, *w(V_FADE_VOL))
    a.emit(0x21, *w(0xFFFF))
    a.emit(0x22, *w(V_CUR_BK))
    # Silence PSG (all 4 channels off)
    a.call("PsgSilenceAll")
    # Silence YM2612 + enable DAC on Ch6
    a.call("YmInit")
    # Read SFX bank from Bank 0 ($8D00)
    a.emit(0x21, *w(BANK0))
    a.call("SetBank")
    a.emit(0x2A, *w(B0_SFX_BANK))
    a.emit(0x22, *w(V_SFX_BK))
    a.emit(0xFB)                    # ei

    # ================================================================
    # Main Loop: DAC streaming + 60 Hz MusicTick + instant mailbox poll
    # ================================================================
    a.lab("MainLoop")
    a.emit(0x3A, *w(V_DAC_ON))
    a.emit(0xB7)
    a.jr_nz("DacLoop")
    # Idle (no DAC): check VBL and mailbox
    a.emit(0x3A, *w(V_VBL))
    a.emit(0xB7)
    a.jr_z("IdleCheckMb")
    a.call("MusicTick")
    a.jr("MainLoop")
    a.lab("IdleCheckMb")
    a.emit(0x3A, *w(MB_WIDX))
    a.emit(0x47)                    # ld b,a
    a.emit(0x3A, *w(MB_RIDX))
    a.emit(0xB8)                    # cp b
    a.jr_z("MainLoop")
    a.call("DrainMailbox")
    a.jr("MainLoop")

    # DAC streaming loop (~8,500 Hz)
    a.lab("DacLoop")
    a.emit(0x21, *w(BANK0))
    a.call("SetBank")
    a.emit(0x2A, *w(V_DAC_PTR))     # ld hl,(V_DAC_PTR)
    a.emit(0xED, 0x4B, *w(V_DAC_LEN)) # ld bc,(V_DAC_LEN)
    a.lab("DacSample")
    # Check VBL flag first
    a.emit(0x3A, *w(V_VBL))
    a.emit(0xB7)
    a.jr_z("DacWrite")
    # Save DAC state, run MusicTick, then reload (in case MusicTick started a new DAC!)
    a.emit(0x22, *w(V_DAC_PTR))
    a.emit(0xED, 0x43, *w(V_DAC_LEN))
    a.call("MusicTick")
    a.jr("MainLoop")
    a.lab("DacWrite")
    # Write sample to YM2612 DAC ($4000=$2A, $4001=(hl))
    a.emit(0x3E, 0x2A, 0x32, *w(0x4000))
    a.emit(0x7E, 0x32, *w(0x4001))  # ld a,(hl) : ld ($4001),a
    a.emit(0x23, 0x0B)              # inc hl : dec bc
    a.emit(0x78, 0xB1)              # ld a,b : or c
    a.jr_z("DacDone")
    # Delay ~320 cycles -> ~8,500 Hz total loop
    a.emit(0x16, 15)                # ld d,15
    a.lab("DacDly")
    a.emit(0x15)                    # dec d
    a.jr_nz("DacDly")
    a.jr("DacSample")
    a.lab("DacDone")
    a.emit(0xAF, 0x32, *w(V_DAC_ON)) # xor a : ld (V_DAC_ON),a
    a.emit(0x3E, 0x2A, 0x32, *w(0x4000))
    a.emit(0x3E, 0x80, 0x32, *w(0x4001)) # center DAC at $80
    a.jr("MainLoop")

    # ================================================================
    # SetBank: HL = 9-bit Z80 ROM bank. Clobbers A, B. Preserves DE, IX, HL.
    # ================================================================
    a.lab("SetBank")
    a.emit(0x3A, *w(V_CUR_BK))
    a.emit(0xBD)                    # cp l
    a.jr_nz("SetBankDo")
    a.emit(0x3A, *w(V_CUR_BK + 1))
    a.emit(0xBC)                    # cp h
    a.emit(0xC8)                    # ret z
    a.lab("SetBankDo")
    a.emit(0x22, *w(V_CUR_BK))
    a.emit(0x7D)                    # ld a,l
    a.emit(0x06, 8)                 # ld b,8
    a.lab("SetBankLp")
    a.emit(0x32, *w(0x6000), 0x0F)  # ld ($6000),a : rrca
    a.djnz("SetBankLp")
    a.emit(0x7C, 0x32, *w(0x6000))  # ld a,h : ld ($6000),a
    a.emit(0xC9)                    # ret

    # ================================================================
    # YM2612 Write Helpers
    # YmWrite0: D = reg, E = val (port 0: $4000/$4001)
    # YmWrite1: D = reg, E = val (port 1: $4002/$4003)
    # YmWriteCh: A = hw_ch (0..4), D = base_reg, E = val
    # ================================================================
    a.lab("YmWrite0")
    a.emit(0x3A, *w(0x4000), 0x17)  # ld a,($4000) : rla
    a.jr_c("YmWrite0")
    a.emit(0x7A, 0x32, *w(0x4000))  # ld a,d : ld ($4000),a
    a.emit(0x7B, 0x32, *w(0x4001))  # ld a,e : ld ($4001),a
    a.emit(0xC9)

    a.lab("YmWrite1")
    a.emit(0x3A, *w(0x4000), 0x17)
    a.jr_c("YmWrite1")
    a.emit(0x7A, 0x32, *w(0x4002))
    a.emit(0x7B, 0x32, *w(0x4003))
    a.emit(0xC9)

    a.lab("YmWriteCh")
    # A = hw_ch (0..4), D = reg, E = val. Preserves D, E.
    a.emit(0xFE, 3)                 # cp 3
    a.jr_nc("YmWCh1")
    a.emit(0xD5)                    # push de
    a.emit(0x82, 0x57)              # add a,d : ld d,a
    a.call("YmWrite0")
    a.emit(0xD1, 0xC9)              # pop de : ret
    a.lab("YmWCh1")
    a.emit(0xD5)
    a.emit(0xD6, 3)                 # sub 3
    a.emit(0x82, 0x57)              # add a,d : ld d,a
    a.call("YmWrite1")
    a.emit(0xD1, 0xC9)

    a.lab("YmInit")
    # Disable LFO, Timers, CSM; enable DAC on Ch6; silence all FM channels
    a.emit(0x16, 0x22, 0x1E, 0x00)  # LFO off
    a.call("YmWrite0")
    a.emit(0x16, 0x27, 0x1E, 0x00)  # Ch3 normal mode
    a.call("YmWrite0")
    # Key off all 6 channels
    a.emit(0x06, 6)
    a.ld_hl_lab("TblFmKeyId")
    a.lab("YmInitKoff")
    a.emit(0x16, 0x28, 0x5E, 0x23)  # ld d,$28 : ld e,(hl) : inc hl
    a.call("YmWrite0")
    a.djnz("YmInitKoff")
    # Set all FM TL to $7F (silent) and RR to $0F
    a.emit(0x06, 5)                 # 5 FM channels (0..4)
    a.lab("YmInitCh")
    a.emit(0xC5)                    # push bc
    a.emit(0x78, 0x3D)              # ld a,b : dec a (4..0)
    a.call("FmSilenceCh")
    a.emit(0xC1)
    a.djnz("YmInitCh")
    # Enable DAC on Ch6 ($2B=$80, $B6=$C0, $2A=$80)
    a.emit(0x16, 0x2B, 0x1E, 0x80)
    a.call("YmWrite0")
    a.emit(0x16, 0xB6, 0x1E, 0xC0)
    a.call("YmWrite1")
    a.emit(0x16, 0x2A, 0x1E, 0x80)
    a.call("YmWrite0")
    a.emit(0xC9)

    # FmSilenceCh: A = hw_ch (0..4)
    a.lab("FmSilenceCh")
    a.emit(0xF5)                    # push af
    # Key off
    a.call("FmKeyOff")
    a.emit(0xF1, 0xF5)              # pop af : push af
    a.emit(0x1E, 0x7F)              # ld e,$7F (max attenuation)
    a.emit(0x16, 0x40); a.call("YmWriteCh")
    a.emit(0xF1, 0xF5); a.emit(0x16, 0x44); a.call("YmWriteCh")
    a.emit(0xF1, 0xF5); a.emit(0x16, 0x48); a.call("YmWriteCh")
    a.emit(0xF1, 0xF5); a.emit(0x16, 0x4C); a.call("YmWriteCh")
    a.emit(0xF1, 0xC9)

    # FmKeyOff: A = hw_ch (0..4)
    a.lab("FmKeyOff")
    a.emit(0x21, 0, 0)              # dummy replaced below
    # actually:
    a.code = a.code[:-3]
    a.emit(0xE5, 0xD5)              # push hl : push de
    a.ld_hl_lab("TblFmKeyId")
    a.emit(0x5F, 0x16, 0x00, 0x19)  # ld e,a : ld d,0 : add hl,de
    a.emit(0x5E, 0x16, 0x28)        # ld e,(hl) : ld d,$28
    a.call("YmWrite0")
    a.emit(0xD1, 0xE1, 0xC9)

    # FmKeyOn: A = hw_ch (0..4)
    a.lab("FmKeyOn")
    a.emit(0xE5, 0xD5)
    a.ld_hl_lab("TblFmKeyId")
    a.emit(0x5F, 0x16, 0x00, 0x19)
    a.emit(0x7E, 0xF6, 0xF0, 0x5F)  # ld a,(hl) : or $F0 : ld e,a
    a.emit(0x16, 0x28)
    a.call("YmWrite0")
    a.emit(0xD1, 0xE1, 0xC9)

    # PsgSilenceAll
    a.lab("PsgSilenceAll")
    a.emit(0x3E, 0x9F, 0x32, *w(0x7F11))
    a.emit(0x3E, 0xBF, 0x32, *w(0x7F11))
    a.emit(0x3E, 0xDF, 0x32, *w(0x7F11))
    a.emit(0x3E, 0xFF, 0x32, *w(0x7F11))
    a.emit(0xC9)

    # PsgSetVol: A = hw_ch (6..9), E = atten (0..15, 15=off)
    a.lab("PsgSetVol")
    a.emit(0xD6, 6)                 # sub 6 -> 0..3
    a.emit(0x07, 0x07, 0x07, 0x07, 0x07) # rlca x5 -> bits 6..5
    a.emit(0xE6, 0x60)
    a.emit(0xF6, 0x90)              # latch volume bit
    a.emit(0xB3)                    # or e
    a.emit(0x32, *w(0x7F11))
    a.emit(0xC9)

    # ================================================================
    # MusicTick: called once per 60 Hz VBL
    # ================================================================
    a.lab("MusicTick")
    a.emit(0x3A, *w(V_VBL))
    a.emit(0x3D)                    # dec a
    a.emit(0x32, *w(V_VBL))
    a.emit(0x3A, *w(MB_STATUS))
    a.emit(0x3C)
    a.emit(0x32, *w(MB_STATUS))
    a.call("DrainMailbox")
    # Update fade
    a.call("UpdateFade")
    # Update music tracks if playing & not paused
    a.emit(0x3A, *w(V_PLAYING))
    a.emit(0xB7)
    a.jr_z("TickSfx")
    a.emit(0x3A, *w(V_PAUSED))
    a.emit(0xB7)
    a.jr_nz("TickSfx")
    # Effective music tempo = V_TEMPO + V_TOFF
    a.emit(0x2A, *w(V_TEMPO_LO))
    a.emit(0xED, 0x5B, *w(V_TOFF_LO))
    a.emit(0x19)                    # add hl,de
    a.emit(0x22, *w(V_EFF_TMP))
    a.ld_ix_nn(RAM_MUS_TRK)
    a.emit(0x06, 8)
    a.lab("TickMusLp")
    a.emit(0xC5)
    a.ld_a_ix(T_ACT)
    a.emit(0xB7)
    a.call_nz("StepTrack")
    a.emit(0x11, *w(TRK_SIZE))
    a.emit(0xDD, 0x19)              # add ix,de
    a.emit(0xC1)
    a.djnz("TickMusLp")

    # Update 4 SFX tracks
    a.lab("TickSfx")
    a.ld_ix_nn(RAM_SFX_TRK)
    a.emit(0x06, 4)
    a.lab("TickSfxLp")
    a.emit(0xC5)
    a.ld_a_ix(T_ACT)
    a.emit(0xB7)
    a.jr_z("TickSfxNext")
    # SFX uses per-track tempo
    a.ld_l_ix(T_TMPLO)
    a.ld_h_ix(T_TMPHI)
    a.emit(0x22, *w(V_EFF_TMP))
    a.call("StepTrack")
    a.lab("TickSfxNext")
    a.emit(0x11, *w(TRK_SIZE))
    a.emit(0xDD, 0x19)
    a.emit(0xC1)
    a.djnz("TickSfxLp")
    a.emit(0xFB, 0xC9)              # ei : ret

    # ================================================================
    # UpdateFade: handles $F5 fade-in and $F6 fade-out
    # V_FADE_SPD is a frame countdown divider (smaller = faster, matching SNES:
    # param=3 -> ~1.3s, param=8 -> ~3.5s at 5 vol/step over 127..0).
    # ================================================================
    a.lab("UpdateFade")
    a.emit(0x3A, *w(V_FADE_DIR))
    a.emit(0xB7)
    a.emit(0xC8)                    # ret z
    a.emit(0x21, *w(V_FADE_ACC))
    a.emit(0x35)                    # dec (V_FADE_ACC)
    a.emit(0xC0)                    # ret nz
    a.emit(0x3A, *w(V_FADE_SPD))
    a.emit(0x77)                    # reload divider
    a.emit(0x3A, *w(V_FADE_DIR))
    a.emit(0xFE, 1)
    a.jr_nz("FadeIn")
    # Fade out
    a.emit(0x3A, *w(V_FADE_VOL))
    a.emit(0xFE, 5)
    a.jr_c("FadeOutDone")
    a.emit(0xD6, 5)                 # sub 5 (~26 steps)
    a.emit(0x32, *w(V_FADE_VOL))
    a.jp("RefreshAllMusVol")
    a.lab("FadeOutDone")
    a.emit(0xAF, 0x32, *w(V_FADE_DIR))
    a.jp("StopMusic")
    # Fade in
    a.lab("FadeIn")
    a.emit(0x3A, *w(V_FADE_VOL))
    a.emit(0xC6, 5)                 # add a,5
    a.emit(0xFE, 0x7F)
    a.jr_nc("FadeInDone")
    a.emit(0x32, *w(V_FADE_VOL))
    a.jp("RefreshAllMusVol")
    a.lab("FadeInDone")
    a.emit(0x3E, 0x7F, 0x32, *w(V_FADE_VOL))
    a.emit(0xAF, 0x32, *w(V_FADE_DIR))
    a.jp("RefreshAllMusVol")

    # ================================================================
    # DrainMailbox: read all queued (cmd, param) from ring buffer
    # ================================================================
    a.lab("DrainMailbox")
    a.emit(0x3A, *w(MB_WIDX))
    a.emit(0x47)                    # ld b,a
    a.emit(0x3A, *w(MB_RIDX))
    a.emit(0xB8)                    # cp b
    a.emit(0xC8)                    # ret z
    a.emit(0x5F, 0x16, 0x00)        # ld e,a : ld d,0
    a.emit(0x21, *w(MB_RING))
    a.emit(0x19)                    # add hl,de
    a.emit(0x4E, 0x23, 0x5E)        # ld c,(hl) (cmd) : inc hl : ld e,(hl) (param)
    a.emit(0x3C, 0x3C, 0xE6, 0x0E)  # (ridx + 2) & $0E
    a.emit(0x32, *w(MB_RIDX))
    # Dispatch C = cmd, E = param
    a.emit(0x79)                    # ld a,c
    a.emit(0xFE, 0x80)
    a.jr_nc("CmdHigh")
    # $00..$7F: Play SFX (C = sfx_id, E = pan)
    a.call("StartSfx")
    a.jr("DrainMailbox")
    a.lab("CmdHigh")
    a.emit(0xFE, 0xF0)
    a.jr_nc("CmdSys")
    # $80..$BF: Play Song (A - $80)
    a.emit(0xD6, 0x80)
    a.call("StartSong")
    a.jr("DrainMailbox")
    a.lab("CmdSys")
    # $F0..$FF system commands
    a.emit(0xFE, 0xF0); a.jr_nz("CmdNotF0")
    a.call("StopMusic"); a.call("StopAllSfx"); a.jr("DrainMailbox")
    a.lab("CmdNotF0")
    a.emit(0xFE, 0xF1); a.jr_nz("CmdNotF1")
    a.call("StopAllSfx"); a.jr("DrainMailbox")
    a.lab("CmdNotF1")
    a.emit(0xFE, 0xF2); a.jr_nz("CmdNotF2")
    a.call("StopMusic"); a.jr("DrainMailbox")
    a.lab("CmdNotF2")
    a.emit(0xFE, 0xF3); a.jr_nz("CmdNotF3")
    a.call("PauseMusic"); a.jr("DrainMailbox")
    a.lab("CmdNotF3")
    a.emit(0xFE, 0xF4); a.jr_nz("CmdNotF4")
    a.call("ResumeMusic"); a.jr("DrainMailbox")
    a.lab("CmdNotF4")
    a.emit(0xFE, 0xF5); a.jr_nz("CmdNotF5")
    # Fade in: E = frame divider (0 -> default 4; smaller = faster)
    a.emit(0x7B, 0xB7); a.jr_nz("F5Spd"); a.emit(0x3E, 4)
    a.lab("F5Spd")
    a.emit(0x32, *w(V_FADE_SPD))
    a.emit(0x32, *w(V_FADE_ACC))
    a.emit(0x3E, 0x02, 0x32, *w(V_FADE_DIR))
    a.jp("DrainMailbox")
    a.lab("CmdNotF5")
    a.emit(0xFE, 0xF6); a.jr_nz("CmdNotF6")
    # Fade out: E = frame divider (0 -> default 4; smaller = faster)
    a.emit(0x7B, 0xB7); a.jr_nz("F6Spd"); a.emit(0x3E, 4)
    a.lab("F6Spd")
    a.emit(0x32, *w(V_FADE_SPD))
    a.emit(0x32, *w(V_FADE_ACC))
    a.emit(0x3E, 0x01, 0x32, *w(V_FADE_DIR))
    a.jp("DrainMailbox")
    a.lab("CmdNotF6")
    a.emit(0xFE, 0xFB); a.jr_nz("CmdNotFB")
    a.emit(0x3A, *w(V_CUR_SONG))
    a.call("StartSong")
    a.jp("DrainMailbox")
    a.lab("CmdNotFB")
    a.emit(0xFE, 0xFC); a.jr_nz("CmdNotFC")
    # Tempo offset: signed E * 4
    a.emit(0x7B, 0x6F, 0x26, 0x00, 0xB7); a.jp_p("FCPos"); a.emit(0x26, 0xFF)
    a.lab("FCPos")
    a.emit(0x29, 0x29)              # hl * 4
    a.emit(0x22, *w(V_TOFF_LO))
    a.jp("DrainMailbox")
    a.lab("CmdNotFC")
    a.emit(0xFE, 0xFD); a.jr_nz("CmdNotFD")
    a.emit(0x7B, 0x32, *w(V_POFF))
    a.lab("CmdNotFD")
    a.jp("DrainMailbox")

    # ================================================================
    # StopMusic / PauseMusic / ResumeMusic / StopAllSfx
    # ================================================================
    a.lab("StopMusic")
    a.emit(0xAF)
    a.emit(0x32, *w(V_PLAYING))
    a.emit(0x32, *w(V_PAUSED))
    a.emit(0x32, *w(V_FADE_DIR))
    # Clear music tracks & silence music-owned hw channels
    a.ld_ix_nn(RAM_MUS_TRK)
    a.emit(0x06, 8)
    a.lab("StopMusLp")
    a.emit(0xC5)
    a.ld_a_ix(T_ACT)
    a.emit(0xB7)
    a.jr_z("StopMusNext")
    a.ld_ix_n(T_ACT, 0)
    a.ld_a_ix(T_HWCH)
    a.call("IsHwOwnedBySfx")
    a.jr_nz("StopMusNext")
    a.ld_a_ix(T_HWCH)
    a.call("SilenceHwCh")
    a.lab("StopMusNext")
    a.emit(0x11, *w(TRK_SIZE))
    a.emit(0xDD, 0x19)
    a.emit(0xC1)
    a.djnz("StopMusLp")
    # Reset MUS_MAP
    a.emit(0x21, *w(RAM_MUS_MAP))
    a.emit(0x06, 10)
    a.lab("StopMusMap")
    a.emit(0x36, 0xFF, 0x23)
    a.djnz("StopMusMap")
    a.emit(0xC9)

    a.lab("PauseMusic")
    a.emit(0x3E, 1, 0x32, *w(V_PAUSED))
    a.ld_ix_nn(RAM_MUS_TRK)
    a.emit(0x06, 8)
    a.lab("PauseLp")
    a.emit(0xC5)
    a.ld_a_ix(T_ACT)
    a.emit(0xB7)
    a.jr_z("PauseNext")
    a.ld_a_ix(T_HWCH)
    a.call("IsHwOwnedBySfx")
    a.jr_nz("PauseNext")
    a.ld_a_ix(T_HWCH)
    a.call("SilenceHwCh")
    a.lab("PauseNext")
    a.emit(0x11, *w(TRK_SIZE))
    a.emit(0xDD, 0x19)
    a.emit(0xC1)
    a.djnz("PauseLp")
    a.emit(0xC9)

    a.lab("ResumeMusic")
    a.emit(0xAF, 0x32, *w(V_PAUSED))
    a.call("RefreshAllMusVol")
    a.emit(0xDD, 0xE5)              # push ix
    a.ld_ix_nn(RAM_MUS_TRK)
    a.emit(0x06, 8)
    a.lab("ResLp")
    a.emit(0xC5)
    a.ld_a_ix(T_ACT); a.emit(0xB7); a.jr_z("ResNext")
    a.ld_a_ix(T_KEYON); a.emit(0xB7); a.jr_z("ResNext")
    a.ld_a_ix(T_PTYPE); a.emit(0xB7); a.jr_nz("ResNext")
    a.call("CanWriteHw"); a.jr_nz("ResNext")
    a.call("WriteTrackPitch")
    a.ld_a_ix(T_HWCH); a.emit(0xFE, 5); a.jr_nc("ResNext")
    a.call("FmKeyOn")
    a.lab("ResNext")
    a.emit(0x11, *w(TRK_SIZE)); a.emit(0xDD, 0x19)
    a.emit(0xC1)
    a.djnz("ResLp")
    a.emit(0xDD, 0xE1, 0xC9)

    a.lab("StopAllSfx")
    a.ld_ix_nn(RAM_SFX_TRK)
    a.emit(0x06, 4)
    a.lab("StopSfxLp")
    a.emit(0xC5)
    a.ld_a_ix(T_ACT)
    a.emit(0xB7)
    a.call_nz("EndSfxTrack")
    a.emit(0x11, *w(TRK_SIZE))
    a.emit(0xDD, 0x19)
    a.emit(0xC1)
    a.djnz("StopSfxLp")
    a.emit(0xC9)

    # ================================================================
    # StartSong: A = song_id ($00..$3F)
    # ================================================================
    a.lab("StartSong")
    a.emit(0x32, *w(V_CUR_SONG))
    a.emit(0xF5)
    a.call("StopMusic")
    a.emit(0xF1)
    a.emit(0xFE, 64)
    a.emit(0xD0)                    # ret nc
    # Lookup in Bank 0 Song Directory ($8900 + song_id * 4)
    a.emit(0x21, *w(BANK0))
    a.call("SetBank")
    a.emit(0x3A, *w(V_CUR_SONG))    # reload song_id (SetBank clobbered A)
    a.emit(0x6F, 0x26, 0x00)        # ld l,a : ld h,0
    a.emit(0x29, 0x29)              # * 4
    a.emit(0x11, *w(B0_SONG_DIR))
    a.emit(0x19)
    a.emit(0x5E, 0x23, 0x56, 0x23)  # de = song_bank
    a.emit(0x4E, 0x23, 0x46)        # bc = header_ptr
    a.emit(0x78, 0xB1)              # ld a,b : or c
    a.emit(0xC8)                    # ret z (empty song)
    # Reset song globals
    a.emit(0x3E, 0x7F)
    a.emit(0x32, *w(V_SONG_VOL))
    a.emit(0x32, *w(V_FADE_VOL))
    a.emit(0xAF)
    a.emit(0x32, *w(V_FADE_DIR))
    a.emit(0x32, *w(V_GTRANS))
    a.emit(0x32, *w(V_POFF))
    a.emit(0x32, *w(V_TOFF_LO))
    a.emit(0x32, *w(V_TOFF_HI))
    a.emit(0x21, *w(0x010B))        # default tempo $010B (round(256 * 62.5 / 60))
    a.emit(0x22, *w(V_TEMPO_LO))
    # Switch to song bank and read 8 channel entries at BC (each: hw_ch, ptr_lo, ptr_hi)
    a.emit(0xD5, 0xC5)              # push de (bank), push bc (hdr)
    a.emit(0x62, 0x6B)              # ld h,d : ld l,e
    a.call("SetBank")
    a.emit(0xE1, 0xD1)              # hl = hdr, de = bank
    a.ld_ix_nn(RAM_MUS_TRK)
    a.emit(0x06, 0)                 # b = track index 0..7
    a.lab("SongChLp")
    a.emit(0xC5, 0xD5, 0xE5)        # push bc, de, hl
    # Clear 40-byte track struct
    a.emit(0xDD, 0xE5, 0xE1)        # push ix : pop hl
    a.emit(0x06, TRK_SIZE)
    a.lab("ClrMTrk")
    a.emit(0x36, 0, 0x23)
    a.djnz("ClrMTrk")
    a.emit(0xE1, 0xD1, 0xC1)        # hl = hdr, de = bank, b = trk_idx
    a.emit(0x7E, 0x23)              # ld a,(hl) (hw_ch) : inc hl
    a.emit(0x32, *w(V_TMP1))
    a.emit(0x4E, 0x23, 0x7E, 0x23)  # c = ptr_lo, a = ptr_hi
    a.emit(0x32, *w(V_TMP2))
    a.emit(0xB1)                    # or c
    a.jr_z("SongChNext")
    # Populate track
    a.ld_ix_n(T_ACT, 1)
    a.emit(0x3A, *w(V_TMP1))
    a.ld_ix_a(T_HWCH)
    a.ld_ix_c(T_PCLO)
    a.emit(0x3A, *w(V_TMP2))
    a.ld_ix_a(T_PCHI)
    a.ld_ix_e(T_BKLO)
    a.ld_ix_d(T_BKHI)
    a.ld_ix_n(T_VOL, 0x60)
    a.ld_ix_n(T_PAN, 0xC0)          # center L+R
    a.ld_ix_b(T_TRKIDX)
    # Register in RAM_MUS_MAP[hw_ch] = b
    a.emit(0xE5, 0xD5)
    a.emit(0x3A, *w(V_TMP1))
    a.emit(0x5F, 0x16, 0x00)
    a.emit(0x21, *w(RAM_MUS_MAP))
    a.emit(0x19)
    a.emit(0x70)                    # ld (hl),b
    a.emit(0xD1, 0xE1)
    a.lab("SongChNext")
    a.emit(0xD5)
    a.emit(0x11, *w(TRK_SIZE))
    a.emit(0xDD, 0x19)
    a.emit(0xD1)
    a.emit(0x04)                    # inc b
    a.emit(0x78, 0xFE, 8)
    a.jr_nz("SongChLp")
    a.emit(0x3E, 1, 0x32, *w(V_PLAYING))
    a.emit(0xC9)

    # ================================================================
    # StartSfx: C = sfx_id ($00..$7F), E = pan (signed -$7F..$7F)
    # ================================================================
    a.lab("StartSfx")
    # Convert signed pan E to YM2612 L/R bits ($C0 center, $80 L, $40 R)
    a.emit(0xCB, 0x7B)              # bit 7,e (negative = left)
    a.jr_z("PanRightChk")
    a.emit(0x7B, 0xFE, 0xD8)        # if e < -40 -> Left ($80)
    a.jr_nc("PanCenter")
    a.emit(0x3E, 0x80)
    a.jr("PanStore")
    a.lab("PanRightChk")
    a.emit(0x7B, 0xFE, 0x28)        # if e >= +40 -> Right ($40)
    a.jr_c("PanCenter")
    a.emit(0x3E, 0x40)
    a.jr("PanStore")
    a.lab("PanCenter")
    a.emit(0x3E, 0xC0)              # center (L+R)
    a.lab("PanStore")
    a.emit(0x32, *w(V_TMP4))        # V_TMP4 = pan bits
    # Lookup SFX header pointer in Bank 0 ($8C00 + sfx_id * 2)
    a.emit(0xC5)                    # push bc
    a.emit(0x21, *w(BANK0))
    a.call("SetBank")
    a.emit(0xC1)
    a.emit(0x69, 0x26, 0x00, 0x29)  # hl = sfx_id * 2
    a.emit(0x11, *w(B0_SFX_DIR))
    a.emit(0x19)
    a.emit(0x5E, 0x23, 0x56)        # de = sfx_hdr_ptr
    a.emit(0x7A, 0xB3)
    a.emit(0xC8)                    # ret z (silent SFX)
    # Switch to SFX bank
    a.emit(0xD5)
    a.emit(0x2A, *w(V_SFX_BK))
    a.call("SetBank")
    a.emit(0xE1)                    # hl = sfx_hdr_ptr
    a.emit(0x7E, 0x23)              # a = priority
    a.emit(0x32, *w(V_TMP3))        # V_TMP3 = prio
    a.emit(0x46, 0x23)              # b = num_ch (1..3)
    a.emit(0x78, 0xB7)
    a.emit(0xC8)                    # ret z
    # Loop over SFX channels
    a.lab("SfxChLp")
    a.emit(0xC5)                    # push bc (b = remaining)
    a.emit(0x7E, 0x23)              # a = hw_ch
    a.emit(0x32, *w(V_TMP1))
    a.emit(0x5E, 0x23, 0x56, 0x23)  # de = track_ptr
    a.emit(0xE5)                    # push hl (next hdr entry)
    # Check priority vs current SFX on this hw_ch
    a.emit(0x3A, *w(V_TMP1))
    a.emit(0x6F, 0x26, 0x00)
    a.emit(0x01, *w(RAM_HW_OWN))
    a.emit(0x09)                    # hl = &RAM_HW_OWN[hw_ch]
    a.emit(0x7E, 0xB7)
    a.jr_z("SfxAllocFree")
    # Already owned by SFX track (1..4): check priority
    a.emit(0x4F)                    # c = existing sfx slot (1..4)
    a.emit(0x3A, *w(V_TMP1))
    a.emit(0x6F, 0x26, 0x00)
    a.emit(0x21, *w(RAM_HW_PRIO))
    a.emit(0x19)                    # Wait: we don't want to clobber DE!
    # Fix: save DE around prio check
    a.code = a.code[:-10]           # undo last 10 bytes cleanly
    a.emit(0xD5)                    # push de (track_ptr)
    a.emit(0x3A, *w(V_TMP1))
    a.emit(0x5F, 0x16, 0x00)
    a.emit(0x21, *w(RAM_HW_PRIO))
    a.emit(0x19)
    a.emit(0x3A, *w(V_TMP3))        # new prio
    a.emit(0xBE)                    # cp (hl) (existing prio)
    a.emit(0xD1)                    # pop de
    a.jp_c("SfxSkipCh")             # new < existing -> skip
    # Reuse existing SFX slot C (1..4)
    a.emit(0x79, 0x3D)              # a = c - 1 (0..3)
    a.jr("SfxGotSlot")

    a.lab("SfxAllocFree")
    # Find a free SFX slot 0..3
    a.emit(0xD5)
    a.ld_ix_nn(RAM_SFX_TRK)
    a.emit(0x0E, 0)                 # c = 0..3
    a.lab("SfxFindSlot")
    a.ld_a_ix(T_ACT)
    a.emit(0xB7)
    a.jr_z("SfxFoundSlot")
    a.emit(0x11, *w(TRK_SIZE))
    a.emit(0xDD, 0x19)
    a.emit(0x0C)
    a.emit(0x79, 0xFE, 4)
    a.jr_nz("SfxFindSlot")
    a.emit(0xD1)                    # all 4 slots busy
    a.jp("SfxSkipCh")
    a.lab("SfxFoundSlot")
    a.emit(0xD1)                    # pop de (track_ptr)
    a.emit(0x79)                    # a = slot (0..3)

    a.lab("SfxGotSlot")
    # A = slot (0..3), DE = track_ptr, V_TMP1 = hw_ch, V_TMP3 = prio, V_TMP4 = pan
    a.emit(0x32, *w(V_TMP2))        # V_TMP2 = slot (0..3)
    # Compute IX = RAM_SFX_TRK + slot * 40
    a.emit(0xD5)
    a.emit(0x6F, 0x26, 0x00)        # hl = slot
    a.emit(0x29, 0x29, 0x29)        # * 8
    a.emit(0x54, 0x5D)              # de = slot * 8
    a.emit(0x29, 0x29)              # hl = slot * 32
    a.emit(0x19)                    # hl = slot * 40
    a.emit(0x11, *w(RAM_SFX_TRK))
    a.emit(0x19)
    a.emit(0xE5, 0xDD, 0xE1)        # push hl : pop ix
    # Clear 40 bytes
    a.emit(0x06, TRK_SIZE)
    a.lab("ClrSTrk")
    a.emit(0x36, 0, 0x23)
    a.djnz("ClrSTrk")
    a.emit(0xD1)                    # pop de (track_ptr)
    # Fill SFX track
    a.ld_ix_n(T_ACT, 1)
    a.ld_ix_n(T_ISSFX, 1)
    a.emit(0x3A, *w(V_TMP1))
    a.ld_ix_a(T_HWCH)
    a.ld_ix_e(T_PCLO)
    a.ld_ix_d(T_PCHI)
    a.emit(0x2A, *w(V_SFX_BK))
    a.ld_ix_l(T_BKLO)
    a.ld_ix_h(T_BKHI)
    a.ld_ix_n(T_VOL, 0x70)
    a.emit(0x3A, *w(V_TMP4))
    a.ld_ix_a(T_PAN)
    a.emit(0x3A, *w(V_TMP3))
    a.ld_ix_a(T_PRIO)
    a.ld_ix_n(T_TMPLO, 0x0B)
    a.ld_ix_n(T_TMPHI, 0x01)
    a.emit(0x3A, *w(V_TMP2))
    a.emit(0x3C)                    # slot + 1 (1..4)
    a.ld_ix_a(T_TRKIDX)
    # Claim hw_ch in RAM_HW_OWN and RAM_HW_PRIO
    a.emit(0x47)                    # b = slot + 1
    a.emit(0x3A, *w(V_TMP1))
    a.emit(0x5F, 0x16, 0x00)
    a.emit(0x21, *w(RAM_HW_OWN))
    a.emit(0x19)
    a.emit(0x70)                    # RAM_HW_OWN[hw_ch] = slot + 1
    a.emit(0x21, *w(RAM_HW_PRIO))
    a.emit(0x19)
    a.emit(0x3A, *w(V_TMP3))
    a.emit(0x77)                    # RAM_HW_PRIO[hw_ch] = prio
    # Silence hw_ch before SFX starts
    a.emit(0x3A, *w(V_TMP1))
    a.call("SilenceHwCh")
    a.lab("SfxSkipCh")
    a.emit(0xE1)                    # pop hl (next hdr entry)
    a.emit(0xC1)                    # pop bc
    a.emit(0x05)                    # dec b
    a.jp_nz("SfxChLp")
    a.emit(0xC9)

    # ================================================================
    # EndSfxTrack: IX = SFX track. Releases hw_ch and restores music!
    # ================================================================
    a.lab("EndSfxTrack")
    a.ld_ix_n(T_ACT, 0)
    a.ld_a_ix(T_HWCH)
    a.call("SilenceHwCh")
    a.ld_a_ix(T_HWCH)
    a.emit(0x5F, 0x16, 0x00)
    a.emit(0x21, *w(RAM_HW_OWN))
    a.emit(0x19)
    a.emit(0x36, 0)                 # RAM_HW_OWN[hw_ch] = 0
    a.emit(0x21, *w(RAM_HW_PRIO))
    a.emit(0x19)
    a.emit(0x36, 0)                 # RAM_HW_PRIO[hw_ch] = 0
    # Restore music patch on this hw_ch if a music track owns it
    a.emit(0x21, *w(RAM_MUS_MAP))
    a.emit(0x19)
    a.emit(0x7E)                    # a = music track idx (0..7 or $FF)
    a.emit(0xFE, 8)
    a.emit(0xD0)                    # ret nc
    # Compute IX_mus = RAM_MUS_TRK + a * 40 and reload its patch
    a.emit(0xDD, 0xE5)              # push ix
    a.emit(0x6F, 0x26, 0x00)
    a.emit(0x29, 0x29, 0x29)        # *8
    a.emit(0x54, 0x5D)
    a.emit(0x29, 0x29, 0x19)        # *40
    a.emit(0x11, *w(RAM_MUS_TRK))
    a.emit(0x19)
    a.emit(0xE5, 0xDD, 0xE1)        # ix = music track
    a.ld_a_ix(T_ACT)
    a.emit(0xB7)
    a.jr_z("EndSfxNoRest")
    a.ld_a_ix(T_PATCH)
    a.call("LoadPatchToHw")
    a.emit(0x3A, *w(V_PAUSED)); a.emit(0xB7); a.jr_nz("EndSfxNoRest")
    a.ld_a_ix(T_KEYON); a.emit(0xB7); a.jr_z("EndSfxNoRest")
    a.call("WriteTrackPitch")
    a.call("ApplyTrackVol")
    a.lab("EndSfxNoRest")
    a.emit(0xDD, 0xE1)              # pop ix
    a.emit(0xC9)

    # ================================================================
    # Helper: IsHwOwnedBySfx (A = hw_ch) -> NZ if SFX owns it
    # ================================================================
    a.lab("IsHwOwnedBySfx")
    a.emit(0xE5, 0xD5)
    a.emit(0x5F, 0x16, 0x00)
    a.emit(0x21, *w(RAM_HW_OWN))
    a.emit(0x19)
    a.emit(0x7E, 0xB7)
    a.emit(0xD1, 0xE1, 0xC9)

    # CanWriteHw: IX = track -> Z if allowed, NZ if muted by SFX
    a.lab("CanWriteHw")
    a.ld_a_ix(T_ISSFX)
    a.emit(0xB7)
    a.jr_z("CanWrMus")
    a.emit(0xAF, 0xC9)              # SFX always allowed (Z=1)
    a.lab("CanWrMus")
    a.ld_a_ix(T_HWCH)
    a.jp("IsHwOwnedBySfx")          # Z=1 if RAM_HW_OWN==0

    # SilenceHwCh: A = hw_ch (0..9)
    a.lab("SilenceHwCh")
    a.emit(0xFE, 5)
    a.jp_c("FmSilenceCh")
    a.emit(0xFE, 5)
    a.jr_nz("SilNotDac")
    a.emit(0xAF, 0x32, *w(V_DAC_ON))
    a.emit(0xC9)
    a.lab("SilNotDac")
    a.emit(0x1E, 0x0F)
    a.jp("PsgSetVol")

    # ================================================================
    # StepTrack: IX = track struct
    # ================================================================
    a.lab("StepTrack")
    # Update PSG envelope / slide / vibrato while note is playing
    a.ld_a_ix(T_DURHI)
    a.emit(0xB7)
    a.jr_nz("StepActive")
    a.ld_a_ix(T_DURLO)
    a.emit(0xB7)
    a.jp_z("FetchEvents")

    a.lab("StepActive")
    # Update continuous modulation (vibrato, portamento, PSG envelope)
    a.call("UpdateMod")
    # Decrement gate timer if nonzero
    a.ld_a_ix(T_GATEHI)
    a.emit(0x47)
    a.ld_a_ix(T_GATELO)
    a.emit(0xB0)
    a.jr_z("StepDur")
    a.ld_l_ix(T_GATELO)
    a.ld_h_ix(T_GATEHI)
    a.emit(0xED, 0x5B, *w(V_EFF_TMP))
    a.emit(0xB7, 0xED, 0x52)        # or a : sbc hl,de
    a.jr_c("GateExpire")
    a.emit(0x7C, 0xB5)
    a.jr_z("GateExpire")
    a.ld_ix_l(T_GATELO)
    a.ld_ix_h(T_GATEHI)
    a.jr("StepDur")
    a.lab("GateExpire")
    a.ld_ix_n(T_GATELO, 0)
    a.ld_ix_n(T_GATEHI, 0)
    a.call("KeyOffTrack")

    # Decrement duration timer
    a.lab("StepDur")
    a.ld_l_ix(T_DURLO)
    a.ld_h_ix(T_DURHI)
    a.emit(0xED, 0x5B, *w(V_EFF_TMP))
    a.emit(0xB7, 0xED, 0x52)        # sbc hl,de
    a.ld_ix_l(T_DURLO)
    a.ld_ix_h(T_DURHI)
    a.jr_c("FetchEvents")           # underflowed -> next event
    a.emit(0x7C, 0xB5)
    a.jr_z("FetchEvents")           # reached 0 -> next event
    a.emit(0x7C, 0xFE, 0xC1)        # like Engine.asm CMP Y,#$C1 (handle negative wrap)
    a.emit(0xD8)                    # ret c (still positive < $C1)

    # ================================================================
    # FetchEvents: interpret bytecode until a note/rest ($20..$FF) or $17
    # ================================================================
    a.lab("FetchEvents")
    a.ld_l_ix(T_BKLO)
    a.ld_h_ix(T_BKHI)
    a.call("SetBank")
    a.lab("FetchLp")
    a.call("ReadByte")              # A = next bytecode
    a.emit(0xFE, 0x20)
    a.jp_nc("HandleNote")
    # Opcode $00..$1F jump table
    a.emit(0x87)                    # add a,a
    a.emit(0x5F, 0x16, 0x00)
    a.ld_hl_lab("OpTable")
    a.emit(0x19)
    a.emit(0x5E, 0x23, 0x56)        # de = handler
    a.emit(0xEB, 0xE9)              # ex de,hl : jp (hl)

    # ReadByte: reads byte at track PC, increments PC. Returns A. Preserves IX.
    a.lab("ReadByte")
    a.ld_l_ix(T_PCLO)
    a.ld_h_ix(T_PCHI)
    a.emit(0x7E, 0x23)              # ld a,(hl) : inc hl
    a.ld_ix_l(T_PCLO)
    a.ld_ix_h(T_PCHI)
    a.emit(0xC9)

    # ReadWord: reads 16-bit LE word at track PC -> HL.
    a.lab("ReadWord")
    a.call("ReadByte"); a.emit(0x5F) # e = lo
    a.call("ReadByte"); a.emit(0x57) # d = hi
    a.emit(0xEB, 0xC9)              # hl = de

    # ================================================================
    # Opcode Handlers ($00..$1F)
    # ================================================================
    a.lab("Op00") # toggle triplet ($20)
    a.ld_a_ix(T_FLAGS); a.emit(0xEE, 0x20); a.ld_ix_a(T_FLAGS); a.jp("FetchLp")
    a.lab("Op01") # toggle tie next ($40)
    a.ld_a_ix(T_FLAGS); a.emit(0xEE, 0x40); a.ld_ix_a(T_FLAGS); a.jp("FetchLp")
    a.lab("Op02") # set dotted next ($10)
    a.ld_a_ix(T_FLAGS); a.emit(0xF6, 0x10); a.ld_ix_a(T_FLAGS); a.jp("FetchLp")
    a.lab("Op03") # toggle +24 oct ($08)
    a.ld_a_ix(T_FLAGS); a.emit(0xEE, 0x08); a.ld_ix_a(T_FLAGS); a.jp("FetchLp")
    a.lab("Op04") # set flags bits 6,5,3
    a.call("ReadByte"); a.emit(0x47)
    a.ld_a_ix(T_FLAGS); a.emit(0xE6, 0x97, 0xB0); a.ld_ix_a(T_FLAGS); a.jp("FetchLp")
    a.lab("Op05") # set tempo (LE 16-bit)
    a.call("ReadWord")
    a.ld_a_ix(T_ISSFX); a.emit(0xB7); a.jr_nz("Op05Sfx")
    a.emit(0x22, *w(V_TEMPO_LO))
    a.emit(0xED, 0x5B, *w(V_TOFF_LO))
    a.emit(0x19, 0x22, *w(V_EFF_TMP))
    a.jp("FetchLp")
    a.lab("Op05Sfx")
    a.ld_ix_l(T_TMPLO); a.ld_ix_h(T_TMPHI)
    a.emit(0x22, *w(V_EFF_TMP))
    a.jp("FetchLp")
    a.lab("Op06") # gate ratio
    a.call("ReadByte"); a.ld_ix_a(T_GRATIO); a.jp("FetchLp")
    a.lab("Op07") # channel volume (0..127)
    a.call("ReadByte"); a.ld_ix_a(T_VOL)
    a.call("ApplyTrackVol")
    a.ld_l_ix(T_BKLO); a.ld_h_ix(T_BKHI); a.call("SetBank")
    a.jp("FetchLp")
    a.lab("Op08") # set Genesis patch (0..63)
    a.call("ReadByte"); a.ld_ix_a(T_PATCH)
    a.call("LoadPatchToHw")
    a.ld_l_ix(T_BKLO); a.ld_h_ix(T_BKHI); a.call("SetBank")
    a.jp("FetchLp")
    a.lab("Op09") # set octave (0..7)
    a.call("ReadByte"); a.emit(0xE6, 0x07, 0x47)
    a.ld_a_ix(T_FLAGS); a.emit(0xE6, 0xF8, 0xB0); a.ld_ix_a(T_FLAGS); a.jp("FetchLp")
    a.lab("Op0A") # global transpose
    a.call("ReadByte")
    a.bit_ix(0, T_ISSFX); a.jr_nz("Op0ASkip")
    a.emit(0x32, *w(V_GTRANS))
    a.lab("Op0ASkip")
    a.jp("FetchLp")
    a.lab("Op0B") # channel transpose
    a.call("ReadByte"); a.ld_ix_a(T_TRANS); a.jp("FetchLp")
    a.lab("Op0C") # fine detune
    a.call("ReadByte"); a.ld_ix_a(T_DETUNE); a.jp("FetchLp")
    a.lab("Op0D") # portamento speed
    a.call("ReadByte"); a.ld_ix_a(T_SLSPD); a.jp("FetchLp")

    # Loops $0E..$11 (count, target_lo, target_hi)
    a.lab("Op0E"); a.emit(0x0E, T_LOOP0); a.jr("DoLoop")
    a.lab("Op0F"); a.emit(0x0E, T_LOOP1); a.jr("DoLoop")
    a.lab("Op10"); a.emit(0x0E, T_LOOP2); a.jr("DoLoop")
    a.lab("Op11"); a.emit(0x0E, T_LOOP3)
    a.lab("DoLoop")
    # C = loop field offset (T_LOOP0..3)
    a.call("ReadByte"); a.emit(0x47) # b = count
    a.call("ReadWord")              # hl = target
    a.emit(0xE5)                    # push target
    # ptr to loop counter = IX + C
    a.emit(0xDD, 0xE5, 0xE1)        # hl = ix
    a.emit(0x16, 0, 0x59, 0x19)     # hl = ix + c
    a.emit(0x7E, 0xB7)              # ld a,(hl) : or a
    a.jr_z("LoopInit")
    a.emit(0x3D, 0x77)              # dec a : ld (hl),a
    a.jr_z("LoopDone")              # counter hit 0 -> fall through
    a.jr("LoopTake")
    a.lab("LoopInit")
    a.emit(0x70)                    # ld (hl),b (init count)
    a.lab("LoopTake")
    a.emit(0xE1)                    # pop target
    a.ld_ix_l(T_PCLO); a.ld_ix_h(T_PCHI)
    a.jp("FetchLp")
    a.lab("LoopDone")
    a.emit(0xE1)                    # discard target
    a.jp("FetchLp")

    # Loop break on last iter $12..$15 (flags, target_lo, target_hi)
    a.lab("Op12"); a.emit(0x0E, T_LOOP0); a.jr("DoLoopBrk")
    a.lab("Op13"); a.emit(0x0E, T_LOOP1); a.jr("DoLoopBrk")
    a.lab("Op14"); a.emit(0x0E, T_LOOP2); a.jr("DoLoopBrk")
    a.lab("Op15"); a.emit(0x0E, T_LOOP3)
    a.lab("DoLoopBrk")
    a.call("ReadByte"); a.emit(0x47) # b = flags
    a.call("ReadWord")              # hl = target
    a.emit(0xE5)
    a.emit(0xDD, 0xE5, 0xE1)
    a.emit(0x16, 0, 0x59, 0x19)
    a.emit(0x7E, 0x3D)              # a = counter - 1
    a.jr_nz("LoopDone")             # not last iteration -> skip
    a.emit(0x36, 0)                 # clear counter
    a.ld_a_ix(T_FLAGS); a.emit(0xE6, 0x97, 0xB0); a.ld_ix_a(T_FLAGS)
    a.jr("LoopTake")

    a.lab("Op16") # unconditional jump
    a.call("ReadWord")
    a.ld_ix_l(T_PCLO); a.ld_ix_h(T_PCHI)
    a.jp("FetchLp")

    a.lab("Op17") # end of track
    a.ld_a_ix(T_ISSFX); a.emit(0xB7)
    a.jp_nz("EndSfxTrack")
    a.ld_ix_n(T_ACT, 0)
    a.jp("KeyOffTrack")

    a.lab("Op18") # set pan (already mapped to YM2612 $C0/$80/$40 by converter)
    a.call("ReadByte")
    a.bit_ix(0, T_ISSFX); a.jr_nz("Op18Skip") # SFX keeps object pan
    a.ld_ix_a(T_PAN)
    a.call("CanWriteHw"); a.jr_nz("Op18Skip")
    a.ld_a_ix(T_HWCH); a.emit(0xFE, 5); a.jr_nc("Op18Skip")
    a.ld_e_ix(T_PAN); a.emit(0x16, 0xB4); a.call("YmWriteCh")
    a.lab("Op18Skip")
    a.jp("FetchLp")

    a.lab("Op19") # song master volume (0..127)
    a.call("ReadByte")
    a.bit_ix(0, T_ISSFX); a.jr_nz("Op19Skip")
    a.emit(0x32, *w(V_SONG_VOL))
    a.call("RefreshAllMusVol")
    a.ld_l_ix(T_BKLO); a.ld_h_ix(T_BKHI); a.call("SetBank")
    a.lab("Op19Skip")
    a.jp("FetchLp")

    a.lab("Op1A") # vibrato/tremolo (param, val)
    a.call("ReadByte"); a.emit(0x47) # b = param
    a.call("ReadByte"); a.emit(0x4F) # c = val
    a.emit(0x78, 0xB7); a.jr_nz("Op1ANot0")
    a.ld_ix_c(T_VDEP); a.jp("FetchLp")
    a.lab("Op1ANot0")
    a.emit(0xFE, 2); a.jr_nz("Op1ANot2")
    a.ld_ix_c(T_VRATE); a.jp("FetchLp")
    a.lab("Op1ANot2")
    a.jp("FetchLp")

    a.lab("Op1D") # key-off release rate ($08..$1F -> YM2612 carrier RR 4..15)
    a.call("ReadByte")
    a.emit(0xE6, 0x1F)              # and $1F (0..31)
    a.emit(0xCB, 0x3F)              # srl a (0..15)
    a.emit(0xFE, 4); a.jr_nc("Op1DRrOk"); a.emit(0x3E, 4)
    a.lab("Op1DRrOk")
    a.emit(0x32, *w(V_TMP2))        # V_TMP2 = target RR (4..15)
    a.ld_a_ix(T_PTYPE); a.emit(0xB7); a.jr_nz("Op1DDone")
    a.call("CanWriteHw"); a.jr_nz("Op1DDone")
    a.ld_a_ix(T_HWCH); a.emit(0xFE, 5); a.jr_nc("Op1DDone")
    # Load patch into V_PATCH_BUF (for carrier_mask & base D1L/RR)
    a.ld_a_ix(T_PATCH); a.emit(0xE6, 0x3F)
    a.emit(0x6F, 0x26, 0x00)
    a.emit(0x29, 0x29, 0x29, 0x29, 0x29)
    a.emit(0x11, *w(B0_PATCHES)); a.emit(0x19)
    a.emit(0xE5); a.emit(0x21, *w(BANK0)); a.call("SetBank"); a.emit(0xE1)
    a.emit(0x11, *w(V_PATCH_BUF)); a.emit(0x01, *w(32)); a.emit(0xED, 0xB0)
    # Write carrier D1L/RR ($80,$88,$84,$8C) preserving D1L high nibble
    a.ld_c_ix(T_HWCH)
    a.emit(0x3A, *w(V_PATCH_BUF + 2))
    a.emit(0x47)                    # b = carrier_mask
    a.ld_hl_lab("TblFmRrRegs")
    a.emit(0x11, *w(V_PATCH_BUF + 24))
    a.emit(0x3E, 4, 0x32, *w(V_TMP1))
    a.lab("Op1DLp")
    a.emit(0xCB, 0x38)              # srl b -> carry = is_carrier
    a.jr_nc("Op1DSkipOp")
    a.emit(0x1A)                    # a = base D1L/RR
    a.emit(0xE6, 0xF0)              # preserve D1L
    a.emit(0xE5)
    a.emit(0x21, *w(V_TMP2))
    a.emit(0xB6)                    # or target RR
    a.emit(0xE1)
    a.emit(0xD5, 0xC5)
    a.emit(0x56, 0x5F)              # d = reg, e = D1L|RR
    a.emit(0x79)                    # a = hw_ch
    a.call("YmWriteCh")
    a.emit(0xC1, 0xD1)
    a.lab("Op1DSkipOp")
    a.emit(0x23, 0x13)              # inc hl : inc de
    a.emit(0x3A, *w(V_TMP1)); a.emit(0x3D); a.emit(0x32, *w(V_TMP1))
    a.jr_nz("Op1DLp")
    a.ld_l_ix(T_BKLO); a.ld_h_ix(T_BKHI); a.call("SetBank")
    a.lab("Op1DDone")
    a.jp("FetchLp")

    a.lab("OpNop1")
    a.call("ReadByte")
    a.lab("OpNop0")
    a.jp("FetchLp")

    # ================================================================
    # HandleNote: A = note/rest byte ($20..$FF)
    # ================================================================
    a.lab("HandleNote")
    a.emit(0xF5)                    # push af (save note byte)
    # Duration index = (A >> 5) - 1 (0..6)
    a.emit(0x0F, 0x0F, 0x0F, 0x0F, 0x0F) # rrca x5
    a.emit(0xE6, 0x07, 0x3D)        # and 7 : dec a -> 0..6
    a.emit(0x5F, 0x16, 0x00)        # de = dur_idx
    a.ld_a_ix(T_FLAGS)
    a.emit(0xE6, 0x30)
    a.jr_nz("DurMod")
    a.ld_hl_lab("TblDurNorm"); a.jr("DurAdd")
    a.lab("DurMod")
    a.emit(0xE6, 0x10)
    a.jr_nz("DurDot")
    a.ld_hl_lab("TblDurTrip"); a.jr("DurAdd")
    a.lab("DurDot")
    a.res_ix(4, T_FLAGS)            # clear one-shot dotted bit
    a.ld_hl_lab("TblDurDot")
    a.lab("DurAdd")
    a.emit(0x19)
    a.emit(0x7E)                    # a = dur_hi to add
    a.ld_b_ix(T_DURHI)
    a.emit(0x80)                    # add a,dur_hi
    a.ld_ix_a(T_DURHI)
    # Check pitch bits (A & $1F)
    a.emit(0xF1)                    # pop af
    a.emit(0xE6, 0x1F)
    a.jr_nz("NotRest")
    # Rest: key off unless currently tied (bit 7 == 1), then shift bit 6 -> bit 7
    a.bit_ix(7, T_FLAGS)
    a.call_z("KeyOffTrack")
    a.ld_a_ix(T_FLAGS)
    a.emit(0x47)                    # b = flags
    a.emit(0xE6, 0x7F)              # clear bit 7
    a.emit(0xCB, 0x70)              # bit 6,b
    a.jr_z("RestNoTie")
    a.emit(0xF6, 0x80)              # set bit 7
    a.lab("RestNoTie")
    a.ld_ix_a(T_FLAGS)
    a.ld_ix_n(T_GATELO, 0)
    a.ld_ix_n(T_GATEHI, 0)
    a.emit(0xC9)
    a.lab("NotRest")

    # Calculate final note = (A & $1F) + TblOct[flags & $0F] + gtrans + trans + poct + poff - 1
    a.emit(0x47)                    # b = raw pitch (1..31)
    a.ld_a_ix(T_FLAGS); a.emit(0xE6, 0x0F)
    a.emit(0x5F, 0x16, 0x00)
    a.ld_hl_lab("TblOct")
    a.emit(0x19)
    a.emit(0x7E, 0x80)              # a = oct_base + raw_pitch
    a.emit(0x3D)                    # - 1 (convert 1-based SNES note to 0-based: C4 = 60)
    a.bit_ix(0, T_ISSFX); a.jr_nz("NoteNoGTr")
    a.emit(0x21, *w(V_GTRANS)); a.emit(0x86)
    a.emit(0x21, *w(V_POFF));   a.emit(0x86)
    a.lab("NoteNoGTr")
    a.ld_c_ix(T_TRANS); a.emit(0x81)
    a.ld_c_ix(T_POCT);  a.emit(0x81)
    # Clamp to 0..107 (B7 via YM2612 Block 7 & 109-entry PSG period table)
    a.emit(0xB7); a.jp_p("NotePos"); a.emit(0xAF)
    a.lab("NotePos")
    a.emit(0xFE, 108); a.jr_c("NoteOk"); a.emit(0x3E, 107)
    a.lab("NoteOk")
    a.emit(0x32, *w(V_TMP1))        # V_TMP1 = target note

    # Portamento / slide setup
    a.ld_a_ix(T_SLSPD); a.emit(0xB7); a.jr_z("NoSlide")
    a.ld_a_ix(T_NOTE);  a.emit(0xB7); a.jr_z("NoSlide")
    a.emit(0x47)                    # b = old note
    a.emit(0x3A, *w(V_TMP1))        # a = new note
    a.emit(0xB8); a.jr_z("NoSlide")
    a.ld_ix_a(T_TGT)
    a.jr_c("SlideDown")
    a.ld_ix_n(T_SLDIR, 3)           # active + up
    a.jr("SlideSet")
    a.lab("SlideDown")
    a.ld_ix_n(T_SLDIR, 1)           # active + down
    a.jr("SlideSet")
    a.lab("NoSlide")
    a.emit(0x3A, *w(V_TMP1))
    a.ld_ix_a(T_NOTE)
    a.ld_ix_a(T_TGT)
    a.ld_ix_n(T_FRAC, 0)
    a.ld_ix_n(T_SLDIR, 0)
    a.lab("SlideSet")

    # Key-on (unless cur_tie bit 7 of T_FLAGS is set!)
    a.bit_ix(7, T_FLAGS)
    a.jr_nz("SkipKeyOn")
    a.ld_ix_n(T_VPH, 0)
    a.ld_ix_n(T_VSUB, 0)
    a.ld_ix_n(T_PENV, 0)
    a.ld_ix_n(T_PATT, 0)
    a.call("KeyOnTrack")
    a.jr("AfterKeyOn")
    a.lab("SkipKeyOn")
    a.call("WriteTrackPitch")
    a.lab("AfterKeyOn")

    # Shift next_tie (bit 6) -> cur_tie (bit 7)
    a.ld_a_ix(T_FLAGS)
    a.emit(0x47)                    # b = flags
    a.emit(0xE6, 0x7F)              # clear bit 7
    a.emit(0xCB, 0x70)              # bit 6,b
    a.jr_z("NoNextTie")
    a.emit(0xF6, 0x80)              # set bit 7
    a.ld_ix_a(T_FLAGS)
    a.ld_ix_n(T_GATELO, 0)
    a.ld_ix_n(T_GATEHI, 0)
    a.emit(0xC9)
    a.lab("NoNextTie")
    a.ld_ix_a(T_FLAGS)
    # Compute gate = (dur_hi * gate_ratio) >> 8 (into gate_hi:gate_lo)
    a.ld_a_ix(T_GRATIO); a.emit(0xB7); a.jr_z("GateFull")
    a.emit(0x5F)                    # e = gate_ratio
    a.ld_d_ix(T_DURHI)              # d = dur_hi
    a.call("Mul8x8")                # hl = d * e
    a.ld_ix_l(T_GATELO)
    a.ld_ix_h(T_GATEHI)
    a.emit(0xC9)
    a.lab("GateFull")
    a.ld_ix_n(T_GATELO, 0)
    a.ld_ix_n(T_GATEHI, 0)
    a.emit(0xC9)

    # Mul8x8: D * E -> HL. Clobbers A, B, DE.
    a.lab("Mul8x8")
    a.emit(0x21, 0, 0)              # hl = 0
    a.emit(0x7A, 0x16, 0x00)        # a = d : d = 0 (de = e)
    a.emit(0x06, 8)
    a.lab("MulLp")
    a.emit(0x29)                    # hl <<= 1
    a.emit(0x87)                    # a <<= 1
    a.jr_nc("MulNoAdd")
    a.emit(0x19)                    # hl += de
    a.lab("MulNoAdd")
    a.djnz("MulLp")
    a.emit(0xC9)

    # ================================================================
    # LoadPatchToHw: A = patch_id (0..63), IX = track
    # Copies 32-byte patch from Bank 0 to V_PATCH_BUF, caches poct,
    # and programs YM2612 if FM channel and CanWriteHw.
    # ================================================================
    a.lab("LoadPatchToHw")
    a.emit(0xE6, 0x3F)              # 0..63
    a.emit(0x6F, 0x26, 0x00)
    a.emit(0x29, 0x29, 0x29, 0x29, 0x29) # * 32
    a.emit(0x11, *w(B0_PATCHES))
    a.emit(0x19)
    a.emit(0xE5)
    a.emit(0x21, *w(BANK0))
    a.call("SetBank")
    a.emit(0xE1)
    a.emit(0x11, *w(V_PATCH_BUF))
    a.emit(0x01, *w(32))
    a.emit(0xED, 0xB0)              # ldir -> V_PATCH_BUF
    # Cache octave shift & patch type
    a.emit(0x3A, *w(V_PATCH_BUF + 1))
    a.ld_ix_a(T_POCT)
    a.emit(0x3A, *w(V_PATCH_BUF + 0))
    a.ld_ix_a(T_PTYPE)
    a.emit(0xB7)
    a.emit(0xC0)                    # ret nz (NOISE/DAC patches don't overwrite FM voice)
    # Check if we own the hardware channel
    a.call("CanWriteHw")
    a.emit(0xC0)                    # ret nz
    a.ld_a_ix(T_HWCH)
    a.emit(0xFE, 5)
    a.jr_nc("LoadPatchNotFm")
    # Program YM2612 FM voice for hw_ch = A (0..4)
    a.emit(0x4F)                    # c = hw_ch
    # $B0: FB/ALG
    a.emit(0x3A, *w(V_PATCH_BUF + 3))
    a.emit(0x5F, 0x16, 0xB0, 0x79)
    a.call("YmWriteCh")
    # $B4: Pan
    a.ld_e_ix(T_PAN); a.emit(0x16, 0xB4, 0x79)
    a.call("YmWriteCh")
    # Write 4 operators: DT/MUL ($30), RS/AR ($50), AM/D1R ($60), D2R ($70), D1L/RR ($80)
    # Op register offsets in YM2612: op0=+0, op1=+8, op2=+4, op3=+12
    a.ld_hl_lab("TblFmRegList")     # pairs of (base_reg, patch_buf_off)
    a.emit(0x06, 20)                # 5 param groups * 4 ops = 20 writes
    a.lab("FmLoadLp")
    a.emit(0xC5, 0xE5)
    a.emit(0x56, 0x23)              # d = reg : inc hl
    a.emit(0x7E)                    # a = offset in V_PATCH_BUF
    a.emit(0xD5)                    # push de (save d=reg)
    a.emit(0x5F, 0x16, 0x00)        # de = offset
    a.emit(0x21, *w(V_PATCH_BUF))
    a.emit(0x19)                    # hl = V_PATCH_BUF + offset
    a.emit(0x7E)                    # a = val
    a.emit(0xD1)                    # pop de (d = reg)
    a.emit(0x5F)                    # e = val
    a.emit(0x79)                    # a = hw_ch
    a.call("YmWriteCh")
    a.emit(0xE1, 0x23, 0x23)        # hl += 2
    a.emit(0xC1)
    a.djnz("FmLoadLp")
    # Apply TL with track volume
    a.jp("ApplyTrackVol")

    a.lab("LoadPatchNotFm")
    a.emit(0xC9)

    # ================================================================
    # VolToTl: A = linear vol (0..127) -> A = YM2612 TL atten (0..127, 0.75 dB/step)
    # Preserves BC, DE, IX.
    # ================================================================
    a.lab("VolToTl")
    a.emit(0xE6, 0x7F)
    a.emit(0xE5, 0xD5)
    a.emit(0x5F, 0x16, 0x00)
    a.ld_hl_lab("TblVolToTl")
    a.emit(0x19)
    a.emit(0x7E)
    a.emit(0xD1, 0xE1, 0xC9)

    # ================================================================
    # ApplyTrackVol: IX = track. Writes FM TL (carriers scaled) or PSG vol.
    # Uses exact logarithmic dB addition via TblVolToTl!
    # Also dynamically routes T_PTYPE == 2 (NOISE) to hw_ch 9.
    # ================================================================
    a.lab("ApplyTrackVol")
    a.ld_a_ix(T_PTYPE)
    a.emit(0xFE, 3); a.emit(0xC8)   # ret z (DAC has no volume reg)
    a.emit(0xFE, 2); a.jr_nz("VolNormHw")
    # Dynamic NOISE patch -> effective hw_ch = 9
    a.bit_ix(0, T_ISSFX); a.jr_nz("VolNoiseOk")
    a.emit(0x3E, 9); a.call("IsHwOwnedBySfx"); a.emit(0xC0) # ret nz if SFX owns Noise
    a.lab("VolNoiseOk")
    a.emit(0x3E, 9); a.jr("VolGotHw")
    a.lab("VolNormHw")
    a.call("CanWriteHw"); a.emit(0xC0) # ret nz
    a.ld_a_ix(T_HWCH)
    a.lab("VolGotHw")
    a.emit(0x32, *w(V_TMP4))        # V_TMP4 = effective hw_ch (0..9)
    a.emit(0xFE, 5); a.emit(0xC8)   # ret z (DAC)
    # Compute logarithmic TL attenuation (0..127)
    a.ld_a_ix(T_VOL); a.call("VolToTl")
    a.emit(0x5F)                    # e = tl(track_vol)
    a.ld_a_ix(T_ISSFX); a.emit(0xB7); a.jr_nz("VolGotTl")
    a.emit(0x3A, *w(V_SONG_VOL)); a.call("VolToTl")
    a.emit(0x83); a.jr_nc("VolClamp1"); a.emit(0x3E, 0x7F)
    a.lab("VolClamp1")
    a.emit(0xFE, 0x7F); a.jr_c("VolOk1"); a.emit(0x3E, 0x7F)
    a.lab("VolOk1"); a.emit(0x5F)
    a.emit(0x3A, *w(V_FADE_VOL)); a.call("VolToTl")
    a.emit(0x83); a.jr_nc("VolClamp2"); a.emit(0x3E, 0x7F)
    a.lab("VolClamp2")
    a.emit(0xFE, 0x7F); a.jr_c("VolOk2"); a.emit(0x3E, 0x7F)
    a.lab("VolOk2"); a.emit(0x5F)
    a.lab("VolGotTl")
    a.emit(0x7B, 0x32, *w(V_TMP2))  # V_TMP2 = tl_delta (0..127 in 0.75 dB steps)

    a.emit(0x3A, *w(V_TMP4))        # a = effective hw_ch
    a.emit(0xFE, 5)
    a.jr_nc("VolNotFm")
    # Load patch into V_PATCH_BUF (for carrier_mask & base TL)
    a.emit(0x4F)                    # c = hw_ch
    a.ld_a_ix(T_PATCH); a.emit(0xE6, 0x3F)
    a.emit(0x6F, 0x26, 0x00)
    a.emit(0x29, 0x29, 0x29, 0x29, 0x29)
    a.emit(0x11, *w(B0_PATCHES)); a.emit(0x19)
    a.emit(0xE5); a.emit(0x21, *w(BANK0)); a.call("SetBank"); a.emit(0xE1)
    a.emit(0x11, *w(V_PATCH_BUF)); a.emit(0x01, *w(32)); a.emit(0xED, 0xB0)
    # FM channel 0..4: write 4 operator TLs ($40,$48,$44,$4C)
    a.emit(0x3A, *w(V_TMP4)); a.emit(0x4F) # c = hw_ch
    a.emit(0x3A, *w(V_PATCH_BUF + 2)) # carrier_mask
    a.emit(0x47)                    # b = carrier_mask
    a.ld_hl_lab("TblFmTlRegs")      # 4 bytes: $40,$48,$44,$4C
    a.emit(0x11, *w(V_PATCH_BUF + 8)) # de = &patch.TL[0]
    a.emit(0x3E, 4, 0x32, *w(V_TMP1))
    a.lab("FmTlLp")
    a.emit(0x1A)                    # a = base TL
    a.emit(0xCB, 0x38)              # srl b -> carry = is_carrier
    a.jr_nc("FmTlMod")
    a.emit(0xE5)
    a.emit(0x21, *w(V_TMP2))
    a.emit(0x86)                    # add a,tl_delta
    a.emit(0xE1)
    a.jr_c("FmTlSat")
    a.emit(0xFE, 0x7F); a.jr_c("FmTlMod")
    a.lab("FmTlSat")
    a.emit(0x3E, 0x7F)
    a.lab("FmTlMod")
    a.emit(0xD5, 0xC5)
    a.emit(0x56, 0x5F)              # d = reg, e = TL
    a.emit(0x79)                    # a = hw_ch
    a.call("YmWriteCh")
    a.emit(0xC1, 0xD1)
    a.emit(0x23, 0x13)              # inc hl : inc de
    a.emit(0x3A, *w(V_TMP1)); a.emit(0x3D); a.emit(0x32, *w(V_TMP1))
    a.jr_nz("FmTlLp")
    a.emit(0xC9)

    a.lab("VolNotFm")
    a.emit(0xFE, 6)
    a.emit(0xD8)                    # ret c (DAC = 5)
    # PSG channel 6..9: atten = ((tl_delta * 3) >> 3) + psg_env_att (clamped 0..15)
    a.ld_a_ix(T_KEYON); a.emit(0xB7); a.jr_nz("PsgVolOn")
    a.emit(0x3A, *w(V_TMP4)); a.emit(0x1E, 0x0F); a.jp("PsgSetVol")
    a.lab("PsgVolOn")
    a.emit(0x3A, *w(V_TMP2))        # 0..127 (0.75 dB/step)
    a.emit(0x47)                    # b = tl_delta
    a.emit(0xCB, 0x3F)              # a = tl_delta / 2
    a.emit(0x80)                    # a = 3 * tl_delta / 2 (0..190)
    a.emit(0xCB, 0x3F, 0xCB, 0x3F)  # a = 3 * tl_delta / 8 (0..47, 2 dB/step!)
    # Compensate SN76489 being ~4 dB quieter than YM2612 (subtract 2 if < 15, clamp >= 0)
    a.emit(0xFE, 15); a.jr_nc("PsgVolSat")
    a.emit(0xD6, 2); a.jr_nc("PsgVolBoostOk")
    a.emit(0xAF)                    # clamp to 0
    a.lab("PsgVolBoostOk")
    a.ld_b_ix(T_PATT)
    a.emit(0x80)                    # + env atten
    a.jr_c("PsgVolSat")
    a.emit(0xFE, 15); a.jr_c("PsgVolOk")
    a.lab("PsgVolSat")
    a.emit(0x3E, 15)
    a.lab("PsgVolOk")
    a.emit(0x5F)
    a.emit(0x3A, *w(V_TMP4))
    a.jp("PsgSetVol")

    # RefreshAllMusVol: update volume of all active music tracks (for fade / $19)
    a.lab("RefreshAllMusVol")
    a.emit(0xDD, 0xE5)
    a.ld_ix_nn(RAM_MUS_TRK)
    a.emit(0x06, 8)
    a.lab("RefVolLp")
    a.emit(0xC5)
    a.ld_a_ix(T_ACT); a.emit(0xB7)
    a.call_nz("ApplyTrackVol")
    a.emit(0x11, *w(TRK_SIZE)); a.emit(0xDD, 0x19)
    a.emit(0xC1)
    a.djnz("RefVolLp")
    a.emit(0xDD, 0xE1, 0xC9)

    # ================================================================
    # KeyOnTrack / KeyOffTrack / WriteTrackPitch
    # ================================================================
    a.lab("KeyOffTrack")
    a.ld_ix_n(T_KEYON, 0)
    a.ld_a_ix(T_PTYPE)
    a.emit(0xFE, 3); a.emit(0xC8)   # DAC drums are one-shot
    a.emit(0xFE, 2); a.jr_nz("KoffNorm")
    # Dynamic NOISE patch -> silence hw_ch 9 (unless SFX owns it)
    a.bit_ix(0, T_ISSFX); a.jr_nz("KoffNoiseGo")
    a.emit(0x3E, 9); a.call("IsHwOwnedBySfx"); a.emit(0xC0)
    a.lab("KoffNoiseGo")
    a.emit(0x3E, 9, 0x1E, 0x0F); a.jp("PsgSetVol")
    a.lab("KoffNorm")
    a.call("CanWriteHw"); a.emit(0xC0)
    a.ld_a_ix(T_HWCH)
    a.emit(0xFE, 5)
    a.jp_c("FmKeyOff")
    a.emit(0xFE, 5)
    a.emit(0xC8)                    # DAC drums are one-shot
    a.emit(0x1E, 0x0F)
    a.jp("PsgSetVol")

    a.lab("KeyOnTrack")
    a.ld_ix_n(T_KEYON, 1)
    # Dynamic per-patch routing: T_PTYPE=3 -> DAC, T_PTYPE=2 -> NOISE
    a.ld_a_ix(T_PTYPE)
    a.emit(0xFE, 3); a.jr_nz("KonNotDacP")
    a.bit_ix(0, T_ISSFX); a.jp_nz("KeyOnDac")
    a.emit(0x3E, 5); a.call("IsHwOwnedBySfx"); a.emit(0xC0)
    a.jp("KeyOnDac")
    a.lab("KonNotDacP")
    a.emit(0xFE, 2); a.jr_nz("KonNorm")
    a.bit_ix(0, T_ISSFX); a.jp_nz("KeyOnNoise")
    a.emit(0x3E, 9); a.call("IsHwOwnedBySfx"); a.emit(0xC0)
    a.jp("KeyOnNoise")
    a.lab("KonNorm")
    a.call("CanWriteHw"); a.emit(0xC0)
    a.ld_a_ix(T_HWCH)
    a.emit(0xFE, 5)
    a.jr_c("KeyOnFm")
    a.jp_z("KeyOnDac")
    a.emit(0xFE, 9)
    a.jr_z("KeyOnNoise")
    # PSG Tone (6..8)
    a.call("WriteTrackPitch")
    a.jp("ApplyTrackVol")

    a.lab("KeyOnFm")
    a.call("FmKeyOff")
    a.call("WriteTrackPitch")
    a.ld_a_ix(T_HWCH)
    a.jp("FmKeyOn")

    a.lab("KeyOnNoise")
    # Load patch to get noise mode ($E4..$E7; $E7 = pitch-mapped white noise!)
    a.ld_a_ix(T_PATCH); a.emit(0xE6, 0x3F)
    a.emit(0x6F, 0x26, 0x00)
    a.emit(0x29, 0x29, 0x29, 0x29, 0x29)
    a.emit(0x11, *w(B0_PATCHES)); a.emit(0x19)
    a.emit(0xE5); a.emit(0x21, *w(BANK0)); a.call("SetBank"); a.emit(0xE1)
    a.emit(0x23, 0x23, 0x23)        # +3 = fb_alg = PSG noise mode byte ($E4..$E7)
    a.emit(0x7E)
    a.emit(0xFE, 0xE7); a.jr_nz("NoiseWr")
    # Pitch-mapped white noise based on T_NOTE (high/mid/low)
    a.ld_a_ix(T_NOTE)
    a.emit(0xFE, 60); a.jr_c("NoiseNotHi")
    a.emit(0x3E, 0xE4); a.jr("NoiseWr")
    a.lab("NoiseNotHi")
    a.emit(0xFE, 44); a.jr_c("NoiseLo")
    a.emit(0x3E, 0xE5); a.jr("NoiseWr")
    a.lab("NoiseLo")
    a.emit(0x3E, 0xE6)
    a.lab("NoiseWr")
    a.emit(0x32, *w(0x7F11))
    a.jp("ApplyTrackVol")

    a.lab("KeyOnDac")
    # Skip music DAC drums when faded down low (< 40) so fade-out reaches silence
    a.bit_ix(0, T_ISSFX); a.jr_nz("KeyOnDacGo")
    a.emit(0x3A, *w(V_FADE_VOL))
    a.emit(0xFE, 40)
    a.emit(0xD8)                    # ret c
    a.lab("KeyOnDacGo")
    # Lookup DAC ID from patch byte +2 in Bank 0
    a.ld_a_ix(T_PATCH); a.emit(0xE6, 0x3F)
    a.emit(0x6F, 0x26, 0x00)
    a.emit(0x29, 0x29, 0x29, 0x29, 0x29)
    a.emit(0x11, *w(B0_PATCHES)); a.emit(0x19)
    a.emit(0xE5); a.emit(0x21, *w(BANK0)); a.call("SetBank"); a.emit(0xE1)
    a.emit(0x23, 0x23)              # +2 = dac_id
    a.emit(0x7E, 0xE6, 0x0F)        # 0..15
    # Lookup B0_DAC_DIR + dac_id * 6 (ptr_lo, ptr_hi, len_lo, len_hi, ...)
    a.emit(0x6F, 0x26, 0x00)
    a.emit(0x29)                    # *2
    a.emit(0x54, 0x5D)              # de = *2
    a.emit(0x29, 0x19)              # hl = *6
    a.emit(0x11, *w(B0_DAC_DIR)); a.emit(0x19)
    a.emit(0x23, 0x23)              # skip bank (always BANK0)
    a.emit(0x5E, 0x23, 0x56, 0x23)  # de = ptr
    a.emit(0x4E, 0x23, 0x46)        # bc = len
    a.emit(0x78, 0xB1); a.emit(0xC8) # ret z if empty
    a.emit(0xED, 0x53, *w(V_DAC_PTR))
    a.emit(0xED, 0x43, *w(V_DAC_LEN))
    a.emit(0x3E, 1, 0x32, *w(V_DAC_ON))
    a.emit(0xC9)

    # ================================================================
    # WriteTrackPitch: IX = track. Programs FM F-num/Block or PSG period
    # with smooth 1/16-semitone interpolation (T_FRAC + T_DETUNE + triangle vibrato)!
    # ================================================================
    a.lab("WriteTrackPitch")
    a.ld_a_ix(T_PTYPE); a.emit(0xB7); a.emit(0xC0) # ret nz (DAC/Noise)
    a.call("CanWriteHw"); a.emit(0xC0)
    a.ld_a_ix(T_HWCH)
    a.emit(0xFE, 5); a.emit(0xC8)   # ret z (DAC)
    a.emit(0xFE, 9); a.emit(0xC8)   # ret z (Noise)

    # Compute 16-bit HL = (T_NOTE << 8) | T_FRAC + sign_ext(T_DETUNE) + tri_vib
    a.ld_h_ix(T_NOTE)
    a.ld_l_ix(T_FRAC)
    # Add signed detune (in 1/256 semitone units, exact Engine.asm semantics!)
    a.ld_a_ix(T_DETUNE)
    a.emit(0x5F, 0x16, 0x00, 0xB7); a.jp_p("DetPos"); a.emit(0x16, 0xFF)
    a.lab("DetPos")
    a.emit(0x19)                    # hl += detune
    # Add 10-bit triangle-wave vibrato if T_VDEP != 0
    # T_VPH bits 1..0 = quadrant (bit 1 = sign, bit 0 = slope), T_VSUB = 8-bit sub-phase
    a.ld_a_ix(T_VDEP); a.emit(0xB7); a.jr_z("PitchNoVib")
    a.emit(0xE5)                    # push hl (save note.frac)
    a.emit(0x5F)                    # e = T_VDEP
    a.ld_b_ix(T_VPH)                # b = quadrant (bit 1 = sign, bit 0 = slope)
    a.ld_a_ix(T_VSUB)               # 0..255 sub-phase
    a.emit(0x0F, 0x0F, 0xE6, 0x3F)  # m = T_VSUB >> 2 (0..63)
    a.emit(0xCB, 0x40); a.jr_z("VibRise") # bit 0,b (slope)
    a.emit(0xEE, 0x3F)              # 63 - m (falling slope)
    a.lab("VibRise")
    a.emit(0x57)                    # d = m (0..63), e = T_VDEP
    a.emit(0xC5)                    # push bc (save quadrant in b)
    a.call("Mul8x8")                # hl = m * T_VDEP (0..63*255)
    # Scale ~1.5x: (m*dep >> 2) + (m*dep >> 3) ~= 23.6 * T_VDEP in 1/256 semitone units
    a.emit(0xCB, 0x3C, 0xCB, 0x1D)  # srl h : rr l (>> 1)
    a.emit(0xCB, 0x3C, 0xCB, 0x1D)  # srl h : rr l (>> 2)
    a.emit(0x54, 0x5D)              # ld d,h : ld e,l
    a.emit(0xCB, 0x3C, 0xCB, 0x1D)  # srl h : rr l (>> 3)
    a.emit(0x19)                    # add hl,de
    a.emit(0xEB)                    # de = vib_delta
    a.emit(0xC1)                    # pop bc (b = quadrant)
    a.emit(0xE1)                    # pop hl (note.frac)
    a.emit(0xCB, 0x48); a.jr_nz("VibSub") # bit 1,b (sign)
    a.emit(0x19); a.jr("PitchNoVib") # hl += vib_delta
    a.lab("VibSub")
    a.emit(0xB7, 0xED, 0x52)        # or a : sbc hl,de
    a.lab("PitchNoVib")
    # Clamp H (note) to 0..107
    a.emit(0x7C, 0xB7); a.jp_p("PitchPos")
    a.emit(0x21, *w(0x0000)); a.jr("PitchClamped")
    a.lab("PitchPos")
    a.emit(0xFE, 108); a.jr_c("PitchClamped")
    a.emit(0x21, *w(0x6B00))        # note 107 ($6B), frac 0
    a.lab("PitchClamped")
    # H = adj_note (0..107), L = adj_frac (0..255)
    a.emit(0x7D, 0x0F, 0x0F, 0x0F, 0x0F, 0xE6, 0x0F) # frac4 = L >> 4 (0..15)
    a.emit(0x32, *w(V_TMP4))        # V_TMP4 = frac4 (0..15)
    a.emit(0x7C, 0x32, *w(V_TMP3))  # V_TMP3 = adj_note (0..107)

    a.ld_a_ix(T_HWCH)
    a.emit(0xFE, 5)
    a.jr_c("PitchFm")
    # PSG Tone (6..8): interpolate TblPsgPeriod[note] -> TblPsgPeriod[note+1]
    a.emit(0x3A, *w(V_TMP3))        # adj_note
    a.emit(0x6F, 0x26, 0x00, 0x29)  # hl = note * 2
    a.ld_de_lab("TblPsgPeriod")
    a.emit(0x19)
    a.emit(0x5E, 0x23, 0x56, 0x23)  # de = p0
    a.emit(0x4E, 0x23, 0x46)        # bc = p1
    # If p0 > p1 and frac4 != 0: p0 -= ((p0 - p1) * frac4) >> 4
    a.emit(0x62, 0x6B)              # hl = p0
    a.emit(0xB7, 0xED, 0x42)        # hl = p0 - p1
    a.jr_c("PsgNoInterp")           # p0 < p1 (octave wrap) -> don't interpolate
    a.emit(0x7C, 0xB7); a.jr_nz("PsgInterpBig")
    # diff fits in L (0..255)
    a.emit(0xD5)                    # push p0
    a.emit(0x55)                    # d = diff
    a.emit(0x3A, *w(V_TMP4)); a.emit(0x5F) # e = frac4
    a.call("Mul8x8")                # hl = diff * frac4
    a.emit(0xCB, 0x3C, 0xCB, 0x1D)  # >> 1
    a.emit(0xCB, 0x3C, 0xCB, 0x1D)  # >> 2
    a.emit(0xCB, 0x3C, 0xCB, 0x1D)  # >> 3
    a.emit(0xCB, 0x3C, 0xCB, 0x1D)  # >> 4
    a.emit(0xEB)                    # de = step
    a.emit(0xE1)                    # hl = p0
    a.emit(0xB7, 0xED, 0x52)        # hl = p0 - step
    a.jr("PsgWritePer")
    a.lab("PsgInterpBig")
    a.emit(0x62, 0x6B); a.jr("PsgWritePer")
    a.lab("PsgNoInterp")
    a.emit(0x62, 0x6B)              # hl = p0
    a.lab("PsgWritePer")
    # Write latch byte: $80 | ((hw_ch-6)<<5) | (L & $0F)
    a.ld_a_ix(T_HWCH); a.emit(0xD6, 6)
    a.emit(0x07, 0x07, 0x07, 0x07, 0x07, 0xE6, 0x60, 0xF6, 0x80)
    a.emit(0x47)
    a.emit(0x7D, 0xE6, 0x0F, 0xB0)
    a.emit(0x32, *w(0x7F11))
    # Write data byte: (HL >> 4) & $3F
    a.emit(0x7D, 0xCB, 0x3C, 0x1F, 0xCB, 0x3C, 0x1F, 0xCB, 0x3C, 0x1F, 0xCB, 0x3C, 0x1F)
    a.emit(0xE6, 0x3F)
    a.emit(0x32, *w(0x7F11))
    a.emit(0xC9)

    a.lab("PitchFm")
    # Compute oct = adj_note // 12, semi = adj_note % 12
    a.emit(0x3A, *w(V_TMP3))
    a.emit(0x06, 0)                 # b = oct
    a.lab("FmDiv12")
    a.emit(0xFE, 12); a.jr_c("FmDivDone")
    a.emit(0xD6, 12); a.emit(0x04)
    a.jr("FmDiv12")
    a.lab("FmDivDone")
    # A = semi (0..11), B = oct (0..7)
    a.emit(0x4F)                    # c = semi
    a.emit(0x78, 0x32, *w(V_TMP2))  # V_TMP2 = raw oct (0..7)
    a.emit(0xB7); a.jr_z("FmBlk0"); a.emit(0x3D)
    a.lab("FmBlk0")
    a.emit(0xFE, 8); a.jr_c("FmBlkOk"); a.emit(0x3E, 7)
    a.lab("FmBlkOk")
    a.emit(0x07, 0x07, 0x07, 0x32, *w(V_TMP1)) # V_TMP1 = block << 3
    # Lookup f0 = TblFmFnum[semi], f1 = TblFmFnum[semi+1]
    a.emit(0x69, 0x26, 0x00, 0x29)  # hl = semi * 2
    a.ld_de_lab("TblFmFnum")
    a.emit(0x19)
    a.emit(0x5E, 0x23, 0x56, 0x23)  # de = f0
    a.emit(0x4E, 0x23, 0x46)        # bc = f1
    # diff = f1 - f0 (always 38..72 -> fits in 8 bits L!)
    a.emit(0x60, 0x69)              # hl = f1
    a.emit(0xB7, 0xED, 0x52)        # hl = f1 - f0
    a.emit(0xD5)                    # push f0
    a.emit(0x55)                    # d = diff (38..72)
    a.emit(0x3A, *w(V_TMP4)); a.emit(0x5F) # e = frac4 (0..15)
    a.call("Mul8x8")                # hl = diff * frac4
    a.emit(0xCB, 0x3C, 0xCB, 0x1D)  # >> 1
    a.emit(0xCB, 0x3C, 0xCB, 0x1D)  # >> 2
    a.emit(0xCB, 0x3C, 0xCB, 0x1D)  # >> 3
    a.emit(0xCB, 0x3C, 0xCB, 0x1D)  # >> 4
    a.emit(0xD1)                    # pop de = f0
    a.emit(0x19)                    # hl = f0 + interp
    # If raw oct == 0, halve F-num so note 0..11 is true octave 0!
    a.emit(0x3A, *w(V_TMP2)); a.emit(0xB7); a.jr_nz("FmNoHalf")
    a.emit(0xCB, 0x3C, 0xCB, 0x1D)  # srl h : rr l
    a.lab("FmNoHalf")
    # Write $A4 (Block + F-num hi) FIRST, then $A0 (F-num lo)
    a.emit(0xE5)                    # push hl (SAVE fnum before loading V_TMP1!)
    a.emit(0x7C, 0xE6, 0x07)
    a.emit(0x21, *w(V_TMP1)); a.emit(0xB6) # or (block << 3)
    a.emit(0x5F, 0x16, 0xA4)
    a.ld_a_ix(T_HWCH); a.call("YmWriteCh")
    a.emit(0xE1)                    # pop hl (restore true fnum!)
    a.emit(0x5D, 0x16, 0xA0)
    a.ld_a_ix(T_HWCH); a.jp("YmWriteCh")

    # ================================================================
    # UpdateMod: vibrato, smooth portamento slide, PSG software decay envelope
    # ================================================================
    a.lab("UpdateMod")
    a.emit(0xAF, 0x32, *w(V_TMP3))  # dirty pitch flag = 0
    # 10-bit vibrato phase advance: T_VSUB += T_VRATE, carry increments T_VPH quadrant
    a.ld_a_ix(T_VDEP); a.emit(0xB7); a.jr_z("ModSlide")
    a.ld_a_ix(T_VSUB)
    a.ld_b_ix(T_VRATE)
    a.emit(0x80)
    a.ld_ix_a(T_VSUB)
    a.jr_nc("ModVibNoCarry")
    a.inc_ix_d(T_VPH)
    a.lab("ModVibNoCarry")
    a.emit(0x3E, 1, 0x32, *w(V_TMP3))
    # Smooth 16-bit portamento slide (step = T_SLSPD * 2, matching Engine.asm ASL A!)
    a.lab("ModSlide")
    a.bit_ix(0, T_SLDIR); a.jr_z("ModPitchFlush")
    a.ld_l_ix(T_FRAC)
    a.ld_h_ix(T_NOTE)
    a.ld_e_ix(T_SLSPD)
    a.emit(0x16, 0x00)
    a.emit(0xCB, 0x23, 0xCB, 0x12)  # sla e : rl d (DE = T_SLSPD * 2)
    a.bit_ix(1, T_SLDIR); a.jr_z("SlideDnStep")
    # Up
    a.emit(0x19)                    # hl += de
    a.ld_b_ix(T_TGT)
    a.emit(0x7C, 0xB8); a.jr_c("SlideStore") # h < tgt -> keep going
    a.emit(0x60, 0x2E, 0x00)        # h = tgt, l = 0
    a.ld_ix_n(T_SLDIR, 0)
    a.jr("SlideStore")
    # Down
    a.lab("SlideDnStep")
    a.emit(0xB7, 0xED, 0x52)        # or a : sbc hl,de
    a.jr_c("SlideSnap")
    a.ld_b_ix(T_TGT)
    a.emit(0x7C, 0xB8); a.jr_nc("SlideStore") # h >= tgt -> keep going
    a.lab("SlideSnap")
    a.ld_h_ix(T_TGT)
    a.emit(0x2E, 0x00)
    a.ld_ix_n(T_SLDIR, 0)
    a.lab("SlideStore")
    a.ld_ix_l(T_FRAC)
    a.ld_ix_h(T_NOTE)
    a.emit(0x3E, 1, 0x32, *w(V_TMP3))

    a.lab("ModPitchFlush")
    a.emit(0x3A, *w(V_TMP3)); a.emit(0xB7)
    a.call_nz("WriteTrackPitch")

    # PSG software decay envelope (T_PTYPE == 2 NOISE or hw_ch >= 6)
    a.ld_a_ix(T_PTYPE); a.emit(0xFE, 2); a.jr_z("PsgEnvChk")
    a.ld_a_ix(T_HWCH); a.emit(0xFE, 6); a.emit(0xD8) # ret c
    a.lab("PsgEnvChk")
    a.ld_a_ix(T_KEYON); a.emit(0xB7); a.emit(0xC8)   # ret z
    # Read decay rate from patch byte +28 (0 = sustain, 1..15 = frames per -1 step)
    a.ld_a_ix(T_PATCH); a.emit(0xE6, 0x3F)
    a.emit(0x6F, 0x26, 0x00)
    a.emit(0x29, 0x29, 0x29, 0x29, 0x29)
    a.emit(0x11, *w(B0_PATCHES + 28)); a.emit(0x19)
    a.emit(0xE5); a.emit(0x21, *w(BANK0)); a.call("SetBank"); a.emit(0xE1)
    a.emit(0x7E)                     # a = decay_rate
    a.emit(0xB7); a.emit(0xC8)       # 0 = sustain
    a.emit(0x47)                     # b = decay_rate
    a.ld_a_ix(T_PENV); a.emit(0x3C); a.emit(0xB8)
    a.jr_c("PsgEnvKeep")
    a.emit(0xAF); a.ld_ix_a(T_PENV)
    a.ld_a_ix(T_PATT); a.emit(0xFE, 15); a.emit(0xD0)
    a.emit(0x3C); a.ld_ix_a(T_PATT)
    a.jp("ApplyTrackVol")
    a.lab("PsgEnvKeep")
    a.ld_ix_a(T_PENV)
    a.emit(0xC9)

    # ================================================================
    # Lookup Tables
    # ================================================================
    a.lab("OpTable")
    ops = [
        "Op00","Op01","Op02","Op03","Op04","Op05","Op06","Op07",
        "Op08","Op09","Op0A","Op0B","Op0C","Op0D","Op0E","Op0F",
        "Op10","Op11","Op12","Op13","Op14","Op15","Op16","Op17",
        "Op18","Op19","Op1A","OpNop0","OpNop0","Op1D","OpNop0","OpNop0",
    ]
    a.dw(*ops)

    a.lab("TblFmKeyId")
    a.db(0, 1, 2, 4, 5, 6)

    a.lab("TblFmTlRegs")
    a.db(0x40, 0x48, 0x44, 0x4C)

    a.lab("TblFmRrRegs")
    a.db(0x80, 0x88, 0x84, 0x8C)

    a.lab("TblFmRegList")
    # 5 register groups (DT/MUL $30, RS/AR $50, AM/D1R $60, D2R $70, D1L/RR $80) x 4 ops (+0,+8,+4,+12)
    op_offs = [0, 8, 4, 12]
    for base_reg, buf_off in [(0x30, 4), (0x50, 12), (0x60, 16), (0x70, 20), (0x80, 24)]:
        for i in range(4):
            a.db(base_reg + op_offs[i], buf_off + i)

    a.lab("TblDurNorm")
    a.db(0x03, 0x06, 0x0C, 0x18, 0x30, 0x60, 0xC0)
    a.lab("TblDurTrip")
    a.db(0x02, 0x04, 0x08, 0x10, 0x20, 0x40, 0x80)
    a.lab("TblDurDot")
    a.db(0x00, 0x09, 0x12, 0x24, 0x48, 0x90, 0x00)
    a.lab("TblOct")
    a.db(0, 12, 24, 36, 48, 60, 72, 84, 24, 36, 48, 60, 72, 84, 96, 108)

    # Logarithmic linear-volume (0..127) -> YM2612 TL attenuation (0..127, 0.75 dB/step)
    a.lab("TblVolToTl")
    for v in range(128):
        if v == 0:
            tl = 127
        else:
            tl = min(127, max(0, int(round(-20.0 * math.log10(v / 127.0) / 0.75))))
        a.db(tl)

    # YM2612 F-numbers for C..C+1 (13 entries; Block 4 = C4..B4, A4=440 Hz, NTSC 7.670454 MHz)
    # Formula: f_out = f_clock * Fnum / (144 * 2^(21 - Block)) -> for Block 4, 2^(21-4) = 2^17!
    a.lab("TblFmFnum")
    for semi in range(13):
        hz = 261.625565 * (2.0 ** (semi / 12.0))
        fnum = int(round(hz * 144.0 * (2 ** 17) / 7670454.0))
        a.dw(fnum)

    # SN76489 PSG 10-bit periods for 109 notes (0..108; note 60 = C4 = 261.63 Hz; < A2 wrapped up an octave)
    a.lab("TblPsgPeriod")
    for n in range(109):
        hz = 261.625565 * (2.0 ** ((n - 60) / 12.0))
        while hz < 110.0:
            hz *= 2.0
        per = max(1, min(1023, int(round(3579545.0 / (32.0 * hz)))))
        a.dw(per)

    blob = a.finish()
    assert len(blob) < 0x1600, f"Z80 driver too large: {len(blob)} bytes (limit $1600)"
    return blob


if __name__ == "__main__":
    drv = build_z80_driver()
    print(f"Z80 driver assembled cleanly: {len(drv)} bytes (max $1600 = 5632)")
