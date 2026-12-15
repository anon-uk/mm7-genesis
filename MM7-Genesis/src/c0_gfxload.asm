; ---------------------------------------------------------------------------
; Graphics loading: CODE_C016D4 (load list from DATA_80ED2B) and the
; decompression task CODE_C01637. Sets come pre-converted from GenSetTable
; (tools/gfxconv.py) and are decompressed with MM7's own LZ scheme into bank
; $7F (SRAM). Tilemap pieces are translated in place with the screen's plan.
; ---------------------------------------------------------------------------

; Y = list index into DATA_80ED2B
CODE_C016D4:
	lea	(SNESROM+$00ED2B).l, a0
	andi.w	#$00FF, d2
	moveq	#0, d3
	LDWT	a0, d2, d3			; Y = list pointer (bank $80)
	move.l	d3, d2
	move.b	#$37, (W+$2C).w			; start CODE_C01637 in slot $90
	move.b	#$16, (W+$2D).w
	move.w	#$0060, d1
	jsr	CODE_C0015B			; (out of bsr range)
	lea	(SNESROM).l, a0
	move.b	(a0,d2.l), (W+$98).w		; set number
CODE_C016EC:
	jsr	CODE_C00114
	tst.b	(W+$0090).w			; wait for the decompression task to finish
	bne	CODE_C016EC
	addq.w	#1, d2
	move.b	d2, (W+$10).w			; $10 = entry list
	move.w	d2, d3
	lsr.w	#8, d3
	move.b	d3, (W+$11).w
	clr.b	(W+$14).w			; $14 = $7F:0000 source offset
	clr.b	(W+$15).w
	moveq	#0, d1
	move.b	(W+$CB).w, d1
	lea	(W+$0500).w, a1
	lea	(SNESROM).l, a0
	adda.l	d2, a0				; a0 = entry list in ROM
CODE_C01700:
	move.b	#$80, (a1,d1.w)			; VMAIN: +1 word after high byte
	move.b	(W+$14).w, 5(a1,d1.w)		; source offset
	move.b	(W+$15).w, 6(a1,d1.w)
	move.b	2(a0), 1(a1,d1.w)		; VRAM word address
	move.b	3(a0), 2(a1,d1.w)
	move.b	(a0), 3(a1,d1.w)		; size
	move.b	1(a0), 4(a1,d1.w)
	moveq	#0, d3				; $14 += size
	move.b	1(a0), d3
	lsl.w	#8, d3
	move.b	(a0), d3
	moveq	#0, d4
	move.b	(W+$15).w, d4
	lsl.w	#8, d4
	move.b	(W+$14).w, d4
	movem.l	d1/a0-a1, -(sp)
	bsr	GenPrepareEntry			; Genesis: translate tilemap pieces in place
	movem.l	(sp)+, d1/a0-a1
	add.w	d3, d4
	move.b	d4, (W+$14).w
	lsr.w	#8, d4
	move.b	d4, (W+$15).w
	addq.l	#4, a0
	move.b	#$7F, 7(a1,d1.w)		; source bank $7F
	addq.b	#8, d1
	move.b	(a0), d0			; next size: odd low byte ends the list
	lsr.b	#1, d0
	bcc	CODE_C01700
	move.b	d1, (W+$CB).w
	rts

; Translate a queue entry's source in place if its destination is a tilemap.
; a1+d1 = $0500 entry, d4.w = source offset in $7F, d3.w = size in bytes.
GenPrepareEntry:
	moveq	#0, d0
	move.b	2(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	1(a1,d1.w), d0			; d0 = SNES VRAM word address
	cmpi.w	#$5000, d0
	bhs	GenPrepareEntry_bg12
	cmpi.w	#$0800, d0
	blo	GenPrepareEntry_done
	cmpi.w	#$1000, d0
	bhs	GenPrepareEntry_done
	moveq	#8, d5				; BG3 map: GEN_LINEMAP+8, BG3 tile base
	move.w	#BG3_TILE_BASE, d6
	bra	GenPrepareEntry_conv
GenPrepareEntry_bg12:	cmpi.w	#$6000, d0
	bhs	GenPrepareEntry_done
	moveq	#0, d5
	moveq	#0, d6
GenPrepareEntry_conv:	lea	(SRAM7F).l, a2
	adda.w	d4, a2
	move.w	d3, d7
	lsr.w	#1, d7
	subq.w	#1, d7
	bmi	GenPrepareEntry_done
GenPrepareEntry_w:	move.b	(a2), d0			; little-endian SNES map word
	move.b	1(a2), d2
	lsl.w	#8, d2
	move.b	d0, d2
	move.w	d2, d0
	bsr	GenMapWord			; -> Genesis map word (big-endian)
	move.w	d0, (a2)+
	dbf	d7, GenPrepareEntry_w
GenPrepareEntry_done:	rts

; d0.w = SNES map word, d5 = linemap offset (0 BG, 8 BG3), d6 = tile base.
; Returns Genesis word in d0. Uses d2.
GenMapWord:
	move.w	d0, d2
	andi.w	#$03FF, d0
	cmpi.w	#8, d5				; BG3: tile through GenBg3Lut
	bne	GenMapWord_bg12
	andi.w	#$00FF, d0
	add.w	d0, d0
	move.l	a3, -(sp)
	lea	GenBg3Lut, a3
	move.w	(a3,d0.w), d0
	movea.l	(sp)+, a3
	tst.b	(GEN_BOX).l			; stage text box: blank cells white, all cells
	beq	GenMapWord_tile			; in front (textbox.asm)
	bset	#13, d2
	tst.w	d0
	bne	GenMapWord_tile
	moveq	#14, d0
	bra	GenMapWord_tile
GenMapWord_bg12:
	add.w	d6, d0				; tile
GenMapWord_tile:
	btst	#13, d2
	beq	GenMapWord_np
	ori.w	#$8000, d0			; priority
GenMapWord_np:	btst	#14, d2
	beq	GenMapWord_nh
	ori.w	#$0800, d0			; h flip
GenMapWord_nh:	btst	#15, d2
	beq	GenMapWord_nv
	ori.w	#$1000, d0			; v flip
GenMapWord_nv:	tst.w	d5
	bne.s	GenMapWord_pal
	movea.l	(GEN_TILELINE).l, a3		; BG1/2: the tile's own line (tileplan.py)?
	cmpa.w	#0, a3
	beq.s	GenMapWord_pal
	move.w	d1, -(sp)
	move.w	d0, d1
	andi.w	#$03FF, d1
	cmpi.w	#16, d1
	blo.s	GenMapWord_solid
	move.b	(a3,d1.w), d1
	bmi.s	GenMapWord_tl0
	move.b	d1, d2
	move.w	(sp)+, d1
	bra.s	GenMapWord_line
GenMapWord_solid:				; solid tile n (CODE_C03BDC) of SNES palette p:
	move.w	d3, -(sp)			; table gives line and slot; Genesis solid tile k = slot k
	move.w	d2, d3
	lsr.w	#6, d3
	andi.w	#$0070, d3			; p * 16
	or.w	d1, d3
	lea	1024(a3), a3
	move.b	(a3,d3.w), d3
	bmi.s	GenMapWord_sfb
	move.b	d3, d1
	andi.w	#$000F, d1
	andi.w	#$F800, d0
	or.w	d1, d0				; tile = slot
	lsr.b	#4, d3
	move.b	d3, d2				; line
	move.w	(sp)+, d3
	move.w	(sp)+, d1
	bra.s	GenMapWord_line
GenMapWord_sfb:	move.w	(sp)+, d3
GenMapWord_tl0:	move.w	(sp)+, d1
GenMapWord_pal:	lsr.w	#8, d2
	lsr.w	#2, d2
	andi.w	#7, d2				; SNES palette
	add.w	d5, d2
	lea	(GEN_LINEMAP).l, a3
	move.b	(a3,d2.w), d2
GenMapWord_line:	andi.w	#7, d2				; bit 2 (tile tables only): high priority
	ror.w	#3, d2				; line -> bits 13-14, bit 2 -> 15
	or.w	d2, d0
	rts

; ---------------------------------------------------------------------------
; CODE_C01637: decompression task. Set $98 -> $7F:0000 (SRAM), yielding when
; the frame is over (CODE_C00109) every 8 control bits, like the original.
; d1 = source pointer, a5 = destination, d2 = bytes left (kept across yields).
; ---------------------------------------------------------------------------
CODE_C01637:
	moveq	#0, d0
	move.b	(W+$98).w, d0
	move.w	d0, d3				; RAM parity: $99-$9B pointer, $9C size (SNES values)
	mulu.w	#5, d3
	lea	(SNESROM+$00E993).l, a0
	adda.w	d3, a0
	move.b	(a0)+, (W+$99).w
	move.b	(a0)+, (W+$9A).w
	move.b	(a0)+, (W+$9B).w
	move.b	(a0)+, (W+$9C).w
	move.b	(a0)+, (W+$9D).w
	lea	GenSetVariants, a0		; Genesis: recolored copy of this set for this stage?
	moveq	#0, d3
	move.b	(W+$0B73).w, d3
CODE_C01637_var:
	cmpi.w	#$FFFF, (a0)
	beq.s	CODE_C01637_novar
	cmpi.w	#$FFFE, (a0)			; any stage (Stage Select set 26)
	beq.s	CODE_C01637_vany
	cmp.w	(a0), d3
	bne.s	CODE_C01637_vnext
CODE_C01637_vany:
	cmp.w	2(a0), d0
	bne.s	CODE_C01637_vnext
	move.w	4(a0), d3			; switch to its palette plan (tiles + plan together)
	cmpi.b	#PLAN_PAUSE, (GEN_PLAN).l	; Pause menu pre-decompresses stage BG into $7F: keep PLAN_PAUSE
	beq.s	CODE_C01637_same
	cmp.b	(GEN_PLAN).l, d3
	beq.s	CODE_C01637_same
	movem.l	d0-d2/a0, -(sp)
	move.w	d3, d0
	jsr	GenSetPlan
	movem.l	(sp)+, d0-d2/a0
CODE_C01637_same:
	addq.l	#6, a0				; a0 = its record
	bra.s	CODE_C01637_rec
CODE_C01637_vnext:
	lea	18(a0), a0
	bra.s	CODE_C01637_var
CODE_C01637_novar:
	mulu.w	#12, d0
	lea	GenSetTable, a0
	adda.w	d0, a0
CODE_C01637_rec:
	move.l	a0, (GEN_SET).l
	move.l	(a0), d1			; converted data
	move.w	4(a0), d2			; converted size
	lea	(SRAM7F).l, a5
CODE_C0165B:
	jsr	CODE_C00109
	movea.l	d1, a1
	moveq	#8-1, d6
	move.b	(a1)+, d7			; control byte, MSB first
CODE_C0166E:
	add.b	d7, d7
	bcc	CODE_C016BA
	moveq	#0, d3				; copy: len = b0>>2, dist = (b0&3)<<8 | b1
	move.b	(a1)+, d3
	moveq	#0, d4
	move.b	d3, d4
	lsr.b	#2, d4
	andi.w	#3, d3
	lsl.w	#8, d3
	move.b	(a1)+, d3
	movea.l	a5, a2
	suba.w	d3, a2
	move.w	d4, d0
	subq.w	#1, d0
CODE_C01690:
	move.b	(a2)+, (a5)+
	dbf	d0, CODE_C01690
	sub.w	d4, d2
	ble	CODE_C016D0
	dbf	d6, CODE_C0166E
	move.l	a1, d1
	bra	CODE_C0165B
CODE_C016BA:
	move.b	(a1)+, (a5)+			; literal
	subq.w	#1, d2
	ble	CODE_C016D0
	dbf	d6, CODE_C0166E
	move.l	a1, d1
	bra	CODE_C0165B
CODE_C016D0:
	clr.b	(W+$9C).w
	clr.b	(W+$9D).w
	jmp	CODE_C00198			; end task

