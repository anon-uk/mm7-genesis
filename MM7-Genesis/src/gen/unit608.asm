; ---------------------------------------------------------------------------
; unit608: Bank $C2 routines CODE_C2F23B .. CODE_C2F45B (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit608.notes.md.
; ---------------------------------------------------------------------------

CODE_C2F23B:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C2F247
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $32
	move.b	d0, $32(a5)
	clr.b	$35(a5)			; STZ.b $35
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C2F247:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C2F263
	jsr	CODE_C30EE7			; JSL.l CODE_C30EE7
	; LDA.b $0B
	move.b	$0B(a5), d0
	bne	CODE_C2F25B
	clr.b	(W+$1DFA).w			; STZ.w $1DFA
	move.b	#$04, d0			; LDA.b #$04
	; STA.w $1DFB
	move.b	d0, (W+$1DFB).w
CODE_C2F25B:
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	clr.b	$02(a5)			; STZ.b $02
	clr.b	$03(a5)			; STZ.b $03
CODE_C2F263:
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	move.b	#$0F, d0			; LDA.b #$0F
	jsr	CODE_C2F5BE			; JSR.w CODE_C2F5BE
	rts			; RTS
CODE_C2F26D:
	; LDA.b $34
	move.b	$34(a5), d0
	; TSB.b $14
	or.b	d0, $14(a5)
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C2F289,x)
	add.w	d3, d3
	lea	DATA_C2F289_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	jsr	CODE_C2F664			; JSR.w CODE_C2F664
	move.b	#$07, d0			; LDA.b #$07
	jsr	CODE_C2F5BE			; JSR.w CODE_C2F5BE
	jsr	CODE_C2F5F1			; JSR.w CODE_C2F5F1
	jsr	CODE_C2F60C			; JSR.w CODE_C2F60C
	rts			; RTS
CODE_C2F293:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C2F2AB
	move.b	#$02, d0			; LDA.b #$02
	jsr	CODE_C2F589			; JSR.w CODE_C2F589
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $35
	move.b	d0, $35(a5)
	; REP.b #$20
	move.w	#$0100, d0			; LDA.w #$0100
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; SEP.b #$20
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C2F2AB:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C10257			; JSL.l CODE_C10257
	; REP.b #$20
	; LDA.b $0B
	move.b	$0C(a5), d0
	lsl.w	#8, d0
	move.b	$0B(a5), d0
	andi.w	#$0001, d0			; AND.w #$0001
	lsl.w	#1, d0			; ASL
	move.b	d0, d1			; TAX
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; CMP.w DATA_80BA49,x
	lea	DATA_80BA49, a1
	move.b	1(a1,d1.w), d3
	lsl.w	#8, d3
	move.b	(a1,d1.w), d3
	cmp.w	d3, d0
	bhs	CODE_C2F2DA
	; SEC
	subi.w	#$0040, d0			; SBC.w #$0040
	; CMP.w $0C05
	move.b	(W+$0C06).w, d3
	lsl.w	#8, d3
	move.b	(W+$0C05).w, d3
	cmp.w	d3, d0
	; SEP.b #$20
	blo	CODE_C2F2D9
	move.b	#$03, d0			; LDA.b #$03
	jsr	CODE_C2F589			; JSR.w CODE_C2F589
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C2F2D9:
	rts			; RTS
CODE_C2F2DA:
	; SEP.b #$20
	; LDA.b $0B
	move.b	$0B(a5), d0
	beq	CODE_C2F2ED
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; SEC
	subi.w	#$0004, d0			; SBC.w #$0004
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; SEP.b #$20
	rts			; RTS
CODE_C2F2ED:
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
	rts			; RTS
CODE_C2F2F4:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C2F302
	; REP.b #$20
	clr.w	$18(a5)			; STZ.b $18
	; SEP.b #$20
	clr.b	$35(a5)			; STZ.b $35
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C2F302:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	; LDA.b $17
	move.b	$17(a5), d0
	; ORA.b $16
	or.b	$16(a5), d0
	cmpi.b	#$41, d0			; CMP.b #$41
	bne	CODE_C2F31A
	move.b	#$04, d0			; LDA.b #$04
	; ORA.b $36
	or.b	$36(a5), d0
	; STA.b $36
	move.b	d0, $36(a5)
	move.b	#$5C, d0			; LDA.b #$5C
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
CODE_C2F31A:
	; LDA.b $17
	move.b	$17(a5), d0
	; ORA.b $16
	or.b	$16(a5), d0
	cmpi.b	#$81, d0			; CMP.b #$81
	bne	CODE_C2F333
	clr.b	$03(a5)			; STZ.b $03
	; LDA.b $33
	move.b	$33(a5), d0
	cmpi.b	#$03, d0			; CMP.b #$03
	bne	CODE_C2F32F
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	rts			; RTS
CODE_C2F32F:
	move.b	#$00, d0			; LDA.b #$00
	; STA.b $02
	move.b	d0, $02(a5)
CODE_C2F333:
	rts			; RTS
CODE_C2F334:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C2F347
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $35
	move.b	d0, $35(a5)
	; REP.b #$20
	move.w	#$FF40, d0			; LDA.w #$FF40
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; SEP.b #$20
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C2F347:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C10257			; JSL.l CODE_C10257
	; REP.b #$20
	; CLC
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	addi.w	#$0040, d0			; ADC.w #$0040
	; CMP.w $0C05
	move.b	(W+$0C06).w, d3
	lsl.w	#8, d3
	move.b	(W+$0C05).w, d3
	cmp.w	d3, d0
	; SEP.b #$20
	bhs	CODE_C2F368
	move.b	#$06, d0			; LDA.b #$06
	jsr	CODE_C2F589			; JSR.w CODE_C2F589
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C2F368:
	rts			; RTS
CODE_C2F369:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C2F378
	move.b	#$05, d0			; LDA.b #$05
	jsr	CODE_C2F589			; JSR.w CODE_C2F589
	addq.b	#1, $2F(a5)			; INC.b $2F
	clr.b	$35(a5)			; STZ.b $35
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C2F378:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	tst.b	$17(a5)			; BIT.b $17
	bpl	CODE_C2F388
	clr.b	$2F(a5)			; STZ.b $2F
	; LDA.b $32
	move.b	$32(a5), d0
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C2F388:
	rts			; RTS
CODE_C2F389:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C2F397
	move.b	#$00, d0			; LDA.b #$00
	; STA.b $1C
	move.b	d0, $1C(a5)
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $32
	move.b	d0, $32(a5)
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C2F397:
	; LDA.b $32
	move.b	$32(a5), d0
	bne	CODE_C2F3F6
	; LDA.b $1C
	move.b	$1C(a5), d0
	cmpi.b	#$07, d0			; CMP.b #$07
	beq	CODE_C2F3DC
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	andi.b	#$03, d0			; AND.b #$03
	bne	CODE_C2F3F8
	; LDA.b $1C
	move.b	$1C(a5), d0
	clr.b	(W+$0000).w			; STZ.w $0000
	jsr	CODE_C2F6AB			; JSR.w CODE_C2F6AB
	; REP.b #$30
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; LDX.b $3A
	move.w	$3A(a5), d1
	ror.w	#8, d1
	; STA.b $3A
	ror.w	#8, d0
	move.w	d0, $3A(a5)
	ror.w	#8, d0
	; STX.b $05
	move.b	d1, $05(a5)
	ror.w	#8, d1
	move.b	d1, $06(a5)
	ror.w	#8, d1
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; LDX.b $3C
	move.w	$3C(a5), d1
	ror.w	#8, d1
	; STA.b $3C
	ror.w	#8, d0
	move.w	d0, $3C(a5)
	ror.w	#8, d0
	; STX.b $08
	ror.w	#8, d1
	move.w	d1, $08(a5)
	ror.w	#8, d1
	jsr	CODE_C10165			; JSL.l CODE_C10165
	; LDA.b $3A
	move.w	$3A(a5), d0
	ror.w	#8, d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.b $3C
	move.w	$3C(a5), d0
	ror.w	#8, d0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.b	#$10, d0			; LDA.b #$10
	; STA.w $0000
	move.b	d0, (W+$0000).w
	; LDA.b $1C
	move.b	$1C(a5), d0
	jsr	CODE_C2F6AB			; JSR.w CODE_C2F6AB
	addq.b	#1, $1C(a5)			; INC.b $1C
CODE_C2F3DC:
	jsr	CODE_C10257			; JSL.l CODE_C10257
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	cmpi.w	#$0680, d0			; CMP.w #$0680
	blo	CODE_C2F3F5
	; SEP.b #$20
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C2F3F5:
	rts			; RTS
CODE_C2F3F6:
	subq.b	#1, $32(a5)			; DEC.b $32
CODE_C2F3F8:
	move.b	#$02, d0			; LDA.b #$02
	move.b	#$04, d1			; LDX.b #$04
	jsr	CODE_C0266F			; JSL.l CODE_C0266F
	rts			; RTS
CODE_C2F401:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C2F407,x)
	add.w	d3, d3
	lea	DATA_C2F407_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	rts			; RTS
CODE_C2F40D:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C2F424
	move.b	#$80, d0			; LDA.b #$80
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$80, d0			; LDA.b #$80
	; STA.w $0BEF
	move.b	d0, (W+$0BEF).w
	; LDA.b $34
	move.b	$34(a5), d0
	; TSB.b $14
	or.b	d0, $14(a5)
	move.b	#$FF, d0			; LDA.b #$FF
	; STA.b $35
	move.b	d0, $35(a5)
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C2F424:
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	andi.b	#$01, d0			; AND.b #$01
	bne	CODE_C2F436
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	eori.w	#$0004, d0			; EOR.w #$0004
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; SEP.b #$20
CODE_C2F436:
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	andi.b	#$03, d0			; AND.b #$03
	bne	CODE_C2F451
	; REP.b #$20
	move.w	#$003F, d0			; LDA.w #$003F
	; STA.w $000C
	ror.w	#8, d0
	move.w	d0, (W+$000C).w
	ror.w	#8, d0
	move.w	#$003F, d0			; LDA.w #$003F
	; STA.w $000E
	ror.w	#8, d0
	move.w	d0, (W+$000E).w
	ror.w	#8, d0
	; SEP.b #$20
	jsr	CODE_C10111			; JSL.l CODE_C10111
CODE_C2F451:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C2F45B
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C2F45B:
	; LDA.b $32
	move.b	$32(a5), d0
	cmpi.b	#$30, d0			; CMP.b #$30
	blo.s	CODE_C2F45F_sk
	jmp	CODE_C2F470
CODE_C2F45F_sk:
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	andi.b	#$01, d0			; AND.b #$01
	beq.s	CODE_C2F466_sk
	jmp	CODE_C2F470
CODE_C2F466_sk:
	move.b	#$15, d0			; LDA.b #$15
	; STA.w $00BA
	move.b	d0, (W+$00BA).w
	clr.b	$0E(a5)			; STZ.b $0E
	rts			; RTS
	even
DATA_C2F289_68k:
	dc.l	CODE_C2F293
	dc.l	CODE_C2F2F4
	dc.l	CODE_C2F334
	dc.l	CODE_C2F369
	dc.l	CODE_C2F389
	even
DATA_C2F407_68k:
	dc.l	CODE_C2F40D
	dc.l	CODE_C2F47A
	dc.l	CODE_C2F4A8
