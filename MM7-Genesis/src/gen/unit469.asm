; ---------------------------------------------------------------------------
; unit469: Bank $C1 misc (CODE_C14CBC, CODE_C14DB5, CODE_C16F10) plus the six
;          jump-table callees of DATA_C14D4E (CODE_C14D66.. CODE_C14DAA).
; D = current object (a5), DB = $80, A8 X8 at entry unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C14CBC: scan ROM table DATA_80A467 (6-byte entries) ----------------
CODE_C14CBC:
	moveq	#0, d1
	move.b	(W+$0B73).w, d1			; LDX.w $0B73
	lea	DATA_80A459, a0
	moveq	#0, d2
	move.b	(a0,d1.w), d2			; LDY.w DATA_80A459,x
	; REP #$20 (A16, X8)
CODE_C14CC4:
	lea	DATA_80A467, a0
	move.b	1(a0,d2.w), d0
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0			; LDA.w DATA_80A467,y
	tst.w	d0
	bmi	CODE_C14D36
	LDW	$08(a5), d3
	sub.w	d3, d0				; SEC : SBC.b $08
	cmpi.w	#$0010, d0
	bhs	CODE_C14D2D			; BCS
	moveq	#0, d0
	move.b	4(a0,d2.w), d0			; LDA ..+4,y : AND #$00FF
	STW	d0, (W+$0000).w
	add.w	d0, d0				; ASL
	STW	d0, (W+$0002).w
	move.b	3(a0,d2.w), d0
	lsl.w	#8, d0
	move.b	2(a0,d2.w), d0			; LDA DATA_80A467+2,y
	LDW	(W+$0000).w, d3
	add.w	d3, d0				; CLC : ADC.w $0000
	LDWB	$05(a5), $06(a5), d3
	sub.w	d3, d0				; SEC : SBC.b $05
	LDW	(W+$0002).w, d3
	cmp.w	d3, d0
	bhs	CODE_C14D2D			; BCS
	; SEP #$20 (A8 X8)
	moveq	#0, d1
	move.b	5(a0,d2.w), d1			; LDX.w DATA_80A467+5,y
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C14D4E_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR.w (DATA_C14D4E,x)
	bcs	CODE_C14D2D
	move.b	d2, (W+$0000).w			; STY.w $0000 (X8)
	move.w	#$19C0, d2			; REP #$10 : LDY.w #$19C0
	lea	(W).w, a1
CODE_C14CFF:
	tst.b	(a1,d2.w)			; LDA.w $0000,y : BEQ
	beq	CODE_C14D1B
	lea	DATA_80A41B, a0
	move.b	(a0,d1.w), d0
	cmp.b	$0A(a1,d2.w), d0
	bne	CODE_C14D1B
	lea	DATA_80A43A, a0
	move.b	(a0,d1.w), d0
	cmp.b	$0B(a1,d2.w), d0
	bne	CODE_C14D1B
	andi.w	#$00FF, d1			; SEP #$10
	moveq	#0, d2
	move.b	(W+$0000).w, d2			; LDY.w $0000 (X8)
	bra	CODE_C14D2D

CODE_C14D1B:
	move.w	d2, d0				; REP #$21 : TYA
	addi.w	#$0040, d0			; ADC.w #$0040 (C=0)
	move.w	d0, d2				; TAY (X16)
	cmpi.w	#$1DC0, d0
	blo	CODE_C14CFF			; BCC
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	bra	CODE_C14D4B

CODE_C14D2D:
	moveq	#0, d0				; REP #$21 : TYA (X8: Y high = 0)
	move.b	d2, d0
	addq.w	#6, d0				; ADC.w #$0006 (C=0)
	moveq	#0, d2
	move.b	d0, d2				; TAY with X8: low byte only
	bra	CODE_C14CC4

CODE_C14D36:
	jsr	CODE_C1023D			; SEP #$20 : JSL
	cmpi.b	#$FF, d0
	bne.s	CODE_C14D41
	subq.b	#1, d0
CODE_C14D41:
	moveq	#0, d1				; LDX.b #$00
CODE_C14D43:
	lea	DATA_80A3E2, a0
	cmp.b	(a0,d1.w), d0
	blo	CODE_C14D4B			; BCC
	addq.b	#1, d1				; INX (X8)
	bra	CODE_C14D43

CODE_C14D4B:
	move.b	d1, $3B(a5)			; STX.b $3B
	rts

	even
DATA_C14D4E_68k:
	dc.l	CODE_C14D66
	dc.l	CODE_C14D66
	dc.l	CODE_C14D66
	dc.l	CODE_C14D66
	dc.l	CODE_C14D6D
	dc.l	CODE_C14D66
	dc.l	CODE_C14D6D
	dc.l	CODE_C14D6D
	dc.l	CODE_C14D8D
	dc.l	CODE_C14D98
	dc.l	CODE_C14DAA
	dc.l	CODE_C14D8A

; -- table callees (A8 X8; carry clear at entry, return C = SNES carry) -----
CODE_C14D66:
	move.b	#$1A, (W+$0000).w
	bra	CODE_C14D72

CODE_C14D6D:
	move.b	#$1E, (W+$0000).w
CODE_C14D72:
	moveq	#1, d0				; LDA.b #$01
CODE_C14D74:
	subq.b	#1, d1				; DEX
	subq.b	#1, d1				; DEX
	bmi	CODE_C14D7B
	add.b	d0, d0				; ASL
	bra	CODE_C14D74

CODE_C14D7B:
	move.b	(W+$0BB1).w, d3			; BIT.w $0BB1 : BEQ
	and.b	d0, d3
	beq	CODE_C14D82
	ori	#$11, ccr			; SEC
	rts

CODE_C14D82:
	or.b	d0, (W+$0BB1).w			; TSB.w $0BB1
	moveq	#0, d1
	move.b	(W+$0000).w, d1			; LDX.w $0000
CODE_C14D88:
	andi	#$EE, ccr			; CLC
	rts

CODE_C14D8A:
	moveq	#$17, d1			; LDX.b #$17 (carry clear on entry)
	rts

CODE_C14D8D:
	moveq	#$1B, d1
	move.b	(W+$0BA4).w, d0
	move.b	d0, d3
	andi.b	#$20, d3			; BIT.b #$20 : BEQ
	beq	CODE_C14D88
	ori	#$11, ccr			; SEC
	rts

CODE_C14D98:
	moveq	#$19, d1
	tst.b	(W+$0B9F).w			; LDA.w $0B9F : BPL
	bpl.s	CODE_C14DA1
	moveq	#$1C, d1
CODE_C14DA1:
	move.b	(W+$0BA4).w, d0
	move.b	d0, d3
	andi.b	#$40, d3			; BIT.b #$40 : BEQ
	beq	CODE_C14D88
	ori	#$11, ccr			; SEC
	rts

CODE_C14DAA:
	moveq	#$1D, d1
	move.b	(W+$0BA4).w, d0
	move.b	d0, d3
	andi.b	#$80, d3			; BIT.b #$80 : BEQ
	beq	CODE_C14D88
	ori	#$11, ccr			; SEC
	rts

; -- CODE_C14DB5: spawn effect object at slot from $19C0.. -------------------
CODE_C14DB5:
	moveq	#0, d1
	move.b	$3B(a5), d1			; LDX.b $3B
	lea	DATA_80A41B, a0
	move.b	(a0,d1.w), (W+$0000).w
	lea	DATA_80A43A, a0
	move.b	(a0,d1.w), (W+$0001).w
	jsr	CODE_C10893			; returns A8 X16, Z=found
	bne	CODE_C14DF6
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	clr.b	$0D(a0,d1.w)			; STZ.w $000D,x
	move.b	(W+$0000).w, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	(W+$0001).w, d0
	move.b	d0, $0B(a0,d1.w)
	; REP #$20
	move.w	#$FFF0, d0
	btst	#6, $14(a5)			; BIT.b $13 (A16: V = bit 14 of word $13 = bit 6 of $14) : BVC
	beq.s	CODE_C14DE7
	move.w	#$0010, d0
CODE_C14DE7:
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; CLC : ADC.b $05
	move.b	d0, $05(a0,d1.w)		; STA.w $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	addq.w	#4, d0				; CLC : ADC.w #$0004
	STW	d0, $08(a0,d1.w)
CODE_C14DF6:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C16F10: init object state ------------------------------------------
CODE_C16F10:
	move.b	#$02, $01(a5)
	move.b	#$84, $12(a5)
	move.b	#$04, $0F(a5)
	move.b	(WRAM7E+$7D89).l, $15(a5)	; LDA.l $7EFD89
	move.b	(WRAM7E+$7E89).l, d0		; LDA.l $7EFE89
	andi.b	#$B1, d0
	ori.b	#$2E, d0
	move.b	d0, $14(a5)
	rts
