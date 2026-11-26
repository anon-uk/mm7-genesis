; ---------------------------------------------------------------------------
; unit510: bank $C2 boss/enemy routines CODE_C231B9 .. CODE_C2340F
; D = current object (a5), DB = $80. Widths from shard annotations.
; ---------------------------------------------------------------------------

CODE_C231B9:
	move.b	$0B(a5), d0
	beq	CODE_C231F2
	move.b	$33(a5), d0
	bne	CODE_C231F1
	move.b	#$01, d0
	move.b	d0, $33(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	$36(a5), d0
	beq	CODE_C231F1
	move.b	$38(a5), d1
	lsl.w	#8, d1
	move.b	$37(a5), d1
	tst.w	d1
	move.b	#$00, d0
	lea	(W+$000B).w, a0
	move.b	d0, (a0,d1.w)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.b	$34(a5), d0
	beq	CODE_C231F1
	move.b	$14(a5), d6
	move.w	#$0001, d0
	btst	#6, d6
	bne	CODE_C231EA
	move.w	#$FFFF, d0

CODE_C231EA:
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0

CODE_C231F1:
	rts

CODE_C231F2:
	move.b	$14(a5), d0
	eori.b	#$40, d0
	move.b	d0, $14(a5)

CODE_C231F8:
	move.b	$14(a5), d6
	move.w	#$0001, d0
	btst	#6, d6
	bne	CODE_C23204
	move.w	#$FFFF, d0

CODE_C23204:
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0

CODE_C2320B:
	move.b	$17(a5), d0
	andi.b	#$0F, d0
	beq	CODE_C2321B
	move.b	$16(a5), d0
	subq.b	#1, d0
	subq.b	#1, d0
	bne	CODE_C2321B
	move.b	#$02, d0
	move.b	d0, $03(a5)

CODE_C2321B:
	rts

CODE_C2321C:
	clr.b	(W+$0001).w
	move.b	$17(a5), d0
	andi.b	#$0F, d0
	move.b	d0, d1
	lea	(DATA_80AB2C).l, a0
	move.b	(a0,d1.w), d0
	beq	CODE_C23235
	move.b	$14(a5), d6
	btst	#6, d6
	bne	CODE_C23235
	eori.b	#$FF, d0
	addq.b	#1, d0
	moveq	#0, d1
	move.b	#$FF, d1
	move.b	d1, (W+$0001).w

CODE_C23235:
	move.b	d0, (W+$0000).w
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	LDW	(W+$0000).w, d3
	add.w	d3, d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	clr.b	$03(a5)
	rts

CODE_C23246:
	move.b	$17(a5), d0
	cmpi.b	#$41, d0
	bne	CODE_C2324E
	clr.b	$36(a5)

CODE_C2324E:
	move.b	$17(a5), d0
	bmi	CODE_C2325A
	cmpi.b	#$02, d0
	beq	CODE_C2325A
	cmpi.b	#$11, d0
	bne	CODE_C232A5

CODE_C2325A:
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne	CODE_C232A5
	move.b	$17(a5), d0
	cmpi.b	#$02, d0
	bne	CODE_C2326A
	bsr	CODE_C232A6
	bra	CODE_C23297

CODE_C2326A:
	cmpi.b	#$11, d0
	bne	CODE_C23286
	move.b	$36(a5), d0
	beq	CODE_C23286
	clr.b	$36(a5)
	move.b	$38(a5), d1
	lsl.w	#8, d1
	move.b	$37(a5), d1
	tst.w	d1
	move.b	#$02, d0
	lea	(W+$0002).w, a0
	move.b	d0, (a0,d1.w)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.b	#$5D, d0
	jsr	CODE_C031DA
	rts

CODE_C23286:
	move.b	$02(a5), d0
	cmpi.b	#$04, d0
	beq	CODE_C23297
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	rts

CODE_C23297:
	clr.b	$02(a5)
	move.b	#$00, d0
	moveq	#0, d1
	move.b	$33(a5), d1
	bne	CODE_C232A1
	move.b	#$01, d0

CODE_C232A1:
	jsr	CODE_C03C3C

CODE_C232A5:
	rts

CODE_C232A6:
	jsr	CODE_C108C5
	bne	CODE_C232FF
	move.b	#$01, d0
	lea	(W+$0000).w, a0
	move.b	d0, (a0,d1.w)
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	LDW	$08(a5), d0
	addi.w	#$000F, d0
	lea	(W+$0008).w, a0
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
	move.b	(WRAM7E+$7D2E).l, d0
	lea	(W+$0015).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, (W+$0000).w
	move.b	(WRAM7E+$7E2E).l, d0
	ori.b	#$20, d0
	or.b	(W+$0000).w, d0
	lea	(W+$0014).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$08, d0
	lea	(W+$000F).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$12(a5), d0
	lea	(W+$0012).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$00, d0
	lea	(W+$0036).w, a0
	move.b	d0, (a0,d1.w)
	lea	(W+$0037).w, a0
	move.b	d0, (a0,d1.w)
	move.b	d1, $37(a5)
	move.w	a5, d0
	subi.w	#$8000, d0
	lea	(W+$0034).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.b	#$01, d0
	move.b	d0, $36(a5)

CODE_C232FF:
	rts

CODE_C23302:
	move.b	$32(a5), d0
	or.b	d0, $14(a5)
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C233C9_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$01(a5), d0
	cmpi.b	#$04, d0
	beq	CODE_C23316
	bcc	CODE_C2331A
	bne	CODE_C23316
	rts

CODE_C23316:
	jsr	CODE_C10301

CODE_C2331A:
	move.b	$37(a5), d6
	btst	#6, d6
	bne	CODE_C23353
	jsr	CODE_C30450
	beq	CODE_C2334F
	bpl	CODE_C2334B
	move.b	#$01, d0
	jsr	CODE_C107BF
	move.b	$01(a5), d0
	cmpi.b	#$04, d0
	bcc	CODE_C23342
	move.b	$36(a5), d1
	lsl.w	#8, d1
	move.b	$35(a5), d1
	tst.w	d1
	lea	(W+$0034).w, a0
	move.b	(a0,d1.w), d0
	bne	CODE_C23340
	move.b	#$0A, d0
	lea	(W+$0001).w, a0
	move.b	d0, (a0,d1.w)

CODE_C23340:
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2

CODE_C23342:
	jsr	CODE_C10165

CODE_C23346:
	jsr	CODE_C108EF
	rts

CODE_C2334B:
	move.b	#$0E, d0
	move.b	d0, d3
	not.b	d3
	and.b	d3, $14(a5)

CODE_C2334F:
	jsr	CODE_C3054F

CODE_C23353:
	move.b	$37(a5), d6
	btst	#7, d6
	bne	CODE_C23363
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc	CODE_C23363
	bra	CODE_C23346

CODE_C23363:
	rts

CODE_C23364:
	move.b	$32(a5), d0
	or.b	d0, $14(a5)
	move.b	#$C0, d0
	move.b	$0B(a5), d6
	btst	#7, d6
	beq	CODE_C23371
	bra	CODE_C23302

CODE_C23371:
	btst	#6, d6
	bne	CODE_C233D1
	move.b	$01(a5), d0
	beq	CODE_C23385
	move.b	$34(a5), d0
	beq	CODE_C23385
	subq.b	#1, $3B(a5)
	beq	CODE_C23380
	rts

CODE_C23380:
	jsr	CODE_C108DE
	rts

CODE_C23385:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C233BD_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C30450
	beq	CODE_C233A2
	bpl	CODE_C2339E

CODE_C23392:
	jsr	CODE_C10165
	move.b	#$01, d0
	jsr	CODE_C107BF
	bra	CODE_C233B0

CODE_C2339E:
	move.b	#$0E, d0
	move.b	d0, d3
	not.b	d3
	and.b	d3, $14(a5)

CODE_C233A2:
	jsr	CODE_C3054F
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc	CODE_C233B8

CODE_C233B0:
	move.b	#$01, d0
	move.b	d0, $34(a5)
	move.b	#$03, d0
	move.b	d0, $3B(a5)

CODE_C233B8:
	rts

CODE_C233B9:
	move.b	(sp)+, d0
	move.b	(sp)+, d0
	bra	CODE_C23392

CODE_C233D1:
	move.b	$32(a5), d0
	or.b	d0, $14(a5)
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C23410_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C30450
	jsr	CODE_C15DB5
	bvs	CODE_C2340B
	beq	CODE_C233FB
	bpl	CODE_C233F7
	move.b	#$03, d0
	jsr	CODE_C107BF

CODE_C233EE:
	jsr	CODE_C10165
	jsr	CODE_C108EF
	rts

CODE_C233F7:
	move.b	#$0E, d0
	move.b	d0, d3
	not.b	d3
	and.b	d3, $14(a5)

CODE_C233FB:
	jsr	CODE_C3054F
	bne	CODE_C233EE
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc	CODE_C2340F

CODE_C2340B:
	jsr	CODE_C108EF

CODE_C2340F:
	rts

DATA_C233C9_68k:
	dc.l	CODE_C2351D
	dc.l	CODE_C23540
	dc.l	CODE_C235BF
	dc.l	CODE_C235F4

DATA_C233BD_68k:
	dc.l	CODE_C2341A
	dc.l	CODE_C2346C
	dc.l	CODE_C2349F
	dc.l	CODE_C234C7
	dc.l	CODE_C23496
	dc.l	CODE_C233B9

DATA_C23410_68k:
	dc.l	CODE_C236A7
	dc.l	CODE_C23703
	dc.l	CODE_C2370D
	dc.l	CODE_C2375A
	dc.l	CODE_C2372A
