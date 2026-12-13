; ---------------------------------------------------------------------------
; unit525: bank $C2 boss/enemy routines CODE_C27369 .. CODE_C27591
; D = current object (a5), DB = $80. Widths from shard annotations.
; ---------------------------------------------------------------------------

CODE_C27369:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C27399_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	(W+$0BC8).w, d0
	beq	CODE_C2738C
	move.b	$3C(a5), d1
	lsl.w	#8, d1
	move.b	$3B(a5), d1
	tst.w	d1
	lea	(W+$0005).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	lea	(W+$0008).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	STW	d0, $08(a5)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C2738C:
	jsr	CODE_C10165
	jsr	CODE_C3054F
	jsr	CODE_C108EF
	rts

CODE_C2739D:
	jsr	CODE_C271DE
	move.w	#$AEF2, d0
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	rts

CODE_C273AA:
	rts

CODE_C273AB:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C273CC_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C30450
	jsr	CODE_C03C17
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne	CODE_C273C7
	move.b	$17(a5), d6
	btst	#6, d6
	beq	CODE_C273C7
	move.b	#$10, d0
	jsr	CODE_C031DA

CODE_C273C7:
	jsr	CODE_C03C9E
	rts

CODE_C273D2:
	jsr	CODE_C3024A
	clr.b	$33(a5)
	clr.b	$34(a5)
	move.b	#$80, d0
	move.b	d0, $18(a5)
	move.b	#$FF, d0
	move.b	d0, $19(a5)
	clr.b	(W+$0000).w
	move.b	$0B(a5), d0
	bne	CODE_C273EA
	addq.b	#1, d0

CODE_C273EA:
	bpl	CODE_C273F1
	clr.b	$19(a5)
	addq.b	#1, (W+$0000).w

CODE_C273F1:
	andi.b	#$7F, d0
	move.b	d0, d1
	lea	(DATA_80AF44).l, a0
	move.b	(a0,d1.w), d0
	add.b	(W+$0000).w, d0
	move.b	d0, $32(a5)
	jsr	CODE_C03C3C
	move.b	#$3C, d0
	move.b	d0, $23(a5)
	move.b	#$AF, d0
	move.b	d0, $24(a5)
	rts

CODE_C2740A:
	jsr	CODE_C10A4A
	bcc	CODE_C2745A
	move.b	(W+$0016).w, d0
	andi.b	#$02, d0
	beq	CODE_C2745A
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	$32(a5), d0
	addq.b	#1, d0
	jsr	CODE_C03C3C
	jsr	CODE_C1083B
	bne	CODE_C2745A
	lea	(W+$0000).w, a0
	addq.b	#1, (a0,d1.w)
	move.b	#$13, d0
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	lea	$01(a5), a0
	clr.b	(a0,d1.w)
	move.b	$15(a5), d0
	lea	(W+$0015).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$0B(a5), d0
	andi.b	#$80, d0
	lsr.b	#1, d0
	or.b	$14(a5), d0
	lea	(W+$0014).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$12(a5), d0
	lea	(W+$0012).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	lea	(W+$0005).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	lea	(W+$0005).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	a5, d0
	subi.w	#$8000, d0
	lea	(W+$0002).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.b	d1, $33(a5)
	ror.w	#8, d1
	move.b	d1, $34(a5)
	ror.w	#8, d1
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2

CODE_C2745A:
	rts

CODE_C2745B:
	jsr	CODE_C10257
	jsr	CODE_C10A4A
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne	CODE_C27488
	move.b	$17(a5), d6
	btst	#7, d6
	beq	CODE_C27488
	move.b	#$0B, d0
	move.b	d0, $0A(a5)
	clr.b	$0B(a5)
	move.b	#$08, d0
	move.b	d0, $01(a5)
	move.b	(sp)+, d0
	move.b	(sp)+, d0
	move.b	$34(a5), d0
	lsl.w	#8, d0
	move.b	$33(a5), d0
	tst.w	d0
	beq	CODE_C27486
	move.l	a5, -(sp)			; PHD
	lea	(W).w, a5			; PHA : PLD (D = A; was move.w/movea.l,
	adda.w	d0, a5			; which left 2 bytes and loaded junk)
	jsr	CODE_C108EF
	movea.l	(sp)+, a5

CODE_C27486:
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2

CODE_C27488:
	rts

CODE_C27489:
	moveq	#0, d1
	move.b	$0B(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2748E_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C2749A:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2749F_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C274A3:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	d0, $29(a5)
	move.b	#$01, d0
	move.b	d0, $2F(a5)
	clr.b	$30(a5)
	move.w	#$AFD3, d0
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	clr.b	$25(a5)
	clr.b	$36(a5)
	move.b	#$FF, d0
	move.b	d0, $37(a5)
	rts

CODE_C274C1:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C274C6_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C274D2:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$02, d0
	move.b	d0, $32(a5)

CODE_C274DA:
	jsr	CODE_C10893
	bne	CODE_C27510
	move.b	#$01, d0
	lea	(W+$0000).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$28, d0
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$32(a5), d0
	lea	(W+$000B).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$14(a5), d0
	lea	(W+$0014).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	lea	(W+$0005).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	lea	(W+$0008).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	a5, d0
	subi.w	#$8000, d0
	lea	(W+$0034).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	addq.b	#1, $32(a5)
	addq.b	#1, $32(a5)
	move.b	$32(a5), d0
	cmpi.b	#$0A, d0
	bcs	CODE_C274DA

CODE_C27510:
	jsr	CODE_C27A66
	move.b	#$71, d0
	jsr	CODE_C031DA
	rts

CODE_C2751A:
	LDW	$34(a5), d1
	lea	(W+$0037).w, a0
	move.b	(a0,d1.w), d6
	btst	#6, d6
	beq	CODE_C27527
	move.b	#$04, d0
	move.b	d0, $02(a5)

CODE_C27527:
	lea	(W+$0005).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	lea	(W+$0008).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	STW	d0, $08(a5)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jsr	CODE_C27A66
	rts

CODE_C27539:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C27543_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	rts

CODE_C27547:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	jsr	CODE_C30000
	move.b	$14(a5), d6
	btst	#6, d6
	bne	CODE_C27559
	cmpi.b	#$10, d0
	bcc	CODE_C2755F
	bra	CODE_C2755D

CODE_C27559:
	cmpi.b	#$10, d0
	bcs	CODE_C2755F

CODE_C2755D:
	move.b	#$10, d0

CODE_C2755F:
	lsl.b	#1, d0
	lsl.b	#1, d0
	move.b	d0, d1
	lea	(DATA_80E913).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	STW	d0, $18(a5)
	lea	(DATA_80E913+$02).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	STW	d0, $1A(a5)

CODE_C27570:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C2757F
	move.b	#$06, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	$29(a5)
	rts

CODE_C2757F:
	move.b	$25(a5), d0
	andi.b	#$0C, d0
	beq	CODE_C2758C
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts

CODE_C2758C:
	jsr	CODE_C102CD
	rts

CODE_C27591:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2759B_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	rts

DATA_C27399_68k:
	dc.l	CODE_C2739D
	dc.l	CODE_C273AA

DATA_C273CC_68k:
	dc.l	CODE_C273D2
	dc.l	CODE_C2740A
	dc.l	CODE_C2745B

DATA_C2748E_68k:
	dc.l	CODE_C2749A
	dc.l	CODE_C27645
	dc.l	CODE_C27645
	dc.l	CODE_C27645
	dc.l	CODE_C27645
	dc.l	CODE_C27645

DATA_C2749F_68k:
	dc.l	CODE_C274A3
	dc.l	CODE_C274C1

DATA_C274C6_68k:
	dc.l	CODE_C274D2
	dc.l	CODE_C2751A
	dc.l	CODE_C27539
	dc.l	CODE_C27591
	dc.l	CODE_C275D4
	dc.l	CODE_C27601

DATA_C27543_68k:
	dc.l	CODE_C27547
	dc.l	CODE_C27570

DATA_C2759B_68k:
	dc.l	CODE_C275A1
	dc.l	CODE_C275A9
	dc.l	CODE_C275C2
