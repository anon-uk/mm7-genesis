; ---------------------------------------------------------------------------
; unit675: Bank $C3 routines CODE_C31C49 .. CODE_C31F21 (shard c3a). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit675.notes.md.
; ---------------------------------------------------------------------------

CODE_C31C49:
	move.b	#$03, d0			; LDA.b #$03
CODE_C31C4B:
	jsr	CODE_C31FF6			; JSR.w CODE_C31FF6
	addq.b	#1, $32(a5)			; INC.b $32
CODE_C31C50:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	btst	#6, $17(a5)			; BIT.b $17
	beq	CODE_C31C6D
	; LDA.b $16
	move.b	$16(a5), d0
	cmpi.b	#$01, d0			; CMP.b #$01
	bne	CODE_C31C6D
	; LDA.b $17
	move.b	$17(a5), d0
	andi.b	#$01, d0			; AND.b #$01
	; STA.b $37
	move.b	d0, $37(a5)
	jsr	CODE_C31F7B			; JSR.w CODE_C31F7B
	move.b	#$27, d0			; LDA.b #$27
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
CODE_C31C6D:
	; LDA.b $17
	move.b	$17(a5), d0
	; ORA.b $16
	or.b	$16(a5), d0
	cmpi.b	#$81, d0			; CMP.b #$81
	bne	CODE_C31C83
	clr.b	$32(a5)			; STZ.b $32
	subq.b	#1, $36(a5)			; DEC.b $36
	bne	CODE_C31C83
	move.b	#$02, d0			; LDA.b #$02
	jsr	CODE_C31FF6			; JSR.w CODE_C31FF6
	jsr	CODE_C31EE7			; JSR.w CODE_C31EE7
CODE_C31C83:
	rts			; RTS
CODE_C31C84:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C31C95
	move.b	#$06, d0			; LDA.b #$06
	jsr	CODE_C31FF6			; JSR.w CODE_C31FF6
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $32
	move.b	d0, $32(a5)
	clr.b	$37(a5)			; STZ.b $37
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C31C95:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C31C9F
	move.b	#$0C, d0			; LDA.b #$0C
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C31C9F:
	tst.b	$17(a5)			; BIT.b $17
	bmi	CODE_C31CA8
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	rts			; RTS
CODE_C31CA8:
	addq.b	#1, $37(a5)			; INC.b $37
	; LDA.b $37
	move.b	$37(a5), d0
	cmpi.b	#$10, d0			; CMP.b #$10
	bhs	CODE_C31CBA
	andi.b	#$1F, d0			; AND.b #$1F
	; REP.b #$20
	; DEC.b $08
	move.w	$08(a5), d3
	ror.w	#8, d3
	subq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, $08(a5)
	ror.w	#8, d3
	; SEP.b #$20
	clr.b	$30(a5)			; STZ.b $30
CODE_C31CBA:
	rts			; RTS
CODE_C31CBB:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C31CD7
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $31
	move.b	d0, $31(a5)
	; REP.b #$20
	move.w	#$FFC0, d0			; LDA.w #$FFC0
	; STA.b $1D
	move.b	d0, $1D(a5)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0
	clr.w	$18(a5)			; STZ.b $18
	clr.w	$1A(a5)			; STZ.b $1A
	; SEP.b #$20
	clr.b	$1C(a5)			; STZ.b $1C
	jsr	CODE_C31FD8			; JSR.w CODE_C31FD8
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C31CD7:
	jsr	CODE_C1028F			; JSL.l CODE_C1028F
	; LDA.b $19
	move.b	$19(a5), d0
	cmpi.b	#$FB, d0			; CMP.b #$FB
	bhs	CODE_C31CE5
	clr.b	$1D(a5)			; STZ.b $1D
	clr.b	$1E(a5)			; STZ.b $1E
CODE_C31CE5:
	jsr	CODE_C10301			; JSL.l CODE_C10301
	; LDA.b $25
	move.b	$25(a5), d0
	andi.b	#$04, d0			; AND.b #$04
	beq	CODE_C31CF5
	move.b	#$0E, d0			; LDA.b #$0E
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C31CF5:
	rts			; RTS
CODE_C31E16:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C31E28
	move.b	#$FF, d0			; LDA.b #$FF
	; STA.b $32
	move.b	d0, $32(a5)
	; LDA.b $14
	move.b	$14(a5), d0
	andi.b	#$F1, d0			; AND.b #$F1
	ori.b	#$0C, d0			; ORA.b #$0C
	; STA.b $14
	move.b	d0, $14(a5)
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C31E28:
	subq.b	#1, $32(a5)			; DEC.b $32
	; LDA.b $32
	move.b	$32(a5), d0
	andi.b	#$03, d0			; AND.b #$03
	bne	CODE_C31E41
	; REP.b #$20
	move.w	#$003F, d0			; LDA.w #$003F
	; STA.w $000C
	ror.w	#8, d0
	move.w	d0, (W+$000C).w
	ror.w	#8, d0
	; STA.w $000E
	ror.w	#8, d0
	move.w	d0, (W+$000E).w
	ror.w	#8, d0
	; SEP.b #$20
	jsr	CODE_C10111			; JSL.l CODE_C10111
CODE_C31E41:
	; LDA.b $32
	move.b	$32(a5), d0
	bne	CODE_C31E54
	move.b	#$02, d0			; LDA.b #$02
	jsr	CODE_C107BF			; JSL.l CODE_C107BF
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
	clr.b	$0E(a5)			; STZ.b $0E
	rts			; RTL
CODE_C31E54:
	; LDA.b $32
	move.b	$32(a5), d0
	andi.b	#$01, d0			; AND.b #$01
	beq	CODE_C31E64
	move.b	#$02, d0			; LDA.b #$02
	; EOR.b $08
	move.b	$08(a5), d3
	eor.b	d3, d0
	; STA.b $08
	move.b	d0, $08(a5)
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
CODE_C31E64:
	rts			; RTL
CODE_C31E65:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C31E80
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $32
	move.b	d0, $32(a5)
	; REP.b #$20
	; CLC
	; LDA.w $1DFC
	move.w	(W+$1DFC).w, d0
	ror.w	#8, d0
	addi.w	#$0018, d0			; ADC.w #$0018
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.w $1E00
	move.w	(W+$1E00).w, d0
	ror.w	#8, d0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$20
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C31E80:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C31EE6
	; REP.b #$20
	; LDA.w $1DFA
	move.w	(W+$1DFA).w, d0
	ror.w	#8, d0
	; carry-in: see notes (taken as 0)
	addi.w	#$0100, d0			; ADC.w #$0100
	; STA.w $000C
	ror.w	#8, d0
	move.w	d0, (W+$000C).w
	ror.w	#8, d0
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; STA.w $0002
	ror.w	#8, d0
	move.w	d0, (W+$0002).w
	ror.w	#8, d0
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
	clr.w	(W+$0004).w			; STZ.w $0004
	clr.b	(W+$0005).w			; STZ.w $0005
	clr.b	(W+$0006).w
	move.w	#$0010, d0			; LDA.w #$0010
	; CLC
	; ADC.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; CMP.w $000C
	move.w	(W+$000C).w, d3
	ror.w	#8, d3
	cmp.w	d3, d0
	; SEP.b #$20
	bhs	CODE_C31EBC
	jsr	CODE_C02CB5			; JSL.l CODE_C02CB5
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $32
	move.b	d0, $32(a5)
	jsr	CODE_C10165			; JSL.l CODE_C10165
	bra	CODE_C31EE6
CODE_C31EBC:
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$01, d0			; AND.b #$01
	; STA.w $0000
	move.b	d0, (W+$0000).w
	lsl.b	#1, d0			; ASL
	; CLC
	; ADC.w $0000
	add.b	(W+$0000).w, d0
	move.b	d0, d1			; TAX
	; REP.b #$20
	; LDA.w DATA_80AF1E,x
	lea	DATA_80AF1E, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.w $1E00
	ror.w	#8, d0
	move.w	d0, (W+$1E00).w
	ror.w	#8, d0
	; SEP.b #$20
	; LDA.w DATA_80AF1E+$02,x
	lea	DATA_80AF1E+2, a1
	move.b	(a1,d1.w), d0
	; STA.w $0B7D
	move.b	d0, (W+$0B7D).w
	jsr	CODE_C01739			; JSL.l CODE_C01739
	move.b	#$01, d0			; LDA.b #$01
	; STA.w $0BE6
	move.b	d0, (W+$0BE6).w
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
CODE_C31EE6:
	rts			; RTL
CODE_C31EE7:
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; CMP.w $0C05
	move.b	(W+$0C06).w, d3
	lsl.w	#8, d3
	move.b	(W+$0C05).w, d3
	cmp.w	d3, d0
	; SEP.b #$20
	bhs	CODE_C31F01
	move.b	#$28, d2			; LDY.b #$28
	jsr	CODE_C301CB			; JSL.l CODE_C301CB
	bcc	CODE_C31F01
	move.b	#$14, d0			; LDA.b #$14
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
	rts			; RTS
CODE_C31F01:
	clr.b	$03(a5)			; STZ.b $03
	; LDA.b $02
	move.b	$02(a5), d0
	cmpi.b	#$05, d0			; CMP.b #$05
	blo	CODE_C31F21
	move.b	#$A0, d1			; LDX.b #$A0
	jsr	CODE_C301B4			; JSL.l CODE_C301B4
	bcc	CODE_C31F1A
	; LDA.b $37
	move.b	$37(a5), d0
	bmi	CODE_C31F1A
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	rts			; RTS
CODE_C31F1A:
	clr.b	$37(a5)			; STZ.b $37
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	rts			; RTS
CODE_C31F21:
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$01, d0			; AND.b #$01
	; STA.w $0000
	move.b	d0, (W+$0000).w
	; LDA.b $2E
	move.b	$2E(a5), d0
	andi.b	#$C0, d0			; AND.b #$C0
	; ORA.w $0000
	or.b	(W+$0000).w, d0
	beq.s	CODE_C31F31_sk
	jmp	CODE_C31F3A
CODE_C31F31_sk:
	clr.b	$3A(a5)			; STZ.b $3A
	move.b	#$0A, d0			; LDA.b #$0A
	; STA.b $02
	move.b	d0, $02(a5)
	rts			; RTS
