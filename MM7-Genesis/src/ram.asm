; ---------------------------------------------------------------------------
; Genesis-only RAM. Lives in SNES WRAM $7E:BC00-E3FF, which MM7 never writes:
; measured with tools/mdrun -ramstat over boot + intro cutscene, the whole
; intro stage and boss, moves/deaths, and the opening of all 13 other stages.
; (The earlier choice, $7E:111A-19BF, turned out to hold cutscene objects.)
; SNES $7E:BC00 -> Genesis $FF3C00 (bank rotated by $8000).
; ---------------------------------------------------------------------------
GENRAM		equ	$FF3C00

; Note: GENRAM+$000..$02F (SNES $7E:BC00..$7E:BC2F) is left free for Shade Man's
; stage data DATA_809179[6] which expands up to $7E:BC1B.
TRAP_ADDR	equ	GENRAM+$1190	; long: SNES address of the unported routine reached
GEN_FRAME	equ	GENRAM+$1194	; long: Genesis vblank counter
GEN_PAD		equ	GENRAM+$1198	; word: pad 1 in SNES bit order
GEN_PAD2	equ	GENRAM+$119A	; word: pad 2
GEN_FLAGS	equ	GENRAM+$119C	; byte: bit0 = palette plan changed, bit1 = sprite table ready
GEN_LAST_AD	equ	GENRAM+$119D	; byte: last brightness ($AD) uploaded
TASK_SP68	equ	GENRAM+$11A0	; 7 longs: saved 68k SP per task slot ($11A0..$11BB)
GEN_LINEMAP	equ	GENRAM+$030	; 24 bytes: Genesis line for SNES BG pal 0-7, BG3 pal 0-7, OBJ pal 0-7
GEN_SLOTSRC	equ	GENRAM+$048	; 64 bytes: SNES CGRAM index shown in each Genesis color slot
GEN_SET		equ	GENRAM+$088	; long: GenSetTable record of the set last decompressed
GEN_WINDOW	equ	GENRAM+$08C	; word: VDP reg $92xx value for the BG3 window (0 = off)
GEN_QKDEST	equ	GENRAM+$4F4	; word: tilemap cache key, $FFFF = none (GenQCache)
GEN_QKA		equ	GENRAM+$4F6	; long
GEN_QKB		equ	GENRAM+$4FA	; long
GEN_PLAN	equ	GENRAM+$08E	; byte: active palette plan
GEN_BG3SC	equ	GENRAM+$08F	; byte: SNES $2109 (BG3 map base/size) shadow
; SNES hardware math registers, emulated in software (see helpers.asm)
HW_4202		equ	GENRAM+$090	; byte: WRMPYA
HW_4204		equ	GENRAM+$092	; word: WRDIVL/H dividend (big-endian here)
HW_4214		equ	GENRAM+$094	; word: RDDIV quotient (big-endian)
HW_4216		equ	GENRAM+$096	; word: RDMPY product / remainder (big-endian)
HW_211B		equ	GENRAM+$098	; word: M7A (written low then high)
HW_211B_LATCH	equ	GENRAM+$09A	; byte: 0 = next $211B write is the low byte
HW_2134		equ	GENRAM+$09C	; long: MPYL/M/H signed 24-bit product
; debugging
TRAP_PC		equ	GENRAM+$0A0	; long: stack pointer at a CPU exception
TRAP_ACCESS	equ	GENRAM+$0A4	; long: (unused)
TRAP_FRAME	equ	GENRAM+$0B0	; 16 bytes: exception stack frame
TRAP_REGS	equ	GENRAM+$0C0	; 60 bytes: d0-d7/a0-a6 at an exception
; sprites
GEN_FLICK	equ	GENRAM+$102	; byte: OAM entry GenSprites starts at (overflow flicker)
GEN_TILELINE	equ	GENRAM+$104	; long: active plan's BG tile -> line table (GenPlanTiles), 0 = none
GEN_OBJAREA	equ	GENRAM+$110	; must stay GEN_SPRHIST-$30 (GenSprites addresses it via a5)	; 8 words: on-screen 8x8 cells per SNES OBJ palette (last GenSprites pass)
GEN_OBJL1	equ	GENRAM+$120	; byte: SNES OBJ palette shown on Genesis line 1 ($FF = choose)
GEN_DYNOBJ	equ	GENRAM+$121	; byte: nonzero = dynamic sprite lines (GenObjDyn)
GEN_OBJTICK	equ	GENRAM+$122	; byte: GenObjDyn frame counter
GEN_SECTAB	equ	GENRAM+$124	; long: active plan's PlanSections table (tileplan.py), 0 = none
GEN_SECKEY	equ	GENRAM+$128	; byte: SNES $0B7E value whose slot sources are loaded ($FF = none)
GEN_SATCUR	equ	GENRAM+$12C	; long: sprite table buffer the interrupts use (front)
GEN_SATBACK	equ	GENRAM+$130	; long: buffer GenSprites fills next (back)
GEN_HSRC	equ	GENRAM+$134	; long: H-int: phase-2 entries source
GEN_HDST	equ	GENRAM+$138	; word: H-int: VRAM destination
GEN_HLEN	equ	GENRAM+$13A	; word: H-int: bytes (0 = no split this frame)
GEN_HLINE	equ	GENRAM+$13E	; word: H-int: split line
GEN_VSP		equ	GENRAM+$1C4	; long: interrupted SP (VInt)
GEN_BOX		equ	GENRAM+$1CC	; byte: stage text box shown (textbox.asm)
GEN_FONTTGT	equ	GENRAM+$1CD	; byte: 1 = font background white (box), 0 = clear
GEN_FONTCUR	equ	GENRAM+$1CE	; word: GenFontStep progress (BG3 LUT index, >= 256 done)
GEN_FONTTMP	equ	GENRAM+$1D0	; 32 bytes
GEN_OBJPIN	equ	GENRAM+$1F0	; byte: OBJ palettes the plan pins to a background line (HUD)
GEN_BOXTOP	equ	GENRAM+$1F1	; byte: first BG3 row shown in the text box (bubble top row)
GEN_BOXSRC	equ	GENRAM+$1F3	; byte: BG3 row the box was last composed from ($FF = force)
GEN_BOXDIRTY	equ	GENRAM+$1F4	; byte: BG3 rows 0-19 written since the last compose
GEN_HSP		equ	GENRAM+$1C8	; long: interrupted SP (HInt)
GEN_HSTACK	equ	GENRAM+$1700	; HInt stack top (GENRAM+$1680-$16FF; it needs ~70 bytes)
GEN_MAPBUF	equ	GENRAM+$1700	; 512 bytes: pre-converted tilemap DMA runs (GenVblPrepare)
MAPBUF_MAX	equ	512
GEN_VSTACK	equ	GENRAM+$1A00	; VInt stack top (GENRAM+$1900-$19FF; 256 bytes)
GEN_CRAMBUF	equ	GENRAM+$1600	; 128 bytes: Genesis colours for the next v-blank (GenPalPrepare)
GEN_PALREADY	equ	GENRAM+$1F5	; byte: GEN_CRAMBUF ready to upload
GEN_MMPAL	equ	GENRAM+$1FA	; byte: SNES OBJ palette of Mega Man (exact on line 0): 1, 0 in Auto's shop
GEN_LASTMATH	equ	GENRAM+$1F6	; long: last ($BD,$BE,$BF,$C0) uploaded for colour-math tint
; sprite table buffers (multiplexing): +0 n1.w (entries in table 1), +2 s0.w (first
; entry replaced mid-screen), +4 n2.w (phase-2 entries), +6 split line.w,
; +16 table 1 (80 * 8), +16+640 phase-2 entries (73 * 8: s0 >= 7)
; NOTE: Genesis-only RAM must stay below GENRAM+$2400 (SNES $7E:E000): MM7's
; $7E:E000 tilemap queue ($CD) uses the memory above.
GEN_SATBUF0	equ	GENRAM+$1A20
GEN_SATBUF1	equ	GENRAM+$1EF8	; ends at GENRAM+$23D0
GEN_BOXROWS	equ	GENRAM+$23D0	; long: dirty BG3 row bitmask (rows 0-19) for GenBoxCompose
GEN_VBLQN	equ	GENRAM+$23D4	; word: entries in GEN_VBLQ
GEN_MAPUSED	equ	GENRAM+$23D6	; word: bytes used in GEN_MAPBUF
GEN_OBJUSED	equ	GENRAM+$23D8	; word: bytes used in GEN_OBJBUF
GEN_VBLFLAGS	equ	GENRAM+$23DA	; byte: bit0=$0500, bit1=$0600, bit2=$E000 prepped
GEN_DISP_OFF	equ	GENRAM+$23DB	; byte: nonzero while VDP forced blank ($8134) is active
GEN_BOXWIN	equ	GENRAM+$23DC	; word: VDP reg $92xx prepared by GenWindowPrepare
GEN_BOXNEW	equ	GENRAM+$23DE	; byte: target BG3 source row prepared by GenWindowPrepare
GEN_PREPCB	equ	GENRAM+$23DF	; byte: W+$CB size already prepared by GenVblPrepare
GEN_PREPCC	equ	GENRAM+$23E0	; byte: W+$CC size already prepared by GenVblPrepare
GEN_PREPCD	equ	GENRAM+$23E2	; word: W+$CD/$CE size already prepared by GenVblPrepare
GEN_WATY	equ	GENRAM+$23E6	; word: water split line, 0 = whole screen, -1 = none (water.asm)
GEN_WATC	equ	GENRAM+$23E8	; word: water colour, halved (Genesis)
GEN_WATCL	equ	GENRAM+$23EA	; word: GEN_WATC the tinted copy was built with, -1 = stale
GEN_HON		equ	GENRAM+$23EC	; byte: H-int fires this frame (GenHIntArm)
GEN_HSTEP	equ	GENRAM+$23ED	; byte: fires done
GEN_WATDIRTY	equ	GENRAM+$23EE	; byte: CRAM holds tinted colours
GEN_WINCLR	equ	GENRAM+$23EF	; byte: GenWindow clears window rows 20-27 (lab -> weapon get)
GEN_HFIRE	equ	GENRAM+$23F0	; 4 * 4 bytes: line.w, reg 10 value.b, action.b
GEN_OBJ2USED	equ	GENRAM+$23E4	; word: bytes staged in GEN_SATBACK overflow buffer
SATB_N1		equ	0
SATB_S0		equ	2
SATB_N2		equ	4
SATB_H		equ	6
SATB_UP		equ	8	; byte: bit 0 = table 1 is in VRAM (GenSatDma)
SATB_T1		equ	16
SATB_T2		equ	16+640
GEN_OBJATTR	equ	GENRAM+$1000	; 128 words (256B): SNES OBJ attr (bits 7..1) -> Genesis $F800 bits
GEN_CRAMSRC	equ	GENRAM+$1100	; 64 words (128B): cached raw LE BGR555 per CRAM slot (GenPaletteSlots)
GEN_OAMEND	equ	GENRAM+$1180	; byte: last written OAM slot ($DC from CODE_C03DE9), 0 = full scan
; Fused sprite path (src/fuse.asm): CODE_C03D7B's object pass writes Genesis entries
; straight into GEN_SPRLIST. The list is kept until the next build: a tick without a
; build reuses it (the SNES pipeline re-decoded the unchanged OAM).
GEN_FPTR	equ	GENRAM+$11C0	; long: next GEN_SPRLIST entry the object pass writes
GEN_FBUILD	equ	GENRAM+$11C4	; byte: nonzero = CODE_C03D7B built a list this tick
GEN_FDROP	equ	GENRAM+$11C5	; byte: nonzero = the object pass dropped entries (list full)
GEN_OAMDIRTY	equ	GENRAM+$11C6	; byte: SNES OAM written outside a fused build (CODE_C03A25 etc.)
GEN_OAMCLEAN	equ	GENRAM+$11C7	; byte: nonzero = OAM slots $18-$7F all hidden (Y = $E0)
GEN_FLMAP	equ	GENRAM+$11C8	; 8 bytes: GEN_LINEMAP+16 when the list was started
GEN_FCORR	equ	GENRAM+$11D0	; word: drawn pieces minus list entries (splits, x = -16)
GEN_FHUD	equ	GENRAM+$11DA	; word: list index of the HUD entries (ring start before flicker)
GEN_FTMOFF	equ	GENRAM+$11DC	; byte: OBJ layer was off last tick (no area tally, as the SNES path)
GEN_FMPEND	equ	GENRAM+$11DD	; byte: the object pass has not reached OAM slot GEN_FLICK yet
GEN_FSLOT	equ	GENRAM+$11DE	; word: OAM slot ($DC) of the entry GenFuseOamEntry is given
GEN_FMARK	equ	GENRAM+$11F0	; long: list entry of OAM slot GEN_FLICK (ring start: flicker)
GEN_FMADDR	equ	GENRAM+$11F4	; long: OAM address of slot GEN_FLICK while the decode looks for it
GEN_OBJAREAP	equ	GENRAM+$11E0	; 8 words: previous tick's GEN_OBJAREA (what GenObjDyn reads)
; stacks & v-blank DMA queue
TASK_STACK_SIZE	equ	256
TASK_STACKS	equ	GENRAM+$500	; 7 task stacks, GENRAM+$500-$BFF
GEN_BG3SHADOW	equ	GENRAM+$C00	; 640 bytes: 20x32 SNES BG3 tile bytes (GENRAM+$C00-$E7F)
MAIN_STACK_TOP	equ	GENRAM+$1000	; scheduler / boot stack, GENRAM+$E80-$FFF (384 bytes)
GEN_VBLQ	equ	WRAM7E+$7F00	; $7E:FF00-$FFBF (unused): 24 * 8 bytes v-blank DMA cmds
VBLQ_MAX	equ	24
GEN_SPRLIST	equ	GENRAM+$1200	; 128 * 8 bytes: Genesis sprites built from OAM (GenSprites)
GEN_OBJFIXT	equ	SRAM7F+$FBA8	; long: plan's fixed sprite line 1 table (objfix.asm), 0 = dynamic
GEN_OBJFIX	equ	SRAM7F+$FBAC	; long: current section's 16 fixed colours, 0 = none
GEN_FMERGE	equ	SRAM7F+$FBB2	; word: 16x16 pairs merged by the current GenMetaWalkF call (GenFMerge)
GEN_BOXUP	equ	SRAM7F+$FBB7	; byte: dialogue box at the top (rows 0-7, Auto's shop), else rows 20-27
GEN_OBJBAKE	equ	SRAM7F+$FBB8	; long: plan's baked sprite tile table (objbake.asm), 0 = none
; Sprite reuse cache (src/fastmeta.asm GenMetaWalkF_rc), $7F:C800-$DFFF: the SNES never
; touches it (all 14 stages x checkpoints, 6,720 snapshots; no literal reference in the
; disassembly or the port; $7F:C000-$C7FF is the SNES's 2 KB table buffer).
RC_W		equ	SRAM7F+$C800	; long: write pointer in the current region
RC_P		equ	SRAM7F+$C804	; long: cursor in the previous region
RC_PE		equ	SRAM7F+$C808	; long: end of the previous region's records
RC_WE		equ	SRAM7F+$C80C	; long: end of the current region
RC_BASE		equ	SRAM7F+$C810	; long: current region (RC_R0 or RC_R1)
RC_KEY0		equ	SRAM7F+$C814	; long: this call's piece list
RC_KEY3		equ	SRAM7F+$C818	; long: base Y + 16, ($17 & $3E) | mode
RC_OK		equ	SRAM7F+$C81C	; byte: $5A = records valid
RC_TRY		equ	SRAM7F+$C81D	; byte: this call missed and may be recorded
RC_NOSP		equ	SRAM7F+$C81E	; byte: this call split or dropped a piece
RC_D5		equ	SRAM7F+$C81F	; byte: $15 at the call (debug)
RC_R0		equ	SRAM7F+$C820	; region 0 ($C820-$D40F)
RC_R0E		equ	SRAM7F+$D410
RC_R1		equ	SRAM7F+$D410	; region 1 ($D410-$DEFF)
RC_R1E		equ	SRAM7F+$DF00
GEN_CRAMNRM	equ	SRAM7F+$DF00	; 128 bytes: colours last uploaded in v-blank (water.asm)
GEN_CRAMWAT	equ	SRAM7F+$DF80	; 128 bytes: the same, tinted by the water (water.asm)
GEN_OBJBUF	equ	SRAM7F+$FBC0	; $7F:FBC0-$FFBF (unused): 1024-byte OBJ DMA staging buffer
OBJBUF_MAX	equ	1024
SPRLIST_MAX	equ	128
GEN_DMADBG	equ	GENRAM+$1A10	; debug: count.l, last src.l, last dst.w, last len.w, max len.w
