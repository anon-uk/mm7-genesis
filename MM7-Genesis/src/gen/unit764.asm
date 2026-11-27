; ---------------------------------------------------------------------------
; unit764: Bank $C3 routines CODE_C39CBD .. CODE_C3AA85 (shard c3b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit764.notes.md.
; ---------------------------------------------------------------------------

CODE_C39CBD:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $0F
	move.b	d0, $0F(a5)
	clr.b	$15(a5)			; STZ.b $15
	; LDA.b $14
	move.b	$14(a5), d0
	andi.b	#$40, d0			; AND.b #$40
	ori.b	#$26, d0			; ORA.b #$26
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$09, d0			; LDA.b #$09
	; STA.b $12
	move.b	d0, $12(a5)
	move.b	#$11, d0			; LDA.b #$11
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$10, d0			; LDA.b #$10
	; STA.b $0C
	move.b	d0, $0C(a5)
	btst	#6, $14(a5)			; BIT.b $14
	move	sr, d7
	; REP.b #$20
	move.w	#$0280, d0			; LDA.w #$0280
	move	d7, ccr		; restore saved flags
	beq	CODE_C39CE9
	move.w	#$FD80, d0			; LDA.w #$FD80
CODE_C39CE9:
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
CODE_C39CF4:
	subq.b	#1, $0C(a5)			; DEC.b $0C
	bne	CODE_C39CFD
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
	rts			; RTS
CODE_C39CFD:
	jsr	CODE_C102BD			; JSL.l CODE_C102BD
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	rts			; RTS
CODE_C3A81A:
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
	; LDA.l $7EFE46
	move.b	(WRAM7E+$7E46).l, d0
	ori.b	#$20, d0			; ORA.b #$20
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$38, d0			; LDA.b #$38
	; STA.b $12
	move.b	d0, $12(a5)
	move.b	#$07, d0			; LDA.b #$07
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$0A, d0			; LDA.b #$0A
	; STA.b $0C
	move.b	d0, $0C(a5)
	rts			; RTS
CODE_C3A83F:
	subq.b	#1, $0C(a5)			; DEC.b $0C
	bne	CODE_C3A847
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
CODE_C3A847:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	rts			; RTS
CODE_C3A86E:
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
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$C0, d0			; AND.b #$C0
	; STA.w $0000
	move.b	d0, (W+$0000).w
	; LDA.l $7EFE46
	move.b	(WRAM7E+$7E46).l, d0
	ori.b	#$20, d0			; ORA.b #$20
	; ORA.w $0000
	or.b	(W+$0000).w, d0
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$38, d0			; LDA.b #$38
	; STA.b $12
	move.b	d0, $12(a5)
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$01, d0			; AND.b #$01
	beq	CODE_C3A8A0
	move.b	#$05, d0			; LDA.b #$05
	bra	CODE_C3A8A2
CODE_C3A8A0:
	move.b	#$06, d0			; LDA.b #$06
CODE_C3A8A2:
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $1C
	move.b	d0, $1C(a5)
	clr.b	$1D(a5)			; STZ.b $1D
	clr.b	$1E(a5)			; STZ.b $1E
	rts			; RTS
CODE_C3A8AF:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C3A8BD,x)
	add.w	d3, d3
	lea	DATA_C3A8BD_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	jsr	CODE_C102A9			; JSL.l CODE_C102A9
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	rts			; RTS
CODE_C3A8C1:
	; REP.b #$20
	; CLC
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	addi.w	#$0004, d0			; ADC.w #$0004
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
	; SEP.b #$20
	jsr	CODE_C106C4			; JSL.l CODE_C106C4
	cmpi.b	#$00, d0			; CMP.b #$00
	beq	CODE_C3A8EA
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	; REP.b #$20
	; LDA.b $1B
	move.b	$1C(a5), d0
	lsl.w	#8, d0
	move.b	$1B(a5), d0
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
	; STA.b $1B
	move.b	d0, $1B(a5)
	ror.w	#8, d0
	move.b	d0, $1C(a5)
	ror.w	#8, d0
	; SEP.b #$20
CODE_C3A8EA:
	rts			; RTS
CODE_C3A909:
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
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$40, d0			; AND.b #$40
	; STA.w $0000
	move.b	d0, (W+$0000).w
	; LDA.l $7EFE46
	move.b	(WRAM7E+$7E46).l, d0
	ori.b	#$20, d0			; ORA.b #$20
	; ORA.w $0000
	or.b	(W+$0000).w, d0
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$38, d0			; LDA.b #$38
	; STA.b $12
	move.b	d0, $12(a5)
	move.b	#$04, d0			; LDA.b #$04
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $1C
	move.b	d0, $1C(a5)
	clr.b	$1D(a5)			; STZ.b $1D
	clr.b	$1E(a5)			; STZ.b $1E
	move.b	#$30, d0			; LDA.b #$30
	; STA.b $0C
	move.b	d0, $0C(a5)
	rts			; RTS
CODE_C3A942:
	jsr	CODE_C102A9			; JSL.l CODE_C102A9
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	rts			; RTS
CODE_C3A99B:
	; LDA.b $1F
	move.b	$1F(a5), d0
	andi.b	#$CF, d0			; AND.b #$CF
	ori.b	#$20, d0			; ORA.b #$20
	; STA.b $1F
	move.b	d0, $1F(a5)
	; LDA.b $14
	move.b	$14(a5), d0
	andi.b	#$CF, d0			; AND.b #$CF
	ori.b	#$20, d0			; ORA.b #$20
	; STA.b $14
	move.b	d0, $14(a5)
	; LDA.b $0B
	move.b	$0B(a5), d0
	btst	#0, d0			; BIT.b #$01
	bne	CODE_C3A9D9
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $0F
	move.b	d0, $0F(a5)
	; REP.b #$20
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$05, d0			; LDA.b #$05
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	; LDA.b $0B
	move.b	$0B(a5), d0
	cmpi.b	#$06, d0			; CMP.b #$06
	bhs	CODE_C3A9D6
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$00, d0			; LDA.b #$00
	; STA.b $02
	move.b	d0, $02(a5)
	rts			; RTS
CODE_C3A9D6:
	jmp	CODE_C3ABFC
CODE_C3A9D9:
	move.b	#$0A, d0			; LDA.b #$0A
	; STA.b $0F
	move.b	d0, $0F(a5)
	move.b	#$04, d0			; LDA.b #$04
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	; LDA.b $0B
	move.b	$0B(a5), d0
	cmpi.b	#$06, d0			; CMP.b #$06
	bhs	CODE_C3AA06
	; REP.b #$20
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; CLC
	addi.w	#$FFC0, d0			; ADC.w #$FFC0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$40, d2			; LDY.b #$40
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$02, d0			; AND.b #$02
	bne	CODE_C3A9FF
	move.b	#$60, d2			; LDY.b #$60
CODE_C3A9FF:
	; STY.b $03
	move.b	d2, $03(a5)
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	rts			; RTS
CODE_C3AA06:
	jmp	CODE_C3AC49
CODE_C3AA09:
	; REP.b #$10
	; LDX.b $1D
	move.b	$1E(a5), d1
	lsl.w	#8, d1
	move.b	$1D(a5), d1
	; LDA.w $0033,x
	lea	(W).w, a0
	move.b	$33(a0,d1.w), d0
	andi.b	#$3F, d0			; AND.b #$3F
	; STA.b $14
	move.b	d0, $14(a5)
	; LDA.w $0014,x
	move.b	$14(a0,d1.w), d0
	andi.b	#$C0, d0			; AND.b #$C0
	; ORA.b $14
	or.b	$14(a5), d0
	; STA.b $14
	move.b	d0, $14(a5)
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	; LDA.b $0B
	move.b	$0B(a5), d0
	btst	#0, d0			; BIT.b #$01
	bne	CODE_C3AA35
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $0F
	move.b	d0, $0F(a5)
	move.b	#$0C, d0			; LDA.b #$0C
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$01, d0			; LDA.b #$01
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	bra	CODE_C3AA66
CODE_C3AA35:
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $0F
	move.b	d0, $0F(a5)
	move.b	#$0E, d0			; LDA.b #$0E
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$02, d0			; LDA.b #$02
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	bra	CODE_C3AA66
CODE_C3AA66:
	; REP.b #$30
	; LDX.b $1D
	move.b	$1E(a5), d1
	lsl.w	#8, d1
	move.b	$1D(a5), d1
	; LDA.w $0005,x
	lea	(W).w, a0
	move.b	$06(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$05(a0,d1.w), d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.w $0008,x
	move.b	$09(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$08(a0,d1.w), d0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$20
	; LDA.b $0B
	move.b	$0B(a5), d0
	cmpi.b	#$04, d0			; CMP.b #$04
	blo	CODE_C3AA85
	cmpi.b	#$06, d0			; CMP.b #$06
	bhs	CODE_C3AA85
	; LDA.w $0014,x
	move.b	$14(a0,d1.w), d0
	; STA.b $14
	move.b	d0, $14(a5)
CODE_C3AA85:
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	rts			; RTS
	even
DATA_C3A8BD_68k:
	dc.l	CODE_C3A8C1
	dc.l	CODE_C3A8EA
