; ---------------------------------------------------------------------------
; unit677: Bank $C3 routines CODE_C3293A .. CODE_C3361D (shard c3a). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit677.notes.md.
; ---------------------------------------------------------------------------

CODE_C3293A:
	rts			; RTS
CODE_C32F77:
	jsr	CODE_C32F7B			; JSR.w CODE_C32F7B
	rts			; RTL
CODE_C333A0:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	; LDA.b $14
	move.b	$14(a5), d0
	; CLC
	addi.b	#$02, d0			; ADC.b #$02
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$30, d0			; LDA.b #$30
	; STA.b $2E
	move.b	d0, $2E(a5)
	move.b	#$71, d0			; LDA.b #$71
	jsr	CODE_C03205			; JSL.l CODE_C03205
	move.b	#$0A, d0			; LDA.b #$0A
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	; REP.b #$20
	move.w	#$BB24, d0			; LDA.w #DATA_80BB24
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $00
	move.b	d0, $00(a5)
	rts			; RTS
CODE_C333C9:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $30
	move.b	d0, $30(a5)
	rts			; RTS
CODE_C333CE:
	; LDX.b $03
	move.b	$03(a5), d1
	bne	CODE_C333DD
	addq.b	#1, $03(a5)			; INC.b $03
	move.b	#$08, d0			; LDA.b #$08
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	clr.b	$30(a5)			; STZ.b $30
	rts			; RTS
CODE_C333DD:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	; LDA.b $17
	move.b	$17(a5), d0
	bpl	CODE_C333E9
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
CODE_C333E9:
	rts			; RTS
CODE_C333EA:
	; LDX.b $03
	move.b	$03(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C333EF,x)
	add.w	d3, d3
	lea	DATA_C333EF_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C3347B:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	; LDA.b $14
	move.b	$14(a5), d0
	; CLC
	addi.b	#$02, d0			; ADC.b #$02
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $2F
	move.b	d0, $2F(a5)
	; STA.b $00
	move.b	d0, $00(a5)
	rts			; RTS
CODE_C33497:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C334A5
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$01, d0			; LDA.b #$01
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
CODE_C334A5:
	rts			; RTS
CODE_C334A6:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	btst	#6, $17(a5)			; BIT.b $17
	beq	CODE_C334C0
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$07, d0			; AND.b #$07
	move.b	d0, d1			; TAX
	; LDA.w DATA_80BB2C,x
	lea	DATA_80BB2C, a1
	move.b	(a1,d1.w), d0
	; STA.b $36
	move.b	d0, $36(a5)
	bra	CODE_C334C5
CODE_C334C0:
	rts			; RTS
CODE_C334C1:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C33510
CODE_C334C5:
	; LDX.b $36
	move.b	$36(a5), d1
	; LDA.w DATA_80BB34,x
	lea	DATA_80BB34, a1
	move.b	(a1,d1.w), d0
	; STA.w $0000
	move.b	d0, (W+$0000).w
	; LDA.w DATA_80BB34+$01,x
	lea	DATA_80BB34+1, a1
	move.b	(a1,d1.w), d0
	bpl	CODE_C334D8
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$10, d0			; LDA.b #$10
CODE_C334D8:
	; STA.b $32
	move.b	d0, $32(a5)
	addq.b	#1, $36(a5)			; INC.b $36
	addq.b	#1, $36(a5)			; INC.b $36
	jsr	CODE_C10893			; JSL.l CODE_C10893
	bne	CODE_C3350E
	lea	(W).w, a0
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	clr.b	$01(a0,d1.w)			; STZ.w $0001,x
	move.b	#$45, d0			; LDA.b #$45
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	move.b	#$02, d0			; LDA.b #$02
	; STA.w $000B,x
	move.b	d0, $0B(a0,d1.w)
	; LDA.w $0000
	move.b	(W+$0000).w, d0
	; STA.w $0035,x
	move.b	d0, $35(a0,d1.w)
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; CLC
	addi.w	#$0000, d0			; ADC.w #$0000
	; STA.w $0005,x
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; CLC
	addi.w	#$FFF0, d0			; ADC.w #$FFF0
	; STA.w $0008,x
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
CODE_C3350E:
	; SEP.b #$30 (C10893 returned X16; X8 clears the high bytes)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
CODE_C33510:
	rts			; RTS
CODE_C33511:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C33525
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	; LDA.w $0BEA
	move.b	(W+$0BEA).w, d0
	addq.b	#1, d0			; INC
	; STA.b $32
	move.b	d0, $32(a5)
CODE_C33525:
	rts			; RTS
CODE_C33526:
	move.b	#$0C, d0			; LDA.b #$0C
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$C0, d0			; LDA.b #$C0
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$02, d0			; LDA.b #$02
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	rts			; RTS
CODE_C33535:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C33556
	move.b	#$0E, d0			; LDA.b #$0E
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$07, d0			; LDA.b #$07
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	; REP.b #$20
	move.w	#$FE00, d0			; LDA.w #$FE00
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	clr.w	$1A(a5)			; STZ.b $1A
	; SEP.b #$20
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $1C
	move.b	d0, $1C(a5)
CODE_C33556:
	rts			; RTS
CODE_C33557:
	rts			; RTS
CODE_C33577:
	jsr	CODE_C10257			; JSL.l CODE_C10257
	; REP.b #$20
	; LDA.w $1DC5
	move.b	(W+$1DC6).w, d0
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	; SEC
	subi.w	#$0080, d0			; SBC.w #$0080
	; CMP.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	cmp.w	d3, d0
	; SEP.b #$20
	blo	CODE_C33590
	addq.l	#4, sp			; PLA : PLA (A8) drops the JSR return address
	jmp	CODE_C108EF
CODE_C33590:
	rts			; RTS
CODE_C335C6:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$05, d0			; LDA.b #$05
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$32, d0			; LDA.b #$32
	jsr	CODE_C03205			; JSL.l CODE_C03205
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $0F
	move.b	d0, $0F(a5)
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $2E
	move.b	d0, $2E(a5)
	; REP.b #$20
	move.w	#$BB28, d0			; LDA.w #DATA_80BB28
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.w	#$0280, d0			; LDA.w #$0280
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$30, d0			; LDA.b #$30
	; STA.b $32
	move.b	d0, $32(a5)
	rts			; RTS
CODE_C335F1:
	jsr	CODE_C10257			; JSL.l CODE_C10257
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C335FD
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
CODE_C335FD:
	rts			; RTS
CODE_C335FE:
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	; LDA.b $14
	move.b	$14(a5), d0
	eori.b	#$40, d0			; EOR.b #$40
	; STA.b $14
	move.b	d0, $14(a5)
	; REP.b #$20
	; CLC
	; LDA.b $35
	move.b	$36(a5), d0
	lsl.w	#8, d0
	move.b	$35(a5), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	; CLC
	; ADC.w $1DC8
	move.w	(W+$1DC8).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	move.w	#$FD40, d0			; LDA.w #$FD40
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; SEP.b #$20
	rts			; RTS
CODE_C3361D:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C10257			; JSL.l CODE_C10257
	; REP.b #$20
	; CLC
	; LDA.w $1DC5
	move.b	(W+$1DC6).w, d0
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	subi.w	#$0020, d0			; SBC.w #$001F
	; CMP.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	cmp.w	d3, d0
	; SEP.b #$20
	bhs.s	CODE_C33631_sk
	jmp	CODE_C33639
CODE_C33631_sk:
	addq.l	#4, sp			; PLA : PLA (A8) drops the JSR return address
	jmp	CODE_C108EF
	even
DATA_C333EF_68k:
	dc.l	CODE_C333F7
	dc.l	CODE_C33406
	dc.l	CODE_C33440
	dc.l	CODE_C3343F
