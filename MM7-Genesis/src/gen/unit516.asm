; ---------------------------------------------------------------------------
; unit516: bank $C2 boss/enemy routines CODE_C252FD .. CODE_C2586F
; D = current object (a5), DB = $80. Widths from shard annotations.
; ---------------------------------------------------------------------------

CODE_C252FD:
	bsr	CODE_C25379
	bra	CODE_C25310

CODE_C25302:
	LDW	$1C(a5), d1
	lea	(W+$0035).w, a0
	move.b	(a0,d1.w), d0
	ori.b	#$02, d0
	lea	(W+$0035).w, a0
	move.b	d0, (a0,d1.w)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2

CODE_C25310:
	jsr	CODE_C03C72
	rts

CODE_C25315:
	cmp.b	$35(a5), d0
	beq	CODE_C25328
	move.b	d0, $35(a5)
	clr.b	$03(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	moveq	#$08, d2
	bsr	CODE_C25332

CODE_C25328:
	jsr	CODE_C03C17
	jsr	CODE_C03C72
	rts

CODE_C25331:
	rts

CODE_C25332:
	move.w	d2, d0
	andi.w	#$00FF, d0
	move.w	d0, d2
	LDW	$1C(a5), d1
	lea	(W+$0008).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	STW	d0, $08(a5)
	move.b	$36(a5), d0
	lsl.w	#8, d0
	move.b	$35(a5), d0
	tst.w	d0
	andi.w	#$00FF, d0
	cmpi.w	#$0004, d0
	bne	CODE_C2534C
	addq.w	#1, d2
	addq.w	#1, d2

CODE_C2534C:
	lea	(W+$0034).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	beq	CODE_C25357
	move.w	d2, d0
	addi.w	#$0004, d0
	move.w	d0, d2

CODE_C25357:
	lea	(DATA_80AD76).l, a0
	move.b	1(a0,d2.w), d0
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0
	tst.w	d0
	lea	(W+$0005).w, a0
	move.b	1(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	add.w	d3, d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	lea	(W+$0034).w, a0
	move.b	(a0,d1.w), d0
	beq	CODE_C2536D
	move.b	#$40, d0
	move.b	d0, $32(a5)
	bra	CODE_C2536F

CODE_C2536D:
	clr.b	$32(a5)

CODE_C2536F:
	lea	(W+$0014).w, a0
	move.b	(a0,d1.w), d0
	or.b	$32(a5), d0
	move.b	d0, $14(a5)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts

CODE_C25379:
	LDW	$1C(a5), d1
	lea	(W+$0034).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	andi.w	#$0001, d0
	beq	CODE_C25397
	bra	CODE_C25393

CODE_C25387:
	LDW	$1C(a5), d1
	lea	(W+$0034).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	andi.w	#$0001, d0
	bne	CODE_C25397

CODE_C25393:
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	addq.w	#1, d3
	move.b	d3, $05(a5)
	ror.w	#8, d3
	move.b	d3, $06(a5)
	ror.w	#8, d3
	bra	CODE_C25399

CODE_C25397:
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	subq.w	#1, d3
	move.b	d3, $05(a5)
	ror.w	#8, d3
	move.b	d3, $06(a5)
	ror.w	#8, d3

CODE_C25399:
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts

CODE_C2539C:
	jsr	CODE_C10889
	bne	CODE_C253F3
	move.b	#$10, d0
	lea	(W+$0002).w, a0
	move.b	d0, (a0,d1.w)
	bra	CODE_C253C0

CODE_C253AB:
	jsr	CODE_C10889
	bne	CODE_C253F3
	move.b	#$12, d0
	lea	(W+$0002).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$65, d0
	move.b	d0, $23(a5)
	move.b	#$AD, d0
	move.b	d0, $24(a5)

CODE_C253C0:
	move.b	#$02, d0
	lea	(W+$0001).w, a0
	move.b	d0, (a0,d1.w)
	lea	(W+$0000).w, a0
	addq.b	#1, (a0,d1.w)
	move.b	$0A(a5), d0
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$31(a5), d0
	lea	(W+$0031).w, a0
	move.b	d0, (a0,d1.w)
	lea	(W+$0035).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$12(a5), d0
	lea	(W+$0012).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$15(a5), d0
	lea	(W+$0015).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$06, d0
	lea	(W+$000F).w, a0
	move.b	d0, (a0,d1.w)
	lea	(W+$003C).w, a0
	clr.b	(a0,d1.w)
	lea	(W+$0033).w, a0
	clr.b	(a0,d1.w)
	lea	(W+$0003).w, a0
	clr.b	(a0,d1.w)
	move.w	a5, d0
	subi.w	#$8000, d0
	lea	(W+$001C).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0

CODE_C253F3:
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts

CODE_C255C5:
	subq.b	#1, $33(a5)
	bne	CODE_C255FA
	move.b	$32(a5), d0
	beq	CODE_C255F3
	move.b	(W+$0BC7).w, d0
	lsl.b	#1, d0
	move.b	d0, d1
	lea	(W+$0B83).w, a0
	move.b	(a0,d1.w), d0
	andi.b	#$7F, d0
	addq.b	#1, d0
	cmpi.b	#$1D, d0
	bcc	CODE_C255EE
	ori.b	#$80, d0
	lea	(W+$0B83).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$04, d0
	move.b	d0, $33(a5)
	subq.b	#1, $32(a5)
	move.b	#$10, d0
	jsr	CODE_C03205
	rts

CODE_C255EE:
	move.b	#$FF, d0
	lea	(W+$0B82).w, a0
	move.b	d0, (a0,d1.w)

CODE_C255F3:
	jsr	CODE_C2571A
	jsr	CODE_C108EF

CODE_C255FA:
	rts

CODE_C25678:
	jsr	CODE_C03C17
	move.b	$02(a5), d0
	beq	CODE_C25685
	jsr	CODE_C25791
	bra	CODE_C25688

CODE_C25685:
	jsr	CODE_C25780

CODE_C25688:
	jsr	CODE_C25774
	bcs	CODE_C256A5
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc	CODE_C256A4
	move.b	$0D(a5), d0
	bmi	CODE_C256A0
	jsr	CODE_C108EF
	rts

CODE_C256A0:
	jsr	CODE_C108DE

CODE_C256A4:
	rts

CODE_C256A5:
	bsr	CODE_C256E5
	move.b	$0B(a5), d0
	andi.b	#$0F, d0
	subi.b	#$07, d0
	lsl.b	#1, d0
	move.b	d0, d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C256B4_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C256BA:
	move.b	(W+$0BA0).w, d0
	cmpi.b	#$04, d0
	bcc	CODE_C256E0
	addq.b	#1, (W+$0BA0).w
	bra	CODE_C256DA

CODE_C256C6:
	move.b	(W+$0BA1).w, d0
	cmpi.b	#$04, d0
	bcc	CODE_C256E0
	addq.b	#1, (W+$0BA1).w
	bra	CODE_C256DA

CODE_C256D2:
	move.b	(W+$0BA2).w, d0
	bne	CODE_C256E0
	addq.b	#1, (W+$0BA2).w

CODE_C256DA:
	move.b	#$12, d0
	jsr	CODE_C03205

CODE_C256E0:
	jsr	CODE_C108EF
	rts

CODE_C256E5:
	move.b	$0D(a5), d0
	bpl	CODE_C256F5
	move.b	$0B(a5), d0
	lsr.b	#1, d0
	lsr.b	#1, d0
	lsr.b	#1, d0
	lsr.b	#1, d0
	andi.b	#$07, d0
	move.b	d0, d1
	lea	(W+$0BA8).w, a0
	addq.b	#1, (a0,d1.w)

CODE_C256F5:
	rts

CODE_C257BE:
	jsr	CODE_C30CAD
	move.b	$34(a5), d0
	or.b	d0, $14(a5)
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C258DA_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$01(a5), d0
	cmpi.b	#$04, d0
	beq	CODE_C257D7
	jsr	CODE_C03C9E
	bra	CODE_C257D9

CODE_C257D7:
	clr.b	$0E(a5)

CODE_C257D9:
	moveq	#0, d1
	move.b	$35(a5), d1
	lea	(DATA_80ADF8).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $30(a5)
	move.b	$2E(a5), d0
	move.b	d0, $39(a5)
	move.b	(W+$0C2E).w, d0
	bne	CODE_C257EC

CODE_C257E9:
	jmp	CODE_C2589D

CODE_C257EC:
	jsr	CODE_C30450
	beq	CODE_C257E9
	bcs	CODE_C257E9
	bpl	CODE_C25821
	bmi	CODE_C257FB
	bra	CODE_C25821

CODE_C257FB:
	move.b	$38(a5), d0
	beq	CODE_C25802
	jmp	CODE_C258B4

CODE_C25802:
	move.b	#$80, d0
	or.b	d0, $37(a5)
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	move.b	$14(a5), d0
	andi.b	#$0E, d0
	move.b	d0, (W+$0000).w
	jsr	CODE_C21090
	move.b	#$0A, d0
	jsr	CODE_C03C3C
	jsr	CODE_C03A99
	rts

CODE_C25821:
	move.b	$38(a5), d0
	beq	CODE_C25828
	jmp	CODE_C258B4

CODE_C25828:
	move.b	#$0E, d0
	move.b	d0, d3
	not.b	d3
	and.b	d3, $14(a5)
	move.b	#$40, d0
	move.b	d0, $38(a5)
	move.b	#$5E, d0
	jsr	CODE_C031DA
	move.b	#$19, d0
	jsr	CODE_C031DA
	move.b	(W+$0BDE).w, d0
	cmpi.b	#$04, d0
	beq	CODE_C25847
	cmpi.b	#$0D, d0
	beq.s	U516_s1
	jmp	CODE_C25871
U516_s1:

CODE_C25847:
	move.b	#$80, d0
	or.b	d0, $37(a5)
	move.b	#$06, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
	move.b	$39(a5), d0
	move.b	d0, $2E(a5)
	move.b	#$80, d0
	or.b	d0, $00(a5)
	addq.b	#1, (W+$0BBF).w
	addq.b	#1, (W+$0BC1).w
	addq.b	#1, (W+$0BC3).w
	move.b	(W+$0C02).w, d0
	cmpi.b	#$28, d0
	beq	CODE_C2586F
	jsr	CODE_C30F12

CODE_C2586F:
	jmp	CODE_C258C4

DATA_C256B4_68k:
	dc.l	CODE_C256BA
	dc.l	CODE_C256C6
	dc.l	CODE_C256D2

DATA_C258DA_68k:
	dc.l	CODE_C258E2
	dc.l	CODE_C25940
	dc.l	CODE_C2604B
	dc.l	CODE_C2604C
