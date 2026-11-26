; ---------------------------------------------------------------------------
; unit823: Bank $D8 Versus Mode special-move parsers, charge/spawn & state
;          transition helpers (CODE_D89658..CODE_D89AC5).
; DB = $80, D = $0C00 or $19C0 (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_D89658:
	moveq	#0, d1
	move.b	$0A(a5), d1			; LDX $0A
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq.s	CODE_D89668
	lea	(DATA_80A1F6).l, a0
	move.b	(a0,d1.w), d0			; LDA DATA_80A1F6,x
	moveq	#0, d2
	move.b	d0, d2				; TAY
	addq.b	#1, d0				; INC
	add.b	$4F(a5), d0			; CLC : ADC $4F
	bra.s	CODE_D89670

CODE_D89668:
	lea	(DATA_80A1F6+2).l, a0
	move.b	(a0,d1.w), d0			; LDA DATA_80A1F6+$02,x
	moveq	#0, d2
	move.b	d0, d2				; TAY
	addq.b	#1, d0				; INC
	add.b	$4E(a5), d0			; CLC : ADC $4E
CODE_D89670:
	moveq	#0, d1
	move.b	d0, d1				; TAX
	move.b	$46(a5), d0
	andi.b	#$0F, d0
	lea	(DATA_80A1F6).l, a0
	cmp.b	(a0,d1.w), d0			; CMP DATA_80A1F6,x : BNE
	bne.s	CODE_D896A4
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq.s	CODE_D89686
	addq.b	#1, $4F(a5)
	move.b	#$0A, d0
	move.b	d0, $51(a5)
	bra.s	CODE_D8968C

CODE_D89686:
	addq.b	#1, $4E(a5)
	move.b	#$0A, d0
	move.b	d0, $50(a5)
CODE_D8968C:
	move.b	(a0,d2.w), d0			; LDA DATA_80A1F6,y
	cmp.b	$4E(a5), d0			; CMP $4E : BEQ
	beq.s	CODE_D89697
	cmp.b	$4F(a5), d0			; CMP $4F : BNE
	bne.s	CODE_D896A4
CODE_D89697:
	clr.b	$4F(a5)
	clr.b	$4E(a5)
	move.b	d0, $51(a5)
	move.b	d0, $50(a5)
	move.b	#$08, d0
	move.b	d0, $4D(a5)
	rts

CODE_D896A4:
	subq.b	#1, $51(a5)
	bpl.s	CODE_D896AC
	clr.b	$51(a5)
	clr.b	$4F(a5)
CODE_D896AC:
	subq.b	#1, $50(a5)
	bpl.s	CODE_D896B4
	clr.b	$50(a5)
	clr.b	$4E(a5)
CODE_D896B4:
	subq.b	#1, $4D(a5)
	bpl.s	CODE_D896BA
	clr.b	$4D(a5)
CODE_D896BA:
	rts

CODE_D896BB:
	moveq	#0, d1
	move.b	$0A(a5), d1			; LDX $0A
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq.s	CODE_D896CB
	lea	(DATA_80A1FA).l, a0
	move.b	(a0,d1.w), d0
	moveq	#0, d2
	move.b	d0, d2				; TAY
	addq.b	#1, d0
	add.b	$54(a5), d0
	bra.s	CODE_D896D3

CODE_D896CB:
	lea	(DATA_80A1FA+2).l, a0
	move.b	(a0,d1.w), d0
	moveq	#0, d2
	move.b	d0, d2				; TAY
	addq.b	#1, d0
	add.b	$53(a5), d0
CODE_D896D3:
	moveq	#0, d1
	move.b	d0, d1				; TAX
	move.b	$46(a5), d0
	andi.b	#$0F, d0
	lea	(DATA_80A1FA).l, a0
	cmp.b	(a0,d1.w), d0			; CMP DATA_80A1FA,x : BNE
	bne.s	CODE_D89707
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq.s	CODE_D896E9
	addq.b	#1, $54(a5)
	move.b	#$0A, d0
	move.b	d0, $56(a5)
	bra.s	CODE_D896EF

CODE_D896E9:
	addq.b	#1, $53(a5)
	move.b	#$0A, d0
	move.b	d0, $55(a5)
CODE_D896EF:
	move.b	(a0,d2.w), d0			; LDA DATA_80A1FA,y
	cmp.b	$53(a5), d0
	beq.s	CODE_D896FA
	cmp.b	$54(a5), d0
	bne.s	CODE_D89707
CODE_D896FA:
	clr.b	$54(a5)
	clr.b	$53(a5)
	move.b	d0, $56(a5)
	move.b	d0, $55(a5)
	move.b	#$08, d0
	move.b	d0, $52(a5)
	rts

CODE_D89707:
	subq.b	#1, $56(a5)
	bpl.s	CODE_D8970F
	clr.b	$56(a5)
	clr.b	$54(a5)
CODE_D8970F:
	subq.b	#1, $55(a5)
	bpl.s	CODE_D89717
	clr.b	$55(a5)
	clr.b	$53(a5)
CODE_D89717:
	subq.b	#1, $52(a5)
	bpl.s	CODE_D8971D
	clr.b	$52(a5)
CODE_D8971D:
	rts

CODE_D8971E:
	moveq	#0, d1
	move.b	$0A(a5), d1			; LDX $0A
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq.s	CODE_D8972E
	lea	(DATA_80A1FE).l, a0
	move.b	(a0,d1.w), d0
	moveq	#0, d2
	move.b	d0, d2				; TAY
	addq.b	#1, d0
	add.b	$59(a5), d0
	bra.s	CODE_D89736

CODE_D8972E:
	lea	(DATA_80A1FE+2).l, a0
	move.b	(a0,d1.w), d0
	moveq	#0, d2
	move.b	d0, d2				; TAY
	addq.b	#1, d0
	add.b	$58(a5), d0
CODE_D89736:
	moveq	#0, d1
	move.b	d0, d1				; TAX
	move.b	$46(a5), d0
	andi.b	#$0F, d0
	lea	(DATA_80A1FE).l, a0
	cmp.b	(a0,d1.w), d0			; CMP DATA_80A1FE,x : BNE
	bne.s	CODE_D8976A
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq.s	CODE_D8974C
	addq.b	#1, $59(a5)
	move.b	#$0A, d0
	move.b	d0, $5B(a5)
	bra.s	CODE_D89752

CODE_D8974C:
	addq.b	#1, $58(a5)
	move.b	#$0A, d0
	move.b	d0, $5A(a5)
CODE_D89752:
	move.b	(a0,d2.w), d0			; LDA DATA_80A1FE,y
	cmp.b	$58(a5), d0
	beq.s	CODE_D8975D
	cmp.b	$59(a5), d0
	bne.s	CODE_D8976A
CODE_D8975D:
	clr.b	$59(a5)
	clr.b	$58(a5)
	move.b	d0, $5B(a5)
	move.b	d0, $5A(a5)
	move.b	#$08, d0
	move.b	d0, $57(a5)
	rts

CODE_D8976A:
	subq.b	#1, $5B(a5)
	bpl.s	CODE_D89772
	clr.b	$5B(a5)
	clr.b	$59(a5)
CODE_D89772:
	subq.b	#1, $5A(a5)
	bpl.s	CODE_D8977A
	clr.b	$5A(a5)
	clr.b	$58(a5)
CODE_D8977A:
	subq.b	#1, $57(a5)
	bpl.s	CODE_D89780
	clr.b	$57(a5)
CODE_D89780:
	rts

CODE_D89781:
	move.b	$52(a5), d0
	beq.s	CODE_D897A5
	move.b	$4A(a5), d0
	btst	#6, d0				; BIT #$40 : BEQ
	beq.s	CODE_D897A5
	clr.b	$52(a5)
	move.b	$33(a5), d0
	bne.s	CODE_D897A5
	move.b	$01(a5), d0
	cmpi.b	#$04, d0
	beq.s	CODE_D8979F
	cmpi.b	#$06, d0
	beq.s	CODE_D8979F
	cmpi.b	#$0C, d0
	bne.s	CODE_D897A5
CODE_D8979F:
	move.b	#$1A, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
CODE_D897A5:
	rts

CODE_D897A6:
	move.b	$57(a5), d0
	beq.s	CODE_D897C1
	move.b	$4A(a5), d0
	btst	#7, d0				; BIT #$80 : BEQ
	beq.s	CODE_D897C1
	move.b	$01(a5), d0
	cmpi.b	#$04, d0
	beq.s	CODE_D897BE
	cmpi.b	#$06, d0
	beq.s	CODE_D897BE
	cmpi.b	#$0C, d0
	bne.s	CODE_D897C1
CODE_D897BE:
	bra	CODE_D89AC5

CODE_D897C1:
	rts

CODE_D897C2:
	jsr	CODE_C1083B			; returns X (d1.w) = 16-bit slot, Z=1 if found
	bne.s	CODE_D897D8
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$3C, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	move.w	a5, d0				; REP #$20 : TDC : STA $000C,x : SEP #$20
	subi.w	#$8000, d0
	STW	d0, $0C(a0,d1.w)
CODE_D897D8:
	andi.w	#$00FF, d1			; restore X8 invariant for caller
	rts

CODE_D897D9:
	move.b	#$80, d0
	andi.b	#$7F, $2F(a5)			; TRB $2F
	move.b	$44(a5), d0
	beq.s	CODE_D897F4
	clr.b	$4B(a5)
	move.b	$44(a5), d0
	lsr.b	#1, d0				; LSR : BCC
	bcc.s	CODE_D897EA
	addq.b	#1, $4B(a5)
CODE_D897EA:
	subq.b	#1, $44(a5)
	bne.s	CODE_D897F0
	clr.b	$4B(a5)
CODE_D897F0:
	move.b	#$80, d0
	ori.b	#$80, $2F(a5)			; TSB $2F
CODE_D897F4:
	rts

CODE_D897F5:
	subq.b	#1, $43(a5)
	bne.s	CODE_D89803
	move.b	#$30, d0
	move.b	d0, $43(a5)
	move.b	$42(a5), d0
	beq.s	CODE_D89803
	subq.b	#1, $42(a5)
CODE_D89803:
	rts

CODE_D89804:
	move.b	$30(a5), d0
	beq.s	CODE_D8982F
	move.b	#$40, d0
	ori.b	#$40, $14(a5)			; TSB $14
	btst	#6, $30(a5)			; BIT $30 : BVC
	beq.s	CODE_D89814
	move.b	#$40, d0
	andi.b	#$BF, $14(a5)			; TRB $14
CODE_D89814:
	clr.b	$30(a5)
	move.b	$2E(a5), d0
	bne.s	CODE_D89821
	move.b	#$10, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	rts

CODE_D89821:
	moveq	#$0E, d1			; LDX #$0E
	move.b	$01(a5), d0
	cmpi.b	#$12, d0
	bne.s	CODE_D8982B
	moveq	#$14, d1			; LDX #$14
CODE_D8982B:
	move.b	d1, $01(a5)
	clr.b	$02(a5)
CODE_D8982F:
	rts

CODE_D89830:
	lea	(W+$0C00).w, a5			; PEA $0C00 : PLD
	move.b	$30(a5), d0
	beq.s	CODE_D89841
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	#$04, d0
	move.b	d0, (W+$19CF).w
CODE_D89841:
	jsr	CODE_C10301
	lea	(W+$19C0).w, a5			; PEA $19C0 : PLD
	move.b	$30(a5), d0
	beq.s	CODE_D89856
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	#$04, d0
	move.b	d0, (W+$0C0F).w
CODE_D89856:
	jsr	CODE_C10301
	rts

CODE_D8985B:
	move.b	$2E(a5), d0
	beq.s	CODE_D89895
	clr.b	$34(a5)
	move.b	$33(a5), d0
	bne.s	CODE_D89895
	move.b	$3F(a5), d0
	bmi.s	CODE_D89873
	move.b	$46(a5), d0
	btst	#6, d0				; BIT #$40 : BEQ
	beq.s	CODE_D89895
	move.b	#$80, d0
	move.b	d0, $3F(a5)
CODE_D89873:
	move.b	$46(a5), d0
	btst	#6, d0				; BIT #$40 : BEQ
	beq.s	CODE_D89896
	move.b	$3F(a5), d0
	cmpi.b	#$DA, d0			; CMP #$DA : BCS
	bhs.s	CODE_D89882
	addq.b	#1, $3F(a5)
	rts

CODE_D89882:
	bsr.s	CODE_D898A9
	moveq	#0, d1
	move.b	$36(a5), d1			; LDX $36
	move.b	$40(a5), d0
	lsr.b	#1, d0				; LSR : BCC
	bcc.s	CODE_D8988E
	move.b	$41(a5), d1			; LDX $41
CODE_D8988E:
	move.b	d1, d0				; TXA
	move.b	$38(a5), d1			; LDX $38
	jsr	CODE_C008F4
CODE_D89895:
	rts

CODE_D89896:
	move.b	$3F(a5), d0
	cmpi.b	#$DA, d0			; CMP #$DA : BCC
	blo.s	CODE_D8989E
	addq.b	#1, $34(a5)
CODE_D8989E:
	clr.b	$3F(a5)
	move.b	$36(a5), d0
	moveq	#0, d1
	move.b	$38(a5), d1			; LDX $38
	jsr	CODE_C008F4
	rts

CODE_D898A9:
	move.b	$40(a5), d0
	andi.b	#$01, d0
	bne.w	CODE_D89908
	jsr	CODE_C1083B			; returns d1.w = 16-bit slot, Z=1 if found
	bne.w	CODE_D89906
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$31, d0
	move.b	d0, $0A(a0,d1.w)
	clr.b	$0B(a0,d1.w)
	jsr	CODE_C1023D
	move.b	#$26, d0			; AND #$C0 : LDA #$26 : STA $0014,x
	lea	(W).w, a0
	move.b	d0, $14(a0,d1.w)
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	move.b	d0, (W+$0000).w
	clr.b	(W+$0001).w
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	move.b	d0, (W+$0002).w
	clr.b	(W+$0003).w
	move.w	#$FFF6, d0			; BIT $14 : REP #$20 : LDA #$FFF6 : BVC
	btst	#6, $14(a5)
	beq.s	CODE_D898EF
	move.w	#$FFFA, d0			; LDA #$FFFA
CODE_D898EF:
	LDWB	$05(a5), $06(a5), d3		; CLC : ADC $05
	add.w	d3, d0
	LDW	(W+$0000).w, d3			; CLC : ADC $0000
	add.w	d3, d0
	lea	(W).w, a0
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)	; STA $0005,x (odd)
	LDW	$08(a5), d0			; LDA $08 : SEC : SBC #$000A
	subi.w	#$000A, d0
	LDW	(W+$0002).w, d3			; CLC : ADC $0002
	add.w	d3, d0
	STW	d0, $08(a0,d1.w)		; STA $0008,x (even)
CODE_D89906:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
CODE_D89908:
	rts

CODE_D89909:
	move.b	d0, (W+$0000).w
	move.b	$15(a5), d0
	bne.s	CODE_D8991E
	jsr	CODE_C108AC
	bne.s	CODE_D8991B
	move.b	(W+$0000).w, d0
	bra.s	CODE_D89940

CODE_D8991B:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_D8991E:
	jsr	CODE_C108C5
	bne.s	CODE_D8991B
	move.b	(W+$0000).w, d0
	bra.s	CODE_D89940

CODE_D89929:
	move.b	$15(a5), d0
	bne.s	CODE_D89960
	jsr	CODE_C108AC
	bne.s	CODE_D8995D
CODE_D89933:
	addq.b	#1, $32(a5)
	lea	(W).w, a0
	move.b	#$17, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	$0A(a5), d0
	beq.s	CODE_D89943
	move.b	#$1A, d0
CODE_D89940:
	lea	(W).w, a0
	move.b	d0, $0A(a0,d1.w)
CODE_D89943:
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	$14(a5), d0
	andi.b	#$0F, d0
	move.b	d0, $14(a0,d1.w)
	move.w	a5, d0				; REP #$20 : TDC : STA $000C,x
	subi.w	#$8000, d0
	STW	d0, $0C(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; LDA $05 : STA $0005,x (odd)
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	LDW	$08(a5), d0			; LDA $08 : STA $0008,x (even)
	STW	d0, $08(a0,d1.w)
CODE_D8995D:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_D89960:
	jsr	CODE_C108C5
	bne.s	CODE_D8995D
	bra.s	CODE_D89933

CODE_D89969:
	move.b	$15(a5), d0
	bne.s	CODE_D89989
	jsr	CODE_C108AC
	bne.s	CODE_D89986
CODE_D89973:
	addq.b	#1, $33(a5)
	lea	(W).w, a0
	move.b	#$18, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	$0A(a5), d0
	beq.s	CODE_D89983
	move.b	#$1B, d0
	move.b	d0, $0A(a0,d1.w)
CODE_D89983:
	bra.w	CODE_D89943

CODE_D89986:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_D89989:
	jsr	CODE_C108C5
	bne.s	CODE_D89986
	bra.s	CODE_D89973

CODE_D89991:
	move.b	$4A(a5), d0
	btst	#7, d0				; BIT #$80 : BEQ
	beq.s	CODE_D8999C
	addq.l	#4, sp				; PLA : PLA
	bra	CODE_D89A86

CODE_D8999C:
	rts

CODE_D8999D:
	LDWB	$39(a5), $3A(a5), d0		; REP #$20 : LDA $39 (odd)
	btst	#6, $14(a5)			; BIT $13 (A16: V = bit 6 of $14) : BVS
	bne.s	CODE_D899A9
	neg.w	d0				; EOR #$FFFF : INC
CODE_D899A9:
	STW	d0, $18(a5)			; STA $18 : SEP #$20
	rts

CODE_D899AE:
	clr.b	$18(a5)
	clr.b	$19(a5)
	move.b	$46(a5), d0
	andi.b	#$03, d0
	beq.s	CODE_D899C9
	moveq	#$40, d1			; LDX #$40
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_D899C4
	move.b	d1, d0				; TXA : TRB $14
	andi.b	#$BF, $14(a5)
	move.b	#$02, d0
	rts

CODE_D899C4:
	move.b	d1, d0				; TXA : TSB $14
	ori.b	#$40, $14(a5)
	move.b	#$01, d0
CODE_D899C9:
	rts

CODE_D899CA:
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02 : BNE
	bne.s	CODE_D899D7
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	bra.w	CODE_D89A8F

CODE_D899D7:
	rts

CODE_D899D8:
	move.b	$33(a5), d0
	bne.s	CODE_D899EB
	move.b	$34(a5), d0
	beq.s	CODE_D899EB
	move.b	#$10, d0
	move.b	d0, $35(a5)
	move.b	d1, d0				; TXA
	bsr.w	CODE_D89A5C
	bra	CODE_D89969

CODE_D899EB:
	rts

CODE_D899EC:
	move.b	$4A(a5), d0
	btst	#6, d0				; BIT #$40 : BEQ
	beq.s	CODE_D89A01
	move.b	$32(a5), d0
	bne.s	CODE_D89A01
	move.b	#$10, d0
	move.b	d0, $35(a5)
	move.b	d1, d0				; TXA
	bsr.w	CODE_D89A5C
	bra	CODE_D89929

CODE_D89A01:
	rts

CODE_D89A02:
	move.b	$35(a5), d0
	beq.s	CODE_D89A0E
	subq.b	#1, $35(a5)
	bne.s	CODE_D89A0E
	move.b	d1, d0				; TXA
	bra.w	CODE_D89A5C

CODE_D89A0E:
	jsr	CODE_C03C17
	rts

CODE_D89A13:
	addq.b	#2, $01(a5)			; INC $01 : INC $01
	moveq	#$10, d1			; LDX #$10
	moveq	#$62, d2			; LDY #$62
	move.b	$15(a5), d0
	beq.s	CODE_D89A23
	moveq	#$40, d1			; LDX #$40
	moveq	#$28, d2			; LDY #$28
CODE_D89A23:
	move.b	d1, $38(a5)
	move.b	d2, $14(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
	move.b	#$1C, d0
	move.b	d0, $2E(a5)
	move.b	$36(a5), d0
	moveq	#0, d1
	move.b	$38(a5), d1			; LDX $38
	jsr	CODE_C008F4
	clr.b	$32(a5)
	clr.b	$33(a5)
	clr.b	$3F(a5)
	clr.b	$34(a5)
	move.w	#$0030, d0			; REP #$21 (C=0) : LDA #$0030
	moveq	#0, d1
	move.b	$15(a5), d1			; LDX $15 : BEQ
	beq.s	CODE_D89A4B
	move.w	#$00D0, d0			; LDA #$00D0
CODE_D89A4B:
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d3	; ADC $1DC5 (odd, C=0)
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)		; STA $05 (odd)
	LDW	(W+$1DC8).w, d0			; LDA $1DC8 : SEC : SBC #$0018
	subi.w	#$0018, d0
	STW	d0, $08(a5)			; STA $08 : SEP #$20
	rts

CODE_D89A5C:
	add.b	$0A(a5), d0			; CLC : ADC $0A
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80A1CE).l, a0
	move.b	(a0,d1.w), d0			; LDA DATA_80A1CE,x
	jsr	CODE_C03C3C
	rts

CODE_D89A68:
	add.b	$0A(a5), d0			; CLC : ADC $0A
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80A1F4).l, a0
	move.b	(a0,d1.w), d0			; LDA DATA_80A1F4,x
	jsr	CODE_C03205
	rts

CODE_D89A74:
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$29(a5)
	rts

CODE_D89A7D:
	move.b	#$06, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$29(a5)
	rts

CODE_D89A86:
	move.b	#$08, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	move.b	d0, $29(a5)
	rts

CODE_D89A8F:
	move.b	#$0A, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	move.b	d0, $29(a5)
	rts

CODE_D89A98:
	move.b	#$0C, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$29(a5)
	rts

CODE_D89AA1:
	move.b	#$0E, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$29(a5)
	rts

CODE_D89AAA:
	move.b	#$10, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$29(a5)
	rts

CODE_D89AB3:
	move.b	#$14, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$29(a5)
	rts

CODE_D89ABC:
	move.b	#$12, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$29(a5)
	rts

CODE_D89AC5:
	move.b	#$18, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$29(a5)
	rts
