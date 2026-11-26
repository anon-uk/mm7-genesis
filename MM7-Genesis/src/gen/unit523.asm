; ---------------------------------------------------------------------------
; unit523: bank $C2 boss/enemy routines CODE_C26734 .. CODE_C26998
; D = current object (a5), DB = $80. Widths from shard annotations.
; ---------------------------------------------------------------------------

CODE_C26734:
	move.b	$3B(a5), d0
	lsl.b	#1, d0
	move.b	d0, d1
	lea	(DATA_C26972).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2674A_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

CODE_C26764:
	jsr	CODE_C30163
	move.b	$36(a5), d0
	beq	CODE_C26770
	subq.b	#1, $36(a5)
	bra	CODE_C26796

CODE_C26770:
	move.w	#$0040, d0
	bsr	CODE_C2685C
	bcc	CODE_C2677E
	moveq	#$01, d1
	bra	CODE_C26788

CODE_C2677E:
	move.w	#$00C0, d0
	bsr	CODE_C2685C
	bcc	CODE_C26796
	moveq	#$00, d1

CODE_C26788:
	move.b	d1, $32(a5)
	move.b	d1, $3B(a5)
	move.b	#$02, d0
	move.b	d0, $3A(a5)
	addq.b	#1, $02(a5)
	addq.b	#1, $02(a5)

CODE_C26796:
	jsr	CODE_C03C17
	bra	CODE_C2687A

CODE_C2679D:
	addq.b	#1, $02(a5)
	addq.b	#1, $02(a5)
	move.b	$32(a5), d0
	cmp.b	$37(a5), d0
	beq	CODE_C267B0
	move.b	d0, $37(a5)
	bsr	CODE_C2684D
	jsr	CODE_C03C3C

CODE_C267B0:
	bra	CODE_C2687A

CODE_C267B3:
	jsr	CODE_C30163
	move.b	$17(a5), d0
	cmpi.b	#$80, d0
	bne	CODE_C267D8
	move.b	$16(a5), d0
	cmpi.b	#$01, d0
	bne	CODE_C267D8
	addq.b	#1, $02(a5)
	addq.b	#1, $02(a5)
	move.b	#$03, d0
	move.b	d0, $39(a5)
	move.b	#$0A, d0
	move.b	d0, $38(a5)
	bsr	CODE_C2684D
	jsr	CODE_C03C3C
	bra	CODE_C267DC

CODE_C267D8:
	jsr	CODE_C03C17

CODE_C267DC:
	bra	CODE_C2687A

CODE_C267DF:
	move.b	$3A(a5), d0
	beq	CODE_C267EE
	subq.b	#1, $3A(a5)
	bne	CODE_C267EE
	move.b	$0E(a5), d0
	beq	CODE_C267EE
	bsr	CODE_C268D4

CODE_C267EE:
	move.b	$17(a5), d0
	cmpi.b	#$80, d0
	bne	CODE_C26807
	move.b	$16(a5), d0
	cmpi.b	#$01, d0
	bne	CODE_C26807
	addq.b	#1, $02(a5)
	addq.b	#1, $02(a5)
	bsr	CODE_C2684D
	jsr	CODE_C03C3C
	bra	CODE_C2680B

CODE_C26807:
	jsr	CODE_C03C17

CODE_C2680B:
	bra	CODE_C2687A

CODE_C2680E:
	subq.b	#1, $38(a5)
	bne	CODE_C2683A
	move.b	#$0A, d0
	move.b	d0, $38(a5)
	subq.b	#1, $39(a5)
	beq	CODE_C2682B
	move.b	#$02, d0
	move.b	d0, $3A(a5)
	move.b	#$08, d0
	move.b	d0, $02(a5)
	bsr	CODE_C2684D
	jsr	CODE_C03C3C
	bra	CODE_C2683A

CODE_C2682B:
	move.b	#$78, d0
	move.b	d0, $36(a5)
	move.b	#$00, d0
	move.b	d0, $02(a5)
	bsr	CODE_C2684D
	jsr	CODE_C03C3C

CODE_C2683A:
	bra	CODE_C2687A

CODE_C2683D:
	jsr	CODE_C102CD
	LDW	$1A(a5), d0
	LDW	$1C(a5), d3
	add.w	d3, d0
	STW	d0, $1A(a5)
	bra	CODE_C268AF

CODE_C2684D:
	move.b	$02(a5), d0
	add.b	$32(a5), d0
	move.b	d0, d1
	lea	(DATA_C26758).l, a0
	move.b	(a0,d1.w), d0
	rts

CODE_C2685C:
	STW	d0, (W+$0002).w
	lsl.w	#1, d0
	STW	d0, (W+$0004).w
	move.b	(W+$0C06).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	tst.w	d0
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	sub.w	d3, d0
	LDW	(W+$0002).w, d3
	add.w	d3, d0
	bmi	CODE_C26878
	LDW	(W+$0004).w, d3
	cmp.w	d3, d0
	beq	CODE_C26876
	bcc	CODE_C26878

CODE_C26876:
	ori	#$11, ccr
	rts

CODE_C26878:
	andi	#$EE, ccr
	rts

CODE_C2687A:
	move.b	$33(a5), d0
	or.b	d0, $14(a5)
	jsr	CODE_C30450
	beq	CODE_C2689F
	bcs	CODE_C2689F
	bpl	CODE_C2689B

CODE_C2688B:
	jsr	CODE_C10165
	move.b	#$04, d0
	jsr	CODE_C107BF

CODE_C26895:
	move.b	#$04, d0
	move.b	d0, $01(a5)
	bra	CODE_C268AD

CODE_C2689B:
	move.b	#$0E, d0
	move.b	d0, d3
	not.b	d3
	and.b	d3, $14(a5)

CODE_C2689F:
	jsr	CODE_C3054F
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcs	CODE_C26895

CODE_C268AD:
	rts

CODE_C268AF:
	jsr	CODE_C30450
	beq	CODE_C268BC
	bcs	CODE_C268BC
	bra	CODE_C2688B

CODE_C268BC:
	jsr	CODE_C3054F
	bcs	CODE_C268CE
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcs	CODE_C26895
	bra	CODE_C268AD

CODE_C268CE:
	jsr	CODE_C10165
	bra	CODE_C26895

CODE_C268D4:
	jsr	CODE_C10893
	bne	CODE_C26944
	move.w	d1, d2
	LDW	$32(a5), d0
	andi.w	#$00FF, d0
	lea	(W+$0032).w, a0
	move.b	d0, (a0,d2.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d2.w)
	ror.w	#8, d0
	lsl.w	#1, d0
	lsl.w	#1, d0
	lsl.w	#1, d0
	lsl.w	#1, d0
	move.w	d0, d1
	lea	(DATA_C26952).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	STW	d0, (W+$0004).w
	STW	d0, (W+$0008).w
	lea	(DATA_C26952+$02).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	STW	d0, (W+$0006).w
	LDW	$08(a5), d3
	add.w	d3, d0
	lea	(W+$0008).w, a0
	move.b	d0, (a0,d2.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d2.w)
	ror.w	#8, d0
	LDW	$14(a5), d0
	move.w	d0, d3
	andi.w	#$0040, d3
	beq	CODE_C26913
	move.w	#$0000, d0
	LDW	(W+$0008).w, d3
	sub.w	d3, d0
	STW	d0, (W+$0008).w

CODE_C26913:
	LDW	(W+$0008).w, d0
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	lea	(W+$0005).w, a0
	move.b	d0, (a0,d2.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d2.w)
	ror.w	#8, d0
	move.w	#$0001, d0
	lea	(W+$0000).w, a0
	move.b	d0, (a0,d2.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d2.w)
	ror.w	#8, d0
	move.b	$39(a5), d0
	lea	(W+$0039).w, a0
	move.b	d0, (a0,d2.w)
	move.b	$0A(a5), d0
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d2.w)
	move.b	#$01, d0
	lea	(W+$000B).w, a0
	move.b	d0, (a0,d2.w)
	move.b	$14(a5), d0
	lea	(W+$0033).w, a0
	move.b	d0, (a0,d2.w)
	move.b	#$29, d0
	jsr	CODE_C031DA
	move.b	#$B5, d0
	jsr	CODE_C101BC

CODE_C26944:
	rts

CODE_C26946:
	addq.b	#1, $01(a5)
	addq.b	#1, $01(a5)
	clr.b	$02(a5)
	rts

CODE_C2694D:
	jsr	CODE_C108DE
	rts

CODE_C26978:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2697D_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C26981:
	jsr	CODE_C3024A
	move.b	(WRAM7E+$7E41).l, d0
	addq.b	#1, d0
	move.b	d0, $32(a5)
	clr.w	$3A(a5)
	clr.w	$38(a5)
	clr.w	$36(a5)
	moveq	#$00, d1
	moveq	#$10, d2

CODE_C26998:
	lea	(W+$03E0).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	lea	(W+$04A0).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	addq.b	#1, d1
	addq.b	#1, d1
	subq.b	#1, d2
	bne	CODE_C26998
	move.b	#$01, d0
	move.b	d0, (W+$00C9).w
	move.b	d0, $34(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	rts

DATA_C2674A_68k:
	dc.l	CODE_C26764
	dc.l	CODE_C2679D
	dc.l	CODE_C267B3
	dc.l	CODE_C267B3
	dc.l	CODE_C267DF
	dc.l	CODE_C2680E
	dc.l	CODE_C2683D

DATA_C2697D_68k:
	dc.l	CODE_C26981
	dc.l	CODE_C269B3
