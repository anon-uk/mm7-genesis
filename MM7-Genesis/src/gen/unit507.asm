; ---------------------------------------------------------------------------
; unit507: bank $C2 boss/enemy routines CODE_C2291C .. CODE_C22C31
; D = current object (a5), DB = $80. Widths from shard annotations.
; ---------------------------------------------------------------------------

CODE_C2291C:
	move.b	#$18, d0
	move.b	d0, $34(a5)

CODE_C22923:
	jsr	CODE_C10893
	bne	CODE_C22959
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
	move.b	#$01, d0
	lea	(W+$0000).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$00, d0
	lea	(W+$0001).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$0A(a5), d0
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$02, d0
	lea	(W+$000B).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$34(a5), d0
	lea	(W+$003B).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$34(a5), d0
	subi.b	#$04, d0
	move	sr, d7
	move.b	d0, $34(a5)
	move	d7, ccr
	bpl	CODE_C22923

CODE_C22959:
	clr.b	$01(a5)
	move.b	#$02, d0
	move.b	d0, $0B(a5)
	move.b	#$1C, d0
	move.b	d0, $3B(a5)
	rts

CODE_C22979:
	move.b	$33(a5), d0
	or.b	d0, $14(a5)
	LDW	(W+$0BE2).w, d0
	STW	d0, $08(a5)
	jmp	CODE_C22992

CODE_C22A11:
	move.b	$33(a5), d0
	or.b	d0, $14(a5)
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcs	CODE_C22A29
	subq.b	#1, $3A(a5)
	bne	CODE_C22A30

CODE_C22A29:
	bsr	CODE_C2291C
	move.b	#$FF, d0
	move.b	d0, $32(a5)

CODE_C22A30:
	rts

CODE_C22A31:
	addq.b	#1, $02(a5)
	addq.b	#1, $02(a5)
	rts

CODE_C22A36:
	jsr	CODE_C102CD
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	move.b	$0E(a5), d0
	beq	CODE_C22A4F
	jsr	CODE_C3054F
	move.b	$17(a5), d0
	bmi	CODE_C22A4F
	rts

CODE_C22A4F:
	addq.b	#1, $01(a5)
	addq.b	#1, $01(a5)
	rts

CODE_C22A9C:
	move.b	$32(a5), d0
	or.b	d0, $14(a5)
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C22ADA_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	bsr	CODE_C22C17
	jsr	CODE_C10301
	jsr	CODE_C30450
	beq	CODE_C22AC7
	bpl	CODE_C22AC3
	jsr	CODE_C10165
	move.b	#$01, d0
	jsr	CODE_C107BF
	jsr	CODE_C108DE
	rts

CODE_C22AC3:
	move.b	#$0E, d0
	move.b	d0, d3
	not.b	d3
	and.b	d3, $14(a5)

CODE_C22AC7:
	jsr	CODE_C3054F
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc	CODE_C22AD9
	jsr	CODE_C108DE

CODE_C22AD9:
	rts

CODE_C22AE2:
	jsr	CODE_C3024A
	move.b	$14(a5), d0
	move.b	d0, $32(a5)
	clr.b	$33(a5)
	bra	CODE_C22BA0

CODE_C22AEF:
	move.b	$17(a5), d6
	btst	#7, d6
	beq	CODE_C22B08
	move.b	#$43, d0
	jsr	CODE_C031DA
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$01, d0
	move.b	d0, $29(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	rts

CODE_C22B08:
	jsr	CODE_C03C17
	rts

CODE_C22B0D:
	move.b	$0B(a5), d0
	beq	CODE_C22B15
	jsr	CODE_C30163

CODE_C22B15:
	move.b	$1B(a5), d6
	btst	#7, d6
	beq	CODE_C22B40
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C22B5A
	move.b	#$06, d0
	move.b	d0, $01(a5)
	move.b	$34(a5), d0
	beq	CODE_C22B2B
	addq.b	#1, $33(a5)
	bra	CODE_C22B2D

CODE_C22B2B:
	clr.b	$33(a5)

CODE_C22B2D:
	move.b	#$02, d0
	jsr	CODE_C03C3C
	clr.b	$29(a5)
	clr.w	$18(a5)
	clr.w	$1A(a5)
	clr.w	$1C(a5)
	rts

CODE_C22B40:
	move.b	$25(a5), d0
	andi.b	#$01, d0
	beq	CODE_C22B5A
	move.b	#$43, d0
	jsr	CODE_C031DA
	LDW	$1A(a5), d0
	eori.w	#$FFFF, d0
	addq.w	#1, d0
	STW	d0, $1A(a5)
	bra	CODE_C22B6F

CODE_C22B5A:
	move.b	$25(a5), d0
	andi.b	#$0C, d0
	beq	CODE_C22B6F
	move.b	#$43, d0
	jsr	CODE_C031DA
	move.b	$14(a5), d0
	eori.b	#$40, d0
	move.b	d0, $14(a5)
	bsr	CODE_C22BCC

CODE_C22B6F:
	jsr	CODE_C03C17
	jsr	CODE_C22BDD
	rts

CODE_C22B78:
	move.b	$17(a5), d0
	bpl	CODE_C22B88
	move.b	$34(a5), d0
	beq	CODE_C22BA0
	move.b	$33(a5), d0
	cmpi.b	#$03, d0
	bne	CODE_C22B8D
	bra	CODE_C22B97

CODE_C22B88:
	jsr	CODE_C03C17
	rts

CODE_C22B8D:
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	cmpi.b	#$0A, d0
	bcc	CODE_C22BA0

CODE_C22B97:
	moveq	#$00, d1
	move.w	#$07E7, d0
	bra	CODE_C22BAF

CODE_C22BA0:
	moveq	#0, d2
	move.b	$33(a5), d2
	bne	CODE_C22BA8
	jsr	CODE_C30163

CODE_C22BA8:
	moveq	#$01, d1
	move.w	#$0593, d0

CODE_C22BAF:
	STW	d0, $1A(a5)
	move.b	d1, $34(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	$0C(a5), d0
	lsl.w	#8, d0
	move.b	$0B(a5), d0
	tst.w	d0
	andi.w	#$00FF, d0
	bne	CODE_C22BD8

CODE_C22BCC:
	move.b	$14(a5), d6
	lsl.w	#8, d6
	move.b	$13(a5), d6
	move.w	#$0180, d0
	btst	#14, d6
	bne	CODE_C22BD8
	move.w	#$FE80, d0

CODE_C22BD8:
	STW	d0, $18(a5)
	rts

CODE_C22BDD:
	LDW	$1C(a5), d0
	andi.w	#$00FF, d0
	STW	d0, (W+$0000).w
	move.w	d0, d3
	andi.w	#$0080, d3
	beq	CODE_C22BF2
	ori.w	#$FF00, d0
	STW	d0, (W+$0000).w

CODE_C22BF2:
	LDW	$1A(a5), d0
	LDW	(W+$0000).w, d3
	sub.w	d3, d0
	bmi	CODE_C22C04
	cmpi.w	#$0800, d0
	bcs	CODE_C22C0E
	move.w	#$07FF, d0
	bra	CODE_C22C0E

CODE_C22C04:
	cmpi.w	#$F800, d0
	beq	CODE_C22C0B
	bcc	CODE_C22C0E

CODE_C22C0B:
	move.w	#$F801, d0

CODE_C22C0E:
	STW	d0, $1A(a5)
	jsr	CODE_C102CD
	rts

CODE_C22C17:
	move.b	$14(a5), d0
	lsl.w	#8, d0
	move.b	$13(a5), d0
	tst.w	d0
	andi.w	#$00FF, d0
	STW	d0, (W+$0000).w
	lsl.w	#1, d0
	lsl.w	#1, d0
	lsl.w	#1, d0
	LDW	(W+$0000).w, d3
	add.w	d3, d0
	addi.w	#$AA5A, d0
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	rts

CODE_C22C31:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C22C83_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$33(a5), d0
	or.b	d0, $14(a5)
	jsr	CODE_C10301
	jsr	CODE_C03C17
	jsr	CODE_C3054F
	jsr	CODE_C30450
	jsr	CODE_C15DB5
	bvc.s	U507_s1
	jmp	CODE_C22C72
U507_s1:
	bne.s	U507_s2
	jmp	CODE_C22C68
U507_s2:
	bcc.s	U507_s3
	jmp	CODE_C22C68
U507_s3:
	bmi.s	U507_s4
	jmp	CODE_C22C64
U507_s4:
	jsr	CODE_C10165
	move.b	#$00, d0
	jsr	CODE_C107BF
	jmp	CODE_C22C72

DATA_C22ADA_68k:
	dc.l	CODE_C22AE2
	dc.l	CODE_C22AEF
	dc.l	CODE_C22B0D
	dc.l	CODE_C22B78

DATA_C22C83_68k:
	dc.l	CODE_C22C89
	dc.l	CODE_C22CCC
	dc.l	CODE_C22D1E
