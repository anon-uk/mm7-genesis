; ---------------------------------------------------------------------------
; unit828: Bank $D8 Versus Mode: CODE_D89CFF..CODE_D8A07A (round-2 stubs)
; D = $0C00 or $19C0 (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_D89CFF:
	move.b	#$01, $31(a5)
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	d0, $0F(a5)
	clr.b	$15(a5)
	clr.b	$36(a5)
	clr.b	$2F(a5)
	move.b	#$4B, d0
	move.b	d0, $12(a5)
	move.b	#$05, d0
	moveq	#0, d1
	move.b	$0A(a5), d1			; LDX $0A
	cmpi.b	#$1A, d1
	beq	CODE_D89D1F
	addq.b	#1, $31(a5)
	move.b	#$01, d0
CODE_D89D1F:
	jsr	CODE_C03C3C
	jsr	CODE_D89DB9			; REP #$10 first (X16)
	ori.b	#$01, $14(a5)			; LDA #$01 : TSB $14
	move.w	#$C76E, d0			; REP #$20 : LDA #DATA_80C76E
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.w	#$0400, d0
	jsr	CODE_C15046
	move.w	#$0005, d0
	STW	d0, (W+$0000).w
	move.w	#$0018, d0
	STW	d0, (W+$0002).w
	jsr	CODE_D89B43
	move.w	#$0035, d1			; LDX #$0035
	moveq	#0, d0
	move.b	$0A(a5), d0			; LDA $0A : AND #$00FF
	cmpi.w	#$001A, d0
	beq	CODE_D89D65
	move.w	#$C772, d0			; LDA #DATA_80C772 : STA $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.w	#$0500, d0
	jsr	CODE_C15046
	move.w	#$0005, d1			; LDX #$0005
CODE_D89D65:
	move.w	d1, d0				; TXA
	jsr	CODE_C031DA
	rts

CODE_D89D6B:
	move.b	$36(a5), d0
	beq	CODE_D89D86
	jsr	CODE_C10222
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	clr.b	(W+$0000).w
	move.b	$0A(a5), d0
	cmpi.b	#$1A, d0
	beq	CODE_D89D81
	addq.b	#1, (W+$0000).w
CODE_D89D81:
	addq.l	#4, sp				; PLA : PLA (drop JSR return address)
	jmp	CODE_D89ADE

CODE_D89D86:
	jsr	CODE_C10257
	rts

; -- CODE_D89E65 (A8 X16): X = object slot offset ---------------------------
CODE_D89E65:
	lea	(W).w, a0
	move.b	(a0,d1.w), d0			; LDA.w $0000,x
	beq	CODE_D89ECC
	move.b	$2F(a0,d1.w), d0
	bne	CODE_D89ECC
	move.b	1(a0,d1.w), d0
	beq	CODE_D89ECC
	jsr	CODE_C30371
	bcc	CODE_D89ECC			; carry-return convention
	jsr	CODE_C30602			; returns with CLC
	lea	(W).w, a0
	addq.b	#1, $2F(a0,d1.w)		; INC.w $002F,x (no carry effect on SNES)
	btst	#6, $2F(a5)			; BIT $2F : BVS
	bne	CODE_D89EBC
CODE_D89E85:
	lea	(W).w, a0
	move.b	$2E(a5), d0			; carry is CLEAR here (C30602 ends CLC; INC/BIT/DEC keep it)
	sub.b	$31(a0,d1.w), d0		; SBC.w $0031,x with C=0 : A - M - 1
	subq.b	#1, d0
	beq	CODE_D89E8E
	bpl	CODE_D89E93
CODE_D89E8E:
	addq.b	#1, (W+$0BDB).w			; INC.w $0BDB
	move.b	#$00, d0
CODE_D89E93:
	move.b	d0, $2E(a5)
	lea	(W).w, a0
	moveq	#0, d0				; LDA #0 : XBA : LDA $000A,x  (B ends as 0)
	move.b	$0A(a0,d1.w), d0
	move.w	d0, d2				; TAY (X16)
	lea	(DATA_80A31E).l, a1
	move.b	(a1,d2.w), d0			; LDA.w DATA_80A31E,y
	add.b	$42(a5), d0			; CLC : ADC $42
	move.b	d0, $42(a5)
	move.b	$14(a0,d1.w), d0
	andi.b	#$40, d0
	ori.b	#$01, d0
	move.b	d0, $30(a5)
	move.b	#$19, d0
	jsr	CODE_C031DA
	move.b	#$80, d0
CODE_D89EB5:
	lea	(W).w, a0
	or.b	d0, $36(a0,d1.w)		; ORA $0036,x : STA $0036,x
	rts

CODE_D89EBC:
	lea	(W).w, a0
	move.b	$31(a0,d1.w), d0
	subq.b	#1, d0				; DEC (carry untouched on SNES, still clear)
	bne	CODE_D89E85
	move.b	#$1A, d0
	jsr	CODE_C031DA
	move.b	#$40, d0
	bra	CODE_D89EB5

CODE_D89ECC:
	move.w	d1, d0				; REP #$30 : TXA
	addi.w	#$0040, d0			; CLC : ADC #$0040
	move.w	d0, d1				; TAX
	LDW	$18(a5), d3
	cmp.w	d3, d1				; CPX $0018
	blo	CODE_D89E65			; BCC (SEP #$20 only)
	rts

; -- CODE_D89EEE: state init -------------------------------------------------
CODE_D89EEE:
	jsr	CODE_C3024A
	move.b	$14(a5), d0
	move.b	d0, $33(a5)
	clr.b	$35(a5)
	clr.b	$34(a5)
	clr.b	$02(a5)
	move.b	#$20, d0
	move.b	d0, $32(a5)
	bra	CODE_D89F4A

CODE_D89F02:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D89F07_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_D89F07,x)

DATA_D89F07_68k:
	dc.l	CODE_D89F5F
	dc.l	CODE_D89F85
	dc.l	CODE_D89FBA
	dc.l	CODE_D89FDF

CODE_D89F0F:
	jsr	CODE_C10301
	jsr	CODE_C30450
	beq	CODE_D89F2B
	bcs	CODE_D89F2B
	bpl	CODE_D89F27
	jsr	CODE_C10165
	addq.b	#1, $34(a5)
	move.b	#$04, d0
	bra	CODE_D89F3D

CODE_D89F27:
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
CODE_D89F2B:
	jsr	CODE_C3054F
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc	CODE_D89F3F
	addq.b	#1, $34(a5)
	move.b	#$06, d0
CODE_D89F3D:
	move.b	d0, $01(a5)
CODE_D89F3F:
	rts

CODE_D89F40:
	addq.b	#2, $01(a5)			; INC $01 : INC $01
	rts

CODE_D89F45:
	jsr	CODE_C108DE
	rts

CODE_D89F4A:
	move.b	#$00, d0
	move.b	d0, $02(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	move.w	#$BA11, d0			; LDA #DATA_80BA11 : STA $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	bra	CODE_D89F0F

CODE_D89F5F:
	jsr	CODE_C30163
	move.b	$35(a5), d0
	bne	CODE_D89FA7
	subq.b	#1, $32(a5)
	bne	CODE_D89F71
	move.b	#$40, d0
	move.b	d0, $32(a5)
	bra	CODE_D89F77

CODE_D89F71:
	jsr	CODE_C03C17
	bra	CODE_D89F0F

CODE_D89F77:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	bra	CODE_D89F0F

CODE_D89F85:
	move.b	$35(a5), d0
	bne	CODE_D89FA7
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	bne	CODE_D89F9A
	move.b	$13(a5), d0
	cmpi.b	#$02, d0
	bne	CODE_D89FA0
	jsr	CODE_D89FEF
	addq.b	#1, $03(a5)
	bra	CODE_D89FA0

CODE_D89F9A:
	move.b	$17(a5), d0
	bpl	CODE_D89FA0
	bra	CODE_D89F4A

CODE_D89FA0:
	jsr	CODE_C03C17
	bra	CODE_D89F0F

CODE_D89FA7:
	clr.b	$35(a5)
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$0A, d0
	move.b	d0, $36(a5)
	bra	CODE_D89F0F

CODE_D89FBA:
	move.b	$36(a5), d0
	beq	CODE_D89FC3
	subq.b	#1, $36(a5)
	bra	CODE_D89F0F

CODE_D89FC3:
	move.b	$17(a5), d0
	bmi	CODE_D89FCE
CODE_D89FC7:
	jsr	CODE_C03C17
	bra	CODE_D89F0F

CODE_D89FCE:
	move.b	#$06, d0
	move.b	d0, $02(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$0A, d0
	move.b	d0, $36(a5)
	bra	CODE_D89F0F

CODE_D89FDF:
	move.b	$36(a5), d0
	beq	CODE_D89FE8
	subq.b	#1, $36(a5)
	bra	CODE_D89F0F

CODE_D89FE8:
	move.b	$17(a5), d0
	bpl	CODE_D89FC7
	bra	CODE_D89F4A

; -- CODE_D89FEF (A8 X16 inside): spawn a projectile-like object ------------
CODE_D89FEF:
	jsr	CODE_C108C5			; returns X (slot) in d1, Z = got a slot
	beq	CODE_D89FFA
	bra	CODE_D8A07A

CODE_D89FFA:
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	clr.b	1(a0,d1.w)
	move.b	#$0F, d0
	move.b	d0, $0A(a0,d1.w)
	clr.b	$3A(a0,d1.w)
	move.w	#$0027, d0			; REP #$20
	btst	#6, $14(a5)			; BIT $13 (A16: V = bit 6 of $14) : BVS
	bne	CODE_D8A014
	move.w	#$FFD9, d0
CODE_D8A014:
	move.b	6(a5), d3			; CLC : ADC $05
	lsl.w	#8, d3
	move.b	5(a5), d3
	add.w	d3, d0
	move.b	d0, 5(a0,d1.w)			; STA.w $0005,x
	ror.w	#8, d0
	move.b	d0, 6(a0,d1.w)
	ror.w	#8, d0
	STW	d0, (W+$0000).w
	move.w	#$FFFC, d0
	move.b	9(a5), d3			; CLC : ADC $08
	lsl.w	#8, d3
	move.b	8(a5), d3
	add.w	d3, d0
	move.b	d0, 8(a0,d1.w)			; STA.w $0008,x
	ror.w	#8, d0
	move.b	d0, 9(a0,d1.w)
	ror.w	#8, d0
	STW	d0, (W+$0002).w
	move.b	(W+$0C06).w, d0			; LDA.w $0C05
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	STW	d0, (W+$0004).w
	move.b	(W+$0C09).w, d0			; LDA.w $0C08
	lsl.w	#8, d0
	move.b	(W+$0C08).w, d0
	STW	d0, (W+$0006).w
	move.w	d1, -(sp)			; PHX
	jsr	CODE_C30020
	move.w	(sp)+, d1			; PLX
	move.b	d0, d2				; TAY (only low byte is used afterwards)
	lea	(W).w, a0
	btst	#6, $14(a5)			; BIT $14 : BVS
	bne	CODE_D8A05C
	cmpi.b	#$08, d0
	blo	CODE_D8A057
	cmpi.b	#$10, d0
	blo	CODE_D8A04E
	cmpi.b	#$14, d0
	bhs	CODE_D8A053
CODE_D8A04E:
	move.w	#$0014, d2
	bra	CODE_D8A070

CODE_D8A053:
	cmpi.b	#$1D, d0
	blo	CODE_D8A070
CODE_D8A057:
	move.w	#$001C, d2
	bra	CODE_D8A070

CODE_D8A05C:
	cmpi.b	#$04, d0
	bhs	CODE_D8A065
CODE_D8A060:
	move.w	#$0004, d2
	bra	CODE_D8A070

CODE_D8A065:
	cmpi.b	#$0D, d0
	blo	CODE_D8A070
	cmpi.b	#$18, d0
	bhs	CODE_D8A060
	move.w	#$000C, d2
CODE_D8A070:
	move.b	d2, d0				; TYA
	move.b	d0, $0B(a0,d1.w)		; STA.w $000B,x
	move.w	a5, d0				; REP #$20 : TDC (D = a5 - W)
	subi.w	#$8000, d0
	move.b	d0, $38(a0,d1.w)		; STA.w $0038,x
	ror.w	#8, d0
	move.b	d0, $39(a0,d1.w)
CODE_D8A07A:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts
