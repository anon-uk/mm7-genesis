; ---------------------------------------------------------------------------
; unit595: Bank $C2 routines CODE_C2C465 .. CODE_C2C689 (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit595.notes.md.
; ---------------------------------------------------------------------------

CODE_C2C465:
	; LDA.b $03
	move.b	$03(a5), d0
	eori.b	#$40, d0			; EOR.b #$40
	; STA.b $03
	move.b	d0, $03(a5)
	jsr	CODE_C102A9			; JSL.l CODE_C102A9
	rts			; RTS
CODE_C2C470:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C2C475,x)
	add.w	d3, d3
	lea	DATA_C2C475_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2C47D:
	; LDX.b $0B
	move.b	$0B(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C2C482,x)
	add.w	d3, d3
	lea	DATA_C2C482_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2C488:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C2C48D,x)
	add.w	d3, d3
	lea	DATA_C2C48D_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2C495:
	; LDA.w $0C02
	move.b	(W+$0C02).w, d0
	beq	CODE_C2C4A6
	cmpi.b	#$02, d0			; CMP.b #$02
	beq	CODE_C2C4A6
	cmpi.b	#$04, d0			; CMP.b #$04
	beq	CODE_C2C4A6
	cmpi.b	#$0A, d0			; CMP.b #$0A
	bne	CODE_C2C505
CODE_C2C4A6:
	; LDA.w $0C53
	move.b	(W+$0C53).w, d0
	bne	CODE_C2C505
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	; LDA.b $0B
	move.b	$0B(a5), d0
	bne	CODE_C2C4C4
	; LDX.w $0B95
	move.b	(W+$0B95).w, d1
	bmi	CODE_C2C4BF
	move.b	#$01, d0			; LDA.b #$01
	; BIT.w $0B78
	move.b	d0, d3
	and.b	(W+$0B78).w, d3
	beq	CODE_C2C4ED
CODE_C2C4BF:
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
	rts			; RTS
CODE_C2C4C4:
	cmpi.b	#$02, d0			; CMP.b #$02
	bne	CODE_C2C4D9
	; LDX.w $0B95
	move.b	(W+$0B95).w, d1
	bmi	CODE_C2C4BF
	move.b	#$02, d0			; LDA.b #$02
	; BIT.w $0B78
	move.b	d0, d3
	and.b	(W+$0B78).w, d3
	beq	CODE_C2C4ED
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
	rts			; RTS
CODE_C2C4D9:
	; LDX.w $0B95
	move.b	(W+$0B95).w, d1
	bmi	CODE_C2C4E5
	; LDA.w $0B78
	move.b	(W+$0B78).w, d0
	cmpi.b	#$03, d0			; CMP.b #$03
	beq	CODE_C2C4ED
CODE_C2C4E5:
	jsr	CODE_C2CC99			; JSR.w CODE_C2CC99
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
	rts			; RTS
CODE_C2C4ED:
	; TSB.w $0B78
	or.b	d0, (W+$0B78).w
	; LDX.b $0B
	move.b	$0B(a5), d1
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; SEC
	; SBC.w DATA_80B8DF,x
	lea	DATA_80B8DF, a1
	move.b	1(a1,d1.w), d3
	lsl.w	#8, d3
	move.b	(a1,d1.w), d3
	sub.w	d3, d0
	; STA.w $0C50
	ror.w	#8, d0
	move.w	d0, (W+$0C50).w
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$70, d0			; LDA.b #$70
	jsr	CODE_C30E73			; JSL.l CODE_C30E73
CODE_C2C505:
	rts			; RTS
CODE_C2C506:
	; LDA.w $0C63
	move.b	(W+$0C63).w, d0
	btst	#6, d0			; BIT.b #$40
	beq	CODE_C2C515
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$3C, d0			; LDA.b #$3C
	; STA.b $32
	move.b	d0, $32(a5)
CODE_C2C515:
	rts			; RTS
CODE_C2C516:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C2C528
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$28, d0			; LDA.b #$28
	jsr	CODE_C030B7			; JSL.l CODE_C030B7
	move.b	#$BC, d0			; LDA.b #$BC
	; LDA.b $32
	move.b	$32(a5), d0
CODE_C2C528:
	rts			; RTS
CODE_C2C529:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C2C533
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	clr.b	$02(a5)			; STZ.b $02
CODE_C2C533:
	rts			; RTS
CODE_C2C534:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C2C542,x)
	add.w	d3, d3
	lea	DATA_C2C542_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	jsr	CODE_C03A99			; JSL.l CODE_C03A99
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	rts			; RTS
CODE_C2C54A:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$00, d0			; LDA.b #$00
	; STA.b $12
	move.b	d0, $12(a5)
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $15
	move.b	d0, $15(a5)
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $0F
	move.b	d0, $0F(a5)
	move.b	#$3C, d0			; LDA.b #$3C
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$84, d0			; LDA.b #$84
	move.b	#$60, d1			; LDX.b #$60
	jsr	CODE_C008F4			; JSL.l CODE_C008F4
	move.b	#$23, d0			; LDA.b #$23
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	; REP.b #$20
	move.w	#$F800, d0			; LDA.w #$F800
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	clr.w	$18(a5)			; STZ.b $18
	move.w	#$B8A0, d0			; LDA.w #DATA_80B8A0
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.w	#$B89B, d0			; LDA.w #DATA_81B89B
	; STA.b $2C
	ror.w	#8, d0
	move.w	d0, $2C(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$10, d0			; LDA.b #$10
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$3E, d0			; LDA.b #$3E
	jsr	CODE_C03205			; JSL.l CODE_C03205
	rts			; RTS
CODE_C2C58C:
	jsr	CODE_C10270			; JSL.l CODE_C10270
	; LDA.b $32
	move.b	$32(a5), d0
	beq	CODE_C2C597
	subq.b	#1, $32(a5)			; DEC.b $32
	rts			; RTS
CODE_C2C597:
	jsr	CODE_C10301			; JSL.l CODE_C10301
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	beq	CODE_C2C5A5
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
CODE_C2C5A5:
	rts			; RTS
CODE_C2C5A6:
	; LDA.b $17
	move.b	$17(a5), d0
	bpl	CODE_C2C5C1
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$5B, d0			; LDA.b #$5B
	; STA.b $12
	move.b	d0, $12(a5)
	move.b	#$50, d0			; LDA.b #DATA_81CC50
	; STA.b $2C
	move.b	d0, $2C(a5)
	move.b	#$CC, d0			; LDA.b #DATA_81CC50>>8
	; STA.b $2D
	move.b	d0, $2D(a5)
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	rts			; RTS
CODE_C2C5C1:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	rts			; RTS
CODE_C2C5C6:
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	clr.b	$02(a5)			; STZ.b $02
	rts			; RTS
CODE_C2C5CD:
	; LDX.b $0B
	move.b	$0B(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C2C5DB,x)
	add.w	d3, d3
	lea	DATA_C2C5DB_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	jsr	CODE_C03A99			; JSL.l CODE_C03A99
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	rts			; RTS
CODE_C2C5E1:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C2C5E6,x)
	add.w	d3, d3
	lea	DATA_C2C5E6_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2C5EE:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$3C, d0			; LDA.b #$3C
	; STA.b $32
	move.b	d0, $32(a5)
	rts			; RTS
CODE_C2C5F7:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C2C60A
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$0B, d0			; LDA.b #$0B
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$08, d0			; LDA.b #$08
	jmp	CODE_C2CE1D
CODE_C2C60A:
	rts			; RTS
CODE_C2C60B:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	; LDA.w $00F2
	move.b	(W+$00F2).w, d0
	subq.b	#1, d0			; DEC
	bne	CODE_C2C61C
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	rts			; RTS
CODE_C2C61C:
	subq.b	#1, d0			; DEC
	bne	CODE_C2C627
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$90, d0			; LDA.b #$90
	; STA.b $32
	move.b	d0, $32(a5)
CODE_C2C627:
	rts			; RTS
CODE_C2C628:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C2C632
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $01
	move.b	d0, $01(a5)
	clr.b	$02(a5)			; STZ.b $02
CODE_C2C632:
	rts			; RTS
CODE_C2C633:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C2C638,x)
	add.w	d3, d3
	lea	DATA_C2C638_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2C642:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C2C659
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$0B, d0			; LDA.b #$0B
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$09, d0			; LDA.b #$09
	jsr	CODE_C2CE1D			; JSR.w CODE_C2CE1D
	move.b	#$1E, d0			; LDA.b #$1E
	; STA.b $32
	move.b	d0, $32(a5)
CODE_C2C659:
	rts			; RTS
CODE_C2C65A:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	; LDA.w $00F2
	move.b	(W+$00F2).w, d0
	subq.b	#1, d0			; DEC
	bne	CODE_C2C66B
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	rts			; RTS
CODE_C2C66B:
	subq.b	#1, d0			; DEC
	beq.s	CODE_C2C66C_sk
	jmp	CODE_C2C68D
CODE_C2C66C_sk:
	subq.b	#1, $32(a5)			; DEC.b $32
	beq.s	CODE_C2C670_sk
	jmp	CODE_C2C68D
CODE_C2C670_sk:
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$0B, d0			; LDA.b #$0B
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$0A, d1			; LDX.b #$0A
	; LDA.w $0BA4
	move.b	(W+$0BA4).w, d0
	andi.b	#$0F, d0			; AND.b #$0F
	cmpi.b	#$0F, d0			; CMP.b #$0F
	bne	CODE_C2C689
	move.b	#$0B, d1			; LDX.b #$0B
CODE_C2C689:
	move.b	d1, d0			; TXA
	jmp	CODE_C2CE1D
	even
DATA_C2C475_68k:
	dc.l	CODE_C2C47D
	dc.l	CODE_C2C534
	dc.l	CODE_C2C5CD
	dc.l	CODE_C2CC02
	even
DATA_C2C482_68k:
	dc.l	CODE_C2C488
	dc.l	CODE_C2C488
	dc.l	CODE_C2C488
	even
DATA_C2C48D_68k:
	dc.l	CODE_C2C495
	dc.l	CODE_C2C506
	dc.l	CODE_C2C516
	dc.l	CODE_C2C529
	even
DATA_C2C542_68k:
	dc.l	CODE_C2C54A
	dc.l	CODE_C2C58C
	dc.l	CODE_C2C5A6
	dc.l	CODE_C2C5C6
	even
DATA_C2C5DB_68k:
	dc.l	CODE_C2C5E1
	dc.l	CODE_C2C633
	dc.l	CODE_C2C6AA
	even
DATA_C2C5E6_68k:
	dc.l	CODE_C2C5EE
	dc.l	CODE_C2C5F7
	dc.l	CODE_C2C60B
	dc.l	CODE_C2C628
	even
DATA_C2C638_68k:
	dc.l	CODE_C2C5EE
	dc.l	CODE_C2C642
	dc.l	CODE_C2C65A
	dc.l	CODE_C2C68E
	dc.l	CODE_C2C628
