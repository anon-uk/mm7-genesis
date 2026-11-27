; ---------------------------------------------------------------------------
; unit609: Bank $C2 routines CODE_C2F470 .. CODE_C2F661 (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit609.notes.md.
; ---------------------------------------------------------------------------

CODE_C2F470:
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	move.b	#$17, d0			; LDA.b #$17
	; STA.w $00BA
	move.b	d0, (W+$00BA).w
	rts			; RTS
CODE_C2F47A:
	move.b	#$02, d0			; LDA.b #$02
	; STA.w $1E11
	move.b	d0, (W+$1E11).w
	clr.b	(W+$1E12).w			; STZ.w $1E12
	jsr	CODE_C025C2			; JSL.l CODE_C025C2
	; REP.b #$10
	; LDX.b $2C
	move.w	$2C(a5), d1
	ror.w	#8, d1
	move.b	#$02, d0			; LDA.b #$02
	; STA.w $0002,x
	lea	(W).w, a0
	move.b	d0, $02(a0,d1.w)
	move.b	#$FF, d0			; LDA.b #$FF
	; STA.w $0003,x
	move.b	d0, $03(a0,d1.w)
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.b	#$10, d0			; LDA.b #$10
	; TRB.w $0C14
	move.b	d0, d5
	not.b	d5
	and.b	d5, (W+$0C14).w
	move.b	#$2C, d0			; LDA.b #$2C
	jsr	CODE_C03205			; JSL.l CODE_C03205
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
	rts			; RTS
CODE_C2F4A8:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C2F4C5
	clr.b	$1C(a5)			; STZ.b $1C
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$02, d0			; LDA.b #$02
	jsr	CODE_C107BF			; JSL.l CODE_C107BF
	; LDA.b $0B
	move.b	$0B(a5), d0
	bne	CODE_C2F4C3
	move.b	#$05, d0			; LDA.b #$05
	; STA.w $1DFB
	move.b	d0, (W+$1DFB).w
	bra	CODE_C2F517
CODE_C2F4C3:
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C2F4C5:
	; REP.b #$20
	; LDA.w $0C05
	move.b	(W+$0C06).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	cmpi.w	#$0618, d0			; CMP.w #$0618
	bhs	CODE_C2F4D5
	move.w	#$0618, d0			; LDA.w #$0618
	; STA.w $0C05
	move.b	d0, (W+$0C05).w
	ror.w	#8, d0
	move.b	d0, (W+$0C06).w
	ror.w	#8, d0
CODE_C2F4D5:
	; SEP.b #$20
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C2F51B
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $32
	move.b	d0, $32(a5)
	; LDA.b $1C
	move.b	$1C(a5), d0
	clr.b	(W+$0000).w			; STZ.w $0000
	jsr	CODE_C2F6AB			; JSR.w CODE_C2F6AB
	clr.b	(W+$0001).w			; STZ.w $0001
	move.b	#$10, d0			; LDA.b #$10
	; STA.w $0000
	move.b	d0, (W+$0000).w
	; LDA.b $1C
	move.b	$1C(a5), d0
	jsr	CODE_C2F6AB			; JSR.w CODE_C2F6AB
	; REP.b #$30
	; CLC
	; LDA.b $3A
	move.w	$3A(a5), d0
	ror.w	#8, d0
	; LDX.b $05
	move.b	$06(a5), d1
	lsl.w	#8, d1
	move.b	$05(a5), d1
	; STX.b $3A
	ror.w	#8, d1
	move.w	d1, $3A(a5)
	ror.w	#8, d1
	addi.w	#$FFF0, d0			; ADC.w #$FFF0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.b $3C
	move.w	$3C(a5), d0
	ror.w	#8, d0
	; LDX.b $08
	move.w	$08(a5), d1
	ror.w	#8, d1
	; STX.b $3C
	ror.w	#8, d1
	move.w	d1, $3C(a5)
	ror.w	#8, d1
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jsr	CODE_C10165			; JSL.l CODE_C10165
	addq.b	#1, $1C(a5)			; INC.b $1C
	; LDA.b $1C
	move.b	$1C(a5), d0
	cmpi.b	#$07, d0			; CMP.b #$07
	bne	CODE_C2F51B
CODE_C2F517:
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
CODE_C2F51B:
	rts			; RTS
CODE_C2F51C:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C2F522,x)
	add.w	d3, d3
	lea	DATA_C2F522_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	rts			; RTS
CODE_C2F526:
	; REP.b #$30
	; LDX.b $2C
	move.w	$2C(a5), d1
	ror.w	#8, d1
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
	; SEP.b #$20
	; LDA.w $0001,x
	move.b	$01(a0,d1.w), d0
	; STA.b $1C
	move.b	d0, $1C(a5)
	; LDA.w $0035,x
	move.b	$35(a0,d1.w), d0
	; STA.b $35
	move.b	d0, $35(a5)
	; SEP.b #$10 (does not touch the flags: keep N/Z of the LDA across the masking)
	move	sr, d7
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move	d7, ccr
	bpl	CODE_C2F547
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
	bra	CODE_C2F553
CODE_C2F547:
	; LDA.b $35
	move.b	$35(a5), d0
	beq	CODE_C2F553
	subq.b	#1, d0			; DEC
	jsr	CODE_C2F589			; JSR.w CODE_C2F589
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
CODE_C2F553:
	; LDA.b $1C
	move.b	$1C(a5), d0
	cmpi.b	#$02, d0			; CMP.b #$02
	beq	CODE_C2F561
	jsr	CODE_C3054F			; JSL.l CODE_C3054F
	jsr	CODE_C30450			; JSL.l CODE_C30450
CODE_C2F561:
	jsr	CODE_C03C72			; JSL.l CODE_C03C72
	rts			; RTS
CODE_C2F566:
	; REP.b #$30
	; LDX.b $2C
	move.w	$2C(a5), d1
	ror.w	#8, d1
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
	; SEP.b #$20
	; LDA.w $000E,x
	move.b	$0E(a0,d1.w), d0
	ror.w	#8, d0			; XBA
	; LDA.b $03
	move.b	$03(a5), d0
	; SEP.b #$10 (does not touch the flags: keep N/Z of the LDA across the masking)
	move	sr, d7
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move	d7, ccr
	bpl	CODE_C2F580
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
	rts			; RTS
CODE_C2F580:
	ror.w	#8, d0			; XBA
	move.b	d0, d1			; TAX
	beq	CODE_C2F588
	jsr	CODE_C03C72			; JSL.l CODE_C03C72
CODE_C2F588:
	rts			; RTS
CODE_C2F589:
	; CMP.b $33
	cmp.b	$33(a5), d0
	beq	CODE_C2F593
	; STA.b $33
	move.b	d0, $33(a5)
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
CODE_C2F593:
	rts			; RTS
CODE_C2F594:
	; REP.b #$10
	jsr	CODE_C10889			; JSL.l CODE_C10889
	bne	CODE_C2F5BB
	; STX.b $2C
	ror.w	#8, d1
	move.w	d1, $2C(a5)
	ror.w	#8, d1
	lea	(W).w, a0
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	move.b	#$41, d0			; LDA.b #$41
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	move.b	#$80, d0			; LDA.b #$80
	; STA.w $000B,x
	move.b	d0, $0B(a0,d1.w)
	; REP.b #$20
	move.w	a5, d0			; TDC
	subi.w	#$8000, d0
	; STA.w $002C,x
	move.b	d0, $2C(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $2D(a0,d1.w)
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
CODE_C2F5BB:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C2F5BE:
	; AND.w $00D2
	and.b	(W+$00D2).w, d0
	bne	CODE_C2F5EE
	; REP.b #$10
	jsr	CODE_C1083B			; JSL.l CODE_C1083B
	bne	CODE_C2F5EE
	lea	(W).w, a0
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	move.b	#$10, d0			; LDA.b #$10
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	move.b	#$B6, d0			; LDA.b #$B6
	; STA.w $000B,x
	move.b	d0, $0B(a0,d1.w)
	clr.b	$14(a0,d1.w)			; STZ.w $0014,x
	; REP.b #$20
	move.w	#$FFD9, d0			; LDA.w #$FFD9
	; ADC.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	; STA.w $0005,x
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	; CLC
	move.w	#$FFCA, d0			; LDA.w #$FFCA
	; ADC.b $08
	move.w	$08(a5), d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.w $0008,x
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
CODE_C2F5EE:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C2F5F1:
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	andi.b	#$07, d0			; AND.b #$07
	bne	CODE_C2F603
	; REP.b #$20
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	eori.w	#$0002, d0			; EOR.w #$0002
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$20
CODE_C2F603:
	move.b	#$02, d0			; LDA.b #$02
	move.b	#$02, d1			; LDX.b #$02
	jsr	CODE_C0265B			; JSL.l CODE_C0265B
	rts			; RTS
CODE_C2F60C:
	; REP.b #$10
	move.w	#$1A00, d1			; LDX.w #$1A00
CODE_C2F611:
	; REP.b #$20
	; CLC
	move.w	d1, d0			; TXA
	addi.w	#$0040, d0			; ADC.w #$0040
	move.w	d0, d1			; TAX
	cmpi.w	#$1DC0, d0			; CMP.w #$1DC0
	; SEP.b #$20
	bhs	CODE_C2F661
	; LDA.w $0000,x
	lea	(W).w, a0
	move.b	$00(a0,d1.w), d0
	beq	CODE_C2F611
	; LDA.w $0014,x
	move.b	$14(a0,d1.w), d0
	ori.b	#$30, d0			; ORA.b #$30
	; STA.w $0014,x
	move.b	d0, $14(a0,d1.w)
	; LDA.w $000A,x
	move.b	$0A(a0,d1.w), d0
	cmpi.b	#$09, d0			; CMP.b #$09
	bne	CODE_C2F611
	; LDA.w $0001,x
	move.b	$01(a0,d1.w), d0
	cmpi.b	#$04, d0			; CMP.b #$04
	beq	CODE_C2F611
	; REP.b #$20
	; LDA.w $0005,x
	move.b	$06(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$05(a0,d1.w), d0
	; SEC
	; SBC.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	sub.w	d3, d0
	bpl	CODE_C2F64F
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
	cmpi.w	#$0040, d0			; CMP.w #$0040
	blo	CODE_C2F654
	bra	CODE_C2F611
CODE_C2F64F:
	cmpi.w	#$0020, d0			; CMP.w #$0020
	bhs	CODE_C2F611
CODE_C2F654:
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; SEC
	subi.w	#$0004, d0			; SBC.w #$0004
	; SEP.b #$20
	move.b	#$04, d0			; LDA.b #$04
	; STA.w $0001,x
	lea	(W).w, a0
	move.b	d0, $01(a0,d1.w)
CODE_C2F661:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
	even
DATA_C2F522_68k:
	dc.l	CODE_C2F526
	dc.l	CODE_C2F566
