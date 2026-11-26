; ---------------------------------------------------------------------------
; unit831: Bank $D8 object code CODE_D8B13E..CODE_D8B9DE (round-2 stubs)
; D = object slot (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_D8B13E:
	addq.b	#1, $2F(a5)
	move.b	$3A(a5), d0
	bne	CODE_D8B15A
	btst	#7, $17(a5)			; BIT $17 : BPL
	beq	CODE_D8B155
	move.b	$16(a5), d0
	subq.b	#1, d0				; DEC
	bne	CODE_D8B155
	addq.b	#1, $3A(a5)
	move.b	#$08, d0
	move.b	d0, $1B(a5)
	clr.b	$1A(a5)
CODE_D8B155:
	move.b	#$0F, d0
CODE_D8B157:
	jmp	CODE_D8B9C1

CODE_D8B15A:
	move.b	$0E(a5), d0
	bne	CODE_D8B18C
	move.b	$0B(a5), d0
	beq	CODE_D8B16C
	move.b	#$00, d0
	move.b	d0, (W+$1DFA).w
	move.b	#$07, d0
	move.b	d0, (W+$1DFB).w
CODE_D8B16C:
	moveq	#$20, d1			; LDX #$20
	move.b	(W+$0B73).w, d0
	cmpi.b	#$0B, d0
	bne	CODE_D8B177
	moveq	#$21, d1
CODE_D8B177:
	jsr	CODE_C30339
	jsr	CODE_C30EE7
	jsr	CODE_C108EF
	clr.b	(W+$0BD0).w
	clr.b	(W+$0BCA).w
	addq.l	#4, sp				; PLA : PLA (drop caller's return address) : RTL
	rts

CODE_D8B18C:
	jsr	CODE_C10270
	move.b	#$0D, d0
	bra	CODE_D8B157

CODE_D8B194:
	addq.b	#1, $2F(a5)
	move.b	(W+$00F2).w, d0
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8B1A1_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8B1A1,x)
	jmp	CODE_D8B9C1

DATA_D8B1A1_68k:
	dc.l	CODE_D8B1BB
	dc.l	CODE_D8AE50
	dc.l	CODE_D8AE69
	dc.l	CODE_D8B1C6
	dc.l	CODE_D8B1C3
	dc.l	CODE_D8B1F3
	dc.l	CODE_D8B201
	dc.l	CODE_D8B24A
	dc.l	CODE_D8B2CD
	dc.l	CODE_D8B31C
	dc.l	CODE_D8B378
	dc.l	CODE_D8B3A1
	dc.l	CODE_D8B3C6

CODE_D8B3DF:
	jsr	CODE_C102A9
	jsr	CODE_C32F77
	btst	#7, $1B(a5)			; REP #$30 : BIT $1A (N = bit 15) : BMI
	bne	CODE_D8B3FC
	LDW	$08(a5), d0
	LDW	(W+$0C08).w, d3
	sub.w	d3, d0				; SEC : SBC.w $0C08
	bpl	CODE_D8B447
	ori.b	#$2C, $1C(a5)			; LDA #$002C : TSB $1C (word TSB, high byte of A = 0)
	bra	CODE_D8B447

CODE_D8B3FC:
	LDW	(W+$0C08).w, d0
	LDW	$08(a5), d3
	cmp.w	d3, d0				; CMP $08 : BCS
	bhs	CODE_D8B447
	move.w	#$08A8, d0
	cmp.w	d3, d0				; CMP $08 : BCS
	bhs	CODE_D8B40C
	STW	d0, $08(a5)
CODE_D8B40C:
	jsr	CODE_C30163			; PHP / PLP around it: flags dead afterwards
	move.w	#$0040, d0
	btst	#6, $14(a5)			; BIT $13 (A16: V = bit 6 of $14) : BVS
	bne	CODE_D8B41C
	move.w	#$FFC0, d0
CODE_D8B41C:
	move.b	d0, $1D(a5)			; STA.b $1D (odd address)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0
	move.b	#$18, d0			; SEP #$20
	move.b	d0, $01(a5)
	move.b	#$47, d0
	jsr	CODE_C031DA
	clr.b	$30(a5)
	move.b	#$FF, d0
	move.b	d0, $29(a5)
	jsr	CODE_C1083B
	bne	CODE_D8B447
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	#$37, d0
	move.b	d0, $0A(a0,d1.w)
	clr.b	1(a0,d1.w)
	move.w	a5, d0				; REP #$20 : TDC
	subi.w	#$8000, d0
	move.b	d0, 2(a0,d1.w)			; STA.w $0002,x
	ror.w	#8, d0
	move.b	d0, 3(a0,d1.w)
	ror.w	#8, d0
CODE_D8B447:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$0BEA).w, d0
	beq	CODE_D8B458
	move.b	#$27, d0
	btst	#7, $1B(a5)			; BIT $1B : BPL
	beq	CODE_D8B460
	move.b	#$29, d0
	bra	CODE_D8B460

CODE_D8B458:
	move.b	#$26, d0
	btst	#7, $1B(a5)			; BIT $1B : BPL
	beq	CODE_D8B460
	move.b	#$28, d0
CODE_D8B460:
	jmp	CODE_D8B9C1

CODE_D8B463:
	subq.b	#1, (W+$0BE8).w
	bne	CODE_D8B47D
	move.w	#$0300, d0			; REP #$20
	STW	d0, $1A(a5)
	clr.w	$18(a5)
	clr.b	$1D(a5)				; STZ.b $1D (16-bit, odd)
	clr.b	$1E(a5)
	addq.b	#1, $37(a5)			; SEP #$20
	clr.b	$1C(a5)
	move.b	#$14, d0
	move.b	d0, $01(a5)
CODE_D8B47D:
	move.b	#$2C, d0
	moveq	#0, d1
	move.b	(W+$0BEA).w, d1			; LDX.w $0BEA
	bne	CODE_D8B486
	move.b	#$2B, d0
CODE_D8B486:
	jmp	CODE_D8B9C1

; -- CODE_D8B489 (A16 X16) ------------------------------------------------------
CODE_D8B489:
	LDW	$08(a5), d0
	cmpi.w	#$08A0, d0
	blo	CODE_D8B4B9
	LDW	(W+$00D2).w, d0
	andi.w	#$0003, d0
	bne	CODE_D8B4B9
	jsr	CODE_C1083B
	bne	CODE_D8B4B9
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x (16-bit INC; slot flag was 0, no carry)
	bcc	CODE_D8B489_nc
	addq.b	#1, 1(a0,d1.w)
CODE_D8B489_nc:
	clr.b	$14(a0,d1.w)			; STZ.w $0014,x (16-bit)
	clr.b	$15(a0,d1.w)
	move.b	#$10, $0A(a0,d1.w)		; LDA #$E010 : STA.w $000A,x
	move.b	#$E0, $0B(a0,d1.w)
	move.b	6(a5), d0			; LDA $05 : STA.w $0005,x
	lsl.w	#8, d0
	move.b	5(a5), d0
	move.b	d0, 5(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 6(a0,d1.w)
	move.b	#$C0, 8(a0,d1.w)		; LDA #$08C0 : STA.w $0008,x
	move.b	#$08, 9(a0,d1.w)
CODE_D8B4B9:
	moveq	#0, d1				; LDX #$0000
	LDW	$18(a5), d0
	move.b	$1E(a5), d3			; CLC : ADC $1D
	lsl.w	#8, d3
	move.b	$1D(a5), d3
	add.w	d3, d0
	bmi	CODE_D8B4CE
	cmpi.w	#$0400, d0
	blo	CODE_D8B4D7
	addq.w	#1, d1				; INX
	move.w	#$0400, d0
	bra	CODE_D8B4D7

CODE_D8B4CE:
	cmpi.w	#$FC00, d0
	bhs	CODE_D8B4D7
	addq.w	#1, d1				; INX
	move.w	#$FC00, d0
CODE_D8B4D7:
	STW	d0, $18(a5)
	jsr	CODE_C10257
	tst.w	d1				; CPX #$0000
	beq	CODE_D8B521
	move.b	6(a5), d0			; LDA $05
	lsl.w	#8, d0
	move.b	5(a5), d0
	btst	#7, $19(a5)			; BIT $18 (16-bit: N = bit 15) : BMI
	bne	CODE_D8B4F7
	moveq	#1, d1				; LDX #$0001
	cmpi.w	#$06E0, d0
	bhs	CODE_D8B506
	move.b	(W+$0C06).w, d3			; CMP.w $0C05 (odd address)
	lsl.w	#8, d3
	move.b	(W+$0C05).w, d3
	cmp.w	d3, d0
	bhs	CODE_D8B508
	bra	CODE_D8B521

CODE_D8B4F7:
	moveq	#0, d1				; LDX #$0000
	cmpi.w	#$0620, d0
	blo	CODE_D8B506
	move.b	(W+$0C06).w, d3
	lsl.w	#8, d3
	move.b	(W+$0C05).w, d3
	cmp.w	d3, d0
	blo	CODE_D8B508
	bra	CODE_D8B521

CODE_D8B506:
	clr.w	$18(a5)
CODE_D8B508:
	move.b	$1E(a5), d0			; LDA $1D : EOR #$FFFF : INC : STA $1D
	lsl.w	#8, d0
	move.b	$1D(a5), d0
	neg.w	d0
	move.b	d0, $1D(a5)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0
	STW	d1, $3A(a5)			; STX.b $3A (16-bit)
	move.w	#$0600, d0
	STW	d0, $1A(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$1A, d0
	move.b	d0, $01(a5)
	move.b	#$20, d0
	move.b	d0, $1C(a5)
CODE_D8B521:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$15, d0
	moveq	#0, d1
	move.b	(W+$0BEA).w, d1			; LDX.w $0BEA
	beq	CODE_D8B52C
	move.b	#$1F, d0
CODE_D8B52C:
	jmp	CODE_D8B9C1

; -- CODE_D8B52F (A16 X16) ------------------------------------------------------
CODE_D8B52F:
	andi.b	#$BF, $14(a5)			; LDA #$0040 : TRB $14
	btst	#7, $19(a5)			; BIT $18 : BMI
	bne	CODE_D8B53C
	ori.b	#$40, $14(a5)			; TSB $14
CODE_D8B53C:
	btst	#7, $1B(a5)			; BIT $1A : BPL
	beq	CODE_D8B542
	clr.w	$1A(a5)
CODE_D8B542:
	jsr	CODE_C1028F
	LDW	$3A(a5), d0			; LDA $3A (Z only)
	bne	CODE_D8B553
	move.w	#$06C0, d0
	move.b	6(a5), d3			; CMP $05 : BCS
	lsl.w	#8, d3
	move.b	5(a5), d3
	cmp.w	d3, d0
	bhs	CODE_D8B575
	bra	CODE_D8B55A

CODE_D8B553:
	move.w	#$0640, d0
	move.b	6(a5), d3			; CMP $05 : BCC
	lsl.w	#8, d3
	move.b	5(a5), d3
	cmp.w	d3, d0
	blo	CODE_D8B575
CODE_D8B55A:
	move.b	d0, 5(a5)			; STA $05
	ror.w	#8, d0
	move.b	d0, 6(a5)
	ror.w	#8, d0
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	clr.b	$29(a5)
	move.b	#$10, d0
	move.b	d0, $30(a5)
	move.b	#$3C, d0
	move.b	d0, (W+$0BE8).w
	move.b	#$1C, d0
	move.b	d0, $01(a5)
	clr.b	$3A(a5)
	move.b	#$74, d0
	jsr	CODE_C031DA
CODE_D8B575:
	bra	CODE_D8B521			; SEP #$30 (done at B521)

CODE_D8B579:
	subq.b	#1, (W+$0BE8).w
	bne	CODE_D8B5C3
	clr.b	$3A(a5)
	move.b	#$06, d0
	move.b	d0, (W+$0BE9).w
	jsr	CODE_C1023D
	cmpi.b	#$80, d0
	bhs	CODE_D8B59D
	move.b	#$1E, d0
	move.b	d0, $01(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	clr.w	$18(a5)				; REP #$20 : STZ.b $18 : STZ.b $1A
	clr.w	$1A(a5)
	bra	CODE_D8B5C3

CODE_D8B59D:
	jsr	CODE_C30000			; REP #$30
	andi.w	#$001F, d0
	add.w	d0, d0				; ASL : ASL
	add.w	d0, d0
	move.w	d0, d1				; TAX
	lea	(DATA_80E913).l, a0
	move.b	1(a0,d1.w), d0			; LDA.w DATA_80E913,x
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, $18(a5)
	move.b	3(a0,d1.w), d0			; LDA.w DATA_80E913+$02,x
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0
	STW	d0, $1A(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$20, d0
	move.b	d0, $01(a5)
	move.b	#$40, d0
	andi.b	#$BF, $14(a5)			; TRB $14
	btst	#7, $18(a5)			; BIT $18 : BMI
	bne	CODE_D8B5C3
	ori.b	#$40, $14(a5)			; TSB $14
CODE_D8B5C3:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C30163
	move.b	#$25, d0
	jmp	CODE_D8B9C1

CODE_D8B5CE:
	jsr	CODE_C102A9
	jsr	CODE_C32F77
	jsr	CODE_C30163
	move.b	#$28, d0
	moveq	#0, d1
	move.b	(W+$0BEA).w, d1			; LDX.w $0BEA
	beq	CODE_D8B5E3
	move.b	#$29, d0
CODE_D8B5E3:
	jsr	CODE_D8B9C1			; JSR
	jsr	CODE_D8BA6B
	clr.b	$3A(a5)
	LDW	$08(a5), d0			; REP #$20
	LDW	(W+$0C08).w, d3
	sub.w	d3, d0				; SEC : SBC.w $0C08
	bpl	CODE_D8B5F9
	neg.w	d0				; EOR #$FFFF : INC
CODE_D8B5F9:
	cmpi.w	#$0010, d0
	blo	CODE_D8B609
	move.w	#$08A9, d0
	LDW	$08(a5), d3
	cmp.w	d3, d0				; CMP $08 : BCS
	bhs	CODE_D8B624
	STW	d0, $08(a5)
	addq.b	#1, $3A(a5)			; INC.b $3A (16-bit; $3A was just cleared, no carry)
CODE_D8B609:
	clr.w	$1A(a5)
	clr.w	$18(a5)
	jsr	CODE_C30163			; SEP #$20
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	#$08, d0
	move.b	d0, $33(a5)
	move.b	#$22, d0
	move.b	d0, $01(a5)
	move.b	#$22, d0
	jmp	CODE_D8B9C1

CODE_D8B624:
	rts

; -- CODE_D8B625 (A16 X16) ------------------------------------------------------
CODE_D8B625:
	jsr	CODE_C102CD
	move.w	#$0718, d0
	LDW	$08(a5), d3
	cmp.w	d3, d0				; CMP $08 : BCC
	blo	CODE_D8B636
	STW	d0, $08(a5)
	bra	CODE_D8B64C

CODE_D8B636:
	btst	#7, $19(a5)			; BIT $18 : BMI
	bne	CODE_D8B643
	move.w	#$06E0, d0
	move.b	6(a5), d3			; CMP $05 : BCS
	lsl.w	#8, d3
	move.b	5(a5), d3
	cmp.w	d3, d0
	bhs	CODE_D8B658
	bra	CODE_D8B64A

CODE_D8B643:
	move.w	#$0620, d0
	move.b	6(a5), d3			; CMP $05 : BCC
	lsl.w	#8, d3
	move.b	5(a5), d3
	cmp.w	d3, d0
	blo	CODE_D8B658
CODE_D8B64A:
	move.b	d0, 5(a5)			; STA $05
	ror.w	#8, d0
	move.b	d0, 6(a5)
	ror.w	#8, d0
CODE_D8B64C:
	clr.w	$18(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$1E, d0
	move.b	d0, $01(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
CODE_D8B658:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$26, d0
	moveq	#0, d1
	move.b	(W+$0BEA).w, d1			; LDX.w $0BEA
	beq	CODE_D8B5E3
	move.b	#$27, d0
	bra	CODE_D8B5E3

CODE_D8B666:
	move.b	$16(a5), d0
	subq.b	#1, d0				; DEC
	bne	CODE_D8B6C5
	btst	#7, $17(a5)			; BIT $17 : BMI
	bne	CODE_D8B6B1
	btst	#6, $17(a5)			; BVC
	beq	CODE_D8B6C5
	jsr	CODE_C108C5			; returns X16 slot in d1
	bne	CODE_D8B6C5
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	addq.b	#1, (W+$0BEA).w
	move.b	#$0A, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$02, d0
	move.b	d0, $0B(a0,d1.w)
	clr.b	1(a0,d1.w)
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, $14(a0,d1.w)
	move.w	a5, d0				; REP #$20 : TDC
	subi.w	#$8000, d0
	move.b	d0, 2(a0,d1.w)			; STA.w $0002,x
	ror.w	#8, d0
	move.b	d0, 3(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	subi.w	#$0003, d0			; SEC : SBC #$0003
	move.b	d0, 8(a0,d1.w)			; STA.w $0008,x
	ror.w	#8, d0
	move.b	d0, 9(a0,d1.w)
	move.w	#$0010, d0
	btst	#6, $14(a5)			; BIT $13 : BVS (V = bit 6 of $14)
	bne	CODE_D8B6AA
	move.w	#$FFF0, d0
CODE_D8B6AA:
	move.b	6(a5), d3			; CLC : ADC $05
	lsl.w	#8, d3
	move.b	5(a5), d3
	add.w	d3, d0
	move.b	d0, 5(a0,d1.w)			; STA.w $0005,x
	ror.w	#8, d0
	move.b	d0, 6(a0,d1.w)
	rts

CODE_D8B6B1:
	move.b	#$26, d0
	moveq	#0, d1
	move.b	$3A(a5), d1			; LDX $3A
	beq	CODE_D8B6B9
	move.b	#$24, d0
CODE_D8B6B9:
	move.b	d0, $01(a5)
	clr.b	$3A(a5)
	move.b	#$1E, d0
	move.b	d0, (W+$0BE8).w
	clr.b	(W+$0BE9).w
CODE_D8B6C5:
	rts

CODE_D8B6C6:
	jsr	CODE_C30163
	subq.b	#1, (W+$0BE8).w
	bne	CODE_D8B742
	move.b	#$28, d0
	move.b	d0, $01(a5)
	clr.b	$37(a5)
	addq.b	#1, $29(a5)
	move.w	#$0180, d0			; REP #$30
	STW	d0, (W+$0000).w
	LDW	$3A(a5), d0			; LDA $3A : STZ.b $3B (16-bit: clears $3B/$3C)
	clr.b	$3B(a5)
	clr.b	$3C(a5)
	andi.w	#$00FF, d0
	cmpi.w	#$0002, d0
	bne	CODE_D8B72E
	addq.b	#1, $3B(a5)			; INC.b $3B (16-bit; just cleared)
	move.w	#$0620, d1			; LDX #$0620
	andi.b	#$BF, $14(a5)			; LDA #$0040 : TRB $14
	move.b	6(a5), d0			; LDA $05 : SBC.w $1DC5 (C=1 here: CMP #2 was equal)
	lsl.w	#8, d0
	move.b	5(a5), d0
	move.b	(W+$1DC6).w, d3
	lsl.w	#8, d3
	move.b	(W+$1DC5).w, d3
	sub.w	d3, d0
	cmpi.w	#$0080, d0
	blo	CODE_D8B707
	move.w	#$06E0, d1			; LDX #$06E0
	ori.b	#$40, $14(a5)			; LDA #$0040 : TSB $14
CODE_D8B707:
	move.w	d1, d0				; TXA
	move.b	6(a5), d3			; SEC : SBC $05
	lsl.w	#8, d3
	move.b	5(a5), d3
	sub.w	d3, d0
	bpl	CODE_D8B711
	neg.w	d0				; EOR #$FFFF : INC
CODE_D8B711:
	andi.w	#$00FF, d0			; AND #$00FF : XBA : STA.w DividendLo
	move.b	d0, (HW_4204).l			; $4205 = low byte of the value
	clr.b	(HW_4204+1).l			; $4204 = 0
	move.b	#$40, d0			; SEP #$20 : LDA #$40 : STA.w Divisor
	jsr	HwDiv
	move.w	(HW_4214).l, d0			; LDA.w QuotientLo (big-endian word = numeric value)
	STW	d0, (W+$0000).w
CODE_D8B72E:
	LDW	(W+$0000).w, d0
	btst	#6, $14(a5)			; BIT $13 : BVS
	bne	CODE_D8B739
	neg.w	d0				; EOR #$FFFF : INC
CODE_D8B739:
	STW	d0, $18(a5)
	move.w	#$0800, d0
	STW	d0, $1A(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
CODE_D8B742:
	move.b	$38(a5), d0
	bne	CODE_D8B752
	move.b	#$2B, d0
	moveq	#0, d1
	move.b	(W+$0BEA).w, d1			; LDX.w $0BEA
	beq	CODE_D8B74F
	move.b	#$2C, d0
CODE_D8B74F:
	jmp	CODE_D8B9C1

CODE_D8B752:
	rts

; -- CODE_D8B753 (A16 X16 on entry) ----------------------------------------------
CODE_D8B753:
	jsr	CODE_C102A9
	jsr	CODE_C32F77
	move.w	#$08A9, d0
	LDW	$08(a5), d3
	andi.w	#$00FF, d1			; SEP #$30 (before the flag test: andi clobbers C)
	andi.w	#$00FF, d2
	cmp.w	d3, d0				; CMP $08 : BCS
	bhs	CODE_D8B775
	move.b	d0, $08(a5)			; STA $08 (A8)
	ror.w	#8, d0				; XBA
	move.b	d0, $09(a5)			; STA $09
	move.b	#$4E, d0
	jsr	CODE_C031DA
	move.b	#$24, d0
	move.b	d0, $01(a5)
CODE_D8B775:
	move.b	$38(a5), d0
	bne	CODE_D8B785
	move.b	#$28, d0
	moveq	#0, d1
	move.b	(W+$0BEA).w, d1			; LDX.w $0BEA
	beq	CODE_D8B782
	move.b	#$29, d0
CODE_D8B782:
	jmp	CODE_D8B9C1

CODE_D8B785:
	rts

CODE_D8B786:
	jsr	CODE_C102A9
	jsr	CODE_C32F77
	move.b	$3B(a5), d0
	beq	CODE_D8B796
	jsr	CODE_C30163
CODE_D8B796:
	move.b	6(a5), d3			; REP #$30 : CMP $05
	lsl.w	#8, d3
	move.b	5(a5), d3
	move.w	#$0620, d0
	cmp.w	d3, d0
	bhs	CODE_D8B7A6
	move.w	#$06E0, d0
	cmp.w	d3, d0
	bhs	CODE_D8B7AD
CODE_D8B7A6:
	move.b	d0, 5(a5)			; STA $05
	ror.w	#8, d0
	move.b	d0, 6(a5)
	ror.w	#8, d0
	ori.b	#$04, $25(a5)			; LDA #$0004 : TSB $25
CODE_D8B7AD:
	LDW	$36(a5), d1			; LDX.b $36 (16-bit)
	bne	CODE_D8B7DF
	btst	#7, $1B(a5)			; BIT $1A (16-bit): BMI
	bne	CODE_D8B7DF
	LDW	$08(a5), d0
	LDW	(W+$0C08).w, d3
	sub.w	d3, d0				; SEC : SBC.w $0C08
	addi.w	#$0020, d0			; CLC : ADC #$0020
	cmpi.w	#$0040, d0
	bhs	CODE_D8B7DF
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$0BEA).w, d0
	bne	CODE_D8B7DF
	move.b	#$02, d0
	move.b	d0, $38(a5)
	move.b	#$1A, d0
	move.b	d0, $35(a5)
	jsr	CODE_C1023D
	andi.b	#$1F, d0
	addi.b	#$2A, d0			; ADC #$2A with C=0 (CMP #$0040 not-taken BCS; C1023D does PHP/PLP)
	move.b	d0, $36(a5)
CODE_D8B7DF:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_D8BA3F
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_D8B819
	move.b	#$4E, d0
	jsr	CODE_C031DA
	move.b	#$0A, d0
	move.b	d0, (W+$0BE8).w
	clr.b	$29(a5)
	addq.b	#1, $3A(a5)
	move.b	$3A(a5), d0
	cmpi.b	#$03, d0
	bne	CODE_D8B809
	move.b	#$16, d0
	move.b	d0, $01(a5)
	jsr	CODE_C30163
	bra	CODE_D8B819

CODE_D8B809:
	move.b	#$2B, d0
	move.b	d0, $34(a5)
	move.b	#$17, d0
	jsr	CODE_C03C3C
	clr.b	$35(a5)
	move.b	#$24, d0
	move.b	d0, $01(a5)
CODE_D8B819:
	move.b	$EA(a5), d0
	bne	CODE_D8B82F
	move.b	$35(a5), d0
	beq	CODE_D8B825
	move.b	#$18, d0
	bra	CODE_D8B83F

CODE_D8B825:
	move.b	#$26, d0
	btst	#7, $1B(a5)			; BIT $1B : BPL
	beq	CODE_D8B83F
	move.b	#$28, d0
	bra	CODE_D8B83F

CODE_D8B82F:
	move.b	$35(a5), d0
	beq	CODE_D8B837
	move.b	#$22, d0
	bra	CODE_D8B83F

CODE_D8B837:
	move.b	#$27, d0
	btst	#7, $1B(a5)			; BIT $1B : BPL
	beq	CODE_D8B83F
	move.b	#$29, d0
CODE_D8B83F:
	jmp	CODE_D8B9C1

CODE_D8B842:
	addq.b	#1, $2F(a5)
	jsr	CODE_D8B8F6
	jsr	CODE_D8B913
	moveq	#0, d1
	move.b	$3A(a5), d1			; LDX $3A
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8B84F_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_D8B84F,x)

DATA_D8B84F_68k:
	dc.l	CODE_D8B857
	dc.l	CODE_D8B8A7
	dc.l	CODE_D8B0AC
	dc.l	CODE_D8B11A

CODE_D8B857:
	jsr	CODE_C30163
	addq.b	#2, $3A(a5)			; INC $3A : INC $3A
	addq.b	#1, $37(a5)
	move.b	#$20, d0
	move.b	d0, $1C(a5)
	move.b	#$78, d0
	move.b	d0, (W+$0BE8).w
	andi.b	#$BF, (W+$0C14).w		; LDA #$40 : TRB.w $0C14
	move.b	$14(a5), d0
	andi.b	#$40, d0
	eori.b	#$40, d0
	or.b	d0, (W+$0C14).w			; TSB.w $0C14
	clr.w	$18(a5)				; REP #$30
	clr.b	$1D(a5)				; STZ.b $1D (16-bit, odd)
	clr.b	$1E(a5)
	clr.w	$1A(a5)
	move.b	6(a5), d0			; LDA $05 : SEC : SBC.w $1DC5
	lsl.w	#8, d0
	move.b	5(a5), d0
	move.b	(W+$1DC6).w, d3
	lsl.w	#8, d3
	move.b	(W+$1DC5).w, d3
	sub.w	d3, d0
	cmpi.w	#$0080, d0
	bhs	CODE_D8B893
	move.w	#$06E8, d1			; LDX #$06E8
	move.w	#$0030, d0
	bra	CODE_D8B899

CODE_D8B893:
	move.w	#$0618, d1			; LDX #$0618
	move.w	#$0070, d0
CODE_D8B899:
	STW	d1, (W+$0C50).w			; STX.w $0C50
	jsr	CODE_C30E73
CODE_D8B8A0:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$28, d0
	jmp	CODE_D8B9C1

CODE_D8B8A7:
	jsr	CODE_D8B956
	jsr	CODE_C102A9
	jsr	CODE_C32F77
	move.w	#$08A9, d0			; REP #$20
	LDW	$08(a5), d3
	cmp.w	d3, d0				; CMP $08 : BCS
	bhs	CODE_D8B8A0
	STW	d0, $08(a5)
	move.w	#$004E, d0
	jsr	CODE_C031DA
	addq.b	#2, $3A(a5)			; INC.b $3A : INC.b $3A (16-bit INC; state byte is small, no wrap)
	jsr	CODE_C30163
	bra	CODE_D8B8A0

CODE_D8B8CE:
	move.b	$34(a5), d0
	cmpi.b	#$25, d0
	bne	CODE_D8B8E7
	move.b	$14(a5), d0
	andi.b	#$0E, d0
	beq	CODE_D8B8E7
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
	move.b	$17(a5), d0
	andi.b	#$0F, d0
	add.b	d0, d0				; ASL
	ori.b	#$20, d0
	or.b	d0, $14(a5)			; TSB $14
CODE_D8B8E7:
	rts

CODE_D8B9CC:
	clr.b	(W+$0004).w
	move.b	$38(a5), d0
	cmpi.b	#$02, d0
	bne	CODE_D8B9DE
	move.b	$2E(a5), d0
	cmpi.b	#$0E, d0
	bhs	CODE_D8B9DE
	addq.b	#1, (W+$0004).w
CODE_D8B9DE:
	move.b	#$18, d0
	moveq	#0, d1
	move.b	$34(a5), d1			; LDX $34
	cmpi.b	#$22, d1
	bne	CODE_D8B9E8
	move.b	#$10, d0
CODE_D8B9E8:
	move.b	d0, (W+$0000).w
	clr.b	(W+$0001).w
	move.b	#$FD, d0
	move.b	d0, (W+$0002).w
	move.b	#$FF, d0
	move.b	d0, (W+$0003).w
	move.b	$29(a5), d0
	beq	CODE_D8BA02
	clr.b	(W+$0002).w
	clr.b	(W+$0003).w
CODE_D8BA02:
	jsr	CODE_C108C5			; returns X16 slot in d1
	bne	CODE_D8BA3C
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	#$0A, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	(W+$0004).w, d0
	move.b	d0, $0B(a0,d1.w)
	clr.b	1(a0,d1.w)
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, $14(a0,d1.w)
	LDW	(W+$0000).w, d0			; REP #$20
	btst	#6, $14(a5)			; BIT $13 : BVS (V = bit 6 of $14)
	bne	CODE_D8BA2D
	neg.w	d0				; EOR #$FFFF : INC
CODE_D8BA2D:
	move.b	6(a5), d3			; CLC : ADC $05
	lsl.w	#8, d3
	move.b	5(a5), d3
	add.w	d3, d0
	move.b	d0, 5(a0,d1.w)			; STA.w $0005,x
	ror.w	#8, d0
	move.b	d0, 6(a0,d1.w)
	LDW	$08(a5), d0			; LDA $08 : CLC : ADC.w $0002
	LDW	(W+$0002).w, d3
	add.w	d3, d0
	move.b	d0, 8(a0,d1.w)			; STA.w $0008,x
	ror.w	#8, d0
	move.b	d0, 9(a0,d1.w)
CODE_D8BA3C:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts
