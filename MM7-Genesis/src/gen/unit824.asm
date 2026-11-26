; ---------------------------------------------------------------------------
; unit824: Bank $D8 Versus Mode projectile & melee hitbox objects
;          (CODE_D89ACE..CODE_D89CDD).
; DB = $80, D = projectile object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_D89ACE:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D89AF8_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D89AF8,x)
CODE_D89AD3:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	clr.b	(W+$0000).w			; STZ $0000
CODE_D89AD8:
	jsr	CODE_C15013			; JSL CODE_C15013 : BCS
	bcs.s	CODE_D89AF7
CODE_D89ADE:
	clr.b	$2F(a5)
	clr.b	$0B(a5)
	LDW	$0C(a5), d1			; REP #$10 : LDX $0C
	lea	(W).w, a0
	move.b	(W+$0000).w, d0
	beq.s	CODE_D89AF0
	subq.b	#1, $33(a0,d1.w)		; DEC $0033,x
	bra.s	CODE_D89AF3

CODE_D89AF0:
	subq.b	#1, $32(a0,d1.w)		; DEC $0032,x
CODE_D89AF3:
	jsr	CODE_C108EF
CODE_D89AF7:
	rts

DATA_D89AF8_68k:
	dc.l	CODE_D89AFC
	dc.l	CODE_D89B5C

CODE_D89AFC:
	move.b	#$01, d0
	move.b	d0, $31(a5)
	move.b	#$01, d0
	jsr	CODE_C031DA
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	d0, $0F(a5)
	clr.b	$15(a5)
	clr.b	$36(a5)
	clr.b	$2F(a5)
	move.b	#$09, d0
	move.b	d0, $12(a5)
	move.b	#$12, d0
	jsr	CODE_C03C3C
	jsr	CODE_D89DB9			; REP #$10 : JSR CODE_D89DB9
	move.b	$14(a5), d0
	andi.b	#$F1, d0
	ori.b	#$06, d0
	move.b	d0, $14(a5)
	move.w	#$0400, d0			; REP #$20 : LDA #$0400
	jsr	CODE_C15046
	move.w	#$A552, d0			; LDA #DATA_80A552 : STA $23
	STWB	d0, $23(a5), $24(a5)
CODE_D89B37:
	move.w	#$0006, d0			; LDA #$0006 : STA $0000
	STW	d0, (W+$0000).w
	move.w	#$0018, d0			; LDA #$0018 : STA $0002
	STW	d0, (W+$0002).w
CODE_D89B43:
	LDW	$08(a5), d0			; LDA $08 : SEC : SBC $0000 : STA $08
	LDW	(W+$0000).w, d3
	sub.w	d3, d0
	STW	d0, $08(a5)
	LDW	(W+$0002).w, d0			; LDA $0002 : BIT $13 (A16) : BVS
	btst	#6, $14(a5)
	bne.s	CODE_D89B56
	neg.w	d0				; EOR #$FFFF : INC
CODE_D89B56:
	LDWB	$05(a5), $06(a5), d3		; CLC : ADC $05 : STA $05
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
	rts

CODE_D89B5C:
	move.b	$36(a5), d0
	bne.s	CODE_D89B65
	jsr	CODE_C10257
	rts

CODE_D89B65:
	jsr	CODE_C10222
	addq.l	#4, sp				; PLA : PLA
	clr.b	(W+$0000).w
	bra	CODE_D89ADE

CODE_D89B71:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D89B86_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D89B86,x)
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	move.b	#$FF, d0
	move.b	d0, (W+$0000).w
	bra	CODE_D89AD8

DATA_D89B86_68k:
	dc.l	CODE_D89B8C
	dc.l	CODE_D89BC2
	dc.l	CODE_D89BD5

CODE_D89B8C:
	move.b	#$02, d0
	move.b	d0, $31(a5)
	move.b	#$05, d0
	jsr	CODE_C031DA
	move.b	#$2A, d0
	move.b	d0, $12(a5)
	andi	#$EE, ccr			; REP #$11 (X16, C=0)
	jsr	CODE_D89D8B
	move.w	#$BF7A, d0			; REP #$30 : LDA #DATA_81BF7A : STA $2C
	STW	d0, $2C(a5)
	move.w	#$A5A6, d0			; LDA #DATA_80A5A6 : STA $23
	STWB	d0, $23(a5), $24(a5)
	move.w	#$0500, d0			; LDA #$0500 : JSL CODE_C15046
	jsr	CODE_C15046
	bsr.w	CODE_D89B37
	move.b	#$01, d0			; SEP #$20 : LDA #$01
	jsr	CODE_C03C3C
	move.b	#$3C, d0
	bra.w	CODE_D89C34

CODE_D89BC2:
	move.b	$36(a5), d0
	beq.s	CODE_D89BD0
	addq.b	#2, $01(a5)			; INC $01 : INC $01
	move.b	#$03, d0
	jsr	CODE_C03C3C
CODE_D89BD0:
	jsr	CODE_C10257
CODE_D89BD4:
	rts

CODE_D89BD5:
	move.b	$17(a5), d0
	or.b	$16(a5), d0
	cmpi.b	#$81, d0
	bne.s	CODE_D89BD4
	addq.l	#4, sp				; PLA : PLA
	move.b	#$FF, d0
	move.b	d0, (W+$0000).w
	bra	CODE_D89ADE

CODE_D89BE7:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D89BFC_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D89BFC,x)
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	move.b	#$FF, d0
	move.b	d0, (W+$0000).w
	bra	CODE_D89AD8

DATA_D89BFC_68k:
	dc.l	CODE_D89C04
	dc.l	CODE_D89C4F
	dc.l	CODE_D89C69
	dc.l	CODE_D89C78

CODE_D89C04:
	move.b	#$03, d0
	move.b	d0, $31(a5)
	move.b	#$64, d0
	jsr	CODE_C031DA
	move.b	#$64, d0
	move.b	d0, $12(a5)
	andi	#$EE, ccr			; REP #$11 (X16, C=0)
	jsr	CODE_D89D8B
	move.w	#$C132, d1			; REP #$30 : LDX #DATA_81C132 : STX $2C
	STW	d1, $2C(a5)
	move.w	#$A226, d0			; LDA #DATA_80A226 : STA $23
	STWB	d0, $23(a5), $24(a5)
	move.w	#$0400, d0			; LDA #$0400 : JSL CODE_C15046
	jsr	CODE_C15046
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$8F, d0
CODE_D89C34:
	move.b	d0, -(sp)			; PHA
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
	move.b	#$04, d0
	moveq	#$20, d1			; LDX #$20
	moveq	#0, d2
	move.b	$15(a5), d2			; LDY $15
	cmpi.b	#$20, d2			; CPY #$20 : BEQ
	beq.s	CODE_D89C47
	move.b	#$0A, d0
	moveq	#$50, d1			; LDX #$50
CODE_D89C47:
	or.b	d0, $14(a5)			; TSB $14
	move.b	(sp)+, d0			; PLA
	jsr	CODE_C008F4
	rts

CODE_D89C4F:
	move.b	$13(a5), d0
	cmpi.b	#$0C, d0
	bne.s	CODE_D89C68
	addq.b	#2, $01(a5)			; INC $01 : INC $01
	move.b	#$06, d0
	move.b	d0, $38(a5)
	move.b	#$30, d0
	move.b	d0, $1C(a5)
	move.w	#$A22A, d0			; REP #$20 : LDA #DATA_80A22A : STA $23
	STWB	d0, $23(a5), $24(a5)
CODE_D89C68:
	rts

CODE_D89C69:
	addq.b	#1, $16(a5)
	jsr	CODE_C10257
	subq.b	#1, $38(a5)
	bne.s	CODE_D89C77
	addq.b	#2, $01(a5)			; INC $01 : INC $01
CODE_D89C77:
	rts

CODE_D89C78:
	addq.b	#1, $16(a5)
	jsr	CODE_C102BD
	move.w	#$0580, d0			; REP #$20 : LDA #$0580 : CMP $1A : BCS
	LDW	$1A(a5), d3
	cmp.w	d3, d0
	bhs.s	CODE_D89C89
	STW	d0, $1A(a5)			; STA $1A
CODE_D89C89:
	rts

CODE_D89C8A:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D89C8F_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_D89C8F_68k:
	dc.l	CODE_D89C93
	dc.l	CODE_D89CBB

CODE_D89C93:
	addq.b	#2, $01(a5)			; INC $01 : INC $01
	clr.b	$36(a5)
	clr.b	$2F(a5)
	move.b	$0A(a5), d0
	subi.b	#$1C, d0			; SEC : SBC #$1C
	moveq	#0, d2
	move.b	d0, d2				; TAY
	lsl.b	#2, d0				; ASL : ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80A22E).l, a0
	move.b	(a0,d2.w), d0			; LDA DATA_80A22E,y
	move.b	d0, $31(a5)
	move.w	d1, d0				; REP #$31 (C=0) : TXA : ADC #DATA_80A231
	addi.w	#$A231, d0
	STWB	d0, $23(a5), $24(a5)		; STA $23
	LDW	$0C(a5), d1			; LDX $0C
	lea	(W).w, a0
	move.b	$14(a0,d1.w), d0		; SEP #$20 : LDA $0014,x : STA $14
	move.b	d0, $14(a5)
	rts

CODE_D89CBB:
	LDW	$0C(a5), d1			; REP #$30 : LDX $0C
	lea	(W).w, a0
	LDWB	$05(a0,d1.w), $06(a0,d1.w), d0	; LDA $0005,x : STA $05
	STWB	d0, $05(a5), $06(a5)
	LDW	$08(a0,d1.w), d0		; LDA $0008,x : STA $08
	STW	d0, $08(a5)
	move.b	$14(a0,d1.w), d0		; SEP #$20 : LDA $0014,x : STA $14
	move.b	d0, $14(a5)
	move.b	$4C(a0,d1.w), d0		; LDA $004C,x : BNE
	bne.s	CODE_D89CDA
	move.b	$36(a5), d0
	bne.s	CODE_D89CDA
	rts

CODE_D89CDA:
	jmp	CODE_C108EF
