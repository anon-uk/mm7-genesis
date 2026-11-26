; ---------------------------------------------------------------------------
; unit219: Bank $C3 object/trigger routines (CODE_C3C8E0..CODE_C3DB59).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C3C8E0:
	subq.b	#1, $18(a5)
	bne.s	CODE_C3C8F5
	move.b	(W+$1E04).w, d0
	move.b	d0, $18(a5)
	move.b	$19(a5), d0
	eori.b	#$01, d0
	andi.b	#$01, d0
	move.b	d0, $19(a5)
	jsr	CODE_C03C3C
CODE_C3C8F5:
	move.b	(W+$1E02).w, d0
	jsr	CODE_C3C956
	jsr	CODE_C03C98
CODE_C3C8FF:
	rts

CODE_C3D642:
	LDWB	$08(a5), $09(a5), d0		; REP #$20 : LDA $08
	subi.w	#$0080, d0			; SEC : SBC #$0080
	LDW	(W+$1DC8).w, d3			; CMP $1DC8 : SEP #$20 : BCC
	cmp.w	d3, d0
	blo.s	CODE_C3D65F
	move.b	$0B(a5), d0
	andi.b	#$0F, d0
	cmp.b	(W+$0B7D).w, d0
	beq.s	CODE_C3D671
	move.b	d0, (W+$0B7D).w
	bra.s	CODE_C3D66D

CODE_C3D65F:
	move.b	$0B(a5), d0
	lsr.b	#4, d0
	cmp.b	(W+$0B7D).w, d0
	beq.s	CODE_C3D671
	move.b	d0, (W+$0B7D).w
CODE_C3D66D:
	jsr	CODE_C01739
CODE_C3D671:
	jsr	CODE_C100F0
	bcc.s	CODE_C3D67B
	jsr	CODE_C108DE
CODE_C3D67B:
	rts

CODE_C3D6E2:
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05
	LDWB	(W+$0C05).w, (W+$0C06).w, d3	; CMP $0C05 (odd) : SEP #$20 : BCS
	cmp.w	d3, d0
	bhs.s	CODE_C3D6F8
	move.b	$0B(a5), d0
	andi.b	#$0F, d0
	cmp.b	(W+$0B7F).w, d0
	beq.s	CODE_C3D70E
	bra.s	CODE_C3D703

CODE_C3D6F8:
	move.b	$0B(a5), d0
	lsr.b	#4, d0
	cmp.b	(W+$0B7F).w, d0
	beq.s	CODE_C3D70E
CODE_C3D703:
	move.b	d0, (W+$0B7F).w
	jsr	CODE_C02594
	jsr	CODE_C025C2
CODE_C3D70E:
	jsr	CODE_C100F0
	bcc.s	CODE_C3D718
	jsr	CODE_C108DE
CODE_C3D718:
	rts

CODE_C3D750:
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05
	LDWB	(W+$0C05).w, (W+$0C06).w, d3	; CMP $0C05 (odd) : SEP #$20 : BCS
	cmp.w	d3, d0
	bhs.s	CODE_C3D766
	move.b	$0B(a5), d0
	andi.b	#$0F, d0
	cmp.b	(W+$0B80).w, d0
	beq.s	CODE_C3D778
	bra.s	CODE_C3D771

CODE_C3D766:
	move.b	$0B(a5), d0
	lsr.b	#4, d0
	cmp.b	(W+$0B80).w, d0
	beq.s	CODE_C3D778
CODE_C3D771:
	move.b	d0, (W+$0B80).w
	jsr	CODE_C00876
CODE_C3D778:
	jsr	CODE_C100F0
	bcc.s	CODE_C3D782
	jsr	CODE_C108DE
CODE_C3D782:
	rts

CODE_C3D8D9:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3D8DE_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3D8DE_68k:
	dc.l	CODE_C3D8E8
	dc.l	CODE_C3D926
	dc.l	CODE_C3D9A3
	dc.l	CODE_C3DA13
	dc.l	CODE_C3DA84

CODE_C3D8E8:
	moveq	#0, d2				; REP #$20 : LDY $0B (X8)
	move.b	$0B(a5), d2
	bpl.s	CODE_C3D8FF
	moveq	#$04, d1			; LDX #$04 : STX $03
	move.b	d1, $03(a5)
	moveq	#$02, d2			; LDY #$02
	LDWB	$05(a5), $06(a5), d0		; LDA $05
	LDWB	(W+$0C05).w, (W+$0C06).w, d3	; CMP $0C05 : BCC
	cmp.w	d3, d0
	blo.s	CODE_C3D90E
	moveq	#$06, d2			; LDY #$06
	bra.s	CODE_C3D90C

CODE_C3D8FF:
	moveq	#$07, d1			; LDX #$07 : STX $03
	move.b	d1, $03(a5)
	moveq	#$02, d2			; LDY #$02
	LDWB	$08(a5), $09(a5), d0		; LDA $08
	LDW	(W+$1DC8).w, d3			; CMP $1DC8 : BCC
	cmp.w	d3, d0
	blo.s	CODE_C3D90E
CODE_C3D90C:
	moveq	#$06, d2			; LDY #$06
CODE_C3D90E:
	move.b	d2, $01(a5)			; STY $01
	LDWB	(W+$0B73).w, (W+$0B74).w, d0	; LDA $0B73 (odd, A16)
	lsl.w	#1, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX (X8)
	LDWB	$0B(a5), $0C(a5), d0		; LDA $0B
	andi.w	#$007F, d0
	lsl.w	#4, d0				; ASL x4 (C=0)
	lea	(DATA_80D327).l, a0
	move.b	1(a0,d1.w), d3			; ADC DATA_80D327,x
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	add.w	d3, d0
	STWB	d0, $0E(a5), $0F(a5)		; STA $0E : SEP #$30
	rts

CODE_C3D926:
	move.b	(W+$0C30).w, d0
	bne	CODE_C3D996
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	moveq	#0, d2
	move.b	$0B(a5), d2			; LDY $0B : BMI
	bmi.s	CODE_C3D936
	move.b	(W+$0C49).w, d0
	beq	CODE_C3D996
CODE_C3D936:
	move.b	2(a5,d1.w), d0			; REP #$20 : LDA $01,x
	lsl.w	#8, d0
	move.b	1(a5,d1.w), d0
	addi.w	#$0010, d0			; CLC : ADC #$0010
	lea	(W+$0C01).w, a0
	move.b	1(a0,d1.w), d3			; CMP $0C01,x
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	cmp.w	d3, d0
	beq.s	CODE_C3D945
	blo	CODE_C3D996
CODE_C3D945:
	moveq	#0, d2
	move.b	$0B(a5), d2			; LDY $0B : BPL
	bpl.s	CODE_C3D957
	LDWB	$05(a5), $06(a5), d0		; LDA $05 : SEC : SBC #$0100
	subi.w	#$0100, d0
	STW	d0, (W+$1DFA).w
	STW	d0, (W+$1DFC).w
	bra.s	CODE_C3D963

CODE_C3D957:
	LDWB	$08(a5), $09(a5), d0		; LDA $08 : SEC : SBC #$00F0
	subi.w	#$00F0, d0
	STW	d0, (W+$1E00).w
	STW	d0, (W+$1DFE).w
CODE_C3D963:
	move.w	#$0008, d0
	STW	d0, (W+$1E02).w			; STA $1E02 : SEP #$20
	move.b	#$04, d0
	move.b	d0, $01(a5)
	jsr	CODE_C30EC4
	addq.b	#1, (W+$0BBF).w
	addq.b	#1, (W+$0BC0).w
	addq.b	#1, (W+$0BC1).w
	addq.b	#1, (W+$0BC2).w
	addq.b	#1, (W+$0BC3).w
	addq.b	#1, (W+$0BC6).w
	jsr	CODE_C109CF
	jsr	CODE_C10A0A
	jsr	CODE_C109AE
	jsr	CODE_C03224
	rts

CODE_C3D996:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C100F0
	bcc.s	CODE_C3D9A2
	jsr	CODE_C108DE
CODE_C3D9A2:
	rts

CODE_C3DA13:
	move.b	(W+$0C30).w, d0
	bne	CODE_C3DA76
	moveq	#0, d1
	move.b	$03(a5), d1			; REP #$20 : LDX $03
	move.b	2(a5,d1.w), d0			; LDA $01,x
	lsl.w	#8, d0
	move.b	1(a5,d1.w), d0
	subi.w	#$0010, d0			; SEC : SBC #$0010
	lea	(W+$0C01).w, a0
	move.b	1(a0,d1.w), d3			; CMP $0C01,x
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	cmp.w	d3, d0
	beq.s	CODE_C3DA29
	bhs	CODE_C3DA76
CODE_C3DA29:
	moveq	#0, d2
	move.b	$0B(a5), d2			; LDY $0B : BPL
	bpl.s	CODE_C3DA37
	LDWB	$05(a5), $06(a5), d0		; LDA $05
	STW	d0, (W+$1DFC).w
	STW	d0, (W+$1DFA).w
	bra.s	CODE_C3DA43

CODE_C3DA37:
	LDWB	$08(a5), $09(a5), d0		; LDA $08 : CLC : ADC #$0010
	addi.w	#$0010, d0
	STW	d0, (W+$1E00).w
	STW	d0, (W+$1DFE).w
CODE_C3DA43:
	move.w	#$0008, d0
	STW	d0, (W+$1E02).w			; STA $1E02 : SEP #$20
	move.b	#$08, d0
	move.b	d0, $01(a5)
	jsr	CODE_C30EC4
	addq.b	#1, (W+$0BBF).w
	addq.b	#1, (W+$0BC0).w
	addq.b	#1, (W+$0BC1).w
	addq.b	#1, (W+$0BC2).w
	addq.b	#1, (W+$0BC3).w
	addq.b	#1, (W+$0BC6).w
	jsr	CODE_C109CF
	jsr	CODE_C10A0A
	jsr	CODE_C109AE
	jsr	CODE_C03224
	rts

CODE_C3DA76:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C100F0
	bcc.s	CODE_C3DA82
	jsr	CODE_C108DE
CODE_C3DA82:
	rts

CODE_C3DB09:
	move.b	$01(a5), d0
	bne.s	CODE_C3DB25
	addq.b	#1, $01(a5)
	move.b	$0B(a5), d0
	andi.b	#$3F, d0
	cmp.b	(W+$0B74).w, d0
	beq.s	CODE_C3DB1A
	bhs.s	CODE_C3DB1F
CODE_C3DB1A:
	jsr	CODE_C108DE
	rts

CODE_C3DB1F:
	move.b	$0B(a5), d0
	andi.b	#$40, d0
	move.b	d0, $02(a5)
CODE_C3DB25:
	moveq	#0, d1				; REP #$20 : LDX $02
	move.b	$02(a5), d1
	bne.s	CODE_C3DB32
	LDWB	$05(a5), $06(a5), d0		; LDA $05
	LDWB	(W+$0C05).w, (W+$0C06).w, d3	; CMP $0C05
	cmp.w	d3, d0
	bra.s	CODE_C3DB37

CODE_C3DB32:
	LDWB	$08(a5), $09(a5), d0		; LDA $08
	LDW	(W+$0C08).w, d3			; CMP $0C08
	cmp.w	d3, d0
CODE_C3DB37:
	scc	d0				; SEP #$20 : LDA #$00 : ROR (SNES C = !68k C)
	andi.b	#$80, d0
	move.b	$0B(a5), d3
	eor.b	d3, d0
	andi.b	#$80, d0
	bne.s	CODE_C3DB4E
	move.b	$0B(a5), d0
	andi.b	#$3F, d0
	move.b	d0, (W+$0B74).w
	jsr	CODE_C108DE
	rts

CODE_C3DB4E:
	jsr	CODE_C100F0
	bcc.s	CODE_C3DB58
	jsr	CODE_C108DE
CODE_C3DB58:
	rts

CODE_C3DB59:
	move.b	$01(a5), d0			; REP #$10 : LDA $01
	bne.s	CODE_C3DB7A
	addq.b	#1, $01(a5)
	LDWB	(W+$0B73).w, (W+$0B74).w, d0	; REP #$20 : LDA $0B73 (odd)
	andi.w	#$00FF, d0
	lsl.w	#1, d0
	move.w	d0, d1				; TAX (X16)
	LDWB	$0B(a5), $0C(a5), d0		; LDA $0B
	andi.w	#$00FF, d0
	lsl.w	#1, d0				; ASL (C=0)
	lea	(DATA_80D963).l, a0
	move.b	1(a0,d1.w), d3			; ADC DATA_80D963,x
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	add.w	d3, d0
	move.w	d0, d1				; TAX
	move.b	1(a0,d1.w), d0			; LDA DATA_80D963,x
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STWB	d0, $02(a5), $03(a5)		; STA $02
CODE_C3DB7A:
	LDWB	$02(a5), $03(a5), d1		; REP #$20 : LDX $02
	lea	(DATA_80D963).l, a0
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; LDA $0C05
	move.b	1(a0,d1.w), d3			; CMP DATA_80D963,x : BCS CODE_C3DBC3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	cmp.w	d3, d0
	blo.s	CODE_C3DB7A_c1
	jmp	CODE_C3DBC3
CODE_C3DB7A_c1:
	move.b	3(a0,d1.w), d3			; CMP DATA_80D963+2,x : BCC CODE_C3DBC3
	lsl.w	#8, d3
	move.b	2(a0,d1.w), d3
	cmp.w	d3, d0
	bhs.s	CODE_C3DB7A_c2
	jmp	CODE_C3DBC3
CODE_C3DB7A_c2:
	LDW	(W+$0C08).w, d0			; LDA $0C08
	move.b	5(a0,d1.w), d3			; CMP DATA_80D963+4,x : BCS CODE_C3DBC3
	lsl.w	#8, d3
	move.b	4(a0,d1.w), d3
	cmp.w	d3, d0
	blo.s	CODE_C3DB7A_c3
	jmp	CODE_C3DBC3
CODE_C3DB7A_c3:
	move.b	7(a0,d1.w), d3			; CMP DATA_80D963+6,x : BCC CODE_C3DBC3
	lsl.w	#8, d3
	move.b	6(a0,d1.w), d3
	cmp.w	d3, d0
	bhs.s	CODE_C3DB7A_c4
	jmp	CODE_C3DBC3
CODE_C3DB7A_c4:
	addq.w	#8, d1				; TXA : CLC : ADC #$0008 : TAX
CODE_C3DBA0:
	lea	(DATA_80D963).l, a0
	moveq	#0, d0
	move.b	(a0,d1.w), d0			; LDA DATA_80D963,x : AND #$00FF
	bne.s	CODE_C3DBA0_nz
	jmp	CODE_C3DBC3
CODE_C3DBA0_nz:
	subq.w	#1, d0				; DEC
	STWB	d0, $0E(a5), $0F(a5)		; STA $0E
	move.w	d0, d3
	lsl.w	#1, d0				; ASL (C=0)
	add.w	d3, d0				; ADC $0E
	move.w	d0, d2				; TAY
	lea	(DATA_80DA7D).l, a1
	move.b	2(a1,d2.w), d0			; LDA DATA_80DA7D+1,y
	lsl.w	#8, d0
	move.b	1(a1,d2.w), d0
	STWB	d0, $0E(a5), $0F(a5)		; STA $0E
	moveq	#0, d0
	move.b	(a1,d2.w), d0			; LDA DATA_80DA7D,y : AND #$00FF
	move.w	d0, d2				; TAY
	LDWB	$0E(a5), $0F(a5), d0		; LDA $0E
	lea	(W+$1DFA).w, a1
	move.b	d0, (a1,d2.w)			; STA $1DFA,y
	ror.w	#8, d0
	move.b	d0, 1(a1,d2.w)
	ror.w	#8, d0
	addq.w	#1, d1				; INX
	bra.s	CODE_C3DBA0
