; ---------------------------------------------------------------------------
; Stage dialogue text box (Genesis replacement for the SNES speech bubble, which
; is window + colour math + HDMA). While a stage plan is active and MM7 has BG3 in
; its dialogue layout ($2109 = $0A, $BA bit 2), GenWindow shows the window plane
; from row 20 to the bottom (full width) and sets GEN_BOX:
;   - GenMapAddr writes BG3 rows 0-19 to the window rows 0-19, which the window
;     doesn't show in this mode (a hidden copy); GenBoxCompose copies the 8 rows
;     from the bubble's top row (GenBubbleTop, SNES window HDMA table at $7F:C000)
;     plus the BG3 vertical scroll in whole rows to rows 20-27 (text lines at
;     top+2/+4/+6 land on rows 22/24/26), turning blank cells white
;   - GenMapWord turns blank BG3 cells into solid tile 14 (line 3 slot 14 = white,
;     GenPaletteSlots) and gives every BG3 cell priority
;   - the font's transparent background (colour 0) becomes colour 14 while the box
;     is up (GenFontStep converts the tiles in VRAM a few per v-blank; glyphs
;     uploaded meanwhile are converted on the way, GenFontUp), and goes back after.
; The font never uses colour 14 (2bpp -> 4bpp), so the change is reversible.
; ---------------------------------------------------------------------------
BOX_ROW		equ	20
BOX_ROWS	equ	8
BOX_CELL	equ	$E000|14			; priority, line 3, solid tile 14

; Fill window rows 20-27, columns 4-35 with white cells (v-blank).
GenBoxFill:
	movem.l	d0-d2/a1, -(sp)
	lea	(VDP_DATA).l, a1
	move.l	#$40000000|(((VRAM_WINDOW+BOX_ROW*128+8)&$3FFF)<<16)|((VRAM_WINDOW+BOX_ROW*128+8)>>14), d0
	moveq	#BOX_ROWS-1, d1
GenBoxFill_r:	move.l	d0, (VDP_CTRL).l
	moveq	#32-1, d2
GenBoxFill_c:	move.w	#BOX_CELL, (a1)
	dbf	d2, GenBoxFill_c
	addi.l	#128<<16, d0
	dbf	d1, GenBoxFill_r
	movem.l	(sp)+, d0-d2/a1
	rts

; Convert 32 bytes a0 -> a1: GEN_FONTTGT 1 = colour 0 -> 14, 0 = colour 14 -> 0.
; Keeps registers. Table-driven (4 bytes per iteration).
GenFontConv:
	movem.l	d0-d1/a0-a2, -(sp)
	lea	GenFontLutOff(pc), a2
	tst.b	(GEN_FONTTGT).l
	beq.s	GenFontConv_go
	lea	GenFontLutOn(pc), a2
GenFontConv_go:
	moveq	#0, d0
	moveq	#8-1, d1
GenFontConv_b:
	move.b	(a0)+, d0
	move.b	(a2,d0.w), (a1)+
	move.b	(a0)+, d0
	move.b	(a2,d0.w), (a1)+
	move.b	(a0)+, d0
	move.b	(a2,d0.w), (a1)+
	move.b	(a0)+, d0
	move.b	(a2,d0.w), (a1)+
	dbf	d1, GenFontConv_b
	movem.l	(sp)+, d0-d1/a0-a2
	rts

; BG3 font tile upload (GenQueueEntry): while the box is up, upload the converted
; tile. a0 = source (32 bytes); returns a0 = what to DMA.
GenFontUp:
	tst.b	(GEN_FONTTGT).l
	beq.s	GenFontUp_x
	move.l	a1, -(sp)
	lea	(GEN_FONTTMP).l, a1
	bsr	GenFontConv
	movea.l	a1, a0
	movea.l	(sp)+, a1
GenFontUp_x:	rts

; v-blank: convert font tiles in VRAM towards GEN_FONTTGT while v-blank budget remains.
GenFontStep:
	move.w	(GEN_FONTCUR).l, d6
	cmpi.w	#256, d6
	bhs	GenFontStep_x
	moveq	#16, d7				; cap per frame
	lea	GenBg3Lut, a2
	lea	(VDP_DATA).l, a3
GenFontStep_t:
	tst.b	(GEN_DISP_OFF).l		; active display: stop before v-blank ends
	bne.s	GenFontStep_ok
	move.b	(VDP_CTRL+4).l, d0
	cmpi.b	#$E0, d0
	blo.s	GenFontStep_stop
	cmpi.b	#$F2, d0
	bhs.s	GenFontStep_stop
GenFontStep_ok:
	move.w	d6, d0
	add.w	d0, d0
	move.w	(a2,d0.w), d0			; Genesis tile, 0 = not kept
	beq.s	GenFontStep_n
	lsl.w	#5, d0
	andi.l	#$FFFF, d0
	lsl.l	#2, d0
	lsr.w	#2, d0
	swap	d0				; CD = 0000: VRAM read
	move.l	d0, (VDP_CTRL).l
	lea	(GEN_FONTTMP).l, a1
	move.l	(a3), (a1)+
	move.l	(a3), (a1)+
	move.l	(a3), (a1)+
	move.l	(a3), (a1)+
	move.l	(a3), (a1)+
	move.l	(a3), (a1)+
	move.l	(a3), (a1)+
	move.l	(a3), (a1)+
	lea	(GEN_FONTTMP).l, a1
	movea.l	a1, a0
	bsr	GenFontConv			; in place
	ori.l	#$40000000, d0			; VRAM write at same address
	move.l	d0, (VDP_CTRL).l
	move.l	(a1)+, (a3)
	move.l	(a1)+, (a3)
	move.l	(a1)+, (a3)
	move.l	(a1)+, (a3)
	move.l	(a1)+, (a3)
	move.l	(a1)+, (a3)
	move.l	(a1)+, (a3)
	move.l	(a1)+, (a3)
	subq.w	#1, d7
	beq.s	GenFontStep_done
GenFontStep_n:	addq.w	#1, d6
	cmpi.w	#256, d6
	blo	GenFontStep_t
	move.w	#$FFFF, (GEN_FONTCUR).l
	rts
GenFontStep_done:
	addq.w	#1, d6
GenFontStep_stop:
	move.w	d6, (GEN_FONTCUR).l
GenFontStep_x:	rts

GenFontLutOn:
	dc.b	$EE,$E1,$E2,$E3,$E4,$E5,$E6,$E7,$E8,$E9,$EA,$EB,$EC,$ED,$EE,$EF
	dc.b	$1E,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F
	dc.b	$2E,$21,$22,$23,$24,$25,$26,$27,$28,$29,$2A,$2B,$2C,$2D,$2E,$2F
	dc.b	$3E,$31,$32,$33,$34,$35,$36,$37,$38,$39,$3A,$3B,$3C,$3D,$3E,$3F
	dc.b	$4E,$41,$42,$43,$44,$45,$46,$47,$48,$49,$4A,$4B,$4C,$4D,$4E,$4F
	dc.b	$5E,$51,$52,$53,$54,$55,$56,$57,$58,$59,$5A,$5B,$5C,$5D,$5E,$5F
	dc.b	$6E,$61,$62,$63,$64,$65,$66,$67,$68,$69,$6A,$6B,$6C,$6D,$6E,$6F
	dc.b	$7E,$71,$72,$73,$74,$75,$76,$77,$78,$79,$7A,$7B,$7C,$7D,$7E,$7F
	dc.b	$8E,$81,$82,$83,$84,$85,$86,$87,$88,$89,$8A,$8B,$8C,$8D,$8E,$8F
	dc.b	$9E,$91,$92,$93,$94,$95,$96,$97,$98,$99,$9A,$9B,$9C,$9D,$9E,$9F
	dc.b	$AE,$A1,$A2,$A3,$A4,$A5,$A6,$A7,$A8,$A9,$AA,$AB,$AC,$AD,$AE,$AF
	dc.b	$BE,$B1,$B2,$B3,$B4,$B5,$B6,$B7,$B8,$B9,$BA,$BB,$BC,$BD,$BE,$BF
	dc.b	$CE,$C1,$C2,$C3,$C4,$C5,$C6,$C7,$C8,$C9,$CA,$CB,$CC,$CD,$CE,$CF
	dc.b	$DE,$D1,$D2,$D3,$D4,$D5,$D6,$D7,$D8,$D9,$DA,$DB,$DC,$DD,$DE,$DF
	dc.b	$EE,$E1,$E2,$E3,$E4,$E5,$E6,$E7,$E8,$E9,$EA,$EB,$EC,$ED,$EE,$EF
	dc.b	$FE,$F1,$F2,$F3,$F4,$F5,$F6,$F7,$F8,$F9,$FA,$FB,$FC,$FD,$FE,$FF
GenFontLutOff:
	dc.b	$00,$01,$02,$03,$04,$05,$06,$07,$08,$09,$0A,$0B,$0C,$0D,$00,$0F
	dc.b	$10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B,$1C,$1D,$10,$1F
	dc.b	$20,$21,$22,$23,$24,$25,$26,$27,$28,$29,$2A,$2B,$2C,$2D,$20,$2F
	dc.b	$30,$31,$32,$33,$34,$35,$36,$37,$38,$39,$3A,$3B,$3C,$3D,$30,$3F
	dc.b	$40,$41,$42,$43,$44,$45,$46,$47,$48,$49,$4A,$4B,$4C,$4D,$40,$4F
	dc.b	$50,$51,$52,$53,$54,$55,$56,$57,$58,$59,$5A,$5B,$5C,$5D,$50,$5F
	dc.b	$60,$61,$62,$63,$64,$65,$66,$67,$68,$69,$6A,$6B,$6C,$6D,$60,$6F
	dc.b	$70,$71,$72,$73,$74,$75,$76,$77,$78,$79,$7A,$7B,$7C,$7D,$70,$7F
	dc.b	$80,$81,$82,$83,$84,$85,$86,$87,$88,$89,$8A,$8B,$8C,$8D,$80,$8F
	dc.b	$90,$91,$92,$93,$94,$95,$96,$97,$98,$99,$9A,$9B,$9C,$9D,$90,$9F
	dc.b	$A0,$A1,$A2,$A3,$A4,$A5,$A6,$A7,$A8,$A9,$AA,$AB,$AC,$AD,$A0,$AF
	dc.b	$B0,$B1,$B2,$B3,$B4,$B5,$B6,$B7,$B8,$B9,$BA,$BB,$BC,$BD,$B0,$BF
	dc.b	$C0,$C1,$C2,$C3,$C4,$C5,$C6,$C7,$C8,$C9,$CA,$CB,$CC,$CD,$C0,$CF
	dc.b	$D0,$D1,$D2,$D3,$D4,$D5,$D6,$D7,$D8,$D9,$DA,$DB,$DC,$DD,$D0,$DF
	dc.b	$00,$01,$02,$03,$04,$05,$06,$07,$08,$09,$0A,$0B,$0C,$0D,$00,$0F
	dc.b	$F0,$F1,$F2,$F3,$F4,$F5,$F6,$F7,$F8,$F9,$FA,$FB,$FC,$FD,$F0,$FF

; d0 = top BG3 row of the SNES speech bubble: first line of the window-1 HDMA table
; ($7F:C000: count byte, then L/R per line or per run) where L <= R. 1 if none.
GenBubbleTop:
	movem.l	d1-d4/a0, -(sp)
	lea	(SRAM7F+$C000).l, a0
	moveq	#0, d4				; line
	moveq	#24-1, d3			; at most 24 entries
GenBubbleTop_e:	moveq	#0, d0
	move.b	(a0)+, d0
	beq.s	GenBubbleTop_none
	bclr	#7, d0
	beq.s	GenBubbleTop_run
	subq.w	#1, d0				; repeat mode: one L/R pair per line
GenBubbleTop_rl:	move.b	(a0)+, d1
	move.b	(a0)+, d2
	cmp.b	d2, d1
	bls.s	GenBubbleTop_hit
	addq.w	#1, d4
	dbf	d0, GenBubbleTop_rl
	bra.s	GenBubbleTop_n
GenBubbleTop_run:				; one L/R pair for d0 lines
	move.b	(a0)+, d1
	move.b	(a0)+, d2
	cmp.b	d2, d1
	bls.s	GenBubbleTop_hit
	add.w	d0, d4
GenBubbleTop_n:	dbf	d3, GenBubbleTop_e
GenBubbleTop_none:
	moveq	#1, d0
	movem.l	(sp)+, d1-d4/a0
	rts
GenBubbleTop_hit:
	move.w	d4, d0
	lsr.w	#3, d0				; row
	movem.l	(sp)+, d1-d4/a0
	rts

; Clear 640-byte BG3 hidden-row shadow (20 rows * 32 cols). Keeps registers.
GenBg3ShadowClr:
	movem.l	d0-d1/a0, -(sp)
	lea	(GEN_BG3SHADOW).l, a0
	moveq	#0, d1
	moveq	#20-1, d0			; 20 * 32 = 640 bytes
GenBg3ShadowClr_l:
	move.l	d1, (a0)+
	move.l	d1, (a0)+
	move.l	d1, (a0)+
	move.l	d1, (a0)+
	move.l	d1, (a0)+
	move.l	d1, (a0)+
	move.l	d1, (a0)+
	move.l	d1, (a0)+
	dbf	d0, GenBg3ShadowClr_l
	movem.l	(sp)+, d0-d1/a0
	rts

; Record one BG3 SNES tile byte d0.b at SNES map word offset d1.w into GEN_BG3SHADOW.
; Keeps all registers.
GenBg3ShadowPut:
	movem.l	d1-d3/a2, -(sp)
	move.w	d1, d2
	lsr.w	#5, d2
	andi.w	#$001F, d2			; row (0-31)
	cmpi.w	#BOX_ROW, d2
	bhs.s	GenBg3ShadowPut_x
	btst	#10, d1				; right half of 64x32? (32x64 wraps onto cols 0-31)
	beq.s	GenBg3ShadowPut_ok
	btst	#0, (GEN_BG3SC).l
	bne.s	GenBg3ShadowPut_x
GenBg3ShadowPut_ok:
	move.w	d2, d3
	lsl.w	#5, d3
	andi.w	#$001F, d1
	or.w	d1, d3				; row*32 + col
	lea	(GEN_BG3SHADOW).l, a2
	move.b	d0, (a2,d3.w)
	move.l	(GEN_BOXROWS).l, d3
	bset	d2, d3
	move.l	d3, (GEN_BOXROWS).l
	st	(GEN_BOXDIRTY).l
GenBg3ShadowPut_x:
	movem.l	(sp)+, d1-d3/a2
	rts

; Build one 32-cell (64-byte) box row for source BG3 row d0.w (box row d3.w = 0..7) into buffer a0.
; ZERO VRAM reads: translates GEN_BG3SHADOW via GenBg3Lut (blanks -> BOX_CELL) and adds border.
; Keeps d1/d3/d7/a0.
GenBoxRowBuild:
	movem.l	d0/d2/d4-d6/a0-a2, -(sp)
	tst.w	d3				; top border (row 20)
	beq	GenBoxRowBuild_top
	cmpi.w	#BOX_ROWS-1, d3			; bottom border (row 27)
	beq	GenBoxRowBuild_bot
	cmpi.w	#BOX_ROW, d0
	bhs.s	GenBoxRowBuild_white
	lsl.w	#5, d0
	lea	(GEN_BG3SHADOW).l, a1
	adda.w	d0, a1				; 32 SNES tile bytes
	lea	GenBg3Lut, a2
	move.w	#$E000, d5			; priority + line 3
	move.w	#BOX_CELL, d6
	moveq	#32-1, d2
GenBoxRowBuild_l:
	moveq	#0, d4
	move.b	(a1)+, d4
	add.w	d4, d4
	move.w	(a2,d4.w), d4
	beq.s	GenBoxRowBuild_bl
	or.w	d5, d4
	move.w	d4, (a0)+
	dbf	d2, GenBoxRowBuild_l
	bra.s	GenBoxRowBuild_sides
GenBoxRowBuild_bl:
	move.w	d6, (a0)+
	dbf	d2, GenBoxRowBuild_l
GenBoxRowBuild_sides:
	cmpi.w	#BOX_CELL, -64(a0)
	bne.s	GenBoxRowBuild_sr
	move.w	#$E000|BOX_LEFT_TILE, -64(a0)
GenBoxRowBuild_sr:
	cmpi.w	#BOX_CELL, -2(a0)
	bne.s	GenBoxRowBuild_done
	move.w	#$E800|BOX_LEFT_TILE, -2(a0)	; H-flipped right edge
GenBoxRowBuild_done:
	movem.l	(sp)+, d0/d2/d4-d6/a0-a2
	rts
GenBoxRowBuild_white:
	move.l	#(BOX_CELL<<16)|BOX_CELL, d4
	moveq	#16-1, d2
GenBoxRowBuild_wf:
	move.l	d4, (a0)+
	dbf	d2, GenBoxRowBuild_wf
	move.w	#$E000|BOX_LEFT_TILE, -64(a0)
	move.w	#$E800|BOX_LEFT_TILE, -2(a0)
	movem.l	(sp)+, d0/d2/d4-d6/a0-a2
	rts
GenBoxRowBuild_top:
	move.w	#$E000|BOX_TL_TILE, (a0)+
	move.w	#$E000|BOX_TOP_TILE, d4
	moveq	#30-1, d2
GenBoxRowBuild_tl:
	move.w	d4, (a0)+
	dbf	d2, GenBoxRowBuild_tl
	move.w	#$E800|BOX_TL_TILE, (a0)+	; H-flipped top-right corner
	movem.l	(sp)+, d0/d2/d4-d6/a0-a2
	rts
GenBoxRowBuild_bot:
	move.w	#$F000|BOX_TL_TILE, (a0)+	; V-flipped bottom-left corner
	move.w	#$F000|BOX_TOP_TILE, d4		; V-flipped bottom edge
	moveq	#30-1, d2
GenBoxRowBuild_bl2:
	move.w	d4, (a0)+
	dbf	d2, GenBoxRowBuild_bl2
	move.w	#$F800|BOX_TL_TILE, (a0)+	; HV-flipped bottom-right corner
	movem.l	(sp)+, d0/d2/d4-d6/a0-a2
	rts

; Main-loop (end of GenVblPrepare): build dirty box rows into GEN_OBJBUF and queue
; 64-byte DMAs in GEN_VBLQ so V-blank does ZERO CPU work for dialogue box updates!
GenBoxPrepare:
	tst.b	(GEN_BOX).l
	beq	GenBoxPrepare_x
	moveq	#0, d1
	move.b	(GEN_BOXNEW).l, d1
	cmp.b	(GEN_BOXSRC).l, d1
	beq.s	GenBoxPrepare_same
	move.b	d1, (GEN_BOXSRC).l
	clr.b	(GEN_BOXDIRTY).l
	move.l	#-1, (GEN_BOXROWS).l		; scroll/open: compose all 8 rows
	bra.s	GenBoxPrepare_go
GenBoxPrepare_same:
	tst.b	(GEN_BOXDIRTY).l
	beq	GenBoxPrepare_x
	clr.b	(GEN_BOXDIRTY).l
GenBoxPrepare_go:
	move.l	(GEN_BOXROWS).l, d7
	beq	GenBoxPrepare_x
	moveq	#0, d3				; box row k (0-7)
GenBoxPrepare_r:
	move.w	d1, d0
	add.w	d3, d0				; source row
	cmpi.w	#BOX_ROW, d0
	bhs.s	GenBoxPrepare_chkhi
	btst	d0, d7
	beq.s	GenBoxPrepare_nx
	bra.s	GenBoxPrepare_do
GenBoxPrepare_chkhi:
	tst.l	d7
	bpl.s	GenBoxPrepare_nx
GenBoxPrepare_do:
	cmpi.w	#VBLQ_MAX, (GEN_VBLQN).l
	bhs.s	GenBoxPrepare_rem
	moveq	#64, d2
	bsr	GenObjAlloc			; GEN_OBJBUF (1024B) or GEN_SATBACK (640-1240B)
	bcs.s	GenBoxPrepare_map
	movea.l	a3, a0
	bra.s	GenBoxPrepare_bld
GenBoxPrepare_map:
	cmpi.w	#MAPBUF_MAX-64, (GEN_MAPUSED).l
	bhi.s	GenBoxPrepare_rem		; all buffers full: let V-blank fallback finish
	lea	(GEN_MAPBUF).l, a0
	adda.w	(GEN_MAPUSED).l, a0
	addi.w	#64, (GEN_MAPUSED).l
GenBoxPrepare_bld:
	bsr	GenBoxRowBuild
	move.w	d3, d0
	tst.b	(GEN_BOXUP).l			; box at the top: rows 0-7
	bne.s	GenBoxPrepare_up
	addi.w	#BOX_ROW, d0
GenBoxPrepare_up:	lsl.w	#7, d0
	addi.w	#VRAM_WINDOW+8, d0
	moveq	#64, d4
	bsr	GenVblAdd
	move.w	d1, d0
	add.w	d3, d0
	cmpi.w	#BOX_ROW, d0
	bhs.s	GenBoxPrepare_nx
	bclr	d0, d7
GenBoxPrepare_nx:
	addq.w	#1, d3
	cmpi.w	#BOX_ROWS, d3
	blo	GenBoxPrepare_r
	clr.l	(GEN_BOXROWS).l			; all visible rows queued
	rts
GenBoxPrepare_rem:
	move.l	d7, (GEN_BOXROWS).l		; keep remaining dirty bits for GenBoxCompose
	st	(GEN_BOXDIRTY).l
GenBoxPrepare_x:
	rts

; V-blank fallback: compose any remaining dirty rows from GEN_BG3SHADOW (ZERO VRAM reads).
GenBoxCompose:
	movem.l	d0-d7/a0-a2/a6, -(sp)
	move.l	(GEN_BOXROWS).l, d7
	beq.s	GenBoxCompose_x
	clr.l	(GEN_BOXROWS).l
	lea	-64(sp), sp
	moveq	#0, d3				; box row k
GenBoxCompose_r:
	move.w	d1, d0
	add.w	d3, d0				; source row
	cmpi.w	#BOX_ROW, d0
	bhs.s	GenBoxCompose_chkhi
	btst	d0, d7
	beq.s	GenBoxCompose_next
	bra.s	GenBoxCompose_do
GenBoxCompose_chkhi:
	tst.l	d7
	bpl.s	GenBoxCompose_next
GenBoxCompose_do:
	movea.l	sp, a0
	bsr	GenBoxRowBuild
	move.w	d3, d0
	tst.b	(GEN_BOXUP).l			; box at the top: rows 0-7
	bne.s	GenBoxCompose_up
	addi.w	#BOX_ROW, d0
GenBoxCompose_up:	lsl.w	#7, d0
	addi.w	#VRAM_WINDOW+8, d0
	moveq	#64, d4
	move.w	d3, -(sp)
	bsr	GenDma
	move.w	(sp)+, d3
GenBoxCompose_next:
	addq.w	#1, d3
	cmpi.w	#BOX_ROWS, d3
	blo.s	GenBoxCompose_r
	lea	64(sp), sp
GenBoxCompose_x:
	movem.l	(sp)+, d0-d7/a0-a2/a6
	rts

; Z set when the SNES draws its dialogue as the white speech bubble at the top
; (intro highway, Wily stages, Dr. Light's lab): fixed colour white added inside
; the colour window (CGWSEL bits 4-5 = 1: maths only inside it, CGADSUB adds
; BG1/BG2/backdrop). The Genesis box then goes to rows 0-7 as in Auto's shop.
; The colour itself is not checked: it ramps up and down as the bubble opens.
GenBubbleUp:
	move.w	d0, -(sp)
	moveq	#$30, d0
	and.b	(W+$BC).w, d0
	cmpi.b	#$10, d0
	bne.s	GenBubbleUp_x
	move.b	(W+$BD).w, d0			; add (bit 7 clear), backdrop in the maths
	andi.b	#$A0, d0
	cmpi.b	#$20, d0
GenBubbleUp_x:	movem.w	(sp)+, d0			; (movem keeps the flags)
	rts
