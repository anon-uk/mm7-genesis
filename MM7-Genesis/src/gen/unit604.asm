; ---------------------------------------------------------------------------
; unit604: Bank $C2 routines CODE_C2E713 .. CODE_C2EAED (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit604.notes.md.
; ---------------------------------------------------------------------------

CODE_C2E713:
	jsr	CODE_C10270			; JSL.l CODE_C10270
	move.b	#$27, d0			; LDA.b #$27
	; STA.b $28
	move.b	d0, $28(a5)
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C106AD			; JSL.l CODE_C106AD
	cmpi.b	#$00, d0			; CMP.b #$00
	beq	CODE_C2E729
	move.b	#$0A, d0			; LDA.b #$0A
	; STA.b $03
	move.b	d0, $03(a5)
CODE_C2E729:
	rts			; RTS
CODE_C2E72A:
	jsr	CODE_C30163			; JSL.l CODE_C30163
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $33
	move.b	d0, $33(a5)
	jmp	CODE_C2EB9D
CODE_C2E920:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C2E941,x)
	add.w	d3, d3
	lea	DATA_C2E941_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C03A99			; JSL.l CODE_C03A99
	; LDA.b $17
	move.b	$17(a5), d0
	andi.b	#$03, d0			; AND.b #$03
	lsl.b	#1, d0			; ASL
	move.b	d0, d1			; TAX
	; REP.b #$20
	; LDA.w DATA_80BA03,x
	lea	DATA_80BA03, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; SEP.b #$20
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	rts			; RTS
CODE_C2E95D:
	move.b	#$01, d2			; LDY.b #$01
CODE_C2E95F:
	jsr	CODE_C1083B			; JSL.l CODE_C1083B
	bne	CODE_C2E987
	lea	(W).w, a0
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	move.b	#$27, d0			; LDA.b #$27
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	; LDA.b $14
	move.b	$14(a5), d0
	; STA.w $0014,x
	move.b	d0, $14(a0,d1.w)
	move.b	d2, d0			; TYA
	lsl.b	#1, d0			; ASL
	; STA.w $000B,x
	move.b	d0, $0B(a0,d1.w)
	; REP.b #$20
	move.w	a5, d0			; TDC
	subi.w	#$8000, d0
	; STA.w $000C,x
	move.b	d0, $0C(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $0D(a0,d1.w)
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
CODE_C2E987:
	; SEP.b #$30
	subq.b	#1, d2			; DEY
	bpl	CODE_C2E95F
	; LDA.b $14
	move.b	$14(a5), d0
	andi.b	#$F1, d0			; AND.b #$F1
	ori.b	#$0C, d0			; ORA.b #$0C
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	; REP.b #$20
	clr.w	$1A(a5)			; STZ.b $1A
	clr.w	$18(a5)			; STZ.b $18
	; SEP.b #$20
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $1C
	move.b	d0, $1C(a5)
	move.b	#$0C, d0			; LDA.b #$0C
	; STA.b $34
	move.b	d0, $34(a5)
	rts			; RTS
CODE_C2E9AF:
	; LDA.w $00BD
	move.b	(W+$00BD).w, d0
	beq	CODE_C2E9C2
	cmpi.b	#$23, d0			; CMP.b #$23
	beq	CODE_C2E9C2
	; LDA.w $00BE
	move.b	(W+$00BE).w, d0
	beq	CODE_C2E9C2
	jsr	CODE_C2ED0E			; JSR.w CODE_C2ED0E
	bne	CODE_C2E9D6
CODE_C2E9C2:
	clr.b	(W+$0BE8).w			; STZ.w $0BE8
	clr.b	(W+$00BE).w			; STZ.w $00BE
	clr.b	(W+$00BF).w			; STZ.w $00BF
	clr.b	(W+$00C0).w			; STZ.w $00C0
	move.b	#$18, d0			; LDA.b #$18
	; STA.b $34
	move.b	d0, $34(a5)
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
CODE_C2E9D6:
	rts			; RTS
CODE_C2E9D7:
	subq.b	#1, $34(a5)			; DEC.b $34
	bne	CODE_C2E9DF
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
CODE_C2E9DF:
	rts			; RTS
CODE_C2E9E0:
	jsr	CODE_C102BD			; JSL.l CODE_C102BD
	; REP.b #$20
	; CLC
	; LDA.b $1A
	move.w	$1A(a5), d0
	ror.w	#8, d0
	cmpi.w	#$0400, d0		; CMP.w #$0400 (SNES carry kept in d6 for the ADC at C2E9F5)
	scc	d6		; d6 = $FF if SNES C=1
	bmi	CODE_C2E9F2
	move.w	#$0400, d0			; LDA.w #$0400
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
CODE_C2E9F2:
	; LDA.w $1DC8
	move.w	(W+$1DC8).w, d0
	ror.w	#8, d0
	neg.b	d6		; X = SNES carry from the CMP at C2E9E8
	move.w	#$0040, d3
	addx.w	d3, d0		; ADC.w #$0040 (no CLC)
	; CMP.b $08
	move.w	$08(a5), d3
	ror.w	#8, d3
	cmp.w	d3, d0
	; SEP.b #$20
	bmi	CODE_C2EA3C
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $02
	move.b	d0, $02(a5)
	; LDA.b $14
	move.b	$14(a5), d0
	andi.b	#$F1, d0			; AND.b #$F1
	ori.b	#$08, d0			; ORA.b #$08
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$19, d0			; LDA.b #$19
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	; LDA.w $0C2E
	move.b	(W+$0C2E).w, d0
	beq	CODE_C2EA29
	; LDA.b $2E
	move.b	$2E(a5), d0
	; SEC
	subi.b	#$04, d0			; SBC.b #$04
	; STA.b $2E
	move.b	d0, $2E(a5)
	beq	CODE_C2EA20
	bpl	CODE_C2EA29
CODE_C2EA20:
	clr.b	$2E(a5)			; STZ.b $2E
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	clr.b	$02(a5)			; STZ.b $02
	rts			; RTS
CODE_C2EA29:
	move.b	#$02, d0			; LDA.b #$02
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	; REP.b #$20
	move.w	#$0400, d0			; LDA.w #$0400
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $1C
	move.b	d0, $1C(a5)
CODE_C2EA3C:
	rts			; RTS
CODE_C2EA3D:
	jsr	CODE_C102A9			; JSL.l CODE_C102A9
	jsr	CODE_C2EB90			; JSR.w CODE_C2EB90
	bne	CODE_C2EA3C
	move.b	#$04, d0			; LDA.b #$04
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $1C
	move.b	d0, $1C(a5)
	move.b	#$0A, d0			; LDA.b #$0A
	; STA.b $02
	move.b	d0, $02(a5)
	; STA.b $29
	move.b	d0, $29(a5)
	rts			; RTS
CODE_C2EA57:
	jsr	CODE_C102A9			; JSL.l CODE_C102A9
	; REP.b #$20
	; LDA.b $1A
	move.w	$1A(a5), d0
	ror.w	#8, d0
	cmpi.w	#$FC00, d0			; CMP.w #$FC00
	bpl	CODE_C2EA69
	move.w	#$FC00, d0			; LDA.w #$FC00
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
CODE_C2EA69:
	; SEP.b #$20
	jsr	CODE_C10301			; JSL.l CODE_C10301
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	beq	CODE_C2EA9C
	move.b	#$26, d0			; LDA.b #$26
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	clr.b	$29(a5)			; STZ.b $29
	move.b	#$0B, d0			; LDA.b #$0B
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$10, d0			; LDA.b #$10
	move.b	#$04, d1			; LDX.b #$04
	jsr	CODE_C0265B			; JSL.l CODE_C0265B
	move.b	#$0C, d0			; LDA.b #$0C
	; STA.b $02
	move.b	d0, $02(a5)
	; REP.b #$20
	move.w	#$0300, d0			; LDA.w #$0300
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $1C
	move.b	d0, $1C(a5)
CODE_C2EA9C:
	rts			; RTS
CODE_C2EA9D:
	jsr	CODE_C102A9			; JSL.l CODE_C102A9
	jsr	CODE_C10301			; JSL.l CODE_C10301
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $29
	move.b	d0, $29(a5)
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	beq	CODE_C2EADD
	clr.b	$29(a5)			; STZ.b $29
	; LDA.b $02
	move.b	$02(a5), d0
	cmpi.b	#$0E, d0			; CMP.b #$0E
	bne	CODE_C2EAC6
	move.b	#$10, d0			; LDA.b #$10
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$0C, d0			; LDA.b #$0C
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$10, d0			; LDA.b #$10
	; STA.b $34
	move.b	d0, $34(a5)
	rts			; RTS
CODE_C2EAC6:
	; REP.b #$20
	; LDA.b $1A
	move.w	$1A(a5), d0
	ror.w	#8, d0
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
	lsr.w	#1, d0			; LSR
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$0E, d0			; LDA.b #$0E
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$26, d0			; LDA.b #$26
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
CODE_C2EADD:
	rts			; RTS
CODE_C2EADE:
	subq.b	#1, $34(a5)			; DEC.b $34
	bne	CODE_C2EAEC
	move.b	#$12, d0			; LDA.b #$12
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$05, d0			; LDA.b #$05
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
CODE_C2EAEC:
	rts			; RTS
CODE_C2EAED:
	jsr	CODE_C2EB90			; JSR.w CODE_C2EB90
	bne	CODE_C2EA9C
	move.b	#$0A, d0			; LDA.b #$0A
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$14, d0			; LDA.b #$14
	; STA.b $02
	move.b	d0, $02(a5)
	rts			; RTS
	even
DATA_C2E941_68k:
	dc.l	CODE_C2E95D
	dc.l	CODE_C2E9AF
	dc.l	CODE_C2E9D7
	dc.l	CODE_C2E9E0
	dc.l	CODE_C2EA3D
	dc.l	CODE_C2EA57
	dc.l	CODE_C2EA9D
	dc.l	CODE_C2EA9D
	dc.l	CODE_C2EADE
	dc.l	CODE_C2EAED
	dc.l	CODE_C2EAFD
	dc.l	CODE_C2EB23
	dc.l	CODE_C2EB3E
	dc.l	CODE_C2EB4F
