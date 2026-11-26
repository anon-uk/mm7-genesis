; ---------------------------------------------------------------------------
; unit512: bank $C2 boss/enemy routines CODE_C2364A .. CODE_C23873
; D = current object (a5), DB = $80. Widths from shard annotations.
; ---------------------------------------------------------------------------

CODE_C2364A:
	clr.b	(W+$0000).w

CODE_C2364F:
	jsr	CODE_C1083B
	bne	CODE_C2366F
	bsr	CODE_C237DE
	move.b	(W+$0000).w, d0
	lea	(W+$000B).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$0F, d0
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	addq.b	#1, (W+$0000).w
	move.b	(W+$0000).w, d0
	cmpi.b	#$02, d0
	bcs	CODE_C2364F

CODE_C2366F:
	move.b	#$61, d0
	jsr	CODE_C031DA
	rts

CODE_C23678:
	jsr	CODE_C10889
	bne	CODE_C236A4
	bsr	CODE_C237DE
	move.b	(W+$0000).w, d0
	subq.b	#1, d0
	or.b	(W+$0002).w, d0
	ori.b	#$40, d0
	lea	(W+$000B).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$0A(a5), d0
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$32(a5), d0
	lea	(W+$0032).w, a0
	move.b	d0, (a0,d1.w)
	LDW	$38(a5), d0
	addi.w	#$0009, d0
	lea	(W+$0008).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0

CODE_C236A4:
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts

CODE_C236A7:
	jsr	CODE_C3024A
	addq.b	#1, $29(a5)
	move.b	#$02, d0
	move.b	d0, $2E(a5)
	move.b	#$02, d0
	move.b	d0, $30(a5)
	move.b	#$02, d0
	move.b	d0, $31(a5)
	move.b	#$10, d0
	move.b	d0, $33(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	move.w	#$AB5B, d0
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.b	$0C(a5), d0
	lsl.w	#8, d0
	move.b	$0B(a5), d0
	tst.w	d0
	andi.w	#$001F, d0
	lsl.w	#1, d0
	lsl.w	#1, d0
	move.w	d0, d1
	lea	(DATA_80AB86+$02).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	STW	d0, $3E(a5)
	lea	(DATA_80AB86).l, a0
	move.b	1(a0,d1.w), d2
	lsl.w	#8, d2
	move.b	(a0,d1.w), d2
	tst.w	d2
	LDW	$14(a5), d0
	andi.w	#$0040, d0
	bne	CODE_C236E7
	move.w	d2, d0
	eori.w	#$FFFF, d0
	addq.w	#1, d0
	move.w	d0, d2

CODE_C236E7:
	move.w	d2, d0
	STW	d0, $3C(a5)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.b	$3D(a5), d0
	bpl	CODE_C236F5
	move.b	#$40, d0
	move.b	d0, d3
	not.b	d3
	and.b	d3, $14(a5)
	rts

CODE_C236F5:
	move.b	#$40, d0
	or.b	d0, $14(a5)
	move.b	#$03, d0
	bsr	CODE_C2377C
	jsr	CODE_C102CD
	rts

CODE_C23703:
	subq.b	#1, $33(a5)
	bne	CODE_C2372E
	move.b	#$04, d0
	move.b	d0, $01(a5)
	bra	CODE_C2372E

CODE_C2370D:
	addq.b	#1, $33(a5)
	moveq	#0, d1
	move.b	$33(a5), d1
	lea	(DATA_80AC06).l, a0
	move.b	(a0,d1.w), d0
	bmi	CODE_C2371B
	bsr	CODE_C2377C
	bra	CODE_C2372A

CODE_C2371B:
	move.b	#$06, d0
	move.b	d0, $01(a5)
	move.b	#$20, d0
	move.b	d0, $33(a5)
	bsr	CODE_C23733

CODE_C23726:
	jsr	CODE_C30163

CODE_C2372A:
	jsr	CODE_C102CD

CODE_C2372E:
	jsr	CODE_C03C17
	rts

CODE_C23733:
	LDW	$18(a5), d0
	move.w	d0, -(sp)
	eori.w	#$FFFF, d0
	addq.w	#1, d0
	lsl.w	#1, d0
	STW	d0, $18(a5)
	jsr	CODE_C10257
	move.w	(sp)+, d0
	STW	d0, $18(a5)
	LDW	$1A(a5), d0
	move.w	d0, -(sp)
	eori.w	#$FFFF, d0
	addq.w	#1, d0
	lsl.w	#1, d0
	STW	d0, $1A(a5)
	jsr	CODE_C10270
	move.w	(sp)+, d0
	STW	d0, $1A(a5)
	rts

CODE_C2375A:
	subq.b	#1, $33(a5)
	bne	CODE_C2372E
	jsr	CODE_C30000
	lsl.b	#1, d0
	lsl.b	#1, d0
	move.b	d0, d1
	lea	(DATA_80E893).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	STW	d0, $18(a5)
	lea	(DATA_80E893+$02).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	STW	d0, $1A(a5)
	bsr	CODE_C23733
	move.b	#$08, d0
	move.b	d0, $01(a5)
	bra	CODE_C23726

CODE_C2377C:
	addq.b	#1, d0
	move.b	d0, d2
	move.b	d0, d1
	LDW	$3C(a5), d0
	andi.w	#$F000, d0
	STW	d0, (W+$0000).w
	LDW	$3C(a5), d0

CODE_C2378B:
	subq.b	#1, d2
	beq	CODE_C23791
	lsr.w	#1, d0
	bra	CODE_C2378B

CODE_C23791:
	LDW	(W+$0000).w, d3
	or.w	d3, d0
	STW	d0, $18(a5)
	move.b	d1, d2
	LDW	$3E(a5), d0
	andi.w	#$F000, d0
	STW	d0, (W+$0000).w
	LDW	$3E(a5), d0

CODE_C237A1:
	subq.b	#1, d2
	beq	CODE_C237A7
	lsr.w	#1, d0
	bra	CODE_C237A1

CODE_C237A7:
	LDW	(W+$0000).w, d3
	or.w	d3, d0
	STW	d0, $1A(a5)
	rts

CODE_C237AF:
	jsr	CODE_C1083B
	bne	CODE_C237DB
	move.b	#$06, d0
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	jsr	CODE_C1023D
	andi.b	#$01, d0
	addi.b	#$0F, d0
	lea	(W+$000B).w, a0
	move.b	d0, (a0,d1.w)
	jsr	CODE_C1023D
	andi.b	#$87, d0
	lea	(W+$001C).w, a0
	move.b	d0, (a0,d1.w)
	bsr	CODE_C237DE
	LDW	$38(a5), d0
	lea	(W+$0008).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0

CODE_C237DB:
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts

CODE_C237DE:
	lea	(W+$0000).w, a0
	addq.b	#1, (a0,d1.w)
	lea	(W+$0001).w, a0
	clr.b	(a0,d1.w)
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
	rts

CODE_C237F3:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C237F9_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

CODE_C23801:
	jsr	CODE_C3024A
	clr.b	$02(a5)
	move.b	$14(a5), d0
	move.b	d0, $33(a5)
	clr.b	$3A(a5)
	move.b	#$40, d0
	move.b	d0, $3B(a5)
	move.b	#$00, d0
	move.b	d0, $3C(a5)
	move.b	d0, d1
	lea	(DATA_C239CA).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $32(a5)
	jsr	CODE_C03C3C
	move.w	#$AC1F, d0
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	LDW	$3C(a5), d0
	andi.w	#$00FF, d0
	lsl.w	#1, d0
	lsl.w	#1, d0
	move.w	d0, d1
	lea	(DATA_C239BA).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	STW	d0, $1A(a5)
	lea	(DATA_C239BA+$02).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	STW	d0, $1C(a5)
	move.b	$0C(a5), d0
	lsl.w	#8, d0
	move.b	$0B(a5), d0
	tst.w	d0
	andi.w	#$0001, d0
	beq	CODE_C23852
	move.b	$0C(a5), d0
	lsl.w	#8, d0
	move.b	$0B(a5), d0
	tst.w	d0
	move.w	d0, d3
	andi.w	#$0080, d3
	bne	CODE_C2384F
	jsr	CODE_C2388A
	bcc.s	U512_s1
	jmp	CODE_C2387A
U512_s1:

CODE_C2384F:
	jsr	CODE_C238BA

CODE_C23852:
	jsr	CODE_C30163
	move.b	$0C(a5), d0
	lsl.w	#8, d0
	move.b	$0B(a5), d0
	tst.w	d0
	andi.w	#$0002, d0
	move.w	d0, d1
	lea	(DATA_C23886).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	STW	d0, $18(a5)
	LDW	$14(a5), d0
	andi.w	#$0040, d0
	beq	CODE_C23873
	LDW	$18(a5), d0
	eori.w	#$FFFF, d0
	addq.w	#1, d0
	STW	d0, $18(a5)

CODE_C23873:
	jsr	CODE_C238E8
	bcc.s	U512_s2
	jmp	CODE_C2387A
U512_s2:
	rts

DATA_C237F9_68k:
	dc.l	CODE_C23801
	dc.l	CODE_C2390A
	dc.l	CODE_C239AE
	dc.l	CODE_C239B5
