; ---------------------------------------------------------------------------
; unit204: Bank $C2 enemy/boss AI routines (CODE_C2B258..CODE_C2E324).
; D = ???? / $1A00 / $19C0 (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C2B258:
	move.b	d0, d3				; TRB $14
	not.b	d3
	and.b	d3, $14(a5)
	rts

CODE_C2B25B:
	LDW	$18(a5), d0			; PHP : REP #$21 : LDA $18 : ADC $1D : STA $18
	LDWB	$1D(a5), $1E(a5), d3
	add.w	d3, d0
	STW	d0, $18(a5)
	btst	#7, $1C(a5)			; BIT $1B (A16: N = bit 15 = bit 7 of $1C) : BPL
	beq.s	CODE_C2B275
	move.b	$1C(a5), d0			; LDA $1C : AND #$00FF : ORA #$FF00
	ori.w	#$FF00, d0
	LDW	$1A(a5), d3
	add.w	d3, d0				; CLC : ADC $1A
	bra.s	CODE_C2B27D

CODE_C2B275:
	moveq	#0, d0				; LDA $1C : AND #$00FF
	move.b	$1C(a5), d0
	LDW	$1A(a5), d3
	add.w	d3, d0				; CLC : ADC $1A
CODE_C2B27D:
	STW	d0, $1A(a5)
	jsr	CODE_C102CD
	rts

CODE_C2B285:
	clr.b	$3B(a5)
	move.l	a5, -(sp)			; PHD
	move.w	a5, d1				; REP #$30 : TDC : TAX
	subi.w	#$8000, d1
	lea	(W).w, a5			; LDA #$0000 : TCD
	move.w	#$0004, d2			; SEP #$20 : LDY #$0004
	move.b	$29(a5,d1.w), d0
	beq.s	CODE_C2B29C
	moveq	#0, d2				; LDY #$0000
CODE_C2B29C:
	STW	d2, $06(a5)			; STY $06 (16-bit)
	move.b	#$80, d0
	move.b	d0, $08(a5)
	LDWB	$23(a5,d1.w), $24(a5,d1.w), d2	; LDY $23,x
	andi.l	#$0000FFFF, d2
	lea	(SNESROM).l, a1
	move.b	5(a1,d2.l), d0			; LDA $0005,y : CLC : ADC $0007,y
	add.b	7(a1,d2.l), d0
	move.b	d0, $28(a5,d1.w)
	move.b	4(a1,d2.l), d0			; LDA $0004,y
	btst	#6, $14(a5,d1.w)		; BIT $14,x : BVC
	beq.s	CODE_C2B2B7
	neg.b	d0				; EOR #$FF : INC
CODE_C2B2B7:
	move.b	d0, $27(a5,d1.w)
	bsr.s	CODE_C2B2F6
	beq.s	CODE_C2B2EE
	clr.b	$08(a5)
	LDWB	$23(a5,d1.w), $24(a5,d1.w), d2	; LDY $23,x
	andi.l	#$0000FFFF, d2
	lea	(SNESROM).l, a1
	move.b	4(a1,d2.l), d0
	btst	#6, $14(a5,d1.w)		; BIT $14,x : BVC
	beq.s	CODE_C2B2CC
	neg.b	d0
CODE_C2B2CC:
	sub.b	6(a1,d2.l), d0			; SEC : SBC $0006,y
	move.b	d0, $27(a5,d1.w)
	bsr.s	CODE_C2B2F6
	beq.s	CODE_C2B2EE
	LDWB	$23(a5,d1.w), $24(a5,d1.w), d2	; LDY $23,x
	andi.l	#$0000FFFF, d2
	lea	(SNESROM).l, a1
	move.b	4(a1,d2.l), d0
	btst	#6, $14(a5,d1.w)		; BIT $14,x : BVC
	beq.s	CODE_C2B2E3
	neg.b	d0
CODE_C2B2E3:
	add.b	6(a1,d2.l), d0			; CLC : ADC $0006,y
	move.b	d0, $27(a5,d1.w)
	bsr.s	CODE_C2B2F6
	bne.s	CODE_C2B2F0
CODE_C2B2EE:
	addq.b	#1, $3B(a5,d1.w)
CODE_C2B2F0:
	movea.l	(sp)+, a5			; PLD
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$3B(a5), d0
	rts

CODE_C2B2F6:
	move.b	$28(a5,d1.w), d0
	move.b	d0, -(sp)			; PHA
	add.b	$06(a5), d0			; CLC : ADC $06
	move.b	d0, $28(a5,d1.w)
	STW	d1, $2C(a5)			; STX $2C (16-bit)
	move.l	a5, -(sp)			; PHD
	lea	(W).w, a5			; TXA : TCD
	moveq	#0, d3
	move.w	d1, d3
	adda.l	d3, a5
	jsr	CODE_C106D4
	movea.l	(sp)+, a5			; PLD
	LDW	$2C(a5), d1			; LDX $2C
	move.b	d0, $2B(a5,d1.w)
	move.b	d0, $10(a5)
	move.b	(sp)+, d0			; PLA
	move.b	d0, $28(a5,d1.w)
	move.b	$10(a5), d0
	cmpi.b	#$3F, d0
	rts

CODE_C2BFA1:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2BFA6_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2BFA6_68k:
	dc.l	CODE_C2BFB0
	dc.l	CODE_C2BFD4
	dc.l	CODE_C2BFFF
	dc.l	CODE_C2C095
	dc.l	CODE_C2C124

CODE_C2BFB0:
	jsr	CODE_C3024A
	moveq	#0, d1
	move.b	$0B(a5), d1
	lea	(DATA_80B844).l, a0
	move.b	(a0,d1.w), d0
	or.b	d0, $14(a5)			; TSB $14
	move.b	$0B(a5), d0
	cmpi.b	#$07, d0
	bne.s	CODE_C2BFC5
	move.b	#$80, d0
	move.b	d0, $00(a5)
CODE_C2BFC5:
	lea	(DATA_80B83A).l, a0		; REP #$30 : LDA DATA_80B83A+2,x : AND #$00FF
	moveq	#0, d0
	move.b	2(a0,d1.w), d0
	addi.w	#$B81A, d0			; CLC : ADC #DATA_80B81A
	STWB	d0, $23(a5), $24(a5)
	rts

CODE_C2BFD4:
	move.b	(W+$0BC7).w, d0
	cmpi.b	#$01, d0
	bne.s	CODE_C2BFFE
	jsr	CODE_C30450
	beq.s	CODE_C2BFFE
	move.b	#$FF, d0
	move.b	d0, $2E(a5)
	move.b	(W+$0BDE).w, d0
	cmpi.b	#$03, d0
	beq.s	CODE_C2BFF0
	cmpi.b	#$0C, d0
	bne.s	CODE_C2BFFE
CODE_C2BFF0:
	move.b	#$6A, d0
	jsr	CODE_C031DA
	addq.b	#2, $01(a5)
	move.b	#$1E, d0
	move.b	d0, $32(a5)
CODE_C2BFFE:
	rts

CODE_C2CE03:
	bsr.s	CODE_C2CE1D
	rts

CODE_C2CE1D:
	move.b	d0, (W+$0000).w
	move.b	#$1A, d0
CODE_C2CE22:
	move.b	d0, (W+$0001).w
	jsr	CODE_C1083B
	bne.s	CODE_C2CE40
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)
	move.b	(W+$0001).w, d0
	move.b	d0, $0A(a0,d1.w)
	clr.b	$01(a0,d1.w)
	move.b	(W+$0000).w, d0
	move.b	d0, (W+$00F1).w
	clr.b	(W+$00F2).w
CODE_C2CE40:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C2E221:
	clr.b	(W+$0C67).w
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2E229_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2E229_68k:
	dc.l	CODE_C2E231
	dc.l	CODE_C2E2F2
	dc.l	CODE_C2EB5F
	dc.l	CODE_C2E920

CODE_C2E231:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2E236_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2E236_68k:
	dc.l	CODE_C2E23C
	dc.l	CODE_C2E27A
	dc.l	CODE_C2E283

CODE_C2E23C:
	jsr	CODE_C1086D
	lea	(W).w, a0
	move.b	#$21, d0
	move.b	d0, $0A(a0,d1.w)
	addq.b	#1, (a0,d1.w)
	move.w	a5, d0				; REP #$20 : TDC : STA $0007,x
	subi.w	#$8000, d0
	STWB	d0, $07(a0,d1.w), $08(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$F6, d0
	moveq	#$03, d2
	jsr	CODE_C031B7
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$40, d0
	move.b	d0, $34(a5)
	jsr	CODE_C30353
	bcs.s	CODE_C2E279
	LDW	(W+$1DFC).w, d0			; REP #$21 : LDA $1DFC : ADC #$0050 : STA $0C50
	addi.w	#$0050, d0
	STW	d0, (W+$0C50).w
	move.b	#$F0, d0			; SEP #$20
	jsr	CODE_C30E73
CODE_C2E279:
	rts

CODE_C2E27A:
	subq.b	#1, $34(a5)
	bne.s	CODE_C2E282
	move.b	#$04, d0
	move.b	d0, $02(a5)
CODE_C2E282:
	rts

CODE_C2E283:
	move.b	#$1F, d0
	jsr	CODE_C030B7
	clr.b	(W+$0BE8).w
	clr.b	$2F(a5)
	move.b	#$08, d0
	move.b	d0, $32(a5)
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$40, d0
	move.b	d0, $15(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	#$6E, d0
	move.b	d0, $12(a5)
	move.b	#$1C, d0
	move.b	d0, $2E(a5)
	move.b	#$04, d0
	move.b	d0, $31(a5)
	move.b	#$05, d0
	move.b	d0, $30(a5)
	move.b	#$02, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$35(a5)
	clr.b	$3A(a5)
	clr.b	$3C(a5)
	move.w	#$CF9D, d0			; REP #$20 : LDA #DATA_81CF9D : STA $2C
	STW	d0, $2C(a5)
	LDW	(W+$1DC8).w, d0			; LDA $1DC8 : SEC : SBC #$0030 : STA $08
	subi.w	#$0030, d0
	STW	d0, $08(a5)
	move.w	#$B9E8, d0			; LDA #DATA_80B9E8 : STA $23
	STWB	d0, $23(a5), $24(a5)
	clr.b	(W+$00BE).w			; SEP #$20
	clr.b	(W+$00BF).w
	clr.b	(W+$00C0).w
	clr.b	(W+$00BD).w
	clr.b	$3E(a5)
	move.b	#$A1, d0
	moveq	#$40, d1
	jsr	CODE_C008F4
	move.b	#$00, d0
	jsr	CODE_C03C3C
	jsr	CODE_C03A99
	rts

CODE_C2E2F2:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2E3F5_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$02(a5), d0
	bne.s	CODE_C2E305
	move.b	$03(a5), d0
	cmpi.b	#$06, d0
	bne.s	CODE_C2E305
	subq.b	#1, $36(a5)
	bne.s	CODE_C2E318
CODE_C2E305:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	andi.b	#$03, d0
	lsl.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80BA03).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0	; REP #$20 : LDA DATA_80BA03,x : STA $23
	STWB	d0, $23(a5), $24(a5)
CODE_C2E318:
	move.b	$17(a5), d0
	andi.b	#$0C, d0
	move.b	d0, (W+$0002).w
	bne.s	CODE_C2E318_nz
	jmp	CODE_C2E326
CODE_C2E318_nz:
	jsr	CODE_C2EC0D
	jmp	CODE_C2E33C

DATA_C2E3F5_68k:
	dc.l	CODE_C2E3FF
	dc.l	CODE_C2E530
	dc.l	CODE_C2E53B
	dc.l	CODE_C2E62A
	dc.l	CODE_C2E735
