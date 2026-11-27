; ---------------------------------------------------------------------------
; unit763: Bank $C3 routines CODE_C38EE5 .. CODE_C39CA7 (shard c3b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit763.notes.md.
; ---------------------------------------------------------------------------

CODE_C38EE5:
	; LDA.b $1B
	move.b	$1C(a5), d0
	lsl.w	#8, d0
	move.b	$1B(a5), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	beq	CODE_C38EF7
	move.w	#$0040, d0			; LDA.w #$0040
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	move.w	#$FFE0, d0			; LDA.w #$FFE0
	bra	CODE_C38EFD
CODE_C38EF7:
	clr.w	(W+$0004).w			; STZ.w $0004
	move.w	#$0020, d0			; LDA.w #$0020
CODE_C38EFD:
	; CLC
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
	; STA.w $0008,x
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
CODE_C38F08:
	; SEP.b #$20
	; LDA.w $0014,x
	lea	(W).w, a0
	move.b	$14(a0,d1.w), d0
	; ORA.w $0004
	or.b	(W+$0004).w, d0
	; STA.w $0014,x
	move.b	d0, $14(a0,d1.w)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move	(sp)+, ccr			; PLP
	andi	#$EE, ccr			; CLC
	rts			; RTS
CODE_C38F33:
	subq.b	#1, $2E(a5)			; DEC.b $2E
	bne	CODE_C38F39
	clr.b	$02(a5)			; STZ.b $02
CODE_C38F39:
	jmp	CODE_C38F6F
CODE_C38F3B:
	; LDA.b $17
	move.b	$17(a5), d0
	cmpi.b	#$80, d0			; CMP.b #$80
	bne	CODE_C38F47
	addq.b	#1, $02(a5)			; INC.b $02
	addq.b	#1, $02(a5)			; INC.b $02
	addq.b	#1, $1C(a5)			; INC.b $1C
CODE_C38F47:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jmp	CODE_C38F6F
CODE_C38F4D:
	subq.b	#1, $1E(a5)			; DEC.b $1E
	bne	CODE_C38F57
	addq.b	#1, $02(a5)			; INC.b $02
	addq.b	#1, $02(a5)			; INC.b $02
	addq.b	#1, $1C(a5)			; INC.b $1C
CODE_C38F57:
	jmp	CODE_C38F6F
CODE_C38F59:
	; REP.b #$10
	; LDY.b $18
	move.w	$18(a5), d2
	ror.w	#8, d2
	; LDA.w $001C,y
	lea	(W).w, a0
	move.b	$1C(a0,d2.w), d0
	beq.s	CODE_C38F60_sk
	jmp	CODE_C38F6F
CODE_C38F60_sk:
	clr.b	$02(a5)			; STZ.b $02
	clr.b	$1C(a5)			; STZ.b $1C
	; LDA.b $1D
	move.b	$1D(a5), d0
	eori.b	#$01, d0			; EOR.b #$01
	; STA.b $1D
	move.b	d0, $1D(a5)
	jsr	CODE_C38F8F			; JSR.w CODE_C38F8F
	jmp	CODE_C38F6F			; falls into already-ported label
CODE_C38F8F:
	move	sr, -(sp)			; PHP
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	; LDA.b $1A
	move.b	$1A(a5), d0
	lsl.b	#1, d0			; ASL
	lsl.b	#1, d0			; ASL
	; STA.w $0004
	move.b	d0, (W+$0004).w
	; LDA.b $1D
	move.b	$1D(a5), d0
	lsl.b	#1, d0			; ASL
	; CLC
	; ADC.w $0004
	add.b	(W+$0004).w, d0
	move.b	d0, d1			; TAX
	; LDA.l DATA_C38FC5+$01,x
	lea	DATA_C38FC5+1, a1
	move.b	(a1,d1.w), d0
	; STA.b $1E
	move.b	d0, $1E(a5)
	move.w	d1, -(sp)			; PHX
	; LDA.b $0B
	move.b	$0B(a5), d0
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.w	(sp)+, d1			; PLX
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	; LDA.l DATA_C38FC5,x
	lea	DATA_C38FC5, a1
	move.b	(a1,d1.w), d0
	; STA.b $16
	move.b	d0, $16(a5)
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C3984A:
	; REP.b #$20
	; LDA.b $1B
	move.b	$1C(a5), d0
	lsl.w	#8, d0
	move.b	$1B(a5), d0
	; CLC
	addi.w	#$0000, d0			; ADC.w #$0000
	andi.w	#$00FF, d0			; AND.w #$00FF
	jsr	CODE_C39882			; JSR.w CODE_C39882
	; CLC
	; ADC.b $1C
	move.w	$1C(a5), d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.b $1B
	move.b	$1C(a5), d0
	lsl.w	#8, d0
	move.b	$1B(a5), d0
	; CLC
	addi.w	#$0040, d0			; ADC.w #$0040
	andi.w	#$00FF, d0			; AND.w #$00FF
	jsr	CODE_C39882			; JSR.w CODE_C39882
	; STA.w $0006
	ror.w	#8, d0
	move.w	d0, (W+$0006).w
	ror.w	#8, d0
	andi.w	#$C000, d0			; AND.w #$C000
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	; LDA.w $0006
	move.w	(W+$0006).w, d0
	ror.w	#8, d0
	lsr.w	#1, d0			; LSR
	lsr.w	#1, d0			; LSR
	; ORA.w $0004
	move.w	(W+$0004).w, d3
	ror.w	#8, d3
	or.w	d3, d0
	; CLC
	; ADC.b $1E
	move.w	$1E(a5), d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$20
	rts			; RTS
CODE_C399DF:
	; REP.b #$30
	move.w	#$0000, d2			; LDY.w #$0000
	; LDX.b $02
	move.w	$02(a5), d1
	ror.w	#8, d1
	; LDA.w $0034,x
	lea	(W).w, a0
	move.b	$35(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$34(a0,d1.w), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	bne	CODE_C39A11
	; LDA.w $0014,x
	move.b	$15(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$14(a0,d1.w), d0
	andi.w	#$0040, d0			; AND.w #$0040
	beq	CODE_C399FE
	move.w	#$0040, d0			; LDA.w #$0040
	; TSB.b $14
	ror.w	#8, d0
	or.w	d0, $14(a5)
	ror.w	#8, d0
	move.w	#$0000, d2			; LDY.w #$0000
CODE_C399FE:
	move.w	d2, d0			; TYA
	; CLC
	; ADC.w $0005,x
	lea	(W).w, a0
	move.b	$06(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	$05(a0,d1.w), d3
	add.w	d3, d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.w $0008,x
	move.b	$09(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$08(a0,d1.w), d0
	; CLC
	addi.w	#$FFFF, d0			; ADC.w #$FFFF
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C39A11:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	addq.l	#8, sp		; PLA x4 (A8): drops the JSR return of CODE_C399DF and of the handler (2 JSR frames)
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
	rts			; RTS
CODE_C39BDD:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $0C
	move.b	d0, $0C(a5)
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $0D
	move.b	d0, $0D(a5)
CODE_C39BE9:
	subq.b	#1, $0D(a5)			; DEC.b $0D
	bne	CODE_C39C4B
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $0D
	move.b	d0, $0D(a5)
	jsr	CODE_C1083B			; JSL.l CODE_C1083B
	bne	CODE_C39C4B
	move.b	#$01, d0			; LDA.b #$01
	; STA.w $0000,x
	lea	(W).w, a0
	move.b	d0, $00(a0,d1.w)
	move.b	#$12, d0			; LDA.b #$12
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	move.b	#$02, d0			; LDA.b #$02
	; STA.w $000B,x
	move.b	d0, $0B(a0,d1.w)
	clr.b	$14(a0,d1.w)			; STZ.w $0014,x
	; REP.b #$20
	; CLC
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	addi.w	#$0010, d0			; ADC.w #$0010
	; STA.w $0005,x
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	; SEC
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	subi.w	#$0014, d0			; SBC.w #$0014
	; STA.w $0008,x
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jsr	CODE_C1083B			; JSL.l CODE_C1083B
	bne	CODE_C39C4B
	move.b	#$01, d0			; LDA.b #$01
	; STA.w $0000,x
	lea	(W).w, a0
	move.b	d0, $00(a0,d1.w)
	move.b	#$12, d0			; LDA.b #$12
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	move.b	#$02, d0			; LDA.b #$02
	; STA.w $000B,x
	move.b	d0, $0B(a0,d1.w)
	clr.b	$14(a0,d1.w)			; STZ.w $0014,x
	; REP.b #$20
	; CLC
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	addi.w	#$0004, d0			; ADC.w #$0004
	; STA.w $0005,x
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	; SEC
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	subi.w	#$0014, d0			; SBC.w #$0014
	; STA.w $0008,x
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
CODE_C39C4B:
	subq.b	#1, $0C(a5)			; DEC.b $0C
	bne	CODE_C39C53
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
CODE_C39C53:
	rts			; RTS
CODE_C39C5D:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $0F
	move.b	d0, $0F(a5)
	; LDA.l $7EFD46
	move.b	(WRAM7E+$7D46).l, d0
	; STA.b $15
	move.b	d0, $15(a5)
	; LDA.b $14
	move.b	$14(a5), d0
	andi.b	#$40, d0			; AND.b #$40
	; STA.b $14
	move.b	d0, $14(a5)
	; LDA.l $7EFE46
	move.b	(WRAM7E+$7E46).l, d0
	ori.b	#$20, d0			; ORA.b #$20
	; TSB.b $14
	or.b	d0, $14(a5)
	move.b	#$38, d0			; LDA.b #$38
	; STA.b $12
	move.b	d0, $12(a5)
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$10, d0			; LDA.b #$10
	; STA.b $0C
	move.b	d0, $0C(a5)
	btst	#6, $14(a5)			; BIT.b $14
	move	sr, d7
	; REP.b #$20
	move.w	#$0200, d0			; LDA.w #$0200
	move	d7, ccr		; restore saved flags
	beq	CODE_C39C93
	move.w	#$FE00, d0			; LDA.w #$FE00
CODE_C39C93:
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	clr.w	$1A(a5)			; STZ.b $1A
	; SEP.b #$20
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $1C
	move.b	d0, $1C(a5)
	rts			; RTS
CODE_C39C9E:
	subq.b	#1, $0C(a5)			; DEC.b $0C
	bne	CODE_C39CA7
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
	rts			; RTS
CODE_C39CA7:
	jsr	CODE_C102BD			; JSL.l CODE_C102BD
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	rts			; RTS
