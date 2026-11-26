; ---------------------------------------------------------------------------
; unit594: Bank $C2 routines CODE_C2C25B .. CODE_C2C447 (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit594.notes.md.
; ---------------------------------------------------------------------------

CODE_C2C25B:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C2C2A0
	jsr	CODE_C2C32D			; JSR.w CODE_C2C32D
	; LDA.w $0BE9
	move.b	(W+$0BE9).w, d0
	cmpi.b	#$02, d0			; CMP.b #$02
	bhs	CODE_C2C2A0
	jsr	CODE_C10893			; JSL.l CODE_C10893
	bne	CODE_C2C2A0
	addq.b	#1, (W+$0BE9).w			; INC.w $0BE9
	lea	(W).w, a0
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	move.b	#$38, d0			; LDA.b #$38
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$01, d0			; AND.b #$01
	addq.b	#1, d0			; INC
	; STA.w $000B,x
	lea	(W).w, a0
	move.b	d0, $0B(a0,d1.w)
	; REP.b #$20
	move.w	a5, d0			; TDC
	subi.w	#$8000, d0
	; STA.w $003B,x
	move.b	d0, $3B(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $3C(a0,d1.w)
	ror.w	#8, d0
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
	; CLC
	addi.w	#$0008, d0			; ADC.w #$0008
	; STA.w $0008,x
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	; SEP.b #$30
	move.b	#$63, d0			; LDA.b #$63
	jsr	CODE_C03205			; JSL.l CODE_C03205
CODE_C2C2A0:
	rts			; RTS
CODE_C2C2A1:
	tst.b	$17(a5)			; BIT.b $17
	bpl	CODE_C2C2FE
	; LDA.b $16
	move.b	$16(a5), d0
	subq.b	#1, d0			; DEC
	bne	CODE_C2C2FE
	jsr	CODE_C2C32D			; JSR.w CODE_C2C32D
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$04, d0			; LDA.b #$04
	; STA.w $0000
	move.b	d0, (W+$0000).w
CODE_C2C2BC:
	; LDA.w $0BE9
	move.b	(W+$0BE9).w, d0
	cmpi.b	#$06, d0			; CMP.b #$06
	bhs	CODE_C2C2FE
	jsr	CODE_C10893			; JSL.l CODE_C10893
	bne	CODE_C2C2FE
	addq.b	#1, (W+$0BE9).w			; INC.w $0BE9
	lea	(W).w, a0
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	move.b	#$38, d0			; LDA.b #$38
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	; LDA.w $0000
	move.b	(W+$0000).w, d0
	; STA.w $000B,x
	move.b	d0, $0B(a0,d1.w)
	clr.b	$01(a0,d1.w)			; STZ.w $0001,x
	; REP.b #$20
	move.w	a5, d0			; TDC
	subi.w	#$8000, d0
	; STA.w $003B,x
	move.b	d0, $3B(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $3C(a0,d1.w)
	ror.w	#8, d0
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
	; CLC
	addi.w	#$0008, d0			; ADC.w #$0008
	; STA.w $0008,x
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	; SEP.b #$30
	subq.b	#1, (W+$0000).w			; DEC.w $0000
	bne	CODE_C2C2BC
	move.b	#$63, d0			; LDA.b #$63
	jsr	CODE_C03205			; JSL.l CODE_C03205
CODE_C2C2FE:
	rts			; RTS
CODE_C2C2FF:
	; LDA.b $17
	move.b	$17(a5), d0
	bpl	CODE_C2C32C
	; LDA.b $16
	move.b	$16(a5), d0
	subq.b	#1, d0			; DEC
	bne	CODE_C2C32C
	jsr	CODE_C1083B			; JSL.l CODE_C1083B
	bne	CODE_C2C32C
	lea	(W).w, a0
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	move.b	#$0B, d0			; LDA.b #$0B
	; STA.w $001C,x
	move.b	d0, $1C(a0,d1.w)
	; REP.b #$30
	move.w	#$2106, d0			; LDA.w #$2106
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $0B(a0,d1.w)
	ror.w	#8, d0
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
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
CODE_C2C32C:
	rts			; RTS
CODE_C2C32D:
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$1F, d0			; AND.b #$1F
	; CLC
	addi.b	#$DF, d0			; ADC.b #$DF
	; STA.b $32
	move.b	d0, $32(a5)
	rts			; RTS
CODE_C2C341:
	jsr	CODE_C3024A			; JSL.l CODE_C3024A
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $2E
	move.b	d0, $2E(a5)
	clr.b	$03(a5)			; STZ.b $03
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $0F
	move.b	d0, $0F(a5)
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$17, d0			; AND.b #$17
	; CLC
	addi.b	#$04, d0			; ADC.b #$04
	; STA.b $36
	move.b	d0, $36(a5)
	move.b	#$03, d0			; LDA.b #$03
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$20, d0			; LDA.b #$20
	; TSB.b $14
	or.b	d0, $14(a5)
	clr.b	$02(a5)			; STZ.b $02
	clr.b	$03(a5)			; STZ.b $03
	; LDX.b $0B
	move.b	$0B(a5), d1
	; LDA.w DATA_80B893,x
	lea	DATA_80B893, a1
	move.b	(a1,d1.w), d0
	lsl.b	#1, d0			; ASL
	lsl.b	#1, d0			; ASL
	move.b	d0, d1			; TAX
	; REP.b #$30
	move.w	#$0001, d0			; LDA.w #$0001
	; STA.b $37
	move.b	d0, $37(a5)
	ror.w	#8, d0
	move.b	d0, $38(a5)
	ror.w	#8, d0
	move.w	#$FFE0, d0			; LDA.w #$FFE0
	; STA.b $39
	move.b	d0, $39(a5)
	ror.w	#8, d0
	move.b	d0, $3A(a5)
	ror.w	#8, d0
	; LDA.w DATA_80E893+$02,x
	lea	DATA_80E893+2, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	; LDA.w DATA_80E893,x
	lea	DATA_80E893, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	tst.w	d0
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	bmi	CODE_C2C397
	move.w	#$00B3, d0			; LDA.w #$00B3
	; STA.b $37
	move.b	d0, $37(a5)
	ror.w	#8, d0
	move.b	d0, $38(a5)
	ror.w	#8, d0
	move.w	#$0020, d0			; LDA.w #$0020
	; STA.b $39
	move.b	d0, $39(a5)
	ror.w	#8, d0
	move.b	d0, $3A(a5)
	ror.w	#8, d0
	move.w	#$0040, d0			; LDA.w #$0040
	; TSB.b $14
	ror.w	#8, d0
	or.w	d0, $14(a5)
	ror.w	#8, d0
CODE_C2C397:
	move.w	#$B890, d0			; LDA.w #DATA_80B890
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	rts			; RTS
CODE_C2C39D:
	jsr	CODE_C10257			; JSL.l CODE_C10257
	jsr	CODE_C10270			; JSL.l CODE_C10270
	subq.b	#1, $36(a5)			; DEC.b $36
	bne	CODE_C2C3B7
	addq.b	#1, $01(a5)			; INC.b $01
	addq.b	#1, $01(a5)			; INC.b $01
	; REP.b #$30
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.b $32
	ror.w	#8, d0
	move.w	d0, $32(a5)
	ror.w	#8, d0
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; STA.b $34
	ror.w	#8, d0
	move.w	d0, $34(a5)
	ror.w	#8, d0
CODE_C2C3B7:
	rts			; RTS
CODE_C2C3B8:
	; REP.b #$30
	; LDA.b $34
	move.w	$34(a5), d0
	ror.w	#8, d0
	; STA.w $0012
	ror.w	#8, d0
	move.w	d0, (W+$0012).w
	ror.w	#8, d0
	; LDA.b $32
	move.w	$32(a5), d0
	ror.w	#8, d0
	; CLC
	; ADC.b $39
	move.b	$3A(a5), d3
	lsl.w	#8, d3
	move.b	$39(a5), d3
	add.w	d3, d0
	; STA.w $0010
	ror.w	#8, d0
	move.w	d0, (W+$0010).w
	ror.w	#8, d0
	move.w	#$0020, d0			; LDA.w #$0020
	; STA.w $0002
	ror.w	#8, d0
	move.w	d0, (W+$0002).w
	ror.w	#8, d0
	; LDA.b $37
	move.b	$38(a5), d0
	lsl.w	#8, d0
	move.b	$37(a5), d0
	; STA.w $000E
	ror.w	#8, d0
	move.w	d0, (W+$000E).w
	ror.w	#8, d0
	tst.b	$3A(a5)			; BIT.b $39
	bmi	CODE_C2C407
	; SEC
	subi.w	#$0004, d0			; SBC.w #$0004
	bpl	CODE_C2C3E7
	; CLC
	addi.w	#$0168, d0			; ADC.w #$0168
	move.w	d0, -(sp)			; PHA
	move.w	#$0040, d0			; LDA.w #$0040
	; TRB.b $14
	ror.w	#8, d0
	move.w	d0, d5
	not.w	d5
	and.w	d5, $14(a5)
	ror.w	#8, d0
	move.w	(sp)+, d0			; PLA
CODE_C2C3E7:
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
	; STA.b $37
	move.b	d0, $37(a5)
	ror.w	#8, d0
	move.b	d0, $38(a5)
	ror.w	#8, d0
	; LDA.w $000E
	move.w	(W+$000E).w, d0
	ror.w	#8, d0
	cmpi.w	#$00B4, d0			; CMP.w #$00B4
	blo	CODE_C2C432
	; LDA.b $37
	move.b	$38(a5), d0
	lsl.w	#8, d0
	move.b	$37(a5), d0
	cmpi.w	#$00B4, d0			; CMP.w #$00B4
	bhs	CODE_C2C432
	move.w	#$FFE0, d0			; LDA.w #$FFE0
	; STA.b $39
	move.b	d0, $39(a5)
	ror.w	#8, d0
	move.b	d0, $3A(a5)
	ror.w	#8, d0
	move.w	#$0001, d0			; LDA.w #$0001
	; STA.b $37
	move.b	d0, $37(a5)
	ror.w	#8, d0
	move.b	d0, $38(a5)
	ror.w	#8, d0
	bra	CODE_C2C432
CODE_C2C407:
	; CLC
	addi.w	#$0004, d0			; ADC.w #$0004
	cmpi.w	#$0168, d0			; CMP.w #$0168
	blo	CODE_C2C423
	; SEC
	subi.w	#$0168, d0			; SBC.w #$0168
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
	move.w	#$0020, d0			; LDA.w #$0020
	; STA.b $39
	move.b	d0, $39(a5)
	ror.w	#8, d0
	move.b	d0, $3A(a5)
	ror.w	#8, d0
	move.w	#$00B3, d0			; LDA.w #$00B3
	; STA.b $37
	move.b	d0, $37(a5)
	ror.w	#8, d0
	move.b	d0, $38(a5)
	ror.w	#8, d0
	bra	CODE_C2C432
CODE_C2C423:
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
	; STA.b $37
	move.b	d0, $37(a5)
	ror.w	#8, d0
	move.b	d0, $38(a5)
	ror.w	#8, d0
	cmpi.w	#$00B4, d0			; CMP.w #$00B4
	blo	CODE_C2C432
	move.w	#$0040, d0			; LDA.w #$0040
	; TSB.b $14
	ror.w	#8, d0
	or.w	d0, $14(a5)
	ror.w	#8, d0
CODE_C2C432:
	move.l	a5, -(sp)			; PHD
	lea	(W).w, a5			; PEA $0000 / PLD
	jsr	CODE_D88E74			; JSL.l CODE_D88E74
	movea.l	(sp)+, a5			; PLD
	; LDA.w $0014
	move.w	(W+$0014).w, d0
	ror.w	#8, d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.w $0016
	move.w	(W+$0016).w, d0
	ror.w	#8, d0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	rts			; RTS
CODE_C2C447:
	; LDA.b $02
	move.b	$02(a5), d0
	beq.s	CODE_C2C449_sk
	jmp	CODE_C2C465
CODE_C2C449_sk:
	move.b	#$05, d0			; LDA.b #$05
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	addq.b	#1, $02(a5)			; INC.b $02
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $1C
	move.b	d0, $1C(a5)
	move.w	a5, d0			; TDC
	subi.w	#$8000, d0
	andi.b	#$40, d0			; AND.b #$40
	; STA.b $03
	move.b	d0, $03(a5)
	; REP.b #$20
	clr.w	$18(a5)			; STZ.b $18
	clr.b	$1D(a5)			; STZ.b $1D
	clr.b	$1E(a5)
	clr.w	$1A(a5)			; STZ.b $1A
	rts			; RTS
