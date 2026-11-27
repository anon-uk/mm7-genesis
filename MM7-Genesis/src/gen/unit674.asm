; ---------------------------------------------------------------------------
; unit674: Bank $C3 routines CODE_C317E1 .. CODE_C31C39 (shard c3a). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit674.notes.md.
; ---------------------------------------------------------------------------

CODE_C317E1:
	; REP.b #$30
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.l $7FEEFE
	ror.w	#8, d0
	move.w	d0, (SRAM7F+$EEFE).l
	ror.w	#8, d0
	; LDX.b $34
	move.w	$34(a5), d1
	ror.w	#8, d1
	; LDA.w $003C,x
	lea	(W).w, a0
	move.b	$3D(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$3C(a0,d1.w), d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.w $0036,x
	move.b	$37(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$36(a0,d1.w), d0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$20
	addq.b	#1, $29(a5)			; INC.b $29
	; LDA.b $3E
	move.b	$3E(a5), d0
	cmpi.b	#$02, d0			; CMP.b #$02
	bne	CODE_C31804
	move.b	#$FF, d0			; LDA.b #$FF
	; STA.w $003E,x
	move.b	d0, $3E(a0,d1.w)
CODE_C31804:
	clr.b	$3E(a5)			; STZ.b $3E
	clr.b	$38(a5)			; STZ.b $38
	clr.b	$25(a5)			; STZ.b $25
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C318E2:
	; REP.b #$30
	; LDA.w $003C,x
	lea	(W).w, a0
	move.b	$3D(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$3C(a0,d1.w), d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; STA.b $3C
	ror.w	#8, d0
	move.w	d0, $3C(a5)
	ror.w	#8, d0
	; LDA.w $0036,x
	move.b	$37(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$36(a0,d1.w), d0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; STA.b $36
	ror.w	#8, d0
	move.w	d0, $36(a5)
	ror.w	#8, d0
	; LDA.b $0B
	move.b	$0C(a5), d0
	lsl.w	#8, d0
	move.b	$0B(a5), d0
	subq.w	#1, d0			; DEC
	lsl.w	#1, d0			; ASL
	move.w	d0, d1			; TAX
	; LDA.w DATA_80AD43,x
	lea	DATA_80AD43, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; CLC
	; ADC.b $08
	move.w	$08(a5), d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; LDA.b $14
	move.w	$14(a5), d0
	ror.w	#8, d0
	andi.w	#$0040, d0			; AND.w #$0040
	bne	CODE_C3190B
	; LDA.w DATA_80AD31,x
	lea	DATA_80AD31, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	tst.w	d0
	bra	CODE_C31912
CODE_C3190B:
	; LDA.w DATA_80AD31,x
	lea	DATA_80AD31, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
CODE_C31912:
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
	; SEP.b #$20
	rts			; RTS
CODE_C3191A:
	; REP.b #$30
	; LDA.b $38
	move.w	$38(a5), d0
	ror.w	#8, d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	move.w	d0, d1			; TAX
	; LDA.l $7FEE00,x
	lea	(SRAM7F+$EE00).l, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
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
	; LDA.l $7FEF00,x
	lea	(SRAM7F+$EF00).l, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; CLC
	; ADC.b $08
	move.w	$08(a5), d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	move.w	d2, d1			; TYX
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; CMP.w $003A
	move.w	(W+$003A).w, d3
	ror.w	#8, d3
	cmp.w	d3, d0
	bne	CODE_C31943
	; SEP.b #$20
	move.b	#$06, d0			; LDA.b #$06
	; STA.w $0002,x
	lea	(W).w, a0
	move.b	d0, $02(a0,d1.w)
CODE_C31943:
	; SEP.b #$20
	; LDA.b $38
	move.b	$38(a5), d0
	addq.b	#1, d0			; INC
	addq.b	#1, d0			; INC
	andi.b	#$FF, d0			; AND.b #$FF
	; STA.b $38
	move.b	d0, $38(a5)
	rts			; RTS
CODE_C31B37:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C31B41
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $32
	move.b	d0, $32(a5)
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C31B41:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C31B4B
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C31B4B:
	rts			; RTS
CODE_C31B4C:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C31B64
	move.b	#$0A, d0			; LDA.b #$0A
	jsr	CODE_C31FF6			; JSR.w CODE_C31FF6
	move.b	#$30, d0			; LDA.b #$30
	; STA.b $32
	move.b	d0, $32(a5)
	; REP.b #$20
	move.w	#$FFC0, d0			; LDA.w #$FFC0
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; SEP.b #$20
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C31B64:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	btst	#6, $17(a5)			; BIT.b $17
	beq	CODE_C31B70
	jsr	CODE_C102CD			; JSL.l CODE_C102CD
CODE_C31B70:
	move.b	#$00, d0			; LDA.b #$00
	; STA.b $28
	move.b	d0, $28(a5)
	move.b	#$E4, d0			; LDA.b #$E4
	jsr	CODE_C106AD			; JSL.l CODE_C106AD
	move.b	d0, d1			; TAX
	beq	CODE_C31B7F
	clr.b	$32(a5)			; STZ.b $32
CODE_C31B7F:
	; LDA.b $32
	move.b	$32(a5), d0
	bne	CODE_C31B90
	; LDA.b $17
	move.b	$17(a5), d0
	; ORA.b $16
	or.b	$16(a5), d0
	andi.b	#$7F, d0			; AND.b #$7F
	cmpi.b	#$01, d0			; CMP.b #$01
	bne	CODE_C31B92
	jsr	CODE_C31EE7			; JSR.w CODE_C31EE7
CODE_C31B90:
	subq.b	#1, $32(a5)			; DEC.b $32
CODE_C31B92:
	rts			; RTS
CODE_C31B93:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C31BAB
	move.b	#$0B, d0			; LDA.b #$0B
	jsr	CODE_C31FF6			; JSR.w CODE_C31FF6
	move.b	#$30, d0			; LDA.b #$30
	; STA.b $32
	move.b	d0, $32(a5)
	; REP.b #$20
	move.w	#$0040, d0			; LDA.w #$0040
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; SEP.b #$20
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C31BAB:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	btst	#6, $17(a5)			; BIT.b $17
	beq	CODE_C31BB7
	jsr	CODE_C102CD			; JSL.l CODE_C102CD
CODE_C31BB7:
	move.b	#$00, d0			; LDA.b #$00
	; STA.b $28
	move.b	d0, $28(a5)
	move.b	#$1C, d0			; LDA.b #$1C
	jsr	CODE_C106AD			; JSL.l CODE_C106AD
	move.b	d0, d1			; TAX
	beq	CODE_C31BCA
	clr.b	$32(a5)			; STZ.b $32
	move.b	#$80, d0			; LDA.b #$80
	; STA.b $37
	move.b	d0, $37(a5)
CODE_C31BCA:
	; LDA.b $32
	move.b	$32(a5), d0
	bne	CODE_C31BDB
	; LDA.b $17
	move.b	$17(a5), d0
	; ORA.b $16
	or.b	$16(a5), d0
	andi.b	#$7F, d0			; AND.b #$7F
	cmpi.b	#$01, d0			; CMP.b #$01
	bne	CODE_C31BDD
	jsr	CODE_C31EE7			; JSR.w CODE_C31EE7
CODE_C31BDB:
	subq.b	#1, $32(a5)			; DEC.b $32
CODE_C31BDD:
	rts			; RTS
CODE_C31BDE:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C31BF1
	move.b	#$04, d0			; LDA.b #$04
	jsr	CODE_C31FF6			; JSR.w CODE_C31FF6
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$03, d0			; LDA.b #$03
	; STA.b $36
	move.b	d0, $36(a5)
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C31BF1:
	; LDA.b $17
	move.b	$17(a5), d0
	bmi	CODE_C31BFB
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	bra	CODE_C31C27
CODE_C31BFB:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C31C27
	; LDA.b $36
	move.b	$36(a5), d0
	andi.b	#$03, d0			; AND.b #$03
	lsl.b	#1, d0			; ASL
	; CLC
	addi.b	#$16, d0			; ADC.b #$16
	ori.b	#$80, d0			; ORA.b #$80
	; STA.b $37
	move.b	d0, $37(a5)
	jsr	CODE_C31F7B			; JSR.w CODE_C31F7B
	move.b	#$4B, d0			; LDA.b #$4B
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $32
	move.b	d0, $32(a5)
	subq.b	#1, $36(a5)			; DEC.b $36
	bne	CODE_C31C27
	move.b	#$05, d0			; LDA.b #$05
	jsr	CODE_C31FF6			; JSR.w CODE_C31FF6
	move.b	#$12, d0			; LDA.b #$12
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C31C27:
	rts			; RTS
CODE_C31C28:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C31C39
	move.b	#$03, d0			; LDA.b #$03
	; STA.b $32
	move.b	d0, $32(a5)
	; STA.b $36
	move.b	d0, $36(a5)
	move.b	#$01, d0			; LDA.b #$01
	jsr	CODE_C31FF6			; JSR.w CODE_C31FF6
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C31C39:
	; LDA.b $32
	move.b	$32(a5), d0
	beq.s	CODE_C31C3B_sk
	jmp	CODE_C31C50
CODE_C31C3B_sk:
	move.b	#$20, d2			; LDY.b #$20
	jsr	CODE_C301CB			; JSL.l CODE_C301CB
	bcs.s	CODE_C31C43_sk
	jmp	CODE_C31C49
CODE_C31C43_sk:
	move.b	#$14, d0			; LDA.b #$14
	jmp	CODE_C31C4B
