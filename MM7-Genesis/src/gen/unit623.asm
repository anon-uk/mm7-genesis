; ---------------------------------------------------------------------------
; unit623: Bank $C2 routines CODE_C2D44C..CODE_C2D76F.
; D = object slot (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C2D44C:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2D451_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2D451_68k:
	dc.l	CODE_C2D455
	dc.l	CODE_C2D486

CODE_C2D455:
	move.b	#$09, d0
	jsr	CODE_C03C3C
	LDWB	(W+$0BDF).w, (W+$0BE0).w, d1	; REP #$10 : LDX $0BDF
	lea	(W).w, a0
	move.b	$14(a0,d1.w), d4		; BIT $0014,x (A8 -> V = bit 6)
	move.w	#$0300, d0			; REP #$20
	STW	d0, $1A(a5)
	move.w	#$0200, d0
	btst	#6, d4				; BVS
	bne.s	CODE_C2D472
	move.w	#$FE00, d0
CODE_C2D472:
	STW	d0, $18(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	d0, $29(a5)
	move.b	#$02, d0
	move.b	d0, $03(a5)
	clr.b	$25(a5)
	move.b	#$01, d0
	move.b	d0, $35(a5)
CODE_C2D486:
	move.b	#$7B, d0
	moveq	#$50, d1
	jsr	CODE_C008F4
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02
	bne.s	CODE_C2D4B5
	move.b	d0, d3
	andi.b	#$0C, d3			; BIT #$0C
	beq.s	CODE_C2D49C
	clr.b	$18(a5)
	clr.b	$19(a5)
CODE_C2D49C:
	subq.b	#1, $35(a5)
	bne.s	CODE_C2D4AC
	move.b	#$03, d0
	move.b	d0, (W+$0000).w
	bsr	CODE_C2D709
	move.b	#$10, d0
	move.b	d0, $35(a5)
CODE_C2D4AC:
	jsr	CODE_C102A9
	jsr	CODE_C10301
	rts

CODE_C2D4B5:
	move.b	#$4E, d0
	jsr	CODE_C031DA
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$29(a5)
	move.b	#$90, d0
	move.b	d0, $32(a5)
	move.b	#$04, d0
	move.b	d0, $38(a5)
	bra	CODE_C2D60A

CODE_C2D4CC:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2D4D1_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2D4D1_68k:
	dc.l	CODE_C2D4D7
	dc.l	CODE_C2D513
	dc.l	CODE_C2D526

CODE_C2D4D7:
	move.b	$30(a5), d0
	beq.s	CODE_C2D4E8
	bsr	CODE_C2D751
	clr.b	$30(a5)
	clr.w	$18(a5)				; REP #$20 : STZ $18 : STZ $1A
	clr.w	$1A(a5)
CODE_C2D4E8:
	jsr	CODE_C102A9
	jsr	CODE_C10301
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02
	beq.s	CODE_C2D502
	clr.b	$29(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $03(a5)
CODE_C2D502:
	rts

CODE_C2D503:
	move.b	#$04, d0
	move.b	d0, $03(a5)
	moveq	#0, d0
	jsr	CODE_C03C3C
	move.b	#$FF, d0
	move.b	d0, $35(a5)
	bra.s	CODE_C2D526

CODE_C2D513:
	bsr.w	CODE_C2D58A
	bne.s	CODE_C2D502
	move.b	#$04, d0
	move.b	d0, $03(a5)
	moveq	#0, d0
	jsr	CODE_C03C3C
	move.b	#$FF, d0
	move.b	d0, $35(a5)
CODE_C2D526:
	jsr	CODE_C30163
	move.w	#$0280, d0			; BIT $14 : REP #$20 : LDA #$0280
	btst	#6, $14(a5)			; BVC
	beq.s	CODE_C2D536
	move.w	#$FD80, d0
CODE_C2D536:
	STW	d0, (W+$0000).w
	jsr	CODE_C30DB7			; SEP #$20
	bcs.s	CODE_C2D546
	ori.b	#$80, (W+$0C4F).w		; LDA #$80 : TSB $0C4F
CODE_C2D546:
	subq.b	#1, $35(a5)
	bne.s	CODE_C2D502
	move.b	#$0B, d0
	move.b	d0, $30(a5)
	move.b	#$04, d0
	move.b	d0, $38(a5)
	bra	CODE_C2D60A

CODE_C2D555:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2D55A_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2D55A_68k:
	dc.l	CODE_C2D55E
	dc.l	CODE_C2D589

CODE_C2D55E:
	move.b	(W+$0C02).w, d0
	cmpi.b	#$32, d0
	bne.s	CODE_C2D569
	jsr	CODE_C30A89
CODE_C2D569:
	move.b	$33(a5), d0
	move.b	d0, (W+$0000).w
	jsr	CODE_C2108C
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$7B, d0
	moveq	#$50, d1
	jsr	CODE_C008F4
	move.b	#$09, d0
	jsr	CODE_C03C3C
	jsr	CODE_C03A99
	rts

CODE_C2D589:
	rts

CODE_C2D58A:
	move.b	$17(a5), d0
	bpl.s	CODE_C2D594
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C2D594
	rts

CODE_C2D594:
	move.b	#$01, d0
	rts

CODE_C2D597:
	jsr	CODE_C108C5
	bne	CODE_C2D607
	lea	(W).w, a0
	move.b	#$0E, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	d0, (a0,d1.w)
	clr.b	$14(a0,d1.w)
	move.b	(W+$0000).w, d0
	beq.s	CODE_C2D5B2
	move.b	#$40, d0
	move.b	d0, $14(a0,d1.w)
CODE_C2D5B2:
	move.w	#$FFF9, d0			; BIT $14 : REP #$21 : LDA #$FFF9
	btst	#6, $14(a5)			; BVC
	beq.s	CODE_C2D5BE
	move.w	#$0007, d0
CODE_C2D5BE:
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	STW	d0, (W+$0002).w
	LDW	$08(a5), d0
	addi.w	#$0015, d0
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
	STW	d0, (W+$0004).w
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	STWB	d0, $34(a0,d1.w), $35(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	subq.b	#1, (W+$0000).w
	bpl.w	CODE_C2D597
	jsr	CODE_C1083B
	bne.s	CODE_C2D607
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)
	move.b	#$22, d0
	move.b	d0, $0A(a0,d1.w)
	LDW	(W+$0002).w, d0			; REP #$20
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	LDW	(W+$0004).w, d0
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
	move.b	$14(a5), d0			; SEP #$20
	andi.b	#$40, d0
	move.b	d0, $14(a0,d1.w)
	move.b	#$02, d0
	move.b	d0, $0B(a0,d1.w)
CODE_C2D607:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

CODE_C2D60A:
	moveq	#0, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$20, d0
	move.b	d0, $35(a5)
	clr.b	$39(a5)
	rts

CODE_C2D61D:
	move.w	#$0018, d0			; BIT $14 : REP #$20 : LDA #$0018
	btst	#6, $14(a5)			; BVS
	bne.s	CODE_C2D629
	move.w	#$FFE8, d0
CODE_C2D629:
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0
	STWB	d0, (W+$0C05).w, (W+$0C06).w
	rts

CODE_C2D632:
	move.b	$17(a5), d0
	andi.b	#$07, d0
	lsl.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80B944).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0	; REP #$20 : LDA DATA_80B944,x
	STW	d0, (W+$0000).w
	LDW	$08(a5), d0
	LDW	(W+$0000).w, d3
	add.w	d3, d0
	STW	d0, (W+$0C08).w
	rts

CODE_C2D64C:
	LDW	$08(a5), d0			; REP #$20
	addi.w	#$FFFB, d0
	moveq	#$08, d2
	move.b	d2, $03(a5)
	moveq	#$05, d2
	moveq	#0, d1
	move.b	$29(a5), d1
	bne.s	CODE_C2D66A
	moveq	#$0A, d2
	move.b	d2, $03(a5)
	moveq	#$04, d2
	LDW	$08(a5), d0
	addi.w	#$0008, d0
CODE_C2D66A:
	STW	d0, (W+$0C08).w
	rts

CODE_C2D670:
	move.b	$13(a5), d0
	cmp.b	(W+$0000).w, d0
	bne.s	CODE_C2D689
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C2D689
	LDW	$08(a5), d0			; REP #$21
	LDW	(W+$0002).w, d3
	add.w	d3, d0
	STW	d0, $08(a5)
	moveq	#0, d0				; SEP #$20 : LDA #$00
CODE_C2D689:
	rts

CODE_C2D68A:
	move.b	$29(a5), d0
	bne.s	CODE_C2D6A3
	move.b	$17(a5), d0
	andi.b	#$20, d0
	beq.s	CODE_C2D6CE
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C2D6CE
	move.b	#$01, d0
	move.b	d0, $29(a5)
	move.b	#$5A, d0
	jsr	CODE_C031DA
CODE_C2D6A3:
	move.b	#$07, d0
	move.b	d0, (W+$0000).w
	move.w	#$FFD9, d0			; REP #$20
	STW	d0, (W+$0002).w
	bsr.s	CODE_C2D670			; SEP #$20
	move.b	#$08, d0
	move.b	d0, (W+$0000).w
	move.w	#$FFF5, d0			; REP #$20
	STW	d0, (W+$0002).w
	bsr.w	CODE_C2D670			; SEP #$20
	jsr	CODE_C102A9
	moveq	#0, d0
	rts

CODE_C2D6CE:
	move.b	#$01, d0
	rts

CODE_C2D6D1:
	jsr	CODE_C108C5
	bne.s	CODE_C2D706
	lea	(W).w, a0
	move.b	#$10, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	d0, (a0,d1.w)
	move.b	$3B(a5), d0
	lsl.b	#1, d0
	move.b	d0, $0B(a0,d1.w)
	move.w	d1, -(sp)			; PHX
	jsr	CODE_C30000
	move.w	(sp)+, d1			; PLX
	lea	(W).w, a0
	move.b	d0, $3F(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	LDW	$08(a5), d0
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
	moveq	#0, d0				; LDA $14 : AND #$0040 (A16)
	move.b	$14(a5), d0
	andi.w	#$0040, d0
	STWB	d0, $14(a0,d1.w), $15(a0,d1.w)
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	STWB	d0, $3C(a0,d1.w), $3D(a0,d1.w)
CODE_C2D706:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C2D709:
	jsr	CODE_C1023D
	andi.b	#$03, d0
	move.b	d0, (W+$0002).w
	move.b	#$02, d0
	move.b	d0, (W+$0000).w
CODE_C2D717:
	jsr	CODE_C1083B
	bne.s	CODE_C2D746
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)
	move.b	#$06, d0
	move.b	d0, $0A(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	LDW	$08(a5), d0
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
	moveq	#0, d2				; LDA $0002 : AND #$000F : SEP #$20 : TAY
	move.b	(W+$0002).w, d2
	andi.b	#$0F, d2
	lea	(DATA_80B956).l, a1
	move.b	(a1,d2.w), d0
	move.b	d0, $0B(a0,d1.w)
	lea	(DATA_80B95C).l, a1
	move.b	(a1,d2.w), d0
	move.b	d0, $1C(a0,d1.w)
CODE_C2D746:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	addq.b	#1, (W+$0002).w
	subq.b	#1, (W+$0000).w
	bpl.s	CODE_C2D717
	rts

CODE_C2D751:
	jsr	CODE_C1083B
	bne.s	CODE_C2D76F
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)
	move.b	#$1F, d0
	move.b	d0, $0A(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	LDW	$08(a5), d0
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	STWB	d0, $0C(a0,d1.w), $0D(a0,d1.w)
CODE_C2D76F:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts
