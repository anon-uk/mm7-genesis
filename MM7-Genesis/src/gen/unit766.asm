; ---------------------------------------------------------------------------
; unit766: Bank $C3 routines CODE_C3ACC3 .. CODE_C3B99C (shard c3b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit766.notes.md.
; ---------------------------------------------------------------------------

CODE_C3ACC3:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	bra	CODE_C3ACE9
CODE_C3ACC9:
	bne	CODE_C3ACD6
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	clr.b	$02(a5)			; STZ.b $02
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jmp	CODE_C3AA66
CODE_C3ACD6:
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $01
	move.b	d0, $01(a5)
	jmp	CODE_C3AA66
CODE_C3ACDD:
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $01
	move.b	d0, $01(a5)
	clr.b	$02(a5)			; STZ.b $02
	move.b	#$07, d0			; LDA.b #$07
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
CODE_C3ACE9:
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jmp	CODE_C3AA66
CODE_C3ACEE:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	; REP.b #$20
	move.w	#$FFF6, d0			; LDA.w #$FFF6
	btst	#6, $15(a5)			; BIT.b $14
	beq	CODE_C3ACFE
	move.w	#$000A, d0			; LDA.w #$000A
CODE_C3ACFE:
	; CLC
	; ADC.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; STA.w $0002
	ror.w	#8, d0
	move.w	d0, (W+$0002).w
	ror.w	#8, d0
	bra	CODE_C3AD2A
CODE_C3AD0B:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	; REP.b #$20
	move.w	#$0004, d0			; LDA.w #$0004
	btst	#6, $15(a5)			; BIT.b $14
	beq	CODE_C3AD1B
	move.w	#$FFFC, d0			; LDA.w #$FFFC
CODE_C3AD1B:
	; CLC
	; ADC.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; CLC
	addi.w	#$000D, d0			; ADC.w #$000D
	; STA.w $0002
	ror.w	#8, d0
	move.w	d0, (W+$0002).w
	ror.w	#8, d0
CODE_C3AD2A:
	; SEP.b #$20
	jsr	CODE_C106C4			; JSL.l CODE_C106C4
	andi.b	#$FF, d0			; AND.b #$FF
	beq	CODE_C3AD37
	bra	CODE_C3AD69
CODE_C3AD37:
	jsr	CODE_C22BDD			; JSL.l CODE_C22BDD
	jmp	CODE_C3AB39
CODE_C3AD3E:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	subq.b	#1, $1C(a5)			; DEC.b $1C
	move.b	#$07, d0			; LDA.b #$07
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$10, d0			; LDA.b #$10
	bra	CODE_C3AD58
CODE_C3AD4C:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	subq.b	#1, $1C(a5)			; DEC.b $1C
	move.b	#$08, d0			; LDA.b #$08
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$12, d0			; LDA.b #$12
CODE_C3AD58:
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $1C
	move.b	d0, $1C(a5)
	; REP.b #$20
	clr.w	$18(a5)			; STZ.b $18
	clr.w	$1A(a5)			; STZ.b $1A
	; SEP.b #$20
	jmp	CODE_C3AA85
CODE_C3AD69:
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$0A, d0			; LDA.b #$0A
	; STA.b $02
	move.b	d0, $02(a5)
	jmp	CODE_C3AA85
CODE_C3AFAC:
	; SEP.b #$20
	jsr	CODE_C3B01D			; JSR.w CODE_C3B01D
	bcc	CODE_C3AFF8
	addq.b	#1, $02(a5)			; INC.b $02
	addq.b	#1, $02(a5)			; INC.b $02
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $18
	move.b	d0, $18(a5)
	; REP.b #$30
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; STA.w $000E
	ror.w	#8, d0
	move.w	d0, (W+$000E).w
	ror.w	#8, d0
	; CLC
	addi.w	#$FFEC, d0			; ADC.w #$FFEC
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	jsr	CODE_C10165			; JSL.l CODE_C10165
	; LDA.w $000E
	move.w	(W+$000E).w, d0
	ror.w	#8, d0
	; CLC
	addi.w	#$FFF8, d0			; ADC.w #$FFF8
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	jsr	CODE_C10165			; JSL.l CODE_C10165
	; LDA.w $000E
	move.w	(W+$000E).w, d0
	ror.w	#8, d0
	; CLC
	addi.w	#$0004, d0			; ADC.w #$0004
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	jsr	CODE_C10165			; JSL.l CODE_C10165
	; LDA.w $000E
	move.w	(W+$000E).w, d0
	ror.w	#8, d0
	; CLC
	addi.w	#$0010, d0			; ADC.w #$0010
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	jsr	CODE_C10165			; JSL.l CODE_C10165
	; LDA.w $000E
	move.w	(W+$000E).w, d0
	ror.w	#8, d0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
CODE_C3AFF8:
	rts			; RTS
CODE_C3AFF9:
	; SEP.b #$20
	subq.b	#1, $18(a5)			; DEC.b $18
	bne	CODE_C3B01C
	addq.b	#1, $01(a5)			; INC.b $01
	addq.b	#1, $01(a5)			; INC.b $01
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.w $0008
	ror.w	#8, d0
	move.w	d0, (W+$0008).w
	ror.w	#8, d0
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; CLC
	addi.w	#$FFE0, d0			; ADC.w #$FFE0
	; STA.w $000A
	ror.w	#8, d0
	move.w	d0, (W+$000A).w
	ror.w	#8, d0
	; LDA.b $0B
	move.b	$0C(a5), d0
	lsl.w	#8, d0
	move.b	$0B(a5), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	jsr	CODE_C02DA6			; JSL.l CODE_C02DA6
CODE_C3B01C:
	rts			; RTS
CODE_C3B15F:
	; REP.b #$10
	; LDX.b $0C
	move.w	$0C(a5), d1
	ror.w	#8, d1
	; LDA.w $0002,x
	lea	(W).w, a0
	move.b	$02(a0,d1.w), d0
	cmpi.b	#$0C, d0			; CMP.b #$0C
	bne	CODE_C3B184
	; LDA.w $0005,x
	move.b	$05(a0,d1.w), d0
	; STA.b $05
	move.b	d0, $05(a5)
	; LDA.w $0008,x
	move.b	$08(a0,d1.w), d0
	; STA.b $08
	move.b	d0, $08(a5)
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	andi.b	#$07, d0			; AND.b #$07
	bne	CODE_C3B183
	move.b	#$66, d0			; LDA.b #$66
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
CODE_C3B183:
	rts			; RTS
CODE_C3B184:
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
	rts			; RTS
CODE_C3B2B7:
	jsr	CODE_C1083B			; JSL.l CODE_C1083B
	bne	CODE_C3B2DD
	move.b	#$05, d0			; LDA.b #$05
	; STA.w $000A,x
	lea	(W).w, a0
	move.b	d0, $0A(a0,d1.w)
	; STA.w $0000,x
	move.b	d0, $00(a0,d1.w)
	clr.b	$15(a0,d1.w)			; STZ.w $0015,x
	clr.b	$14(a0,d1.w)			; STZ.w $0014,x
	; LDA.w $0000
	move.b	(W+$0000).w, d0
	; STA.w $000B,x
	move.b	d0, $0B(a0,d1.w)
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
CODE_C3B2DD:
	; SEP.b #$30
	subq.b	#1, (W+$0000).w			; DEC.w $0000
	; LDA.w $0000
	move.b	(W+$0000).w, d0
	andi.b	#$0F, d0			; AND.b #$0F
	cmpi.b	#$0F, d0			; CMP.b #$0F
	bne	CODE_C3B2B7
	rts			; RTS
CODE_C3B2EC:
	; LDA.b $1C
	move.b	$1C(a5), d0
	; STA.w $0000
	move.b	d0, (W+$0000).w
	move.l	a5, -(sp)			; PHD
	; REP.b #$20
	; LDA.b $0C
	move.w	$0C(a5), d0
	ror.w	#8, d0
	;;MANUAL TCD	; $C3B2F6
	; SEP.b #$20
	move.b	#$0E, d0			; LDA.b #$0E
	; TRB.b $14
	move.b	d0, d5
	not.b	d5
	and.b	d5, $14(a5)
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	andi.b	#$01, d0			; AND.b #$01
	beq	CODE_C3B309
	; LDA.w $0000
	move.b	(W+$0000).w, d0
	; TSB.b $14
	or.b	d0, $14(a5)
CODE_C3B309:
	movea.l	(sp)+, a5			; PLD
	rts			; RTS
CODE_C3B8DE:
	move	sr, -(sp)			; PHP
	; REP.b #$20
	; LDA.b $0C
	move.w	$0C(a5), d0
	ror.w	#8, d0
	;;MANUAL ROL	; $C3B8E3
	;;MANUAL ROL	; $C3B8E4
	; SEP.b #$20
	ror.w	#8, d0			; XBA
	andi.b	#$07, d0			; AND.b #$07
	move.b	d0, d1			; TAX
	; LDA.b $0C
	move.b	$0C(a5), d0
	andi.b	#$3F, d0			; AND.b #$3F
	; STA.w $0000
	move.b	d0, (W+$0000).w
	; LDA.w DATA_80AFCB,x
	lea	DATA_80AFCB, a1
	move.b	(a1,d1.w), d0
	; STA.w $0001
	move.b	d0, (W+$0001).w
	bpl	CODE_C3B903
	move.b	#$40, d0			; LDA.b #$40
	; SEC
	; SBC.w $0000
	sub.b	(W+$0000).w, d0
	; STA.w $0000
	move.b	d0, (W+$0000).w
CODE_C3B903:
	; LDA.w $0000
	move.b	(W+$0000).w, d0
	lsl.b	#1, d0			; ASL
	move.b	d0, d1			; TAX
	clr.b	(W+$0003).w			; STZ.w $0003
	; LDA.w DATA_80AF49,x
	lea	DATA_80AF49, a1
	move.b	(a1,d1.w), d0
	; STA.w $0002
	move.b	d0, (W+$0002).w
	bne	CODE_C3B916
	addq.b	#1, (W+$0003).w			; INC.w $0003
CODE_C3B916:
	; LDA.w DATA_80AF49+$01,x
	lea	DATA_80AF49+1, a1
	move.b	(a1,d1.w), d0
	; STA.w $0004
	move.b	d0, (W+$0004).w
	clr.b	(W+$0005).w			; STZ.w $0005
	; REP.b #$10
	btst	#6, (W+$0001).w			; BIT.w $0001
	beq	CODE_C3B932
	; LDX.w $0002
	move.w	(W+$0002).w, d1
	ror.w	#8, d1
	; LDY.w $0004
	move.w	(W+$0004).w, d2
	ror.w	#8, d2
	; STX.w $0004
	ror.w	#8, d1
	move.w	d1, (W+$0004).w
	ror.w	#8, d1
	; STY.w $0002
	ror.w	#8, d2
	move.w	d2, (W+$0002).w
	ror.w	#8, d2
CODE_C3B932:
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	; LDA.w $0002
	move.b	(W+$0002).w, d0
	; STA.w !REGISTER_Mode7MatrixParameterA
	;;MANUAL STA.w !REGISTER_Mode7MatrixParameterA	; $C3B937
	; LDA.w $0003
	move.b	(W+$0003).w, d0
	; STA.w !REGISTER_Mode7MatrixParameterA
	;;MANUAL STA.w !REGISTER_Mode7MatrixParameterA	; $C3B93D
	;;MANUAL STZ.w !REGISTER_Mode7MatrixParameterB	; $C3B940
	; LDA.w $0006
	move.b	(W+$0006).w, d0
	; STA.w !REGISTER_Mode7MatrixParameterB
	;;MANUAL STA.w !REGISTER_Mode7MatrixParameterB	; $C3B946
	; LDA.w !REGISTER_PPUMultiplicationProductMid
	;;MANUAL LDA.w !REGISTER_PPUMultiplicationProductMid	; $C3B949
	; STA.w $0002
	move.b	d0, (W+$0002).w
	; LDA.w !REGISTER_PPUMultiplicationProductHi
	;;MANUAL LDA.w !REGISTER_PPUMultiplicationProductHi	; $C3B94F
	; STA.w $0003
	move.b	d0, (W+$0003).w
	; LDA.w $0004
	move.b	(W+$0004).w, d0
	; STA.w !REGISTER_Mode7MatrixParameterA
	;;MANUAL STA.w !REGISTER_Mode7MatrixParameterA	; $C3B958
	; LDA.w $0005
	move.b	(W+$0005).w, d0
	; STA.w !REGISTER_Mode7MatrixParameterA
	;;MANUAL STA.w !REGISTER_Mode7MatrixParameterA	; $C3B95E
	;;MANUAL STZ.w !REGISTER_Mode7MatrixParameterB	; $C3B961
	; LDA.w $0007
	move.b	(W+$0007).w, d0
	; STA.w !REGISTER_Mode7MatrixParameterB
	;;MANUAL STA.w !REGISTER_Mode7MatrixParameterB	; $C3B967
	; LDA.w !REGISTER_PPUMultiplicationProductMid
	;;MANUAL LDA.w !REGISTER_PPUMultiplicationProductMid	; $C3B96A
	; STA.w $0004
	move.b	d0, (W+$0004).w
	; LDA.w !REGISTER_PPUMultiplicationProductHi
	;;MANUAL LDA.w !REGISTER_PPUMultiplicationProductHi	; $C3B970
	; STA.w $0005
	move.b	d0, (W+$0005).w
	; REP.b #$20
	; LDA.w $0000
	move.w	(W+$0000).w, d0
	ror.w	#8, d0
	andi.w	#$0100, d0			; AND.w #$0100
	beq	CODE_C3B98A
	; LDA.w $0004
	move.w	(W+$0004).w, d0
	ror.w	#8, d0
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
CODE_C3B98A:
	; LDA.w $0000
	move.w	(W+$0000).w, d0
	ror.w	#8, d0
	andi.w	#$0200, d0			; AND.w #$0200
	beq	CODE_C3B99C
	; LDA.w $0002
	move.w	(W+$0002).w, d0
	ror.w	#8, d0
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
	; STA.w $0002
	ror.w	#8, d0
	move.w	d0, (W+$0002).w
	ror.w	#8, d0
CODE_C3B99C:
	; SEP.b #$20
	move	(sp)+, ccr			; PLP
	rts			; RTS
