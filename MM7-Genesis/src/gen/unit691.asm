; ---------------------------------------------------------------------------
; unit691: Bank $C3 routines CODE_C36D05 .. CODE_C3711D (shard c3a). D = current object (a5), DB = $80.
; ---------------------------------------------------------------------------

CODE_C36D05:
	subq.b	#1, $2C(a5)			; DEC.b $2C
	bne	CODE_C36D12
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$10, d0			; LDA.b #$10
	; STA.b $2C
	move.b	d0, $2C(a5)
	rts			; RTS
CODE_C36D12:
	jsr	CODE_C1028F			; JSL.l CODE_C1028F
	bra	CODE_C36DC3
CODE_C36D19:
	subq.b	#1, $2C(a5)			; DEC.b $2C
	bne	CODE_C36D39
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$15, d0			; LDA.b #$15
	; STA.b $2C
	move.b	d0, $2C(a5)
	; REP.b #$20
	; LDA.b $18
	move.w	$18(a5), d0
	ror.w	#8, d0
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; LDA.b $1A
	move.w	$1A(a5), d0
	ror.w	#8, d0
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	; SEP.b #$20
CODE_C36D39:
	rts			; RTS
CODE_C36D3A:
	subq.b	#1, $2C(a5)			; DEC.b $2C
	bne	CODE_C36D4C
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	; REP.b #$10
	; LDX.b $3C
	move.w	$3C(a5), d1
	ror.w	#8, d1
	lea	(W).w, a0
	addq.b	#1, $3D(a0,d1.w)			; INC.w $003D,x
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C36D4C:
	jsr	CODE_C1028F			; JSL.l CODE_C1028F
	bra	CODE_C36DC3
CODE_C36D71:
	; REP.b #$10
	move.w	#$0008, d2			; LDY.w #$0008
CODE_C36D76:
	jsr	CODE_C1083B			; JSL.l CODE_C1083B
	lea	(W).w, a0
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	move.b	#$1E, d0			; LDA.b #$1E
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	; LDA.b $15
	move.b	$15(a5), d0
	; STA.w $0015,x
	move.b	d0, $15(a0,d1.w)
	; LDA.b $14
	move.b	$14(a5), d0
	; STA.w $0014,x
	move.b	d0, $14(a0,d1.w)
	; REP.b #$20
	; CLC
	move.w	#$0004, d0			; LDA.w #$0004
	; BIT $13 (A16): V re-tested at C36D93
	btst	#6, $14(a5)		; BVC: V = bit 14 of word at $13 = bit 6 of $14
	beq	CODE_C36D98
	move.w	#$FFFC, d0			; LDA.w #$FFFC
CODE_C36D98:
	; ADC.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	; STA.w $0005,x
	lea	(W).w, a0
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; CLC
	addi.w	#$FFF8, d0			; ADC.w #$FFF8
	; STA.w $0008,x
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	move.w	a5, d0			; TDC
	subi.w	#$8000, d0
	; STA.w $000C,x
	move.b	d0, $0C(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $0D(a0,d1.w)
	ror.w	#8, d0
	; SEP.b #$20
	cmpi.w	#$0000, d2			; CPY.w #$0000
	bmi	CODE_C36DB5
	lea	$32(a5), a0		; STX.b $32,y (16-bit X): word at D+$32+Y
	move.b	d1, (a0,d2.w)
	ror.w	#8, d1
	move.b	d1, 1(a0,d2.w)
	ror.w	#8, d1
	bra	CODE_C36DB7
CODE_C36DB5:
	; STX.b $0C
	ror.w	#8, d1
	move.w	d1, $0C(a5)
	ror.w	#8, d1
CODE_C36DB7:
	subq.w	#1, d2			; DEY
	subq.w	#1, d2			; DEY
	cmpi.w	#$FFFE, d2			; CPY.w #$FFFE
	bpl	CODE_C36D76
	andi.w	#$00FF, d1		; SEP #$10 done first so LDA #$01 (Z=0) is the returned flag
	andi.w	#$00FF, d2
	move.b	#$01, d0		; LDA #$01
	; SEP #$10 (done above)
	rts			; RTS
CODE_C36DC3:
	; REP #$31 (A16 X16, C = 0)
	LDW	$3C(a5), d2			; LDY $3C
	move.w	#$FFFC, d0			; LDA #$FFFC
	btst	#6, $14(a5)			; BIT $13 (A16: V = bit 14 = bit 6 of $14) : BVS
	bne	CODE_C36DD1
	move.w	#$0004, d0			; LDA #$0004
CODE_C36DD1:
	lea	(W).w, a0
	move.b	$06(a0,d2.w), d3		; LDA $0005,y (odd) -> d3
	lsl.w	#8, d3
	move.b	$05(a0,d2.w), d3
	add.w	d3, d0				; ADC $0005,y (carry-in 0 from REP #$31)
	STW	d0, (W+$0000).w
	move.b	$09(a0,d2.w), d0		; LDA $0008,y
	lsl.w	#8, d0
	move.b	$08(a0,d2.w), d0
	addi.w	#$FFF8, d0			; CLC : ADC #$FFF8
	STW	d0, (W+$0002).w
	andi.w	#$00FF, d1			; SEP #$10 (A16 X8)
	andi.w	#$00FF, d2
	LDWB	$05(a5), $06(a5), d0		; LDA $05
	LDW	(W+$0000).w, d3
	sub.w	d3, d0				; SEC : SBC $0000
	bpl	CODE_C36DEF
	neg.w	d0				; EOR #$FFFF : INC
CODE_C36DEF:
	move.w	d0, (HW_4204).l			; STA !REGISTER_DividendLo (16-bit)
	moveq	#$06, d1			; LDX #$06
	move.b	d1, d0
	jsr	HwDiv				; STX !REGISTER_Divisor (A not used again before reload)
	LDW	$08(a5), d0
	LDW	(W+$0002).w, d3
	sub.w	d3, d0				; SEC : SBC $0002
	bpl	CODE_C36E03
	neg.w	d0				; EOR #$FFFF : INC
CODE_C36E03:
	STW	d0, (W+$0006).w
	move.w	(HW_4214).l, d0			; LDA !REGISTER_QuotientLo (16-bit)
	STW	d0, (W+$0004).w
	LDW	(W+$0006).w, d0
	move.w	d0, (HW_4204).l			; STA !REGISTER_DividendLo
	move.b	d1, d0
	jsr	HwDiv				; STX !REGISTER_Divisor
	; REP #$10 (A16 X16)
	moveq	#0, d1				; LDX #$0000
	LDWB	$05(a5), $06(a5), d0		; LDA $05
	LDW	(W+$0000).w, d3
	cmp.w	d3, d0				; CMP $0000 : BPL
	bpl	CODE_C36E2F
	addq.w	#2, d1				; INX : INX
	STW	d0, (W+$0008).w
	LDW	(W+$0000).w, d0
	STW	d0, (W+$000A).w
	bra	CODE_C36E38
CODE_C36E2F:
	STW	d0, (W+$000A).w
	LDW	(W+$0000).w, d0
	STW	d0, (W+$0008).w
CODE_C36E38:
	move.w	(HW_4214).l, d0			; LDA !REGISTER_QuotientLo
	STW	d0, (W+$0006).w
	LDW	$08(a5), d0
	LDW	(W+$0002).w, d3
	cmp.w	d3, d0				; CMP $0002 : BPL
	bpl	CODE_C36E54
	addq.w	#4, d1				; INX x4
	STW	d0, (W+$000C).w
	LDW	(W+$0002).w, d0
	STW	d0, (W+$000E).w
	bra	CODE_C36E5D
CODE_C36E54:
	STW	d0, (W+$000E).w
	LDW	(W+$0002).w, d0
	STW	d0, (W+$000C).w
CODE_C36E5D:
	; LDY.b $32
	move.w	$32(a5), d2
	ror.w	#8, d2
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; CLC
	; ADC.w $0000
	move.w	(W+$0000).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	lsr.w	#1, d0			; LSR
	; STA.w $0005,y
	lea	(W).w, a0
	move.b	d0, $05(a0,d2.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d2.w)
	ror.w	#8, d0
	; STA.w $0010
	ror.w	#8, d0
	move.w	d0, (W+$0010).w
	ror.w	#8, d0
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; CLC
	; ADC.w $0002
	move.w	(W+$0002).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	lsr.w	#1, d0			; LSR
	; STA.w $0008,y
	move.b	d0, $08(a0,d2.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d2.w)
	ror.w	#8, d0
	; STA.w $0012
	ror.w	#8, d0
	move.w	d0, (W+$0012).w
	ror.w	#8, d0
	move.w	d1, d3			; JSR.w (DATA_C36E8D,x)
	add.w	d3, d3
	lea	DATA_C36E8D_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	; LDX.b $34
	move.w	$34(a5), d1
	ror.w	#8, d1
	; LDY.b $38
	move.w	$38(a5), d2
	ror.w	#8, d2
	jsr	CODE_C36EEF			; JSR.w CODE_C36EEF
	; LDX.b $36
	move.w	$36(a5), d1
	ror.w	#8, d1
	; LDY.b $3A
	move.w	$3A(a5), d2
	ror.w	#8, d2
	jsr	CODE_C36EEF			; JSR.w CODE_C36EEF
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C36E95:
	; LDY.b $34
	move.w	$34(a5), d2
	ror.w	#8, d2
	; LDA.w $0008
	move.w	(W+$0008).w, d0
	ror.w	#8, d0
	; CLC
	; ADC.w $0004
	move.w	(W+$0004).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.w $0005,y
	lea	(W).w, a0
	move.b	d0, $05(a0,d2.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d2.w)
	ror.w	#8, d0
	; LDA.w $000C
	move.w	(W+$000C).w, d0
	ror.w	#8, d0
	; CLC
	; ADC.w $0006
	move.w	(W+$0006).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.w $0008,y
	move.b	d0, $08(a0,d2.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d2.w)
	ror.w	#8, d0
	; LDY.b $36
	move.w	$36(a5), d2
	ror.w	#8, d2
	; LDA.w $000A
	move.w	(W+$000A).w, d0
	ror.w	#8, d0
	; SEC
	; SBC.w $0004
	move.w	(W+$0004).w, d3
	ror.w	#8, d3
	sub.w	d3, d0
	; STA.w $0005,y
	move.b	d0, $05(a0,d2.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d2.w)
	ror.w	#8, d0
	; LDA.w $000E
	move.w	(W+$000E).w, d0
	ror.w	#8, d0
	; SEC
	; SBC.w $0006
	move.w	(W+$0006).w, d3
	ror.w	#8, d3
	sub.w	d3, d0
	; STA.w $0008,y
	move.b	d0, $08(a0,d2.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d2.w)
	ror.w	#8, d0
	rts			; RTS
CODE_C36EC2:
	; LDY.b $34
	move.w	$34(a5), d2
	ror.w	#8, d2
	; LDA.w $0008
	move.w	(W+$0008).w, d0
	ror.w	#8, d0
	; CLC
	; ADC.w $0004
	move.w	(W+$0004).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.w $0005,y
	lea	(W).w, a0
	move.b	d0, $05(a0,d2.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d2.w)
	ror.w	#8, d0
	; LDA.w $000E
	move.w	(W+$000E).w, d0
	ror.w	#8, d0
	; SEC
	; SBC.w $0006
	move.w	(W+$0006).w, d3
	ror.w	#8, d3
	sub.w	d3, d0
	; STA.w $0008,y
	move.b	d0, $08(a0,d2.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d2.w)
	ror.w	#8, d0
	; LDY.b $36
	move.w	$36(a5), d2
	ror.w	#8, d2
	; LDA.w $000A
	move.w	(W+$000A).w, d0
	ror.w	#8, d0
	; SEC
	; SBC.w $0004
	move.w	(W+$0004).w, d3
	ror.w	#8, d3
	sub.w	d3, d0
	; STA.w $0005,y
	move.b	d0, $05(a0,d2.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d2.w)
	ror.w	#8, d0
	; LDA.w $000C
	move.w	(W+$000C).w, d0
	ror.w	#8, d0
	; CLC
	; ADC.w $0006
	move.w	(W+$0006).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.w $0008,y
	move.b	d0, $08(a0,d2.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d2.w)
	ror.w	#8, d0
	rts			; RTS
CODE_C36EEF:
	; LDA.w $0005,x
	lea	(W).w, a0
	move.b	$06(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$05(a0,d1.w), d0
	; CLC
	; ADC.w $0010
	move.w	(W+$0010).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	lsr.w	#1, d0			; LSR
	; STA.w $0005,y
	move.b	d0, $05(a0,d2.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d2.w)
	ror.w	#8, d0
	; LDA.w $0008,x
	move.b	$09(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$08(a0,d1.w), d0
	; CLC
	; ADC.w $0012
	move.w	(W+$0012).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	lsr.w	#1, d0			; LSR
	; STA.w $0008,y
	move.b	d0, $08(a0,d2.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d2.w)
	ror.w	#8, d0
	rts			; RTS
CODE_C370CE:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$7B, d0			; LDA.b #$7B
	; STA.b $12
	move.b	d0, $12(a5)
	move.b	#$00, d0			; LDA.b #$00
	; STA.b $0F
	move.b	d0, $0F(a5)
	move.b	#$29, d0			; LDA.b #$29
	; STA.b $14
	move.b	d0, $14(a5)
	clr.b	$15(a5)			; STZ.b $15
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $31
	move.b	d0, $31(a5)
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$0F, d0			; AND.b #$0F
	lsl.b	#1, d0			; ASL
	move.b	d0, d1			; TAX
	; REP #$21: carry cleared, not used (no ADC follows)
	; REP #$21: carry cleared, not used (no ADC follows)
	move.w	#$FB00, d0			; LDA.w #$FB00
	move.b	#$00, d2			; LDY.b #$00
	btst	#6, $0B(a5)			; BIT.b $0A
	beq	CODE_C37100
	move.w	#$0500, d0			; LDA.w #$0500
	move.b	#$40, d2			; LDY.b #$40
CODE_C37100:
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	move.w	d2, d0			; TYA
	; TSB.b $14
	ror.w	#8, d0
	or.w	d0, $14(a5)
	ror.w	#8, d0
	; LDA.w DATA_80C843,x
	lea	DATA_80C843, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $1D
	move.b	d0, $1D(a5)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0
	move.w	#$C836, d0			; LDA.w #DATA_80C836
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; SEP.b #$20
CODE_C37111:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	; BIT.b $17
	move.b	d0, d3
	and.b	$17(a5), d3
	beq	CODE_C3711D
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
CODE_C3711D:
	rts			; RTS
	even
DATA_C36E8D_68k:
	dc.l	CODE_C36E95
	dc.l	CODE_C36EC2
	dc.l	CODE_C36EC2
	dc.l	CODE_C36E95
