; ---------------------------------------------------------------------------
; unit157: Rush object dispatcher, teleport-in landing check, and state tick
; (CODE_C14398..CODE_C14697). D = $0C80 (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C14398:
	move.b	$05(a5), $1F(a5)		; REP #$20 : LDA $05 : STA $1F
	move.b	$06(a5), $20(a5)
	move.b	$08(a5), $21(a5)		; LDA $08 : STA $21
	move.b	$09(a5), $22(a5)
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01 : JMP (DATA_C143A9,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C143A9_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C143A9_68k:
	dc.l	CODE_C143B1
	dc.l	CODE_C14672
	dc.l	CODE_C145B7
	dc.l	CODE_C14630

CODE_C143B1:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02 : JSR (DATA_C143BF,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C143BF_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

DATA_C143BF_68k:
	dc.l	CODE_C143C7
	dc.l	CODE_C14557
	dc.l	CODE_C14586
	dc.l	CODE_C145A6

CODE_C143C7:
	move.b	#$02, $02(a5)
	clr.b	$12(a5)
	clr.b	$30(a5)
	clr.b	$0C(a5)
	clr.b	$0D(a5)
	move.b	#$3E, d0
	jsr	CODE_C03205
	jsr	CODE_C14C84
	move.b	#$20, $15(a5)
	move.b	#$02, $0F(a5)
	ori.b	#$04, $14(a5)			; LDA #$04 : TSB $14
	move.b	#$23, d0
	jsr	CODE_C03C3C
	clr.b	$38(a5)
	move.w	#$FFE0, d0			; BIT $0C14 : REP #$21 : LDA #$FFE0
	btst	#6, (W+$0C14).w			; BVC CODE_C14400
	beq.s	CODE_C14400
	neg.w	d0				; EOR #$FFFF : INC
CODE_C14400:
	move.b	(W+$0C06).w, d3			; ADC $0C05 (C=0 from REP #$21)
	lsl.w	#8, d3
	move.b	(W+$0C05).w, d3
	add.w	d3, d0
	move.b	d0, $05(a5)			; STA $05
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, $06(a5)
	; SEP #$20
	move.b	$0B(a5), d0			; LDA $0B : LSR : TAX
	lsr.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80A3D6).l, a0
	move.b	(a0,d1.w), d0
	beq.s	CODE_C14415
	jsr	CODE_C14E34
	bra.s	CODE_C14418
CODE_C14415:
	jsr	CODE_C14E20
CODE_C14418:
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	; REP #$21 (A16, C=0)
	lea	(DATA_80A34A).l, a0		; LDA DATA_80A34A,x : STA $23
	move.b	(a0,d1.w), $23(a5)
	move.b	1(a0,d1.w), $24(a5)
	LDW	(W+$1DC8).w, d0			; LDA $1DC8 : SBC #$0017 (C=0 => -$18)
	subi.w	#$0018, d0
	move.b	d0, $08(a5)			; STA $08
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, $09(a5)
	move.b	#$00, $1A(a5)			; LDA #$F800 : STA $1A
	move.b	#$F8, $1B(a5)
	move.b	#$9B, $2C(a5)			; LDA #DATA_81B89B ($B89B) : STA $2C
	move.b	#$B8, $2D(a5)
	LDW	(W+$0BFC).w, d0			; LDA $0BFC : BNE CODE_C14446
	bne.s	CODE_C14446
	move.w	#$0009, d0			; LDA #$0009 : STA $36
	STW	d0, $36(a5)
CODE_C1443D:
	bsr.w	CODE_C144C2
	bne.s	CODE_C1444E
CODE_C14442:
	LDW	$36(a5), d0			; DEC $36
	subq.w	#1, d0
	STW	d0, $36(a5)
	bne.s	CODE_C1443D
CODE_C14446:
	move.w	#$FFFF, d0			; LDA #$FFFF : STA $36
	STW	d0, $36(a5)
	rts

CODE_C1444E:
	move.w	#$0010, d0
	bsr.w	CODE_C144B7
	bne.s	CODE_C14442
	move.w	#$0020, d0
	bsr.w	CODE_C144B7
	bne.s	CODE_C14442
	move.w	#$0030, d0
	bsr.w	CODE_C144B7
	bne.s	CODE_C14442
	; REP #$10 : LDX $23
	move.b	$24(a5), d1
	lsl.w	#8, d1
	move.b	$23(a5), d1
	lea	(SNESROM).l, a1
	moveq	#0, d3
	move.w	d1, d3
	adda.l	d3, a1
	moveq	#0, d0				; LDA $0007,x : CLC : ADC $0005,x : AND #$00FF
	move.b	7(a1), d0
	add.b	5(a1), d0
	neg.w	d0				; EOR #$FFFF : INC
	STW	d0, (W+$000E).w
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	LDW	$34(a5), d0			; LDA $34 : AND #$FFF0 : CLC : ADC $000E : STA $36
	andi.w	#$FFF0, d0
	LDW	(W+$000E).w, d3
	add.w	d3, d0
	STW	d0, $36(a5)
	move.b	$06(a5), d4			; LDA $05 : BMI CODE_C14446
	lsl.w	#8, d4
	move.b	$05(a5), d4
	tst.w	d4
	bmi	CODE_C14446
	move.b	(W+$1DC6).w, d0			; LDA $1DC5 : CLC : ADC #$0008
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	addq.w	#8, d0
	cmp.w	d4, d0				; CMP $05 : BCS CODE_C14446
	bhs	CODE_C14446
	addi.w	#$00F0, d0			; ADC #$00F0 (C=0)
	cmp.w	d4, d0				; CMP $05 : BCC CODE_C14446
	blo	CODE_C14446
	LDW	$36(a5), d4			; LDA $36 : BMI CODE_C14446
	tst.w	d4
	bmi	CODE_C14446
	LDW	(W+$1DC8).w, d0			; LDA $1DC8 : CLC : ADC #$0010
	addi.w	#$0010, d0
	cmp.w	d4, d0				; CMP $36 : BCS CODE_C14446
	bhs	CODE_C14446
	addi.w	#$00C0, d0			; ADC #$00C0 (C=0)
	cmp.w	d4, d0				; CMP $36 : BCC CODE_C14446
	blo	CODE_C14446
	rts

CODE_C144B7:
	STW	d0, (W+$0000).w			; STA $0000
	LDW	$34(a5), d0			; LDA $34 : SEC : SBC $0000
	LDW	(W+$0000).w, d3
	sub.w	d3, d0
	bra.s	CODE_C144CF

CODE_C144C2:
	LDW	$36(a5), d0			; LDA $36 : ASL : TAX (X8)
	add.w	d0, d0
	moveq	#0, d1
	move.b	d0, d1
	LDW	(W+$0C08).w, d0			; LDA $0C08 : CLC : ADC DATA_80A36B,x
	lea	(DATA_80A36B).l, a0
	move.b	1(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	add.w	d3, d0
	STW	d0, $34(a5)
CODE_C144CF:
	STW	d0, (W+$0008).w			; STA $0008
	clr.w	(W+$0006).w			; STZ $0006
	; REP #$11 (X16, C=0)
	move.b	$24(a5), d1			; LDX $23
	lsl.w	#8, d1
	move.b	$23(a5), d1
	lea	(SNESROM).l, a1
	moveq	#0, d3
	move.w	d1, d3
	adda.l	d3, a1
	move.b	5(a1), d0			; LDA $0004,x
	lsl.w	#8, d0
	move.b	4(a1), d0
	btst	#6, $14(a5)			; BIT $13 (16-bit V = bit 6 of $14)
	beq.s	CODE_C144E4
	eori.w	#$00FF, d0			; EOR #$00FF : INC
	addq.w	#1, d0
CODE_C144E4:
	STW	d0, (W+$000E).w			; STA $000E
	add.b	6(a1), d0			; CLC : ADC $0006,x : AND #$00FF : sext
	ext.w	d0
CODE_C144F6:
	STW	d0, (W+$000C).w			; STA $000C
	LDW	(W+$000E).w, d0			; LDA $000E : SEC : SBC $0006,x : AND #$00FF : sext
	sub.b	6(a1), d0
	ext.w	d0
CODE_C1450B:
	STW	d0, (W+$000E).w			; STA $000E
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	$06(a5), d0			; LDA $05 : CLC : ADC $000C : STA $0000
	lsl.w	#8, d0
	move.b	$05(a5), d0
	LDW	(W+$000C).w, d3
	add.w	d3, d0
	STW	d0, (W+$0000).w
	move.w	(W+$0008).w, (W+$0002).w	; LDA $0008 : STA $0002 (raw LE copy)
	bsr.s	CODE_C1454F
	LDW	(W+$0006).w, d3			; ROL $0006 (X = SNES carry from C1454F)
	roxl.w	#1, d3
	STW	d3, (W+$0006).w
	move.b	$05(a5), (W+$0000).w		; LDA $05 : STA $0000
	move.b	$06(a5), (W+$0001).w
	move.w	(W+$0008).w, (W+$0002).w	; LDA $0008 : STA $0002
	bsr.s	CODE_C1454F
	LDW	(W+$0006).w, d3			; ROL $0006
	roxl.w	#1, d3
	STW	d3, (W+$0006).w
	move.b	$06(a5), d0			; LDA $05 : CLC : ADC $000E : STA $0000
	lsl.w	#8, d0
	move.b	$05(a5), d0
	LDW	(W+$000E).w, d3
	add.w	d3, d0
	STW	d0, (W+$0000).w
	move.w	(W+$0008).w, (W+$0002).w	; LDA $0008 : STA $0002
	bsr.s	CODE_C1454F
	LDW	(W+$0006).w, d3			; ROL $0006
	roxl.w	#1, d3
	STW	d3, (W+$0006).w
	move.w	d3, d0				; LDA $0006 (sets N, Z)
	rts

CODE_C1454F:
	jsr	CODE_C106C4
	cmpi.w	#$0030, d0			; CMP #$0030 (return SNES carry in C & X)
	bhs.s	CODE_C1454F_c1
	andi	#$EE, ccr
	rts
CODE_C1454F_c1:
	ori	#$11, ccr
	rts

CODE_C14557:
	jsr	CODE_C10270
	; REP #$21 (A16, C=0)
	move.b	$09(a5), d0			; LDA $08 : SBC #$00FF (C=0 => -$0100)
	lsl.w	#8, d0
	move.b	$08(a5), d0
	subi.w	#$0100, d0
	bmi.s	CODE_C14570
	LDW	(W+$1DC8).w, d3			; CMP $1DC8 : BCC CODE_C14570
	cmp.w	d3, d0
	blo.s	CODE_C14570
	jsr	CODE_C108EF
	rts

CODE_C14570:
	move.b	$09(a5), d0			; LDA $08 : CMP $36 : BCC CODE_C14583
	lsl.w	#8, d0
	move.b	$08(a5), d0
	LDW	$36(a5), d3
	cmp.w	d3, d0
	blo.s	CODE_C14583
	move.w	d3, d0				; LDA $36 : DEC : STA $08
	subq.w	#1, d0
	move.b	d0, $08(a5)
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, $09(a5)
	move.b	#$04, $02(a5)			; SEP #$20 : LDA #$04 : STA $02
CODE_C14583:
	rts

CODE_C14586:
	move.b	$17(a5), d0
	bpl.s	CODE_C145A1
	move.b	#$06, $02(a5)
	move.b	#$3A, $12(a5)
	move.b	#$76, $2C(a5)			; #DATA_81C176 low
	move.b	#$C1, $2D(a5)			; #DATA_81C176 high
	move.b	#$13, d0
	jsr	CODE_C03C3C
	rts

CODE_C145A1:
	jsr	CODE_C03C17
	rts

CODE_C145A6:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bpl.s	CODE_C145B6
	move.b	#$02, $01(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
CODE_C145B6:
	rts

CODE_C14672:
	move.b	$13(a5), d0
	moveq	#$46, d1
	cmpi.b	#$0A, d0
	beq.s	CODE_C1468C
	moveq	#$60, d1
	cmpi.b	#$22, d0
	beq.s	CODE_C1468C
	moveq	#$58, d1
	cmpi.b	#$1C, d0
	beq.s	CODE_C1468C
	moveq	#$59, d1
	cmpi.b	#$1B, d0
	bne.s	CODE_C14697
CODE_C1468C:
	move.b	$17(a5), d0
	andi.b	#$7F, d0
	beq.s	CODE_C14697
	move.b	d1, d0				; TXA
	jsr	CODE_C03205
CODE_C14697:
	move.b	$30(a5), d0
	bne.s	CODE_C14697_nz
	jmp	CODE_C146A4
CODE_C14697_nz:
	move.b	#$06, $01(a5)
	clr.b	$02(a5)
	jmp	CODE_C14630
