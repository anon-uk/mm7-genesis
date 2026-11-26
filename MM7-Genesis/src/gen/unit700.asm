; ---------------------------------------------------------------------------
; unit700: Bank $C3 object routines (CODE_C343E9..CODE_C34620).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C343E9:
	move.b	$39(a5), d0
	beq.s	CODE_C34404
	move.b	#$68, d0
	jsr	CODE_C031DA
	move.b	#$01, d0
	move.b	d0, $32(a5)
	move.b	d0, $3B(a5)
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	bra.s	CODE_C3440B

CODE_C34404:
	move.b	$32(a5), d0
	bne.s	CODE_C3440A
	clr.b	$3B(a5)
CODE_C3440A:
	rts

CODE_C3440B:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C34492_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$32(a5), d0
	bne.s	CODE_C34420
	clr.b	$33(a5)
	move.b	$14(a5), d0
	andi.b	#$F1, d0
	or.b	$3A(a5), d0
	move.b	d0, $14(a5)
	bra	CODE_C3448F

CODE_C34420:
	move.b	$33(a5), d0
	bne.w	CODE_C34475
	LDW	$34(a5), d1			; REP #$10 : LDX $34
	lea	(W+$002E).w, a0
	move.b	(a0,d1.w), d0			; LDA $002E,x
	move.b	d0, $2E(a5)
	clr.b	$2F(a5)
	move.b	#$05, d0
	move.b	d0, $30(a5)
	move.w	#$BCBC, d0			; REP #$20 : LDA #DATA_80BCBC
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$0C2E).w, d0
	beq.s	CODE_C34475
	jsr	CODE_C30450
	beq.s	CODE_C34475
	move.b	#$3A, d0
	move.b	d0, $33(a5)
	move.b	#$19, d0
	jsr	CODE_C031DA
	LDW	$34(a5), d1			; REP #$10 : LDX $34
	move.b	$2E(a5), d0
	lea	(W).w, a0
	move.b	d0, $2E(a0,d1.w)		; STA $002E,x (sets Z from d0.b)
	bne.s	CODE_C3448F
	move.b	#$04, d0
	move.b	d0, 1(a0,d1.w)			; STA $0001,x
	clr.b	2(a0,d1.w)			; STZ $0002,x
	clr.b	3(a0,d1.w)			; STZ $0003,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	addq.b	#1, (W+$0BCA).w			; INC $0BCA
	jsr	CODE_C10165
	move.b	#$04, d0
	move.b	d0, $01(a5)
	rts

CODE_C34475:
	jsr	CODE_C3054F
	move.b	$14(a5), d0
	andi.b	#$F1, d0
	or.b	$3A(a5), d0
	move.b	d0, $14(a5)
	move.b	$33(a5), d0
	beq.s	CODE_C3448F
	andi.b	#$01, d0
	beq.s	CODE_C3448D
	move.b	#$0E, d0			; LDA #$0E / TRB $14
	andi.b	#$F1, $14(a5)
CODE_C3448D:
	subq.b	#1, $33(a5)
CODE_C3448F:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

DATA_C34492_68k:
	dc.l	CODE_C34498
	dc.l	CODE_C344A7
	dc.l	CODE_C34539

CODE_C34498:
	move.b	#$3C, d0
	move.b	d0, $33(a5)
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	d0, $29(a5)
	rts

CODE_C344A7:
	jsr	CODE_C1028F
	LDW	$18(a5), d0			; REP #$20 : LDA $18
	tst.w	d0
	bmi.s	CODE_C344B8
	cmpi.w	#$0100, d0			; CMP #$0100 / BCS
	bhs.s	CODE_C344E7
	bra.s	CODE_C344BD

CODE_C344B8:
	cmpi.w	#$FF00, d0			; CMP #$FF00 / BCC
	blo.s	CODE_C344E7
CODE_C344BD:
	moveq	#0, d1
	move.b	$1C(a5), d1			; LDX $1C
	bne.s	CODE_C344E7
	clr.b	$1D(a5)				; STZ $1D (16-bit odd)
	clr.b	$1E(a5)
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; LDA $1DC5 (odd)
	addi.w	#$0030, d0			; CLC : ADC #$0030
	LDWB	$05(a5), $06(a5), d3
	cmp.w	d3, d0				; CMP $05 / BPL
	bpl.s	CODE_C344E7
	addi.w	#$00A0, d0			; CLC : ADC #$00A0
	cmp.w	d3, d0				; CMP $05 / BMI
	bmi.s	CODE_C344E7
	moveq	#0, d1				; SEP #$20 : LDX #$80
	move.b	#$80, d1
	move.b	d1, $3B(a5)
	clr.b	$1D(a5)
	clr.b	$1E(a5)
	clr.b	$39(a5)
	move.b	#$04, d0
	move.b	d0, $03(a5)
	rts

CODE_C344E7:
	jsr	CODE_C10301
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02 / BNE
	bne.s	CODE_C34512
	move.b	d0, d3
	andi.b	#$0C, d3			; BIT #$0C / BEQ
	beq.s	CODE_C34511
	LDW	$18(a5), d0			; REP #$20 : LDA $18
	neg.w	d0
	STW	d0, $18(a5)
	LDWB	$1D(a5), $1E(a5), d0		; LDA $1D (odd)
	neg.w	d0
	STWB	d0, $1D(a5), $1E(a5)
	move.b	$14(a5), d0			; SEP #$20
	eori.b	#$40, d0
	move.b	d0, $14(a5)
CODE_C34511:
	rts

CODE_C34512:
	move.b	#$5B, d0
	jsr	CODE_C031DA
	LDW	$1A(a5), d0			; REP #$20 : LDA $1A
	neg.w	d0
	lsr.w	#1, d0
	STW	d0, (W+$0000).w			; STA $0000
	move.w	d0, d3
	lsr.w	#1, d0
	add.w	d3, d0				; CLC : ADC $0000
	STW	d0, $1A(a5)
	cmpi.w	#$0100, d0			; CMP #$0100 / BCS
	bhs.s	CODE_C34536
	clr.w	$1A(a5)
	moveq	#0, d1
	move.b	d1, $1C(a5)
CODE_C34536:
	rts

CODE_C34539:
	rts

CODE_C3453A:
	jmp	CODE_C108EF

CODE_C3453E:
	move.b	$17(a5), d0
	bpl.s	CODE_C34549
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C34549
	andi	#$EE, ccr			; CLC
	rts

CODE_C34549:
	ori	#$11, ccr			; SEC
	rts

CODE_C3454B:
	move.b	$3F(a5), d0
	bne.s	CODE_C3456E
	moveq	#0, d1
	move.b	$3C(a5), d1
	lea	(DATA_80BCC7).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $3F(a5)
	addq.b	#1, $3D(a5)
	move.b	$3D(a5), d0
	cmpi.b	#$08, d0
	bmi.s	CODE_C3456E
	clr.b	$3D(a5)
	addq.b	#1, $3C(a5)
	move.b	$3C(a5), d0
	cmpi.b	#$04, d0
	bmi.s	CODE_C3456E
	move.b	#$03, d0
	move.b	d0, $3C(a5)
	bra.s	CODE_C34570

CODE_C3456E:
	subq.b	#1, $3F(a5)
CODE_C34570:
	rts

CODE_C34571:
	move.b	$3F(a5), d0
	bne.s	CODE_C34594
	moveq	#0, d1
	move.b	$3C(a5), d1
	lea	(DATA_80BCCB).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $3F(a5)
	addq.b	#1, $3D(a5)
	move.b	$3D(a5), d0
	cmpi.b	#$08, d0
	bmi.s	CODE_C34594
	clr.b	$3D(a5)
	addq.b	#1, $3C(a5)
	move.b	$3C(a5), d0
	cmpi.b	#$18, d0
	bmi.s	CODE_C34594
	move.b	#$17, d0
	move.b	d0, $3C(a5)
	bra.s	CODE_C34596

CODE_C34594:
	subq.b	#1, $3F(a5)
CODE_C34596:
	rts

CODE_C34597:
	moveq	#0, d1
	move.b	$3D(a5), d1
	lea	(DATA_80BCE3).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	rts

CODE_C345A1:
	moveq	#0, d1
	move.b	$3D(a5), d1
	lea	(DATA_80BCF3).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	rts

CODE_C345AB:
	moveq	#0, d1
	move.b	$3D(a5), d1
	lea	(DATA_80BCEB).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	move.b	$39(a5), d0
	bne.s	CODE_C345C7
	move.b	(W+$00D2).w, d0
	andi.b	#$0F, d0
	cmpi.b	#$0F, d0
	bne.s	CODE_C345C7
	move.b	#$2E, d0
	jsr	CODE_C031DA
CODE_C345C7:
	rts

CODE_C345C8:
	jsr	CODE_C10889			; returns Z=1, X16 = new slot
	bne.w	CODE_C3461D
	lea	(W).w, a0
	move.b	$0A(a5), d0
	move.b	d0, $0A(a0,d1.w)
	move.b	$15(a5), d0
	move.b	d0, $15(a0,d1.w)
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)
	move.b	$00(a5), d0
	move.b	d0, (a0,d1.w)
	move.b	#$04, d0
	move.b	d0, $0F(a0,d1.w)
	move.b	$12(a5), d0
	move.b	d0, $12(a0,d1.w)
	move.b	#$02, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	$3F(a5), d0
	move.b	d0, $3F(a0,d1.w)
	move.b	$3D(a5), d0
	move.b	d0, $3D(a0,d1.w)
	move.b	$3C(a5), d0
	move.b	d0, $3C(a0,d1.w)
	clr.b	$39(a0,d1.w)
	clr.b	$39(a5)
	move.b	#$02, d0
	move.b	d0, $31(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05
	STWB	d0, 5(a0,d1.w), 6(a0,d1.w)	; STA $0005,x
	LDW	$08(a5), d0			; LDA $08
	STWB	d0, 8(a0,d1.w), 9(a0,d1.w)	; STA $0008,x
	move.w	d1, d0				; TXA
	STW	d0, $34(a5)			; STA $34
	move.w	a5, d0				; TDC (a5 = $FFFF8000 + D)
	subi.w	#$8000, d0
	STWB	d0, $34(a0,d1.w), $35(a0,d1.w)	; STA $0034,x
CODE_C3461D:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C34620:
	move.b	$14(a5), d0
	lea	(W+$0014).w, a0
	move.b	d0, (a0,d1.w)			; STA $0014,x
	move.b	$17(a5), d0
	andi.b	#$07, d0
	lsl.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	LDW	$08(a5), d0			; REP #$21 : LDA $08
	lea	(DATA_80BCFB).l, a0
	move.b	1(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	add.w	d3, d0				; ADC DATA_80BCFB,x (C=0)
	STW	d0, (W+$0000).w			; STA $0000
	LDW	$34(a5), d1			; REP #$10 : LDX $34
	lea	(W).w, a0
	STWB	d0, 8(a0,d1.w), 9(a0,d1.w)	; STA $0008,x
	LDWB	$05(a5), $06(a5), d0		; LDA $05
	STWB	d0, 5(a0,d1.w), 6(a0,d1.w)	; STA $0005,x
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts
