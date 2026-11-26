; ---------------------------------------------------------------------------
; unit519: bank $C2 boss/enemy routines CODE_C25D3E .. CODE_C2601F
; D = current object (a5), DB = $80. Widths from shard annotations.
; ---------------------------------------------------------------------------

CODE_C25D3E:
	move.w	#$FE00, d0
	STW	d0, $18(a5)
	clr.w	$1A(a5)
	move.w	#$FFC0, d0
	move.b	d0, $1D(a5)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0
	clr.b	$1C(a5)
	move.b	#$72, d0
	jsr	CODE_C031DA

CODE_C25D56:
	rts

CODE_C25D57:
	subq.b	#1, $32(a5)
	bne	CODE_C25D67
	move.b	#$06, d0
	move.b	d0, $03(a5)
	addq.b	#1, $3A(a5)
	move.b	#$45, d0
	jsr	CODE_C031DA

CODE_C25D67:
	subq.b	#1, $33(a5)
	bne	CODE_C25DA5
	jsr	CODE_C1083B
	bne	CODE_C25D9F
	move.b	#$01, d0
	lea	(W+$0000).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$12, d0
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$04, d0
	lea	(W+$000B).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$14(a5), d0
	lea	(W+$0014).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$14(a5), d6
	move.w	#$0028, d0
	btst	#6, d6
	beq	CODE_C25D91
	move.w	#$FFD8, d0

CODE_C25D91:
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
	addi.w	#$001F, d0
	lea	(W+$0008).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0

CODE_C25D9F:
	move.b	#$04, d0
	move.b	d0, $33(a5)

CODE_C25DA5:
	rts

CODE_C25DA6:
	clr.b	$28(a5)
	move.b	#$A0, d0
	jsr	CODE_C106AD
	cmpi.b	#$00, d0
	beq	CODE_C25DC7
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	$14(a5), d6
	move.w	#$0070, d0
	btst	#6, d6
	beq	CODE_C25DC2
	move.w	#$FF90, d0

CODE_C25DC2:
	move.b	d0, $1D(a5)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0
	rts

CODE_C25DC7:
	jsr	CODE_C1028F
	jsr	CODE_C260FA
	bra	CODE_C25D67

CODE_C25DD0:
	rts

CODE_C25DD1:
	move.b	$14(a5), d6
	btst	#6, d6
	beq	CODE_C25DE2
	move.w	#$0700, d0
	LDW	$18(a5), d3
	cmp.w	d3, d0
	bmi	CODE_C25E02
	bra	CODE_C25DED

CODE_C25DE2:
	LDW	$18(a5), d0
	cmpi.w	#$F900, d0
	bmi	CODE_C25E02

CODE_C25DED:
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	move.b	#$08, d0
	jsr	CODE_C03C3C
	move.w	#$ADEF, d0
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	clr.b	$3A(a5)

CODE_C25E02:
	jsr	CODE_C1028F
	bra	CODE_C25D67

CODE_C25E09:
	rts

CODE_C25E0A:
	move.b	$14(a5), d6
	btst	#6, d6
	bne	CODE_C25E14
	move.b	$19(a5), d0
	bpl	CODE_C25E1E
	bra	CODE_C25E18

CODE_C25E14:
	move.b	$19(a5), d0
	bmi	CODE_C25E1E

CODE_C25E18:
	move.b	$25(a5), d0
	andi.b	#$0C, d0
	beq	CODE_C25E29

CODE_C25E1E:
	move.b	#$0C, d0
	move.b	d0, $03(a5)
	move.b	#$20, d0
	move.b	d0, $32(a5)
	clr.b	$35(a5)
	rts

CODE_C25E29:
	jsr	CODE_C1028F
	bra	CODE_C25D67

CODE_C25E30:
	rts

CODE_C25E31:
	subq.b	#1, $32(a5)
	bne	CODE_C25E63
	move.w	#$ADD4, d0
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.b	$14(a5), d0
	eori.b	#$40, d0
	move.b	d0, $14(a5)
	move.b	$3B(a5), d0
	beq	CODE_C25E4E
	move.b	#$01, d0
	move.b	d0, $36(a5)
	bra	CODE_C25E5B

CODE_C25E4E:
	subq.b	#1, $36(a5)
	move.b	$36(a5), d0
	bne	CODE_C25E5B
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts

CODE_C25E5B:
	move.b	#$0E, d0
	move.b	d0, $03(a5)
	move.b	#$10, d0
	move.b	d0, $32(a5)

CODE_C25E63:
	rts

CODE_C25E64:
	subq.b	#1, $32(a5)
	bne	CODE_C25E6B
	jmp	CODE_C25CE7

CODE_C25E6B:
	rts

CODE_C25E6C:
	subq.b	#1, $32(a5)
	bne	CODE_C25E84
	move.b	#$5E, d0
	jsr	CODE_C031DA
	move.b	#$32, d0
	jsr	CODE_C031DA
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$20, d0
	move.b	d0, $32(a5)

CODE_C25E84:
	bra	CODE_C25D67

CODE_C25E87:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C25E91_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	rts

CODE_C25E9D:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$0A, d0
	jsr	CODE_C03C3C
	move.b	$14(a5), d6
	addq.b	#1, $29(a5)
	move.w	#$0200, d0
	btst	#6, d6
	beq	CODE_C25EB5
	move.w	#$FE00, d0

CODE_C25EB5:
	STW	d0, $18(a5)
	move.w	#$0300, d0
	STW	d0, $1A(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	clr.b	$25(a5)

CODE_C25EC4:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C25EDA
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	move.b	#$10, d0
	move.b	d0, $32(a5)
	clr.b	$29(a5)

CODE_C25EDA:
	jsr	CODE_C102A9
	rts

CODE_C25EDF:
	subq.b	#1, $32(a5)
	bne	CODE_C25EF1
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$10, d0
	move.b	d0, $32(a5)

CODE_C25EF1:
	rts

CODE_C25EF2:
	subq.b	#1, $32(a5)
	bne	CODE_C25F1D
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$18, d0
	move.b	d0, $32(a5)
	move.b	$14(a5), d6
	move.w	#$00A0, d0
	btst	#6, d6
	bne	CODE_C25F10
	move.w	#$FF60, d0

CODE_C25F10:
	STW	d0, $18(a5)
	move.w	#$0400, d0
	STW	d0, $1A(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)

CODE_C25F1D:
	rts

CODE_C25F1E:
	subq.b	#1, $32(a5)
	bne	CODE_C25F2C
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	move.b	#$07, d0
	jsr	CODE_C03C3C

CODE_C25F2C:
	jsr	CODE_C102A9
	rts

CODE_C25F31:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C25F4C
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	move.b	d0, d1
	lea	(DATA_80AE1A).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $36(a5)
	move.b	#$01, d0
	jmp	CODE_C25CEF

CODE_C25F4C:
	jsr	CODE_C102A9
	rts

CODE_C25F51:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C25F5F_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	#$01, d0
	move.b	d0, $38(a5)
	jsr	CODE_C10301
	rts

CODE_C25F67:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$0D, d0
	jsr	CODE_C03C3C
	move.b	#$40, d0
	move.b	d0, $32(a5)
	move.b	#$04, d0
	move.b	d0, $33(a5)

CODE_C25F79:
	subq.b	#1, $33(a5)
	bne	CODE_C25FDE
	jsr	CODE_C1023D
	move.b	d0, (W+$0000).w
	move.b	#$C0, d0
	move.b	d0, (W+$0002).w
	clr.b	(W+$0003).w
	jsr	CODE_C1023D
	andi.b	#$01, d0
	beq	CODE_C25FA2
	LDW	(W+$0002).w, d0
	eori.w	#$FFFF, d0
	addq.w	#1, d0
	STW	d0, (W+$0002).w

CODE_C25FA2:
	jsr	CODE_C1083B
	bne	CODE_C25FD8
	move.b	#$01, d0
	lea	(W+$0000).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$18, d0
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$02, d0
	lea	(W+$000B).w, a0
	move.b	d0, (a0,d1.w)
	move.b	(W+$0000).w, d0
	lea	(W+$001A).w, a0
	move.b	d0, (a0,d1.w)
	andi.b	#$03, d0
	move.b	d0, d2
	lea	(DATA_80AE2A).l, a0
	move.b	(a0,d2.w), d0
	lea	(W+$001B).w, a0
	move.b	d0, (a0,d1.w)
	LDW	(W+$0002).w, d0
	lea	(W+$0018).w, a0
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
	LDW	$08(a5), d0
	lea	(W+$0008).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0

CODE_C25FD8:
	move.b	#$03, d0
	move.b	d0, $33(a5)

CODE_C25FDE:
	subq.b	#1, $32(a5)
	bne	CODE_C2601F
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$40, d0
	move.b	d0, d3
	not.b	d3
	and.b	d3, $14(a5)
	LDW	(W+$1DFC).w, d0
	addi.w	#$0080, d0
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	cmp.w	d3, d0
	bcs	CODE_C25FFC
	move.b	#$40, d0
	or.b	d0, $14(a5)

CODE_C25FFC:
	move.b	#$07, d0
	jsr	CODE_C03C3C
	clr.w	$18(a5)
	clr.b	$1D(a5)
	clr.b	$1E(a5)
	clr.w	$1A(a5)
	move.w	#$ADDD, d0
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.b	#$30, d0
	move.b	d0, $1C(a5)
	move.b	#$01, d0
	move.b	d0, $35(a5)
	addq.b	#1, $29(a5)
	move.b	#$20, d0
	move.b	d0, $32(a5)

CODE_C2601F:
	rts

DATA_C25E91_68k:
	dc.l	CODE_C25E9D
	dc.l	CODE_C25EC4
	dc.l	CODE_C25EDF
	dc.l	CODE_C25EF2
	dc.l	CODE_C25F1E
	dc.l	CODE_C25F31

DATA_C25F5F_68k:
	dc.l	CODE_C25F67
	dc.l	CODE_C25F79
	dc.l	CODE_C26020
	dc.l	CODE_C26035
