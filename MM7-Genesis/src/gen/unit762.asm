; ---------------------------------------------------------------------------
; unit762: Bank $C3 routines CODE_C38C0B .. CODE_C38ED8 (shard c3b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit762.notes.md.
; ---------------------------------------------------------------------------

CODE_C38C0B:
	jsr	CODE_C10A4A			; JSL.l CODE_C10A4A
	bcs	CODE_C38C23
	; LDA.b $1C
	move.b	$1C(a5), d0
	bmi	CODE_C38C17
	bra	CODE_C38C44
CODE_C38C17:
	andi.b	#$7F, d0			; AND.b #$7F
	bne	CODE_C38C2A
	addq.b	#1, $1C(a5)			; INC.b $1C
	move.b	#$02, d0			; LDA.b #$02
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
CODE_C38C23:
	; LDA.w $0C26
	move.b	(W+$0C26).w, d0
	btst	#1, d0			; BIT.b #$02
	beq	CODE_C38C44
CODE_C38C2A:
	move.b	#$04, d2			; LDY.b #$04
	move.b	d2, d0			; TYA
	; CLC
	; ADC.b $1D
	add.b	$1D(a5), d0
	cmpi.b	#$08, d0			; CMP.b #$08
	blo	CODE_C38C3A
	move.b	#$08, d0			; LDA.b #$08
	; SEC
	; SBC.b $1D
	sub.b	$1D(a5), d0
	move.b	d0, d2			; TAY
CODE_C38C3A:
	move.b	d2, d0			; TYA
	; CLC
	; ADC.b $1D
	add.b	$1D(a5), d0
	; STA.b $1D
	move.b	d0, $1D(a5)
	; STY.b $1E
	move.b	d2, $1E(a5)
	bra	CODE_C38C58
CODE_C38C44:
	; LDA.b $2E
	move.b	$2E(a5), d0
	bpl	CODE_C38C4E
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
CODE_C38C4E:
	; LDA.b $1D
	move.b	$1D(a5), d0
	beq	CODE_C38C58
	subq.b	#1, $1D(a5)			; DEC.b $1D
	move.b	#$FF, d0			; LDA.b #$FF
	; STA.b $1E
	move.b	d0, $1E(a5)
CODE_C38C58:
	; LDA.b $1C
	move.b	$1C(a5), d0
	; STA.b $2E
	move.b	d0, $2E(a5)
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	rts			; RTS
CODE_C38C6A:
	jsr	CODE_C102CD			; JSL.l CODE_C102CD
	subq.b	#1, $03(a5)			; DEC.b $03
	beq	CODE_C38C74
	bra	CODE_C38C0B
CODE_C38C74:
	; LDA.b $0B
	move.b	$0B(a5), d0
	eori.b	#$08, d0			; EOR.b #$08
	; STA.b $0B
	move.b	d0, $0B(a5)
	andi.b	#$07, d0			; AND.b #$07
	bne	CODE_C38C87
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$08, d0			; AND.b #$08
	ori.b	#$80, d0			; ORA.b #$80
	; STA.w $0BE9
	move.b	d0, (W+$0BE9).w
CODE_C38C87:
	; LDA.b $1C
	move.b	$1C(a5), d0
	bne	CODE_C38CAD
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$07, d0			; AND.b #$07
	move.b	d0, d1			; TAX
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$08, d0			; AND.b #$08
	; CMP.w DATA_80CB0C,x
	lea	DATA_80CB0C, a1
	cmp.b	(a1,d1.w), d0
	bne	CODE_C38CAD
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; SEC
	; SBC.w $1DC5
	move.b	(W+$1DC6).w, d3
	lsl.w	#8, d3
	move.b	(W+$1DC5).w, d3
	sub.w	d3, d0
	; SEP.b #$20
	blo	CODE_C38CAD
	ror.w	#8, d0			; XBA
	andi.b	#$FF, d0			; AND.b #$FF
	bne	CODE_C38CAD
	jsr	CODE_C38D16			; JSR.w CODE_C38D16
CODE_C38CAD:
	move.b	#$F0, d0			; LDA.b #$F0
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	bra	CODE_C38C0B
CODE_C38CB8:
	subq.b	#1, $03(a5)			; DEC.b $03
	bne	CODE_C38CBF
	jsr	CODE_C38BD9			; JSR.w CODE_C38BD9
CODE_C38CBF:
	bra	CODE_C38C0B
CODE_C38CC2:
	; REP.b #$20
	; LDA.b $0B
	move.b	$0C(a5), d0
	lsl.w	#8, d0
	move.b	$0B(a5), d0
	andi.w	#$0007, d0			; AND.w #$0007
	lsl.w	#1, d0			; ASL
	lsl.w	#1, d0			; ASL
	move.b	d0, d1			; TAX
	; LDA.w DATA_80CAF8,x
	lea	DATA_80CAF8, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; LDA.w DATA_80CAF8+$02,x
	lea	DATA_80CAF8+2, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	; LDA.b $0B
	move.b	$0C(a5), d0
	lsl.w	#8, d0
	move.b	$0B(a5), d0
	andi.w	#$0008, d0			; AND.w #$0008
	beq	CODE_C38CED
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
CODE_C38CED:
	; SEP.b #$20
	rts			; RTS
CODE_C38CF0:
	; REP.b #$10
	jsr	CODE_C1083B			; JSL.l CODE_C1083B
	bne	CODE_C38D13
	lea	(W).w, a0
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	clr.b	$01(a0,d1.w)			; STZ.w $0001,x
	move.b	#$2F, d0			; LDA.b #$2F
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.w $0005,x
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; STA.w $0008,x
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	move.w	a5, d0			; TDC
	subi.w	#$8000, d0
	; STA.w $0002,x
	move.b	d0, $02(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $03(a0,d1.w)
	ror.w	#8, d0
CODE_C38D13:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C38D9D:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	; LDA.b $18
	move.b	$18(a5), d0
	cmpi.b	#$80, d0			; CMP.b #$80
	bne	CODE_C38DAD
	; CMP.b $17
	cmp.b	$17(a5), d0
	beq	CODE_C38DAD
	clr.b	$02(a5)			; STZ.b $02
CODE_C38DAD:
	; SEP.b #$20
	; REP.b #$10
	; LDA.b $19
	move.b	$19(a5), d0
	beq	CODE_C38DB7
	subq.b	#1, $19(a5)			; DEC.b $19
CODE_C38DB7:
	jsr	CODE_C10A4A			; JSL.l CODE_C10A4A
	bcc	CODE_C38DEF
	; REP.b #$20
	; LDA.w $0C08
	move.w	(W+$0C08).w, d0
	ror.w	#8, d0
	; CMP.b $08
	move.w	$08(a5), d3
	ror.w	#8, d3
	cmp.w	d3, d0
	bmi	CODE_C38DCF
	jsr	CODE_C30986			; JSL.l CODE_C30986
	move.w	#$0001, d1			; LDX.w #$0001
	bra	CODE_C38DD6
CODE_C38DCF:
	jsr	CODE_C30B80			; JSL.l CODE_C30B80
	move.w	#$0000, d1			; LDX.w #$0000
CODE_C38DD6:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.b	d1, d0			; TXA
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	; LDA.b $19
	move.b	$19(a5), d0
	bne	CODE_C38DE7
	move.b	#$42, d0			; LDA.b #$42
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
CODE_C38DE7:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $19
	move.b	d0, $19(a5)
CODE_C38DEF:
	move	sr, -(sp)			; PHP
	; SEP.b #$20
	; LDA.b $17
	move.b	$17(a5), d0
	; STA.b $18
	move.b	d0, $18(a5)
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	jsr	CODE_C100F0			; JSL.l CODE_C100F0
	bcc	CODE_C38E04
	jsr	CODE_C108DE			; JSL.l CODE_C108DE
CODE_C38E04:
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C38E7E:
	move	sr, -(sp)			; PHP
	jsr	CODE_C10893			; JSL.l CODE_C10893
	beq	CODE_C38E88
	move	(sp)+, ccr			; PLP
	ori	#$11, ccr			; SEC
	rts			; RTS
CODE_C38E88:
	; REP.b #$30
	move.w	d1, -(sp)			; PHX
	move.l	a5, -(sp)			; PHD
	move	sr, -(sp)			; PHP
	move.w	d1, d0			; TXA
	move.w	d0, d3		; TCD: D = A
	andi.l	#$0000FFFF, d3
	lea	(W).w, a5
	adda.l	d3, a5
	; SEP.b #$20
	move.b	#$59, d0			; LDA.b #$59
	; STA.b $0A
	move.b	d0, $0A(a5)
	jsr	CODE_C3024A			; JSL.l CODE_C3024A
	move	(sp)+, ccr			; PLP
	movea.l	(sp)+, a5			; PLD
	move.w	(sp)+, d1			; PLX
	; STX.b $18
	ror.w	#8, d1
	move.w	d1, $18(a5)
	ror.w	#8, d1
	move.w	a5, d0		; PHD : PLA (A16 after PLP) = parent D
	subi.w	#$8000, d0
	lea	(W).w, a0
	move.b	d0, $18(a0,d1.w)		; STA.w $0018,x (16-bit)
	ror.w	#8, d0
	move.b	d0, $19(a0,d1.w)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$01, d0			; LDA.b #$01
	; STA.w $0000,x
	lea	(W).w, a0
	move.b	d0, $00(a0,d1.w)
	; LDA.b $0B
	move.b	$0B(a5), d0
	; STA.w $000B,x
	move.b	d0, $0B(a0,d1.w)
	move.b	#$00, d0			; LDA.b #$00
	; STA.w $0001,x
	move.b	d0, $01(a0,d1.w)
	; STA.w $001C,x
	move.b	d0, $1C(a0,d1.w)
	; REP.b #$20
	; LDA.b $0B
	move.b	$0C(a5), d0
	lsl.w	#8, d0
	move.b	$0B(a5), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	beq.s	CODE_C38EBE_sk
	jmp	CODE_C38EE5
CODE_C38EBE_sk:
	; LDA.b $1B
	move.b	$1C(a5), d0
	lsl.w	#8, d0
	move.b	$1B(a5), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	beq	CODE_C38ED2
	move.w	#$0080, d0			; LDA.w #$0080
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	move.w	#$0020, d0			; LDA.w #$0020
	bra	CODE_C38ED8
CODE_C38ED2:
	clr.w	(W+$0004).w			; STZ.w $0004
	move.w	#$FFE0, d0			; LDA.w #$FFE0
CODE_C38ED8:
	; CLC
	; ADC.b $08
	move.w	$08(a5), d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.w $0008,x
	lea	(W).w, a0
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	; STA.w $0005,x
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	jmp	CODE_C38F08
