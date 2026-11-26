; ---------------------------------------------------------------------------
; unit215: Bank $C3 object routines (CODE_C396D6..CODE_C39F70).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C396D6:
	bsr	CODE_C396DF
CODE_C396D9:
	jsr	CODE_C03C17
	jmp	CODE_C39693

CODE_C396DF:
	LDWB	$02(a5), $03(a5), d1		; REP #$30 : LDX $02
	move.w	#$0012, d2			; LDY #$0012
	LDWB	$0B(a5), $0C(a5), d0		; LDA $0B
	andi.w	#$0001, d0
	beq.s	CODE_C396F0
	move.w	#$FFEE, d2			; LDY #$FFEE
CODE_C396F0:
	move.w	d2, d0				; TYA
	lea	(W).w, a0
	move.b	6(a0,d1.w), d3			; CLC : ADC $0005,x
	lsl.w	#8, d3
	move.b	5(a0,d1.w), d3
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)		; STA $05
	move.b	9(a0,d1.w), d0			; LDA $0008,x
	lsl.w	#8, d0
	move.b	8(a0,d1.w), d0
	addq.w	#1, d0				; CLC : ADC #$0001
	STWB	d0, $08(a5), $09(a5)		; STA $08
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C39D2E:
	moveq	#0, d1
	move.b	$0B(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C39D33_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C39D33_68k:
	dc.l	CODE_C39D45
	dc.l	CODE_C39E45
	dc.l	CODE_C39E88
	dc.l	CODE_C39F70
	dc.l	CODE_C39FC3
	dc.l	CODE_C3A039
	dc.l	CODE_C3A039
	dc.l	CODE_C3A09E
	dc.l	CODE_C3A11F

CODE_C39D45:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C39D4A_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C39D4A_68k:
	dc.l	CODE_C39D4E
	dc.l	CODE_C39D9C

CODE_C39D4E:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D4C).l, d0		; LDA.l $7EFD4C
	move.b	d0, $15(a5)
	move.b	#$40, d0
	moveq	#0, d1
	move.b	$14(a5), d1			; LDX $14
	bne.s	CODE_C39D64
	move.b	#$00, d0
CODE_C39D64:
	move.b	d0, (W+$0000).w
	move.b	(WRAM7E+$7E4C).l, d0		; LDA.l $7EFE4C
	andi.b	#$F1, d0
	andi.b	#$BF, d0
	ori.b	#$28, d0
	or.b	(W+$0000).w, d0
	move.b	d0, $14(a5)
	move.b	#$46, d0
	move.b	d0, $12(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.w	#$0008, d0			; BIT $14 : REP #$21 : LDA #$0008 : BVC
	btst	#6, $14(a5)
	beq.s	CODE_C39D8C
	move.w	#$FFF8, d0
CODE_C39D8C:
	LDWB	$05(a5), $06(a5), d3		; ADC $05 (C=0 from REP #$21)
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
	LDW	(W+$1DFE).w, d0			; CLC : LDA $1DFE : ADC #$00C8
	addi.w	#$00C8, d0
	STWB	d0, $08(a5), $09(a5)
	rts

CODE_C39D9C:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C39DAC_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C100F0
	bcc.s	CODE_C39DAB
	jsr	CODE_C108EF
CODE_C39DAB:
	rts

DATA_C39DAC_68k:
	dc.l	CODE_C39DB2
	dc.l	CODE_C39E04
	dc.l	CODE_C39E19

CODE_C39DB2:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	jsr	CODE_C1023D
	andi.b	#$03, d0
	lsl.b	#1, d0
	moveq	#0, d2
	move.b	$1F(a5), d2			; LDY $1F
CODE_C39DBF:
	subq.b	#1, d2				; DEY : BMI
	bmi.s	CODE_C39DC7
	addq.b	#8, d0				; CLC : ADC #$08
	bra.s	CODE_C39DBF

CODE_C39DC7:
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80CD57).l, a0		; BIT $14 : REP #$20 : LDA DATA_80CD57,x
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	btst	#6, $14(a5)			; BVC
	beq.s	CODE_C39DD5
	neg.w	d0				; EOR #$FFFF : INC
CODE_C39DD5:
	STWB	d0, $18(a5), $19(a5)		; STA $18
	lea	(DATA_80CD77).l, a0		; LDA DATA_80CD77,x
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STWB	d0, $1A(a5), $1B(a5)		; STA $1A : SEP #$20
	move.b	#$30, d0
	move.b	d0, $1C(a5)
	jsr	CODE_C1023D
	andi.b	#$07, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80CD97).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	move.b	#$40, d0
	andi.b	#$BF, $14(a5)			; TRB $14
	jsr	CODE_C1023D
	andi.b	#$01, d0
	beq.s	CODE_C39E00
	move.b	#$40, d0
	ori.b	#$40, $14(a5)			; TSB $14
CODE_C39E00:
	move.b	#$20, d0
	move.b	d0, $0C(a5)
CODE_C39E04:
	subq.b	#1, $0C(a5)			; DEC $0C
	bne.s	CODE_C39E0C
	move.b	#$04, d0
	move.b	d0, $02(a5)
CODE_C39E0C:
	jsr	CODE_C102A9
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C39E19:
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05
	STW	d0, (W+$0000).w			; STA $0000
	LDWB	$08(a5), $09(a5), d0		; LDA $08
	STW	d0, (W+$0002).w			; STA $0002 : SEP #$20
	jsr	CODE_C106C4
	tst.b	d0				; CMP #$00 : BEQ
	beq.s	CODE_C39E38
	jsr	CODE_C10165
	jsr	CODE_C108EF
	rts

CODE_C39E38:
	jsr	CODE_C102A9
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C39E45:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C39E4A_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C39E4A_68k:
	dc.l	CODE_C39E4E
	dc.l	CODE_C39E71

CODE_C39E4E:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$02, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D4C).l, d0		; LDA.l $7EFD4C
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E4C).l, d0		; LDA.l $7EFE4C
	andi.b	#$F1, d0
	ori.b	#$2E, d0
	move.b	d0, $14(a5)
	move.b	#$46, d0
	move.b	d0, $12(a5)
	move.b	#$0B, d0
	jsr	CODE_C03C3C
	rts

CODE_C39E71:
	LDWB	$0C(a5), $0D(a5), d1		; REP #$10 : LDX $0C
	lea	(W+$003A).w, a0
	move.b	(a0,d1.w), d0			; LDA $003A,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	tst.b	d0				; BNE
	bne.s	CODE_C39E7F
	bra	CODE_C39F6B

CODE_C39E7F:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C39E88:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C39E92_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E
	rts

DATA_C39E92_68k:
	dc.l	CODE_C39E98
	dc.l	CODE_C39EE0
	dc.l	CODE_C39F6B

CODE_C39E98:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D4C).l, d0		; LDA.l $7EFD4C
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E4C).l, d0		; LDA.l $7EFE4C
	andi.b	#$F1, d0
	andi.b	#$BF, d0
	ori.b	#$28, d0
	move.b	d0, $14(a5)
	move.b	(W+$00D2).w, d0
	andi.b	#$01, d0
	beq.s	CODE_C39EBD
	move.b	#$40, d0			; BIT $14 (no RAM effect)
CODE_C39EBD:
	move.b	#$46, d0
	move.b	d0, $12(a5)
	jsr	CODE_C1023D
	andi.w	#$00FF, d0			; REP #$21 : AND #$00FF
	LDW	(W+$1DFC).w, d3			; ADC $1DFC (C=0)
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)		; STA $05 : SEP #$20
	jsr	CODE_C1023D
	andi.b	#$07, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80CD97).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	rts

CODE_C39EE0:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C39EEA_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	rts

DATA_C39EEA_68k:
	dc.l	CODE_C39EEC

CODE_C39EEC:
	LDWB	$0C(a5), $0D(a5), d1		; REP #$10 : LDX $0C
	lea	(W).w, a0
	move.w	#$0034, d0			; BIT $0014,x : REP #$21 : LDA #$0034 : BVS
	btst	#6, $14(a0,d1.w)
	bne.s	CODE_C39EFD
	move.w	#$FFCC, d0
CODE_C39EFD:
	move.b	6(a0,d1.w), d3			; ADC $0005,x (C=0 from REP #$21)
	lsl.w	#8, d3
	move.b	5(a0,d1.w), d3
	add.w	d3, d0
	STW	d0, (W+$0004).w			; STA $0004
	move.b	9(a0,d1.w), d0			; SEC : LDA $0008,x : SBC #$0008
	lsl.w	#8, d0
	move.b	8(a0,d1.w), d0
	subq.w	#8, d0
	STW	d0, (W+$0006).w			; STA $0006
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	LDW	(W+$0004).w, d0			; LDA $0004 : CLC : ADC #$0008
	addq.w	#8, d0
	LDWB	$05(a5), $06(a5), d3		; SEC : SBC $05
	sub.w	d3, d0
	cmpi.w	#$0010, d0			; CMP #$0010 : BCS
	bhs.s	CODE_C39F33
	LDW	(W+$0006).w, d0			; LDA $0006 : ADC #$0008 (C=0 since BCS not taken)
	addq.w	#8, d0
	LDWB	$08(a5), $09(a5), d3		; SEC : SBC $08
	sub.w	d3, d0
	cmpi.w	#$0010, d0			; CMP #$0010 : BCS
	bhs.s	CODE_C39F33
	move.b	#$04, d0			; SEP #$20 : LDA #$04 : STA $01
	move.b	d0, $01(a5)
	rts

CODE_C39F33:
	LDWB	$05(a5), $06(a5), d0		; LDA $05 : STA $0000
	STW	d0, (W+$0000).w
	LDWB	$08(a5), $09(a5), d0		; LDA $08 : STA $0002 : SEP #$20
	STW	d0, (W+$0002).w
	jsr	CODE_C30020
	lsl.b	#2, d0				; ASL : ASL : TAX
	moveq	#0, d1
	move.b	d0, d1
	move.b	$13(a5), d0			; LDA $13 : AND #$04 : REP #$20 : BNE
	andi.b	#$04, d0
	bne.s	CODE_C39F5A
	lea	(DATA_80E893).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STWB	d0, $18(a5), $19(a5)
	move.b	3(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0
	STWB	d0, $1A(a5), $1B(a5)
	bra.s	CODE_C39F64

CODE_C39F5A:
	lea	(DATA_80E913).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STWB	d0, $18(a5), $19(a5)
	move.b	3(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0
	STWB	d0, $1A(a5), $1B(a5)
CODE_C39F64:
	jsr	CODE_C102CD			; SEP #$20 : JSL CODE_C102CD
	rts

CODE_C39F6B:
	jsr	CODE_C108EF
	rts

CODE_C39F70:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C39F75_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C39F75_68k:
	dc.l	CODE_C39F79
	dc.l	CODE_C39FAD
