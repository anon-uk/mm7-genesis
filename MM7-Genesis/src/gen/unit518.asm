; ---------------------------------------------------------------------------
; unit518: bank $C2 boss/enemy routines CODE_C25AEB .. CODE_C25D07
; D = current object (a5), DB = $80. Widths from shard annotations.
; ---------------------------------------------------------------------------

CODE_C25AEB:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$10, d0
	move.b	d0, $32(a5)
	move.w	#$ADD4, d0
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0

CODE_C25B02:
	subq.b	#1, $32(a5)
	bne	CODE_C25B23
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.w	#$07D0, d0
	STW	d0, $1A(a5)
	clr.w	$18(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$01, d0
	move.b	d0, $29(a5)

CODE_C25B23:
	rts

CODE_C25B24:
	jsr	CODE_C102A9
	move.b	$1B(a5), d0
	bpl	CODE_C25B3A
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$0B, d0
	jsr	CODE_C03C3C
	move.b	#$04, d0
	move.b	d0, $32(a5)

CODE_C25B3A:
	rts

CODE_C25B3B:
	subq.b	#1, $32(a5)
	bne	CODE_C25B51
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	#$40, d0
	or.b	d0, $37(a5)
	move.b	#$20, d0
	move.b	d0, $32(a5)
	move.b	#$49, d0
	jsr	CODE_C031DA

CODE_C25B51:
	rts

CODE_C25B52:
	subq.b	#1, $32(a5)
	bne	CODE_C25B60
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C

CODE_C25B60:
	rts

CODE_C25B61:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C25B7E
	move.b	#$0C, d0
	move.b	d0, $03(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	move.b	#$20, d0
	move.b	d0, $32(a5)
	clr.b	$29(a5)
	move.b	#$4E, d0
	jsr	CODE_C031DA
	rts

CODE_C25B7E:
	jsr	CODE_C102A9
	rts

CODE_C25B83:
	subq.b	#1, $32(a5)
	bne	CODE_C25B95
	move.b	#$0E, d0
	move.b	d0, $03(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$60, d0
	move.b	d0, $32(a5)

CODE_C25B95:
	rts

CODE_C25B96:
	subq.b	#1, $32(a5)
	bne	CODE_C25BA0
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)

CODE_C25BA0:
	rts

CODE_C25BA1:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C25BA6_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C25BAE:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
	move.b	#$30, d0
	move.b	d0, $32(a5)

CODE_C25BBC:
	subq.b	#1, $32(a5)
	bne	CODE_C25BEA
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$05, d0
	jsr	CODE_C03C3C
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	lsl.b	#1, d0
	move.b	d0, d1
	lea	(DATA_80ADFA).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	STW	d0, $32(a5)
	move.w	#$ADE6, d0
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.b	#$08, d0
	move.b	d0, $36(a5)
	move.b	#$73, d0
	jsr	CODE_C031DA

CODE_C25BEA:
	rts

CODE_C25BEB:
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	move.b	(W+$0C06).w, d3
	lsl.w	#8, d3
	move.b	(W+$0C05).w, d3
	cmp.w	d3, d0
	move	sr, d7
	move.b	#$00, d0
	move	d7, ccr
	bcc	CODE_C25BFA
	move.b	#$40, d0

CODE_C25BFA:
	move.b	d0, (W+$0000).w
	move.b	$14(a5), d0
	andi.b	#$40, d0
	cmp.b	(W+$0000).w, d0
	bne	CODE_C25C23
	move.w	#$0280, d0
	moveq	#0, d1
	move.b	(W+$0000).w, d1
	beq	CODE_C25C13
	move.w	#$FD80, d0

CODE_C25C13:
	STW	d0, (W+$0000).w
	jsr	CODE_C30DB7
	bcs	CODE_C25C23
	move.b	#$80, d0
	or.b	d0, (W+$0C4F).w

CODE_C25C23:
	LDW	$32(a5), d3
	subq.w	#1, d3
	STW	d3, $32(a5)
	bne	CODE_C25C3F
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$06, d0
	jsr	CODE_C03C3C
	move.b	#$40, d0
	move.b	d0, $32(a5)
	move.b	#$5E, d0
	jsr	CODE_C031DA

CODE_C25C3F:
	subq.b	#1, $36(a5)
	bne	CODE_C25CB3
	jsr	CODE_C1083B
	bne	CODE_C25CAD
	move.b	#$01, d0
	lea	(W+$0000).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$12, d0
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$02, d0
	lea	(W+$000B).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$14(a5), d0
	lea	(W+$0014).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$14(a5), d6
	move.w	#$0010, d0
	btst	#6, d6
	beq	CODE_C25C69
	move.w	#$FFF0, d0

CODE_C25C69:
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
	subi.w	#$0014, d0
	lea	(W+$0008).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	jsr	CODE_C1083B
	bne	CODE_C25CAD
	move.b	#$01, d0
	lea	(W+$0000).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$12, d0
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$02, d0
	lea	(W+$000B).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$14(a5), d0
	lea	(W+$0014).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$14(a5), d6
	move.w	#$0004, d0
	btst	#6, d6
	beq	CODE_C25C9F
	move.w	#$FFFC, d0

CODE_C25C9F:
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
	subi.w	#$0014, d0
	lea	(W+$0008).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0

CODE_C25CAD:
	move.b	#$08, d0
	move.b	d0, $36(a5)

CODE_C25CB3:
	rts

CODE_C25CB4:
	subq.b	#1, $32(a5)
	bne	CODE_C25CBE
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)

CODE_C25CBE:
	rts

CODE_C25CBF:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C25CC9_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	rts

CODE_C25CDB:
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	move.b	d0, d1
	lea	(DATA_80AE1A).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $36(a5)

CODE_C25CE7:
	move.b	#$07, d0
	jsr	CODE_C03C3C
	move.b	#$20, d0

CODE_C25CEF:
	move.b	d0, $32(a5)
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.w	#$ADDD, d0
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.b	#$01, d0
	move.b	d0, $35(a5)
	rts

CODE_C25D03:
	subq.b	#1, $32(a5)
	beq.s	U518_s1
	jmp	CODE_C25D56
U518_s1:

CODE_C25D07:
	move.b	#$0C, d0
	jsr	CODE_C03C3C
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	move.b	d0, d1
	lea	(DATA_80AE2E).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $32(a5)
	move.b	#$04, d0
	move.b	d0, $33(a5)
	move.b	#$10, d0
	move.b	d0, $03(a5)
	move.b	$14(a5), d6
	btst	#6, d6
	bne.s	U518_s2
	jmp	CODE_C25D3E
U518_s2:
	move.w	#$0200, d0
	STW	d0, $18(a5)
	clr.w	$1A(a5)
	move.w	#$0040, d0
	move.b	d0, $1D(a5)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0
	clr.b	$1C(a5)
	move.b	#$72, d0
	jsr	CODE_C031DA
	rts

DATA_C25BA6_68k:
	dc.l	CODE_C25BAE
	dc.l	CODE_C25BBC
	dc.l	CODE_C25BEB
	dc.l	CODE_C25CB4

DATA_C25CC9_68k:
	dc.l	CODE_C25CDB
	dc.l	CODE_C25D03
	dc.l	CODE_C25D57
	dc.l	CODE_C25DA6
	dc.l	CODE_C25DD1
	dc.l	CODE_C25E0A
	dc.l	CODE_C25E31
	dc.l	CODE_C25E64
	dc.l	CODE_C25E6C
