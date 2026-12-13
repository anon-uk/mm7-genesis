; ---------------------------------------------------------------------------
; unit403: Bank $C0 unported routines CODE_C01B1E .. CODE_C01D13
; Debug sprite viewer helpers: hex tile formatting, position/flip/frame
; controls, graphics/palette loader, and hitbox overlay sprites.
; All routines here run with D = $0C00 (a5 = W+$0C00) unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C01B1E (A16 X8 on entry, D=$0C00, DB=$80): format $0000 as 2 hex tiles
CODE_C01B1E:
	lea	DATA_80E089, a0
	lea	(W+$0600).w, a1
	LDW	(W+$0000).w, d0
	andi.w	#$00F0, d0
	lsr.w	#4, d0
	moveq	#0, d2
	move.b	d0, d2				; TAY (X8)
	moveq	#0, d0
	move.b	(a0,d2.w), d0			; LDA DATA_80E089,y : AND #$00FF
	ori.w	#$2800, d0
	STWB	d0, 4(a1,d1.w), 5(a1,d1.w)	; STA $0604,x
	LDW	(W+$0000).w, d0
	andi.w	#$000F, d0
	move.b	d0, d2				; TAY (X8)
	moveq	#0, d0
	move.b	(a0,d2.w), d0
	ori.w	#$2800, d0
	STWB	d0, 6(a1,d1.w), 7(a1,d1.w)	; STA $0606,x
	move.b	#$80, d0			; SEP #$20
	move.b	d0, 0(a1,d1.w)
	move.b	#$08, d0
	move.b	d0, 3(a1,d1.w)
	rts

; -- CODE_C01B55 (A8 X8, D=$0C00) -------------------------------------------
CODE_C01B55:
	move.b	(W+$00A2).w, d0
	andi.b	#$40, d0
	beq	CODE_C01B60
	jsr	CODE_C03C17
CODE_C01B60:
	rts

; -- CODE_C01B61 (A8 X8, D=$0C00): move preview sprite X/Y ------------------
CODE_C01B61:
	move.b	(W+$00A1).w, d0
	andi.b	#$80, d0
	beq	CODE_C01BA6
	move.b	(W+$00A2).w, d0
	move.b	d0, d3
	andi.b	#$03, d3			; BIT #$03
	beq	CODE_C01B8A
	btst	#1, d0				; BIT #$02 : REP #$20 : BEQ
	beq	CODE_C01B7D
	LDWB	$05(a5), $06(a5), d0
	subq.w	#1, d0
	bra	CODE_C01B83
CODE_C01B7D:
	LDWB	$05(a5), $06(a5), d0
	addq.w	#1, d0
CODE_C01B83:
	STWB	d0, $05(a5), $06(a5)
	move.b	(W+$00A2).w, d0			; SEP #$20
CODE_C01B8A:
	move.b	d0, d3
	andi.b	#$0C, d3			; BIT #$0C
	beq	CODE_C01BA6
	btst	#3, d0				; BIT #$08 : REP #$20 : BEQ
	beq	CODE_C01B9C
	LDW	$08(a5), d0
	subq.w	#1, d0
	bra	CODE_C01BA2
CODE_C01B9C:
	LDW	$08(a5), d0
	addq.w	#1, d0
CODE_C01BA2:
	STW	d0, $08(a5)
CODE_C01BA6:
	rts

; -- CODE_C01BA7 (A8 X8, D=$0C00): flip & animation frame step --------------
CODE_C01BA7:
	move.b	(W+$00A1).w, d0
	andi.b	#$40, d0
	beq	CODE_C01BC9
	move.b	(W+$00A6).w, d0
	andi.b	#$03, d0
	beq	CODE_C01BBB
	move.b	$14(a5), d0
	eori.b	#$40, d0
	move.b	d0, $14(a5)
CODE_C01BBB:
	move.b	(W+$00A6).w, d0
	andi.b	#$0C, d0
	beq	CODE_C01BC8
	move.b	$14(a5), d0
	eori.b	#$80, d0
	move.b	d0, $14(a5)
CODE_C01BC8:
	rts

CODE_C01BC9:
	move.b	(W+$00A1).w, d0
	btst	#7, d0				; BIT #$80
	bne	CODE_C01C12
	move.b	(W+$00A6).w, d0
	move.b	d0, d3
	andi.b	#$03, d3			; BIT #$03
	beq	CODE_C01C12
	btst	#1, d0				; BIT #$02
	beq	CODE_C01BE7
	move.b	$70(a5), d0
	subq.b	#1, d0
	bmi	CODE_C01C12
	move.b	d0, $70(a5)
	jsr	CODE_C03C3C
	rts

CODE_C01BE7:
	; PHB : LDX #$C4 : PHX : PLB (DB = $C4)
	move.b	$70(a5), d0
	addq.b	#1, d0
	lsl.b	#1, d0
	andi.w	#$00FF, d0			; REP #$30 : AND #$00FF
	move.w	d0, -(sp)			; PHA
	moveq	#0, d0
	move.b	$12(a5), d0			; LDA $12 : AND #$00FF
	add.w	d0, d0				; ASL
	move.w	d0, d1				; TAX
	lea	DATA_C40000, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0	; LDA DATA_C40000,x (16)
	STWB	d0, $71(a5), $72(a5)		; STA $71 (odd)
	moveq	#0, d2
	move.w	(sp)+, d2			; PLY (16-bit)
	moveq	#0, d3
	move.w	d0, d3
	lea	(SNESROM+$040000).l, a0		; bank $C4
	adda.l	d3, a0
	LDWB	(a0,d2.l), 1(a0,d2.l), d0	; LDA ($71),y (16)
	andi.w	#$00FF, d1			; SEP #$30 (preserve Z via tst.w after)
	andi.w	#$00FF, d2
	tst.w	d0
	beq	CODE_C01C13
	; PLB
	addq.b	#1, $70(a5)
	move.b	$70(a5), d0
	jsr	CODE_C03C3C
CODE_C01C12:
	rts
CODE_C01C13:
	; PLB
	rts

; -- CODE_C01C15 (A8 X8, D=$0C00): load preview palette & GFX set -----------
CODE_C01C15:
	moveq	#0, d1
	move.b	$12(a5), d1			; LDA $12 : TAX
	lea	DATA_C01EAE, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C008E8
	moveq	#0, d1
	move.b	$12(a5), d1
	lea	DATA_C01F4C, a0
	move.b	(a0,d1.w), d0
	cmpi.b	#$FF, d0
	beq	CODE_C01C53
	move.b	d0, (W+$0098).w
	moveq	#$60, d1			; LDX #$60
	move.w	#$1637, d0			; REP #$30 : LDA #$1637 : STA $002C
	STW	d0, (W+$002C).w
	jsr	CODE_C0015B
CODE_C01C3B:
	jsr	CODE_C00114
	LDW	(W+$0090).w, d0			; LDA $0090 (16)
	tst.w	d0
	bne	CODE_C01C3B
	move.l	a5, -(sp)			; PHD
	lea	(W).w, a5			; LDA #$0000 : TCD
	move.w	#$6000, d0
	STWB	d0, (W+$EF).w, (W+$F0).w	; STA $EF (odd)
	jsr	CODE_C017E3
	movea.l	(sp)+, a5			; PLD
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
CODE_C01C53:
	clr.b	$73(a5)
	moveq	#0, d0				; REP #$30 : LDA $12 : AND #$00FF
	move.b	$12(a5), d0
	add.w	d0, d0				; ASL
	move.w	d0, d1				; TAX
	lea	DATA_C01D72, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0	; LDA.l DATA_C01D72,x
	STW	d0, $2C(a5)			; STA $2C (even)
	andi.w	#$00FF, d1			; SEP #$30 (check CMP #$FFFF after)
	andi.w	#$00FF, d2
	cmpi.w	#$FFFF, d0
	beq	CODE_C01C6D
	addq.b	#1, $73(a5)
CODE_C01C6D:
	move.b	#$00, d0
	move.b	d0, $70(a5)
	jsr	CODE_C03C3C
	rts

; -- CODE_C01C76 (A8 X8, D=$0C00): debug hitbox corner sprites --------------
CODE_C01C76:
	move.b	#$04, d0
	move.b	d0, (W+$00DD).w
	clr.b	(W+$0900).w
	move.b	(W+$00A8).w, d0
	andi.b	#$40, d0
	bne	CODE_C01CC1
	move.b	(W+$00A8).w, d0
	andi.b	#$03, d0
	beq	CODE_C01CA2
	moveq	#0, d1
	move.b	$75(a5), d1			; LDX $75
	andi.b	#$02, d0
	bne	CODE_C01C9A
	addq.b	#1, d1
	cmpi.b	#$80, d1
	bne	CODE_C01CA0
	subq.b	#1, d1
	bra	CODE_C01CA0
CODE_C01C9A:
	subq.b	#1, d1
	cmpi.b	#$7F, d1
	bne	CODE_C01CA0
	addq.b	#1, d1
CODE_C01CA0:
	move.b	d1, $75(a5)
CODE_C01CA2:
	move.b	(W+$00A8).w, d0
	andi.b	#$0C, d0
	beq	CODE_C01CF3
	moveq	#0, d1
	move.b	$76(a5), d1			; LDX $76
	andi.b	#$08, d0
	bne	CODE_C01CB7
	addq.b	#1, d1
	cmpi.b	#$80, d1
	bne	CODE_C01CBD
	subq.b	#1, d1
	bra	CODE_C01CBD
CODE_C01CB7:
	subq.b	#1, d1
	cmpi.b	#$7F, d1
	bne	CODE_C01CBD
	addq.b	#1, d1
CODE_C01CBD:
	move.b	d1, $76(a5)
	bra	CODE_C01CF3

CODE_C01CC1:
	move.b	(W+$00A8).w, d0
	andi.b	#$03, d0
	beq	CODE_C01CDA
	moveq	#0, d1
	move.b	$77(a5), d1			; LDX $77
	andi.b	#$02, d0
	bne	CODE_C01CD4
	addq.b	#1, d1
	bpl	CODE_C01CD8
	subq.b	#1, d1
	bra	CODE_C01CD8
CODE_C01CD4:
	subq.b	#1, d1
	bpl	CODE_C01CD8
	addq.b	#1, d1
CODE_C01CD8:
	move.b	d1, $77(a5)
CODE_C01CDA:
	move.b	(W+$00A8).w, d0
	andi.b	#$0C, d0
	beq	CODE_C01CF3
	moveq	#0, d1
	move.b	$78(a5), d1			; LDX $78
	andi.b	#$08, d0
	bne	CODE_C01CED
	addq.b	#1, d1
	bpl	CODE_C01CF1
	subq.b	#1, d1
	bra	CODE_C01CF1
CODE_C01CED:
	subq.b	#1, d1
	bpl	CODE_C01CF1
	addq.b	#1, d1
CODE_C01CF1:
	move.b	d1, $78(a5)

CODE_C01CF3:
	moveq	#0, d0				; REP #$20 : LDA $75 : AND #$00FF
	move.b	$75(a5), d0
	LDW	$80(a5), d3			; BIT.b $80 (direct page $80)
	and.w	d0, d3
	beq	CODE_C01D01
	ori.w	#$FF00, d0
CODE_C01D01:
	LDWB	$05(a5), $06(a5), d3		; CLC : ADC $05
	add.w	d3, d0
	STW	d0, (W+$0000).w			; STA $0000
	moveq	#0, d0				; LDA $76 : AND #$00FF
	move.b	$76(a5), d0
	LDW	$80(a5), d3			; BIT.b $80 (direct page $80)
	and.w	d0, d3
	beq	CODE_C01D13
	ori.w	#$FF00, d0
CODE_C01D13:
	LDW	$08(a5), d3			; CLC : ADC $08
	add.w	d3, d0
	STW	d0, (W+$0002).w			; STA $0002
	move.b	#$39, d0			; SEP #$20
	move.b	d0, (W+$0703).w
	st	(GEN_OAMDIRTY).l		; Genesis: OAM written outside a fused build
	move.b	#$79, d0
	move.b	d0, (W+$0707).w
	move.b	#$B9, d0
	move.b	d0, (W+$070B).w
	move.b	#$F9, d0
	move.b	d0, (W+$070F).w
	clr.b	(W+$0702).w
	clr.b	(W+$0706).w
	clr.b	(W+$070A).w
	clr.b	(W+$070E).w
	move.b	(W+$0000).w, d0
	sub.b	$77(a5), d0			; SEC : SBC $77
	move.b	d0, (W+$0700).w
	move.b	d0, (W+$0708).w
	move.b	(W+$0002).w, d0
	sub.b	$78(a5), d0			; SEC : SBC $78
	move.b	d0, (W+$0701).w
	move.b	d0, (W+$0705).w
	move.b	(W+$0000).w, d0
	add.b	$77(a5), d0			; CLC : ADC $77
	subq.b	#8, d0				; SEC : SBC #$08
	move.b	d0, (W+$0704).w
	move.b	d0, (W+$070C).w
	move.b	(W+$0002).w, d0
	add.b	$78(a5), d0			; CLC : ADC $78
	subq.b	#8, d0				; SEC : SBC #$08
	move.b	d0, (W+$0709).w
	move.b	d0, (W+$070D).w
	rts
