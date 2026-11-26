; ---------------------------------------------------------------------------
; unit511: bank $C2 boss/enemy routines CODE_C2341A .. CODE_C23647
; D = current object (a5), DB = $80. Widths from shard annotations.
; ---------------------------------------------------------------------------

CODE_C2341A:
	bsr	CODE_C23449
	jsr	CODE_C30163
	clr.b	$0B(a5)
	clr.w	$1A(a5)
	move.w	#$FE00, d0
	move.b	$14(a5), d6
	lsl.w	#8, d6
	move.b	$13(a5), d6
	btst	#14, d6
	beq	CODE_C23433
	move.b	$0C(a5), d3
	lsl.w	#8, d3
	move.b	$0B(a5), d3
	addq.w	#1, d3
	move.b	d3, $0B(a5)
	ror.w	#8, d3
	move.b	d3, $0C(a5)
	ror.w	#8, d3
	move.w	#$0200, d0

CODE_C23433:
	STW	d0, $18(a5)
	move.w	#$AB40, d0
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.b	#$0A, d0
	jsr	CODE_C03C3C
	bsr	CODE_C234DB
	bsr	CODE_C2362C
	rts

CODE_C23449:
	jsr	CODE_C3024A
	move.b	(WRAM7E+$7E30).l, d0
	move.b	d0, $32(a5)
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	$0B(a5), d0
	andi.b	#$01, d0
	beq	CODE_C23463
	move.b	$14(a5), d0
	ori.b	#$40, d0
	move.b	d0, $14(a5)

CODE_C23463:
	move.b	#$01, d0
	move.b	d0, $29(a5)
	clr.b	$37(a5)
	clr.b	$34(a5)
	rts

CODE_C2346C:
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	STW	d0, (W+$0000).w
	move.b	(W+$0C06).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	tst.w	d0
	STW	d0, (W+$0004).w
	clr.w	(W+$0002).w
	clr.w	(W+$0006).w
	jsr	CODE_C30086
	cmpi.b	#$50, d0
	bcc	CODE_C23496
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$10, d0
	move.b	d0, $33(a5)
	move.b	#$00, d0
	move.b	d0, $13(a5)
	rts

CODE_C23496:
	jsr	CODE_C03C17

CODE_C2349A:
	jsr	CODE_C102CD
	rts

CODE_C2349F:
	subq.b	#1, $33(a5)
	beq	CODE_C234AF
	move.b	$33(a5), d0
	cmpi.b	#$03, d0
	bcc	CODE_C2349A
	move.b	#$01, d0
	move.b	d0, $13(a5)
	bra	CODE_C2349A

CODE_C234AF:
	bsr	CODE_C234B4
	bra	CODE_C2349A

CODE_C234B4:
	move.b	#$02, d0
	move.b	d0, $33(a5)
	move.b	#$06, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	move.b	#$0B, d0
	move.b	d0, $13(a5)
	rts

CODE_C234C7:
	subq.b	#1, $33(a5)
	bne	CODE_C2349A
	move.b	#$08, d0
	move.b	d0, $01(a5)
	move.b	#$18, d0
	move.b	d0, $33(a5)
	move.b	#$0B, d0
	jsr	CODE_C03C3C
	bra	CODE_C2349A

CODE_C234DB:
	jsr	CODE_C10889
	bne	CODE_C2351A
	jsr	CODE_C237DE
	move.b	d1, $35(a5)
	ror.w	#8, d1
	move.b	d1, $36(a5)
	ror.w	#8, d1
	move.b	$0B(a5), d0
	ori.b	#$80, d0
	lea	(W+$000B).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$0A(a5), d0
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$14(a5), d0
	lea	(W+$0014).w, a0
	move.b	d0, (a0,d1.w)
	move.w	#$FFFC, d0
	move.b	$14(a5), d6
	lsl.w	#8, d6
	move.b	$13(a5), d6
	btst	#14, d6
	beq	CODE_C23505
	move.w	#$0004, d0

CODE_C23505:
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	lea	(W+$0005).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	addi.w	#$0017, d0
	lea	(W+$0008).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	a5, d0
	subi.w	#$8000, d0
	lea	(W+$0035).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0

CODE_C2351A:
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts

CODE_C2351D:
	bsr	CODE_C23449
	move.b	#$04, d0
	move.b	d0, $2E(a5)
	move.b	#$02, d0
	move.b	d0, $30(a5)
	move.b	#$02, d0
	move.b	d0, $31(a5)
	move.w	#$AB52, d0
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.b	#$80, d0
	move.b	d0, $37(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
	rts

CODE_C23540:
	move.b	$25(a5), d0
	bne	CODE_C23577
	move.b	$36(a5), d1
	lsl.w	#8, d1
	move.b	$35(a5), d1
	tst.w	d1
	lea	(W+$0034).w, a0
	move.b	(a0,d1.w), d0
	beq	CODE_C23550
	bra	CODE_C23595

CODE_C23550:
	lea	(W+$0001).w, a0
	move.b	(a0,d1.w), d0
	cmpi.b	#$06, d0
	bcs	CODE_C23559
	bra	CODE_C23595

CODE_C23559:
	move.w	#$FFFC, d0
	move.b	$14(a5), d6
	lsl.w	#8, d6
	move.b	$13(a5), d6
	btst	#14, d6
	beq	CODE_C23565
	move.w	#$0004, d0

CODE_C23565:
	lea	(W+$0005).w, a0
	move.b	1(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	add.w	d3, d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	lea	(W+$0008).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	addi.w	#$0017, d0
	STW	d0, $08(a5)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts

CODE_C23577:
	move.b	$36(a5), d1
	lsl.w	#8, d1
	move.b	$35(a5), d1
	tst.w	d1
	lea	(W+$0034).w, a0
	move.b	(a0,d1.w), d0
	bne	CODE_C23593
	lea	(W+$0001).w, a0
	move.b	(a0,d1.w), d0
	cmpi.b	#$08, d0
	bcc	CODE_C23593
	move.b	#$06, d0
	lea	(W+$0001).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$01, d0
	lea	(W+$0033).w, a0
	move.b	d0, (a0,d1.w)

CODE_C23593:
	bra	CODE_C23599

CODE_C23595:
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	clr.b	$37(a5)

CODE_C23599:
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	clr.w	$1A(a5)
	clr.w	$18(a5)
	move.b	$36(a5), d1
	lsl.w	#8, d1
	move.b	$35(a5), d1
	tst.w	d1
	lea	(W+$0008).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	addi.w	#$001F, d0
	STW	d0, $08(a5)
	move.b	#$01, d0
	move.b	d0, $33(a5)

CODE_C235B8:
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jsr	CODE_C102A9
	rts

CODE_C235BF:
	move.b	$33(a5), d0
	beq	CODE_C235CF
	subq.b	#1, $33(a5)
	bne	CODE_C235CF
	move.b	$37(a5), d6
	btst	#7, d6
	beq	CODE_C235CF
	clr.b	$37(a5)
	bra	CODE_C235D5

CODE_C235CF:
	move.b	$25(a5), d0
	move.b	d0, d3
	andi.b	#$0E, d3
	beq	CODE_C235B8

CODE_C235D5:
	LDW	$08(a5), d0
	subi.w	#$0010, d0
	STW	d0, $08(a5)
	STW	d0, $38(a5)
	move.b	#$06, d0
	move.b	d0, $01(a5)
	move.b	#$C0, d0
	move.b	d0, $37(a5)
	clr.b	$33(a5)
	jsr	CODE_C2364A
	bsr	CODE_C23607
	rts

CODE_C235F4:
	addq.b	#1, $33(a5)
	move.b	$33(a5), d0
	cmpi.b	#$20, d0
	bcs	CODE_C235FF
	bra	CODE_C23625

CODE_C235FF:
	andi.b	#$03, d0
	bne	CODE_C23606
	jsr	CODE_C237AF

CODE_C23606:
	rts

CODE_C23607:
	jsr	CODE_C1023D
	andi.b	#$18, d0
	move.b	d0, (W+$0002).w
	move.b	#$08, d0
	move.b	d0, (W+$0000).w

CODE_C23615:
	jsr	CODE_C23678
	subq.b	#1, (W+$0000).w
	bne	CODE_C23615
	rts

CODE_C2361E:
	move.b	(sp)+, d0
	move.b	(sp)+, d0
	jmp	CODE_C23342

CODE_C23625:
	move.b	(sp)+, d0
	move.b	(sp)+, d0
	jmp	CODE_C23346

CODE_C2362C:
	jsr	CODE_C1083B
	bne	CODE_C23647
	jsr	CODE_C237DE
	move.b	#$80, d0
	lea	(W+$000B).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$0F, d0
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	move.w	a5, d0
	subi.w	#$8000, d0
	lea	(W+$0002).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0

CODE_C23647:
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts
