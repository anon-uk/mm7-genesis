; ---------------------------------------------------------------------------
; Genesis video layer: VDP init, the NMI port (CODE_C001AD) and the trap screen.
; Game code fills the SNES shadow buffers; VInt turns them into VDP work.
; ---------------------------------------------------------------------------

; VRAM layout
VRAM_PLANE_A	equ	$C000		; BG1
VRAM_WINDOW	equ	$D000		; BG3 (HUD/text), later
VRAM_PLANE_B	equ	$E000		; BG2
VRAM_SAT	equ	$F800
VRAM_HSCROLL	equ	$FC00

VdpInit:
	lea	(VDP_CTRL).l, a0
	tst.w	(a0)				; clear pending control write
	lea	VdpInit_regs(pc), a1
	moveq	#(VdpInit_regs_end-VdpInit_regs)/2-1, d0
VdpInit_r:	move.w	(a1)+, (a0)
	dbf	d0, VdpInit_r
	VRAM_W	$0000				; clear VRAM
	lea	(VDP_DATA).l, a1
	move.w	#$8000-1, d0
VdpInit_v:	move.w	#0, (a1)
	dbf	d0, VdpInit_v
	CRAM_W	$0000
	moveq	#64-1, d0
VdpInit_c:	move.w	#0, (a1)
	dbf	d0, VdpInit_c
	VSRAM_W	$0000
	moveq	#40-1, d0
VdpInit_s:	move.w	#0, (a1)
	dbf	d0, VdpInit_s
	VRAM_W	$DE00				; MARGIN_TILE: 16 tiles of color 15 (off-screen window rows 28-31)
	move.w	#16*16-1, d0
VdpInit_m:	move.w	#$FFFF, (a1)
	dbf	d0, VdpInit_m
	VRAM_W	$D8E0				; BOX_TL_TILE: dialogue box top-left corner
	lea	GenBoxBorderTiles(pc), a0
	moveq	#16-1, d0
VdpInit_btl:	move.w	(a0)+, (a1)
	dbf	d0, VdpInit_btl
	VRAM_W	$D960				; BOX_TOP_TILE: dialogue box horizontal edge
	moveq	#16-1, d0
VdpInit_btop:	move.w	(a0)+, (a1)
	dbf	d0, VdpInit_btop
	VRAM_W	$D9E0				; BOX_LEFT_TILE: dialogue box vertical edge
	moveq	#16-1, d0
VdpInit_blft:	move.w	(a0)+, (a1)
	dbf	d0, VdpInit_blft
	bra	GenWindowMargin

; 3 8x8 4bpp tiles (line 3: F=black border, 1=dark inner accent, E=white fill)
GenBoxBorderTiles:
	; BOX_TL_TILE (rounded outer black + inner dark accent + white interior)
	dc.l	$EEEEEEEE, $EEFFFFFF, $EFF11111, $EF1EEEEE
	dc.l	$EF1EEEEE, $EF1EEEEE, $EF1EEEEE, $EF1EEEEE
	; BOX_TOP_TILE
	dc.l	$EEEEEEEE, $FFFFFFFF, $11111111, $EEEEEEEE
	dc.l	$EEEEEEEE, $EEEEEEEE, $EEEEEEEE, $EEEEEEEE
	; BOX_LEFT_TILE
	dc.l	$EF1EEEEE, $EF1EEEEE, $EF1EEEEE, $EF1EEEEE
	dc.l	$EF1EEEEE, $EF1EEEEE, $EF1EEEEE, $EF1EEEEE

; Left side margin: window plane columns 0-3 (shown on every line by VDP reg
; $9102) hold black high-priority tiles. The right margin is sprites (GenMarginSat).
GenWindowMargin:
	movem.l	d0-d3/a1, -(sp)
	lea	(VDP_DATA).l, a1
	move.w	#$8F80, (VDP_CTRL).l		; auto-inc 128 bytes (1 row down)
	move.l	#$40000000|((VRAM_WINDOW&$3FFF)<<16)|(VRAM_WINDOW>>14), d0
	move.w	#$E000|MARGIN_TILE, d3
	moveq	#4-1, d2			; 4 columns
GenWindowMargin_c:
	move.l	d0, (VDP_CTRL).l
	moveq	#7-1, d1			; 28 visible rows (0..27, preserves MARGIN_TILE at rows 28..31)
GenWindowMargin_r:
	move.w	d3, (a1)
	move.w	d3, (a1)
	move.w	d3, (a1)
	move.w	d3, (a1)
	dbf	d1, GenWindowMargin_r
	addi.l	#2<<16, d0			; next column
	dbf	d2, GenWindowMargin_c
	move.w	#$8F02, (VDP_CTRL).l
	movem.l	(sp)+, d0-d3/a1
	rts
VdpInit_regs:	dc.w	$8004, $8104, $8230, $8334, $8407, $857C, $8700, $8AFF
	dc.w	$8B00, $8C81, $8D3F, $8F02, $9001, $9100, $9200
VdpInit_regs_end:

GenRamInit:
	clr.l	(TRAP_ADDR).l
	clr.l	(GEN_FRAME).l
	clr.l	(GEN_PAD).l
	clr.b	(GEN_FLAGS).l
	st.b	(GEN_LAST_AD).l
	move.b	#$09, (GEN_BG3SC).l		; CODE_C039C7 default: 64x32 at $0800
	move.l	#GEN_SATBUF0, (GEN_SATCUR).l	; sprite tables (GenSprPartition)
	move.l	#GEN_SATBUF1, (GEN_SATBACK).l
	clr.w	(GEN_SATBUF0+SATB_N1).l
	clr.w	(GEN_SATBUF0+SATB_N2).l
	sf	(GEN_SATBUF0+SATB_UP).l
	sf	(GEN_SATBUF1+SATB_UP).l
	clr.w	(GEN_HLEN).l
	st	(GEN_OAMDIRTY).l		; fused path: decode OAM until the first build
	clr.b	(GEN_OAMCLEAN).l
	clr.b	(GEN_FBUILD).l
	clr.b	(GEN_FTMOFF).l
	clr.w	(GEN_FCOUNT).l
	clr.w	(GEN_FHUD).l
	move.l	#GEN_SPRLIST, (GEN_FMARK).l
	bsr	GenRecolorInit
	clr.b	(GEN_BOX).l
	clr.b	(GEN_FONTTGT).l
	move.w	#$FFFF, (GEN_FONTCUR).l
	clr.l	(GEN_BOXROWS).l
	bsr	GenBg3ShadowClr
	clr.w	(GEN_VBLQN).l
	clr.b	(GEN_VBLFLAGS).l
	st.b	(GEN_DISP_OFF).l		; VdpInit leaves display blanked
	move.w	#$9200, (GEN_BOXWIN).l
	clr.l	(GEN_LASTMATH).l
	clr.b	(GEN_OAMEND).l
	bsr	GenCramCacheInv
	jsr	GenQCacheInv
	moveq	#PLAN_DEFAULT, d0
	bra	GenSetPlan

; ---------------------------------------------------------------------------
; V-blank: port of the NMI handler CODE_C001AD
; ---------------------------------------------------------------------------
VInt:
	move.l	sp, (GEN_VSP).l			; own stack: task stacks are only 256 bytes
	lea	(GEN_VSTACK).l, sp
	movem.l	d0-d7/a0-a6, -(sp)
	if DEBUG
	jsr	DbgWatch			; debug build: hang watchdog
	endif
	lea	(VDP_CTRL).l, a6
	addq.l	#1, (GEN_FRAME).l
	addq.b	#1, (W+$D3).w			; INC $D3
	; CODE_C0048D: the line-223 IRQ clears $D5 before every NMI while $D7 = 0
	tst.b	(W+$D7).w
	bne.s	VInt_noirq
	clr.b	(W+$D5).w
VInt_noirq:
	bsr	GenSatDma			; every frame, lag frames too: the H-int overwrote
						; part of the table (double-buffered, always complete)
	bclr	#2, (GEN_FLAGS).l		; Genesis: lag-frame flag for GenReadPads
	move.b	(W+$D4).w, d0
	or.b	(W+$D5).w, d0
	beq.s	VInt_frame
	bset	#2, (GEN_FLAGS).l		; main loop still busy: lag frame
	bra	CODE_C0040A
VInt_frame:
; CODE_C001E4: the main loop finished a frame; apply its buffers
	st.b	(W+$CF).w
	tst.b	(W+$AD).w			; forced blank requested: blank now so tilemap
	bpl.s	VInt_frame_on			; clears / bulk loads run at full DMA speed
	move.w	#$8134, (a6)
	st.b	(GEN_DISP_OFF).l
VInt_frame_on:
	tst.b	(GEN_DISP_OFF).l		; blanked: bulk loads may write the planes
	beq.s	VInt_frame_qc
	jsr	GenQCacheInv
VInt_frame_qc:
	bsr	GenPalUpload			; CRAM DMA of colours prepared by GenPalPrepare
	clr.b	(W+$C9).w
	bsr	GenScroll			; $AE-$B9 -> plane scroll
	; $BA-$C8 (layers, color math, windows, mode): applied per effect, later
	bsr	GenTilemapClears		; $CA (VDP DMA fill)
	bsr	GenVblExec			; $0500/$0600/$7E:E000 prepped DMAs (or fallback)
	bsr	GenWindow			; BG3 -> window plane + dirty text-box rows
	bsr	GenRecolorQueue			; recolored sprite tiles (budget-guarded)
	bsr	GenFontStep			; text box font background (budget-guarded)
	bsr	GenHdmaTable			; $0920 table -> $C7 (RAM parity)
	clr.b	(W+$CF).w
	clr.b	(W+$D0).w
CODE_C0040A:
	bsr	GenWaterVbl			; water palette split (water.asm)
	; $AD = SNES $2100: bit 7 forced blank, bits 0-3 brightness
	move.b	(W+$AD).w, d0
	move.w	#$8174, d1			; display on
	tst.b	d0
	smi	(GEN_DISP_OFF).l
	bpl.s	CODE_C0040A_on
	move.w	#$8134, d1			; forced blank
CODE_C0040A_on:	move.w	d1, (a6)
CODE_C0040A_samebright:				; (brightness changes: GenPalPrepare)
	st.b	(W+$D4).w
	st.b	(W+$D5).w
	bsr	GenReadPads			; joypad -> $A1-$AC exactly like the SNES code
	movem.l	(sp)+, d0-d7/a0-a6
	movea.l	(GEN_VSP).l, sp
	rte
; H-int: mid-screen sprite entries (GenSprPartition / GenSatDma) and the water
; palette split (water.asm). GenHIntArm lists the fires: line.w, reg 10.b,
; action.b (bit 0 = sprite entries, bit 1 = water colours).
HInt:
	tst.b	(GEN_HON).l
	beq	HInt_x
	move.l	sp, (GEN_HSP).l
	lea	(GEN_HSTACK).l, sp
	movem.l	d0-d7/a0-a6, -(sp)
	moveq	#0, d0				; only at the split line, in the display: an
	move.b	(VDP_CTRL+4).l, d0		; interrupt left pending is taken as soon as
	cmpi.w	#224, d0			; v-blank enables it; ignore that one (the
	bhs	HInt_r				; counter fires again at the right line)
	addq.w	#2, d0
	moveq	#0, d1
	move.b	(GEN_HSTEP).l, d1
	cmp.b	(GEN_HON).l, d1
	bhs	HInt_r				; all fires done
	lea	(GEN_HFIRE).l, a0
	lsl.w	#2, d1
	adda.w	d1, a0
	cmp.w	(a0), d0
	blo	HInt_r				; early: wait for the right line
	addq.b	#1, (GEN_HSTEP).l
	move.b	d0, (GENRAM+$13C).l		; debug: line it ran at (+2)
	move.w	#$8A00, d0
	move.b	2(a0), d0
	move.w	d0, (VDP_CTRL).l		; interval after the next fire
	move.b	3(a0), d7
	btst	#1, d7
	beq.s	HInt_nw
	jsr	GenWaterHint
HInt_nw:
	btst	#0, d7
	beq	HInt_r
	tst.w	(GEN_HLEN).l
	beq	HInt_r
	movea.l	(GEN_HSRC).l, a0
	move.w	(GEN_HDST).l, d0
	move.w	(GEN_HLEN).l, d4
	bsr	GenDma
	clr.w	(GEN_HLEN).l
HInt_r:	movem.l	(sp)+, d0-d7/a0-a6
	movea.l	(GEN_HSP).l, sp
HInt_x:	rte

; ---------------------------------------------------------------------------
; Joypad. Genesis 6-button pad -> SNES pad bits (B Y Sel St U D L R | A X L R)
; C=B(jump) B=Y(shoot) A=A Y=X X=L Z=R Mode=Select. SNES word: high byte first
; ---------------------------------------------------------------------------
GenReadPads:
	lea	($A10003).l, a0
	bsr	ReadPad6
	move.w	d0, (GEN_PAD).l
	; CODE_C0041D-C00435: $A3 = old $A1, $A1 = new (zeroed if low nibble set),
	; $A5 = newly pressed
	move.b	(W+$A1).w, d1			; old $A1 (odd address: byte moves)
	move.b	(W+$A2).w, d3
	move.b	d1, (W+$A3).w
	move.b	d3, (W+$A4).w
	move.w	d0, d4				; d0 = SNES $4218 value (hi byte = B Y Sl St U D L R)
	andi.w	#$000F, d4
	beq.s	GenReadPads_ok1
	moveq	#0, d0
GenReadPads_ok1:	move.b	d0, (W+$A1).w			; little-endian store
	ror.w	#8, d0
	move.b	d0, (W+$A2).w
	rol.w	#8, d0
	lsl.w	#8, d3				; old value word
	move.b	d1, d3
	eor.w	d0, d3
	and.w	d0, d3
	btst	#2, (GEN_FLAGS).l		; Genesis: in a lag frame, keep earlier
	beq.s	GenReadPads_edges		; presses until the game has seen them
	or.b	(W+$A5).w, d3
	ror.w	#8, d3
	or.b	(W+$A6).w, d3
	rol.w	#8, d3
GenReadPads_edges:
	move.b	d3, (W+$A5).w
	ror.w	#8, d3
	move.b	d3, (W+$A6).w
	; pad 2 ($A7-$AC): not connected yet
	clr.b	(W+$A7).w
	clr.b	(W+$A8).w
	clr.b	(W+$AB).w
	clr.b	(W+$AC).w
	rts

; Read a 6-button (or 3-button) pad at data port a0. Returns d0 = SNES layout.
ReadPad6:
	lea	6(a0), a1			; control port
	move.b	#$40, (a1)
	move.b	#$40, (a0)
	nop
	nop
	move.b	(a0), d1			; TH=1: ? 1 C B R L D U
	move.b	#$00, (a0)
	nop
	nop
	move.b	(a0), d2			; TH=0: ? 0 St A 0 0 D U
	move.b	#$40, (a0)
	move.b	#$00, (a0)
	move.b	#$40, (a0)
	move.b	#$00, (a0)
	nop
	nop
	move.b	(a0), d5			; 3rd low: 0000 on 6-button
	move.b	#$40, (a0)
	nop
	nop
	move.b	(a0), d6			; ? 1 0 0 Mode X Y Z (6-button only)
	move.b	#$00, (a0)
	move.b	#$40, (a0)
	not.b	d1
	not.b	d2
	not.b	d6
	moveq	#0, d0
	; d-pad: SNES bits U=11 D=10 L=9 R=8
	btst	#0, d1
	beq.s	ReadPad6_nu
	bset	#11, d0
ReadPad6_nu:	btst	#1, d1
	beq.s	ReadPad6_nd
	bset	#10, d0
ReadPad6_nd:	btst	#2, d1
	beq.s	ReadPad6_nl
	bset	#9, d0
ReadPad6_nl:	btst	#3, d1
	beq.s	ReadPad6_nr
	bset	#8, d0
ReadPad6_nr:	btst	#4, d1				; B -> SNES Y (bit 14)
	beq.s	ReadPad6_nb
	bset	#14, d0
ReadPad6_nb:	btst	#5, d1				; C -> SNES B (bit 15)
	beq.s	ReadPad6_nc
	bset	#15, d0
ReadPad6_nc:	btst	#4, d2				; A -> SNES A (bit 7)
	beq.s	ReadPad6_na
	bset	#7, d0
ReadPad6_na:	btst	#5, d2				; Start -> bit 12
	beq.s	ReadPad6_ns
	bset	#12, d0
ReadPad6_ns:	andi.b	#$0F, d5			; 6-button pads read 0000 here
	bne.s	ReadPad6_done
	btst	#2, d6				; X -> SNES L (bit 5)
	beq.s	ReadPad6_nx
	bset	#5, d0
ReadPad6_nx:	btst	#1, d6				; Y -> SNES X (bit 6)
	beq.s	ReadPad6_ny
	bset	#6, d0
ReadPad6_ny:	btst	#0, d6				; Z -> SNES R (bit 4)
	beq.s	ReadPad6_nz
	bset	#4, d0
ReadPad6_nz:	btst	#3, d6				; Mode -> Select (bit 13)
	beq.s	ReadPad6_done
	bset	#13, d0
ReadPad6_done:	rts

; ---------------------------------------------------------------------------
; Palette: SNES CGRAM mirror ($0300, 256 BGR555 words, little-endian) -> CRAM.
; Line L shows SNES palette GenPalMap[L] (0-7 BG, 8-15 OBJ). The per-screen
; palette plan replaces this table later. Brightness ($AD & 15) scales colors.
; ---------------------------------------------------------------------------
GenPalette:
	move.b	(W+$AD).w, d7
	andi.w	#$0F, d7
	move.b	d7, (GEN_LAST_AD).l
	lsl.w	#3, d7				; row in BrightTab (8 entries)
	lea	BrightTab(pc), a2
	adda.w	d7, a2
	CRAM_W	$0000
	lea	(VDP_DATA).l, a1
	lea	GenPalMap(pc), a3
	moveq	#4-1, d6
GenPalette_line:	moveq	#0, d0
	move.b	(a3)+, d0
	lsl.w	#5, d0				; 16 colors * 2 bytes
	lea	(W+$0300).w, a0
	adda.w	d0, a0
	moveq	#16-1, d5
GenPalette_col:	move.b	(a0)+, d0			; little-endian BGR555
	move.b	(a0)+, d1
	lsl.w	#8, d1
	move.b	d0, d1				; d1 = 0bbbbbgg gggrrrrr
	move.w	d1, d2
	lsr.w	#2, d2
	andi.w	#7, d2				; r3
	move.b	(a2,d2.w), d2
	add.w	d2, d2
	move.w	d1, d3
	lsr.w	#7, d3
	andi.w	#7, d3				; g3
	move.b	(a2,d3.w), d3
	lsl.w	#5, d3
	or.w	d3, d2
	lsr.w	#8, d1
	lsr.w	#4, d1
	andi.w	#7, d1				; b3
	move.b	(a2,d1.w), d1
	lsl.w	#8, d1
	add.w	d1, d1
	or.w	d1, d2
	move.w	d2, (a1)
	dbf	d5, GenPalette_col
	dbf	d6, GenPalette_line
	rts

; BrightTab[b][c] = c * (b+1) / 16, for SNES master brightness b
BrightTab:
	dc.b	0,0,0,0,0,0,0,0
	dc.b	0,0,0,0,0,0,0,0
	dc.b	0,0,0,0,0,0,1,1
	dc.b	0,0,0,0,1,1,1,1
	dc.b	0,0,0,1,1,1,1,2
	dc.b	0,0,0,1,1,1,2,2
	dc.b	0,0,1,1,1,2,2,3
	dc.b	0,0,1,1,2,2,3,3
	dc.b	0,0,1,1,2,3,3,4
	dc.b	0,0,1,2,2,3,4,4
	dc.b	0,0,1,2,3,3,4,5
	dc.b	0,0,1,2,3,4,4,5
	dc.b	0,0,1,2,3,4,5,6
	dc.b	0,0,1,2,3,4,5,6
	dc.b	0,1,1,2,3,4,5,6
	dc.b	0,1,2,3,4,5,6,7

GenPalMap:
	dc.b	0, 1, 2, 3
	even

; ---------------------------------------------------------------------------
; Scroll: BG1 -> plane A, BG2 -> plane B. Playfield starts 32 px in (H40).
; When HDMA channel 0 targets $210F (BG2HOFS) from bank $7F (e.g. Cloud Man
; 6-band sky parallax at $7F:C000), switch to $8B02 per-8px-cell H-scroll.
; ---------------------------------------------------------------------------
GenScroll:
	lea	(VDP_DATA).l, a1
	cmpi.b	#4, (W+$DF).w			; stage select / boss intro (GenScroll4)
	beq	GenScroll4
	; Layer off on the SNES (TM $BA): the Genesis can't disable a plane, so on
	; non-stage mode-1 screens such as Dr. Light's lab (TM $16: BG1 off, BG2 lab) and the weapon get screen (TM $15:
	; BG2 off, BG1 portrait) the hidden plane shows the other plane's map with the
	; same scroll: identical pixels drawn twice. Its own map stays in VRAM.
	moveq	#0, d4				; 0 both, 1 hide A (BG1), 2 hide B (BG2)
	move.w	#$8230, d0			; plane A map $C000
	move.w	#$8407, d1			; plane B map $E000
	bsr	GenShadeMode			; Shade Man overlay: plane B shows A (water.asm)
	beq.s	GenScroll_hb
	cmpi.b	#6, (W+$DF).w			; game mode, not a stage (stages keep the
	bne.s	GenScroll_tm			; sprite recolour of GEN_DYNOBJ), BG mode 1
	cmpi.b	#PLAN_LAB, (GEN_PLAN).l		; (the lab plans are dynamic-sprite ones)
	beq.s	GenScroll_md
	cmpi.b	#PLAN_WGET, (GEN_PLAN).l
	beq.s	GenScroll_md
	tst.b	(GEN_DYNOBJ).l
	bne.s	GenScroll_tm
GenScroll_md:
	moveq	#7, d2
	and.b	(W+$C6).w, d2
	subq.b	#1, d2
	bne.s	GenScroll_tm
	moveq	#3, d2
	and.b	(W+$BA).w, d2
	subq.b	#1, d2
	beq.s	GenScroll_hb			; BG1 alone
	subq.b	#1, d2
	bne.s	GenScroll_tm
	moveq	#1, d4				; BG2 alone: A shows B's map
	move.w	#$8238, d0
	bra.s	GenScroll_tm
GenScroll_hb:
	moveq	#2, d4				; B shows A's map
	move.w	#$8406, d1
GenScroll_tm:
	move.w	d0, (a6)
	move.w	d1, (a6)
	tst.b	d4
	bne	GenScroll_flat
	btst	#0, (W+$C7).w			; HDMA channel 0 enabled?
	beq	GenScroll_flat
	cmpi.b	#$0F, (W+$0922).w		; target = $210F (BG2HOFS)?
	bne	GenScroll_flat
	cmpi.b	#$7F, (W+$0925).w		; source bank = $7F?
	bne	GenScroll_flat
	; ---- Per-8px-cell H-scroll ($8B02): 28 rows * 32-byte stride ----
	move.w	#$8B02, (a6)
	move.w	#$8F20, (a6)			; auto-inc 32 bytes (next cell row)
	move.l	#$7C000003, (a6)		; Plane A H-scroll at $FC00
	LDW	(W+$AE).w, d0
	neg.w	d0
	addi.w	#32, d0
	moveq	#28-1, d1
GenScroll_pa:
	move.w	d0, (a1)
	dbf	d1, GenScroll_pa
	move.l	#$7C020003, (a6)		; Plane B H-scroll at $FC02
	moveq	#0, d0
	move.b	(W+$0924).w, d0
	lsl.w	#8, d0
	move.b	(W+$0923).w, d0
	lea	(SRAM7F).l, a0
	adda.l	d0, a0				; active HDMA table in $7F
	moveq	#0, d2				; remaining scanlines in current entry
	moveq	#0, d3				; current scroll value
	moveq	#28-1, d1			; 28 cell rows (y = 0, 8, ..., 216)
GenScroll_pb:
	tst.w	d2
	bgt.s	GenScroll_pbw
GenScroll_pbn:
	moveq	#0, d2
	move.b	(a0)+, d2			; HDMA line count (0 = end)
	beq.s	GenScroll_pbw
	andi.w	#$7F, d2			; strip repeat bit if any
	move.b	1(a0), d3
	lsl.w	#8, d3
	move.b	(a0), d3
	addq.l	#2, a0
	neg.w	d3
	addi.w	#32, d3
GenScroll_pbw:
	move.w	d3, (a1)
	subq.w	#8, d2
	bge.s	GenScroll_pbd
	; crossed entry boundary mid-cell: advance past any short entries
GenScroll_pba:
	moveq	#0, d0
	move.b	(a0)+, d0
	beq.s	GenScroll_pbd
	andi.w	#$7F, d0
	move.b	1(a0), d3
	lsl.w	#8, d3
	move.b	(a0), d3
	addq.l	#2, a0
	neg.w	d3
	addi.w	#32, d3
	add.w	d0, d2
	bmi.s	GenScroll_pba
GenScroll_pbd:
	dbf	d1, GenScroll_pb
	move.w	#$8F02, (a6)			; restore auto-inc 2
	bra.s	GenScroll_v
GenScroll_flat:
	move.w	#$8B00, (a6)			; full-screen H-scroll
	move.l	#$7C000003, (a6)		; hscroll table at $FC00
	LDW	(W+$AE).w, d0
	neg.w	d0
	addi.w	#32, d0
	LDW	(W+$B2).w, d1
	neg.w	d1
	addi.w	#32, d1
	cmpi.b	#1, d4
	bne.s	GenScroll_fh2
	move.w	d1, d0				; A hidden: B's scroll
GenScroll_fh2:
	cmpi.b	#2, d4
	bne.s	GenScroll_fh
	move.w	d0, d1				; B hidden: A's scroll
GenScroll_fh:
	move.w	d0, (a1)
	move.w	d1, (a1)
	move.l	#$40000010, (a6)
	LDW	(W+$B0).w, d0
	addq.w	#1, d0				; SNES shows line V+1 at the top
	LDW	(W+$B4).w, d1
	addq.w	#1, d1
	cmpi.b	#1, d4
	bne.s	GenScroll_fv2
	move.w	d1, d0
GenScroll_fv2:
	cmpi.b	#2, d4
	bne.s	GenScroll_fv
	move.w	d0, d1
GenScroll_fv:
	move.w	d0, (a1)
	move.w	d1, (a1)
	rts
GenScroll_v:
	move.l	#$40000010, (a6)
	LDW	(W+$B0).w, d0
	addq.w	#1, d0				; SNES shows line V+1 at the top
	move.w	d0, (a1)
	LDW	(W+$B4).w, d0
	addq.w	#1, d0
	move.w	d0, (a1)
	rts

; ---------------------------------------------------------------------------
; Game mode 4 (stage select, boss intro): mode-1 BG1 + BG2 with
; - BG1 off on the SNES (Wave 1): plane A shows plane B's map with B's scroll.
; - BG2 map 32x64 (GEN_FLAGS bit 6, set where unit159 skips $2108 = $5A): the
;   lower 32x32 screen sits in plane B columns 32-63 (GenMapAddr's 64x32 layout),
;   so the screen V scroll selects (H & 255) + 256.
; - HDMA in the $0920 slots (CODE_C003AB): BG1HOFS from a RAM table (mode $02,
;   the boss intro band sliding in) and BG2HOFS through the indirect ROM table
;   DATA_809365 (mode $42, the starfield bands) become per-line H-scroll ($8B03).
; Render only. Keeps a6 (VDP control); a1 = VDP data.
; ---------------------------------------------------------------------------
GenScroll4:
	movem.l	d5-d7/a2-a3, -(sp)
	move.w	#$8230, d0			; plane A map $C000
	moveq	#0, d4
	btst	#0, (W+$BA).w
	bne.s	GenScroll4_a
	move.w	#$8238, d0			; BG1 off: A shows B's map
	moveq	#1, d4
GenScroll4_a:	move.w	d0, (a6)
	move.w	#$8407, (a6)
	LDW	(W+$B4).w, d0			; BG2 V
	moveq	#0, d7				; d7 = BG2 H offset for a 32x64 map
	btst	#6, (GEN_FLAGS).l
	beq.s	GenScroll4_v
	btst	#8, d0
	beq.s	GenScroll4_v
	move.w	#256, d7
GenScroll4_v:	move.l	#$40000010, (a6)		; V scroll (SNES shows line V+1 at the top)
	addq.w	#1, d0
	move.w	d0, d1
	tst.b	d4
	bne.s	GenScroll4_va
	LDW	(W+$B0).w, d1
	addq.w	#1, d1
GenScroll4_va:	move.w	d1, (a1)
	move.w	d0, (a1)
	; HDMA streams: a2/d5 = BG1 (table, lines left), a3/d6 = BG2
	suba.l	a2, a2
	suba.l	a3, a3
	lea	(W+$0920).w, a0		; slot flags, not $C7: the NMI enables a new
					; slot (and copies $098A -> $094A) before the frame shows
	moveq	#6-1, d1
GenScroll4_sl:	tst.b	(a0)
	beq.s	GenScroll4_sn
	cmpi.b	#$02, 1(a0)			; direct, 2 writes, BG1HOFS, bank $00 table
	bne.s	GenScroll4_s2
	cmpi.b	#$0D, 2(a0)
	bne.s	GenScroll4_sn
	tst.b	5(a0)
	bne.s	GenScroll4_sn
	moveq	#0, d0
	move.b	4(a0), d0
	lsl.w	#8, d0
	move.b	3(a0), d0
	cmpi.w	#$1F00, d0
	bhs.s	GenScroll4_sn
	cmpi.w	#$094A, d0			; the band table: its source (CODE_C003AB copies it)
	bne.s	GenScroll4_s0
	move.w	#$098A, d0
GenScroll4_s0:	lea	(W).w, a2
	adda.w	d0, a2
	bra.s	GenScroll4_sn
GenScroll4_s2:	cmpi.b	#$42, 1(a0)			; indirect BG2HOFS via DATA_809365
	bne.s	GenScroll4_sn
	cmpi.b	#$0F, 2(a0)
	bne.s	GenScroll4_sn
	cmpi.b	#$65, 3(a0)
	bne.s	GenScroll4_sn
	cmpi.b	#$93, 4(a0)
	bne.s	GenScroll4_sn
	lea	GenStarHdma(pc), a3
GenScroll4_sn:	addq.w	#7, a0
	dbf	d1, GenScroll4_sl
	move.l	a2, d0
	bne.s	GenScroll4_pl
	move.l	a3, d0
	beq	GenScroll4_flat
GenScroll4_pl:
	; per-line H-scroll: 224 lines of (A, B) at $FC00
	move.w	#$8B03, (a6)
	move.w	#$8F02, (a6)
	move.l	#$7C000003, (a6)
	LDW	(W+$AE).w, d2			; BG1 H (CPU value, kept where no HDMA)
	LDW	(W+$B2).w, d3			; BG2 H
	moveq	#0, d5
	moveq	#0, d6
	move.w	#224-1, d1
GenScroll4_ln:
	move.l	a2, d0				; BG1 stream
	beq.s	GenScroll4_lb
	subq.w	#1, d5
	bpl.s	GenScroll4_lb
	moveq	#$7F, d5
	and.b	(a2), d5
	bne.s	GenScroll4_l1
	suba.l	a2, a2				; end of table: hold
	bra.s	GenScroll4_lb
GenScroll4_l1:	move.b	2(a2), d2
	lsl.w	#8, d2
	move.b	1(a2), d2
	addq.w	#3, a2
	subq.w	#1, d5
GenScroll4_lb:	move.l	a3, d0				; BG2 stream (indirect)
	beq.s	GenScroll4_lw
	subq.w	#1, d6
	bpl.s	GenScroll4_lw
	moveq	#0, d6
	move.b	(a3)+, d6
	bne.s	GenScroll4_l2
	suba.l	a3, a3
	bra.s	GenScroll4_lw
GenScroll4_l2:	moveq	#0, d0
	move.b	(a3)+, d0			; RAM address of the value
	lea	(W).w, a0
	adda.w	d0, a0
	adda.w	#$0900, a0			; (all entries point at $094A-$0951)
	move.b	1(a0), d3
	lsl.w	#8, d3
	move.b	(a0), d3
	subq.w	#1, d6
GenScroll4_lw:
	move.w	d2, d0
	neg.w	d0
	addi.w	#32, d0
	move.w	d3, d4
	andi.w	#$00FF, d4
	tst.w	d7
	beq.s	GenScroll4_l3
	add.w	d7, d4
	bra.s	GenScroll4_l4
GenScroll4_l3:	move.w	d3, d4
GenScroll4_l4:	neg.w	d4
	addi.w	#32, d4
	btst	#0, (W+$BA).w
	bne.s	GenScroll4_l5
	move.w	d4, d0				; A shows B
GenScroll4_l5:	move.w	d0, (a1)
	move.w	d4, (a1)
	dbf	d1, GenScroll4_ln
	movem.l	(sp)+, d5-d7/a2-a3
	rts
GenScroll4_flat:
	move.w	#$8B00, (a6)
	move.l	#$7C000003, (a6)
	LDW	(W+$B2).w, d1			; B
	tst.w	d7
	beq.s	GenScroll4_f1
	andi.w	#$00FF, d1
	add.w	d7, d1
GenScroll4_f1:	neg.w	d1
	addi.w	#32, d1
	move.w	d1, d0
	btst	#0, (W+$BA).w
	beq.s	GenScroll4_f2
	LDW	(W+$AE).w, d0
	neg.w	d0
	addi.w	#32, d0
GenScroll4_f2:	move.w	d0, (a1)
	move.w	d1, (a1)
	movem.l	(sp)+, d5-d7/a2-a3
	rts

; Boss intro, stars on (CODE_C036A9, after GenSetPlan(PLAN_STAGE)): BG2's lower
; 32x32 screen (the starfield, plane B columns 32-63) is copied over columns 0-31
; (the stage select grid, no longer shown), so a 32-wide SNES map wraps onto
; itself on the 64-wide plane; line 2 = BG palette 4, line 3 = BG palette 1 with
; the navy in slot 3. One row at a time with interrupts off (the VDP address
; must not change under us); keeps all registers.
GenStarMirror:
	movem.l	d0-d4/a0-a1, -(sp)
	lea	(VDP_CTRL).l, a0
	lea	(VDP_DATA).l, a1
	moveq	#0, d3				; row
GenStarMirror_r:
	move.w	sr, -(sp)
	move.w	#$2700, sr
	move.w	#$8F02, (a0)
	move.w	d3, d0
	lsl.w	#7, d0				; row * 128 bytes
	addi.w	#VRAM_PLANE_B+64, d0		; column 32
	moveq	#0, d1				; VRAM read command
	move.w	d0, d1
	andi.w	#$3FFF, d1
	swap	d1
	move.w	d0, d1
	rol.w	#2, d1
	andi.w	#3, d1
	move.l	d1, (a0)
	lea	-64(sp), sp			; 32 words on the stack
	moveq	#32-1, d2
	movea.l	sp, a0
	move.l	a0, -(sp)
GenStarMirror_rd:	move.w	(a1), (a0)+
	dbf	d2, GenStarMirror_rd
	movea.l	(sp)+, a0
	subi.l	#$00400000, d1			; column 0 (-64 bytes), write command
	ori.l	#$40000000, d1
	move.l	d1, (VDP_CTRL).l
	moveq	#32-1, d2
GenStarMirror_wr:	move.w	(a0)+, (a1)
	dbf	d2, GenStarMirror_wr
	lea	64(sp), sp
	lea	(VDP_CTRL).l, a0
	move.w	(sp)+, sr
	addq.w	#1, d3
	cmpi.w	#32, d3
	blo.s	GenStarMirror_r
	lea	(GEN_SLOTSRC+32).l, a0		; line 2 = BG palette 4 (stars, band edges),
	moveq	#$40, d0			; line 3 = BG palette 1 with the navy in slot 3
GenStarMirror_l2:	move.b	d0, (a0)+
	addq.b	#1, d0
	cmpi.b	#$50, d0
	blo.s	GenStarMirror_l2
	moveq	#$10, d0
GenStarMirror_l3:	move.b	d0, (a0)+
	addq.b	#1, d0
	cmpi.b	#$20, d0
	blo.s	GenStarMirror_l3
	move.b	#$1B, (GEN_SLOTSRC+48+3).l
	jsr	GenCramCacheInv
	bset	#0, (GEN_FLAGS).l		; re-upload the palette
	jsr	GenQCacheInv			; planes changed outside the queues
	movem.l	(sp)+, d0-d4/a0-a1
	rts

; Boss intro start (CODE_C035CA, stage select plan still on for the grid): the
; band's navy solid tile (plan 9: tile 3 on line 0) moves to line 3, whose slot 3
; (a cursor colour; no cursor during the intro) shows the navy $1B.
GenBandNavy:
	movem.l	d0-d4/a0-a1, -(sp)
	lea	(VDP_CTRL).l, a0
	lea	(VDP_DATA).l, a1
	moveq	#0, d3				; plane A columns 32-63 (the band): the navy
GenStarMirror_a:				; solid tile (plan 9: tile 3 line 0) to line 3
	move.w	sr, -(sp)
	move.w	#$2700, sr
	move.w	d3, d0
	lsl.w	#7, d0
	addi.w	#VRAM_PLANE_A+64, d0
	moveq	#0, d1
	move.w	d0, d1
	andi.w	#$3FFF, d1
	swap	d1
	move.w	d0, d1
	rol.w	#2, d1
	andi.w	#3, d1
	move.l	d1, (a0)
	lea	-64(sp), sp
	movea.l	sp, a0
	moveq	#32-1, d2
GenStarMirror_ard:	move.w	(a1), d0
	move.w	d0, d4				; tile 3 on line 0 (any flip / priority)
	andi.w	#$67FF, d4
	cmpi.w	#$0003, d4
	bne.s	GenStarMirror_ak
	ori.w	#$6000, d0			; line 3
GenStarMirror_ak:	move.w	d0, (a0)+
	dbf	d2, GenStarMirror_ard
	ori.l	#$40000000, d1			; same row, write command
	move.l	d1, (VDP_CTRL).l
	movea.l	sp, a0
	moveq	#32-1, d2
GenStarMirror_awr:	move.w	(a0)+, (a1)
	dbf	d2, GenStarMirror_awr
	lea	64(sp), sp
	lea	(VDP_CTRL).l, a0
	move.w	(sp)+, sr
	addq.w	#1, d3
	cmpi.w	#32, d3
	blo.s	GenStarMirror_a
	move.b	#$1B, (GEN_SLOTSRC+48+3).l
	jsr	GenCramCacheInv
	bset	#0, (GEN_FLAGS).l		; re-upload the palette
	jsr	GenQCacheInv
	movem.l	(sp)+, d0-d4/a0-a1
	rts

; DATA_809365 (bank $80): boss intro starfield, BG2HOFS per band through
; $094A/$094C/$094E/$0950 (count, address low, address high = $09).
GenStarHdma:
	dc.b	$01,$4C, $04,$4A, $02,$4E, $02,$4C, $04,$4A, $02,$4E, $02,$4C, $04,$4A
	dc.b	$02,$4E, $02,$50, $06,$4A, $02,$4C, $04,$4A, $02,$4E, $02,$50, $04,$4A
	dc.b	$02,$50, $02,$4C, $04,$4A, $02,$4E, $06,$4A, $04,$50, $56,$4A, $02,$4C
	dc.b	$04,$4A, $02,$4E, $02,$4C, $04,$4A, $02,$4E, $02,$50, $06,$4A, $02,$50
	dc.b	$00,$00
	even

; $CA bits 0-2: clear BG1 / BG2 / BG3 tilemaps via VDP DMA fill (4096 bytes each)
GenTilemapClears:
	move.b	(W+$CA).w, d2
	beq.s	GenTilemapClears_done
	jsr	GenQCacheInv
	lsr.b	#1, d2
	bcc.s	GenTilemapClears_n1
	move.w	#VRAM_PLANE_A, d0
	move.w	#4096, d4
	bsr	GenDmaFill
GenTilemapClears_n1:	lsr.b	#1, d2
	bcc.s	GenTilemapClears_n2
	move.w	#VRAM_PLANE_B, d0
	move.w	#4096, d4
	bsr	GenDmaFill
GenTilemapClears_n2:	lsr.b	#1, d2
	bcc.s	GenTilemapClears_n3
	move.w	#VRAM_WINDOW, d0
	move.w	#2048, d4			; rows 0..15 ($D000..$D7FF) via DMA fill (preserves $D8E0+ border/font/margin tiles)
	bsr	GenDmaFillStart			; overlap 640B RAM clear with VDP DMA fill
	bsr	GenBg3ShadowClr
	st	(GEN_BOXDIRTY).l		; text box: recompose from the cleared rows
	move.l	#-1, (GEN_BOXROWS).l
	bsr	GenDmaFillWait
	; Clear visible cols 0..39 (80 bytes/row) of rows 16..27 ($D800..$DD80)
	lea	(VDP_DATA).l, a1
	move.l	#$40000000|(((VRAM_WINDOW+$800)&$3FFF)<<16)|((VRAM_WINDOW+$800)>>14), d0
	moveq	#0, d3
	moveq	#12-1, d4			; rows 16..27
GenTilemapClears_wr:
	move.l	d0, (a6)
	moveq	#10-1, d1			; 80 bytes = 20 longs (2 per iter)
GenTilemapClears_wc:
	move.l	d3, (a1)
	move.l	d3, (a1)
	dbf	d1, GenTilemapClears_wc
	addi.l	#128<<16, d0
	dbf	d4, GenTilemapClears_wr
	bsr	GenWindowMargin
GenTilemapClears_n3:	move.b	d2, (W+$CA).w			; SNES shifts the bits out: 0 when done
GenTilemapClears_done:	rts


; CODE_C003AB: HDMA setup table at $0920 (6 entries of 7 bytes). RAM effects only.
GenHdmaTable:
	moveq	#0, d1
	moveq	#0, d3				; $C7
	lea	(W+$0920).w, a0
GenHdmaTable_e:	move.b	(a0,d1.w), d0
	beq.s	GenHdmaTable_off
	bmi.s	GenHdmaTable_on
	move.b	#$80, (a0,d1.w)
GenHdmaTable_on:	ori.b	#$10, ccr			; SEC (roxr shifts in the 68k X flag)
	bra.s	GenHdmaTable_ror
GenHdmaTable_off:	andi.b	#$EF, ccr			; CLC
GenHdmaTable_ror:	roxr.b	#1, d3
	addq.w	#7, d1
	cmpi.w	#$2A, d1
	blo.s	GenHdmaTable_e
	lsr.b	#1, d3
	move.b	d3, (W+$C7).w
	beq.s	GenHdmaTable_done
	lea	(W+$098A).w, a0			; MVN: copy 64 bytes $098A-$09C9 -> $094A (both even)
	lea	(W+$094A).w, a1
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
GenHdmaTable_done:	rts


; ---------------------------------------------------------------------------
; Unported routine reached: TRAP_ADDR holds its SNES address. Show a red screen.
; ---------------------------------------------------------------------------
Trap:
	if DEBUG
	jmp	DebugCrash			; debug build: crash report screen
	endif
	move.w	#$2700, sr
	lea	(VDP_CTRL).l, a6
	move.w	#$8144, (a6)
	move.w	#$8700, (a6)
	CRAM_W	$0000
	move.w	#$000E, (VDP_DATA).l
Trap_hang:	bra.s	Trap_hang
