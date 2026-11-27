; ---------------------------------------------------------------------------
; unit753: Bank $C3 upper (shard c3b) object/stage routines. D = a5, DB = $80.
; ---------------------------------------------------------------------------

CODE_C3979B:
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	; STA.b $1C
	STW	d0, $1C(a5)
	; LDA.b $08
	LDW	$08(a5), d0
	; STA.b $1E
	STW	d0, $1E(a5)
	; LDA.w $1E15
	move.b	(W+$1E16).w, d0
	lsl.w	#8, d0
	move.b	(W+$1E15).w, d0
	tst.w	d0
	; STA.b $18
	STW	d0, $18(a5)
	; LDA.w $1E18
	LDW	(W+$1E18).w, d0
	; STA.b $02
	STW	d0, $02(a5)
	move.b	#$06, d0		; LDA.b #$06
	; STA.b $0F
	move.b	d0, $0F(a5)
	; LDA.l $7EFD37
	move.b	(WRAM7E+$7D37).l, d0
	; STA.b $15
	move.b	d0, $15(a5)
	; LDA.l $7EFE37
	move.b	(WRAM7E+$7E37).l, d0
	ori.b	#$20, d0		; ORA.b #$20
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$29, d0		; LDA.b #$29
	; STA.b $12
	move.b	d0, $12(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
	; LDA.b $0B
	move.b	$0B(a5), d0
	bne	CODE_C397D5		; BNE.b CODE_C397D5
	; STZ.b $1B
	clr.b	$1B(a5)
	move.b	#$01, d0		; LDA.b #$01
	bra	CODE_C397DB		; BRA.b CODE_C397DB
CODE_C397D5:
	move.b	#$80, d0		; LDA.b #$80
	; STA.b $1B
	move.b	d0, $1B(a5)
	move.b	#$00, d0		; LDA.b #$00
CODE_C397DB:
	; STA.b $1A
	move.b	d0, $1A(a5)
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	rts		; RTS

CODE_C397E2:
	; LDA.b $0B
	move.b	$0B(a5), d0
	bne	CODE_C397EA		; BNE.b CODE_C397EA
	; INC.b $1B
	addq.b	#1, $1B(a5)
	bra	CODE_C397EC		; BRA.b CODE_C397EC
CODE_C397EA:
	; DEC.b $1B
	subq.b	#1, $1B(a5)
CODE_C397EC:
	; LDA.w $1E15
	move.b	(W+$1E16).w, d0
	lsl.w	#8, d0
	move.b	(W+$1E15).w, d0
	tst.w	d0
	move.w	d0, d4		; PHA
	; SEC / SBC.b $18
	LDW	$18(a5), d3
	sub.w	d3, d0
	; CLC / ADC.b $1C
	LDW	$1C(a5), d3
	add.w	d3, d0
	; STA.b $1C
	STW	d0, $1C(a5)
	move.w	d4, d0		; PLA
	; STA.b $18
	STW	d0, $18(a5)
	; LDA.w $1E18
	LDW	(W+$1E18).w, d0
	move.w	d0, d4		; PHA
	; SEC / SBC.b $02
	LDW	$02(a5), d3
	sub.w	d3, d0
	; CLC / ADC.b $1E
	LDW	$1E(a5), d3
	add.w	d3, d0
	; STA.b $1E
	STW	d0, $1E(a5)
	move.w	d4, d0		; PLA
	; STA.b $02
	STW	d0, $02(a5)
	; LDA.b $1B
	move.b	$1B(a5), d0
	bne	CODE_C3981C		; BNE.b CODE_C3981C
	move.b	#$01, d0		; LDA.b #$01
	; STA.b $1A
	move.b	d0, $1A(a5)
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	bra	CODE_C39846		; BRA.b CODE_C39846
CODE_C3981C:
	; LDA.b $1A
	move.b	$1A(a5), d0
	beq	CODE_C39833		; BEQ.b CODE_C39833
	; LDA.b $17
	move.b	$17(a5), d0
	bpl	CODE_C39842		; BPL.b CODE_C39842
	; LDA.b $16
	move.b	$16(a5), d0
	subq.b	#1, d0		; DEC
	bne	CODE_C39842		; BNE.b CODE_C39842
	move.b	#$00, d0		; LDA.b #$00
	; STA.b $1A
	move.b	d0, $1A(a5)
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	bra	CODE_C3983C		; BRA.b CODE_C3983C
CODE_C39833:
	; BIT.b $17 / BVC.b CODE_C39842
	btst	#6, $17(a5)		; V = bit 6 of $17; BVC taken when clear (Z set)
	beq	CODE_C39842
	; LDA.b $16
	move.b	$16(a5), d0
	subq.b	#1, d0		; DEC
	bne	CODE_C39842		; BNE.b CODE_C39842
CODE_C3983C:
	; LDA.b $14
	move.b	$14(a5), d0
	eori.b	#$40, d0		; EOR.b #$40
	; STA.b $14
	move.b	d0, $14(a5)
CODE_C39842:
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
CODE_C39846:
	jsr	CODE_C3984A		; JSR.w CODE_C3984A
	rts		; RTS

CODE_C3994A:
	move.b	#$15, d0		; LDA.b #$15
	jsr	CODE_C302A5		; JSL.l CODE_C302A5
	; LDA.b $0B
	move.b	$0B(a5), d0
	bmi	CODE_C3998D		; BMI.b CODE_C3998D
	addi.b	#$05, d0		; ADC.b #$05
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	; STZ.w $0000
	clr.b	(W+$0000).w
	; STZ.w $0001
	clr.b	(W+$0001).w
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$01, d0		; AND.b #$01
	beq	CODE_C3996A		; BEQ.b CODE_C3996A
	; INC.w $0000
	addq.b	#1, (W+$0000).w
CODE_C3996A:
	; LDA.b $14
	move.b	$14(a5), d0
	andi.b	#$40, d0		; AND.b #$40
	bne	CODE_C39973		; BNE.b CODE_C39973
	; INC.w $0000
	addq.b	#1, (W+$0000).w
CODE_C39973:
	move.w	#$FF00, d2		; LDY.w #$FF00
	; LDA.w $0000
	LDW	(W+$0000).w, d0
	andi.w	#$0001, d0		; AND.w #$0001
	bne	CODE_C39983		; BNE.b CODE_C39983
	move.w	#$0100, d2		; LDY.w #$0100
CODE_C39983:
	move.w	d2, d0		; TYA
	; STA.b $18
	STW	d0, $18(a5)
	move.w	#$0200, d0		; LDA.w #$0200
	; STA.b $1A
	STW	d0, $1A(a5)
	bra	CODE_C3999A		; BRA.b CODE_C3999A
CODE_C3998D:
	move.b	#$06, d0		; LDA.b #$06
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$0C, d0		; LDA.b #$0C
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	jsr	CODE_C399DF		; JSR.w CODE_C399DF
CODE_C3999A:
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	rts		; RTS

CODE_C3999D:
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	; STA.w $0000
	STW	d0, (W+$0000).w
	; LDA.b $08
	LDW	$08(a5), d0
	addi.w	#$0010, d0		; ADC.w #$0010
	; STA.w $0002
	STW	d0, (W+$0002).w
	jsr	CODE_C106C4		; JSL.l CODE_C106C4
	andi.w	#$00FF, d0		; AND.w #$00FF
	beq	CODE_C399C1		; BEQ.b CODE_C399C1
	move.w	#$0200, d0		; LDA.w #$0200
	; STA.b $1A
	STW	d0, $1A(a5)
	move.b	#$04, d0		; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
CODE_C399C1:
	; LDA.b $1A
	LDW	$1A(a5), d0
	subi.w	#$0040, d0		; SBC.w #$0040
	; STA.b $1A
	STW	d0, $1A(a5)
	jsr	CODE_C102CD		; JSL.l CODE_C102CD
	rts		; RTS

CODE_C399D2:
	jsr	CODE_C399DF		; JSR.w CODE_C399DF
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	rts		; RTS

CODE_C39AAA:
	; INC.w $0BE8
	addq.b	#1, (W+$0BE8).w
	move.b	#$80, d0		; LDA.b #$80
	; STA.b $00
	move.b	d0, $00(a5)
	move.b	#$0F, d0		; LDA.b #$0F
	; STA.b $18
	move.b	d0, $18(a5)
	; LDA.l $7EFD3F
	move.b	(WRAM7E+$7D3F).l, d0
	; STA.b $15
	move.b	d0, $15(a5)
	; LDA.l $7EFE3F
	move.b	(WRAM7E+$7E3F).l, d0
	ori.b	#$30, d0		; ORA.b #$30
	; STA.b $14
	move.b	d0, $14(a5)
	; STZ.b $02
	clr.b	$02(a5)
	; STZ.b $0F
	clr.b	$0F(a5)
	move.b	#$31, d0		; LDA.b #$31
	; STA.b $12
	move.b	d0, $12(a5)
	move.b	#$00, d0		; LDA.b #$00
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	andi.w	#$FFF0, d0		; AND.w #$FFF0
	ori.w	#$0008, d0		; ORA.w #$0008
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.b $08
	LDW	$08(a5), d0
	andi.w	#$FFF0, d0		; AND.w #$FFF0
	ori.w	#$0002, d0		; ORA.w #$0002
	; STA.b $08
	STW	d0, $08(a5)
CODE_C39AEB:
	rts		; RTS
CODE_C39AEC:
	; LDA.b $16
	move.b	$16(a5), d0
	subq.b	#1, d0		; DEC
	bne	CODE_C39AEB		; BNE.b CODE_C39AEB
	; BIT.b $17 / BVC.b CODE_C39AEB
	btst	#6, $17(a5)		; V = bit 6 of $17; BVC taken when clear (Z set)
	beq	CODE_C39AEB
	; LDA.b $18
	LDW	$18(a5), d0
	andi.w	#$00FF, d0		; AND.w #$00FF
	bne	CODE_C39B01		; BNE.b CODE_C39B01
	jmp	CODE_C39BA0		; JMP.w CODE_C39BA0
CODE_C39B01:
	move.w	#$0001, d1		; LDX.w #$0001
	; STX.b $1A
	STW	d1, $1A(a5)
	move.w	#$FFFC, d1		; LDX.w #$FFFC
	; STX.w $0012
	STW	d1, (W+$0012).w
CODE_C39B0C:
	; INC.w $0012
	LDW	(W+$0012).w, d3
	addq.w	#1, d3
	STW	d3, (W+$0012).w
	; INC.w $0012
	LDW	(W+$0012).w, d3
	addq.w	#1, d3
	STW	d3, (W+$0012).w
	; INC.w $0012
	LDW	(W+$0012).w, d3
	addq.w	#1, d3
	STW	d3, (W+$0012).w
	; INC.w $0012
	LDW	(W+$0012).w, d3
	addq.w	#1, d3
	STW	d3, (W+$0012).w
	LDW	$1A(a5), d3		; ASL.b $1A (16-bit memory shift; carry reset by the LSR A below)
	lsl.w	#1, d3
	STW	d3, $1A(a5)
	lsr.w	#1, d0		; LSR
	bcc	CODE_C39B0C		; BCC.b CODE_C39B0C
	LDW	$1A(a5), d3		; LSR.b $1A (16-bit memory shift)
	lsr.w	#1, d3
	STW	d3, $1A(a5)
	; LDX.w $0012
	LDW	(W+$0012).w, d1
	; LDA.w DATA_80CD47,x
	lea	(DATA_80CD47).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; ADC.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	; STA.w $0000
	STW	d0, (W+$0000).w
	; LDA.w DATA_80CD47+$02,x
	lea	(DATA_80CD47+$02).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; ADC.b $08
	LDW	$08(a5), d3
	add.w	d3, d0
	; STA.w $0002
	STW	d0, (W+$0002).w
	jsr	CODE_C106C4		; JSL.l CODE_C106C4
	; STA.w $0006
	STW	d0, (W+$0006).w
	addq.w	#1, d2		; INY
	; STY.w $0004
	STW	d2, (W+$0004).w
	cmpi.w	#$000B, d0		; CMP.w #$000B
	beq	CODE_C39B6B		; BEQ.b CODE_C39B6B
	cmpi.w	#$000C, d0		; CMP.w #$000C
	bne	CODE_C39B9A		; BNE.b CODE_C39B9A
	cmpi.w	#$022F, d2		; CPY.w #$022F
	bne	CODE_C39B6B		; BNE.b CODE_C39B6B
	jsr	CODE_C1086D		; JSL.l CODE_C1086D
	bne	CODE_C39B6B		; BNE.b CODE_C39B6B
	; INC.w $0000,x
	lea	(W+$0000).w, a0
	move.b	1(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	addq.w	#1, d3
	lea	(W+$0000).w, a0
	move.b	d3, (a0,d1.w)
	ror.w	#8, d3
	move.b	d3, 1(a0,d1.w)
	ror.w	#8, d3
	move.w	#$0011, d0		; LDA.w #$0011
	; STA.w $000A,x
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	; LDA.w $0000
	LDW	(W+$0000).w, d0
	; STA.w $0005,x
	lea	(W+$0005).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	; LDA.w $0002
	LDW	(W+$0002).w, d0
	; STA.w $0008,x
	lea	(W+$0008).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
CODE_C39B6B:
	jsr	CODE_C1083B		; JSL.l CODE_C1083B
	bne	CODE_C39BA0		; BNE.b CODE_C39BA0
	; INC.w $0000,x
	lea	(W+$0000).w, a0
	move.b	1(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	addq.w	#1, d3
	lea	(W+$0000).w, a0
	move.b	d3, (a0,d1.w)
	ror.w	#8, d3
	move.b	d3, 1(a0,d1.w)
	ror.w	#8, d3
	move.w	#$0011, d0		; LDA.w #$0011
	; STA.w $000A,x
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	; STZ.w $0001,x
	lea	(W+$0001).w, a0
	clr.b	(a0,d1.w)
	clr.b	1(a0,d1.w)
	; LDA.w $0000
	LDW	(W+$0000).w, d0
	; STA.w $0005,x
	lea	(W+$0005).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	; LDA.w $0002
	LDW	(W+$0002).w, d0
	; STA.w $0008,x
	lea	(W+$0008).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	; LDA.w $0006
	LDW	(W+$0006).w, d0
	cmpi.w	#$000B, d0		; CMP.w #$000B
	bne	CODE_C39B96		; BNE.b CODE_C39B96
	; STZ.w $0004
	clr.w	(W+$0004).w
CODE_C39B96:
	jsr	CODE_C02CB5		; JSL.l CODE_C02CB5
CODE_C39B9A:
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	; LDA.b $1A
	move.b	$1A(a5), d0
	; TRB.b $18 : $18 &= ~A  (Z unused)
	move.b	d0, d3
	not.b	d3
	and.b	d3, $18(a5)
CODE_C39BA0:
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	; LDA.w $0B7D
	move.b	(W+$0B7D).w, d0
	cmpi.b	#$08, d0		; CMP.b #$08
	beq	CODE_C39BAD		; BEQ.b CODE_C39BAD
	; LDA.b $18
	move.b	$18(a5), d0
	bne	CODE_C39BB7		; BNE.b CODE_C39BB7
CODE_C39BAD:
	move.b	#$04, d0		; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$01, d0		; LDA.b #$01
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
CODE_C39BB7:
	rts		; RTS

CODE_C39BB8:
	; LDA.b $16
	move.b	$16(a5), d0
	subq.b	#1, d0		; DEC
	bne	CODE_C39BC8		; BNE.b CODE_C39BC8
	; BIT.b $17
	tst.b	$17(a5)		; BIT.b $17: N = bit 7
	bpl	CODE_C39BC8		; BPL.b CODE_C39BC8
	; DEC.w $0BE8
	subq.b	#1, (W+$0BE8).w
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
CODE_C39BC8:
	rts		; RTS

CODE_C39BD4:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C39BD9,x)
	add.w	d3, d3
	lea	DATA_C39BD9_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C39C54:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C39C59,x)
	add.w	d3, d3
	lea	DATA_C39C59_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C39CB4:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C39CB9,x)
	add.w	d3, d3
	lea	DATA_C39CB9_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3A0A7:
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$04, d0		; LDA.b #$04
	; STA.b $0F
	move.b	d0, $0F(a5)
	; LDA.l $7EFD4C
	move.b	(WRAM7E+$7D4C).l, d0
	; STA.b $15
	move.b	d0, $15(a5)
	; LDA.b $14
	move.b	$14(a5), d0
	andi.b	#$40, d0		; AND.b #$40
	; STA.w $0000
	move.b	d0, (W+$0000).w
	; LDA.l $7EFE4C
	move.b	(WRAM7E+$7E4C).l, d0
	andi.b	#$F1, d0		; AND.b #$F1
	ori.b	#$28, d0		; ORA.b #$28
	; ORA.w $0000
	or.b	(W+$0000).w, d0
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$46, d0		; LDA.b #$46
	; STA.b $12
	move.b	d0, $12(a5)
	move.b	#$0E, d0		; LDA.b #$0E
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	move.b	#$04, d0		; LDA.b #$04
	; STA.b $1F
	move.b	d0, $1F(a5)
CODE_C3A0D7:
	; LDX.b $0C
	LDW	$0C(a5), d1
	; LDA.w $0005,x
	lea	(W+$0005).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.w $0008,x
	lea	(W+$0008).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.b $08
	STW	d0, $08(a5)
	; LDA.w $0002,x
	lea	(W+$0002).w, a0
	move.b	(a0,d1.w), d0
	cmpi.b	#$16, d0		; CMP.b #$16
	move	sr, d7		; SEP #$10 before branch: keep flags
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	move	d7, ccr
	beq	CODE_C3A0F5		; BEQ.b CODE_C3A0F5
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS
CODE_C3A0F5:
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	andi.b	#$07, d0		; AND.b #$07
	cmpi.b	#$07, d0		; CMP.b #$07
	beq	CODE_C3A11E		; BEQ.b CODE_C3A11E
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	move.b	#$0E, d0		; LDA.b #$0E
	; TRB.b $14 : $14 &= ~A  (Z unused)
	move.b	d0, d3
	not.b	d3
	and.b	d3, $14(a5)
	; LDA.b $1F
	move.b	$1F(a5), d0
	addq.b	#1, d0		; INC
	andi.b	#$07, d0		; AND.b #$07
	; STA.b $1F
	move.b	d0, $1F(a5)
	andi.b	#$04, d0		; AND.b #$04
	beq	CODE_C3A11A		; BEQ.b CODE_C3A11A
	; LDA.b $1F
	move.b	$1F(a5), d0
	lsl.b	#1, d0		; ASL
	bra	CODE_C3A11C		; BRA.b CODE_C3A11C
CODE_C3A11A:
	move.b	#$08, d0		; LDA.b #$08
CODE_C3A11C:
	; TSB.b $14
	or.b	d0, $14(a5)		; TSB (Z flag not preserved)
CODE_C3A11E:
	rts		; RTS

DATA_C39BD9_68k:
	dc.l	CODE_C39BDD
	dc.l	CODE_C39BE9

DATA_C39C59_68k:
	dc.l	CODE_C39C5D
	dc.l	CODE_C39C9E

DATA_C39CB9_68k:
	dc.l	CODE_C39CBD
	dc.l	CODE_C39CF4
