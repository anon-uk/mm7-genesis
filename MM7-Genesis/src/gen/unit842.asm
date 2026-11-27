; ---------------------------------------------------------------------------
; unit842: Bank $D8 CODE_D8D933..CODE_D8DA63 (flag/counter helpers used by
;          the D8D915/D8D965 tables, D8D9CE/D9DC/D9FC) and the state tables
;          D8DB75 / D8DBEE / D8DC80 / D8DD3D with their targets.
; D = object slot (a5), DB = $80, A8 X8 unless noted.
; Compare helpers (D8D983..D8D9C7) return the SNES carry in the 68k C flag
; (carry-return convention: callers use bcs/bcc).
; ---------------------------------------------------------------------------

CODE_D8D933:
	addq.b	#1, (W+$0B81).w
	rts

CODE_D8D937:
	addq.b	#1, (W+$0BA0).w
	rts

CODE_D8D93B:
	addq.b	#1, (W+$0BA1).w
	rts

CODE_D8D93F:
	move.b	#$20, d0
	or.b	d0, (W+$0BA4).w			; TSB.w $0BA4
	rts

CODE_D8D945:
	addq.b	#1, (W+$0BA3).w
	rts

CODE_D8D949:
	move.b	#$80, d0
	or.b	d0, (W+$0BA4).w
	rts

CODE_D8D94F:
	addq.b	#1, (W+$0BA2).w
	rts

CODE_D8D953:
	move.b	#$40, d0
	or.b	d0, (W+$0BA4).w
	rts

CODE_D8D959:
	move.b	#$9C, d0
	move.b	d0, (W+$0B99).w
	rts

CODE_D8D95F:
	move.b	#$9C, d0
	move.b	d0, (W+$0B97).w
	rts

CODE_D8D983:
	move.b	(W+$0B81).w, d0
	cmpi.b	#$09, d0			; CMP #$09 : RTS (carry = A >= 9)
	bhs	CODE_D8D99E
	andi	#$EE, ccr			; carry clear
	rts

CODE_D8D989:
	move.b	(W+$0BA0).w, d0
	cmpi.b	#$04, d0
	bhs	CODE_D8D99E
	andi	#$EE, ccr
	rts

CODE_D8D98F:
	move.b	(W+$0BA1).w, d0
	cmpi.b	#$04, d0
	bhs	CODE_D8D99E
	andi	#$EE, ccr
	rts

CODE_D8D995:
	move.b	#$20, d0
	move.b	(W+$0BA4).w, d3			; BIT.w $0BA4 : BNE
	and.b	d0, d3
	bne	CODE_D8D99E
	andi	#$EE, ccr			; CLC
	rts
CODE_D8D99E:
	ori	#$11, ccr			; SEC
	rts

CODE_D8D9A0:
	move.b	(W+$0BA3).w, d0
	andi.b	#$7F, d0
	cmpi.b	#$04, d0
	bhs	CODE_D8D99E
	andi	#$EE, ccr
	rts

CODE_D8D9A8:
	move.b	#$80, d0
	move.b	(W+$0BA4).w, d3
	and.b	d0, d3
	bne	CODE_D8D99E
	andi	#$EE, ccr
	rts

CODE_D8D9B1:
	move.b	(W+$0BA2).w, d0
	cmpi.b	#$01, d0
	bhs	CODE_D8D99E
	andi	#$EE, ccr
	rts

CODE_D8D9B7:
	move.b	#$40, d0
	move.b	(W+$0BA4).w, d3
	and.b	d0, d3
	bne	CODE_D8D99E
	andi	#$EE, ccr
	rts

CODE_D8D9C0:
	move.b	(W+$0B99).w, d0
	bmi	CODE_D8D99E
	andi	#$EE, ccr
	rts

CODE_D8D9C7:
	move.b	(W+$0B97).w, d0
	bmi	CODE_D8D99E
	andi	#$EE, ccr
	rts

CODE_D8D9CE:
	jsr	CODE_D8D9DC
	lea	DATA_80C0DA, a0
	move.b	(a0,d2.w), d0			; LDA.w DATA_80C0DA,y
	move.b	d0, (W+$00F1).w
	jsr	CODE_C01625
	rts

CODE_D8D9DC:
	moveq	#0, d1
	move.b	$34(a5), d1			; LDX $34
	lea	DATA_80C0C6, a0
	moveq	#0, d2
	move.b	(a0,d1.w), d2			; LDY.w DATA_80C0C6,x
	move.b	(W+$0B77).w, d0
	btst	#0, d0				; BIT #$01 : BEQ
	beq	CODE_D8D9EB
	lea	DATA_80C0D0, a0
	move.b	(a0,d1.w), d2			; LDY.w DATA_80C0D0,x
CODE_D8D9EB:
	rts

CODE_D8D9FC:
	moveq	#$00, d1			; LDX #$00
	moveq	#$14, d2			; LDY #$14
	move.b	(W+$0B77).w, d0
	btst	#0, d0				; BIT #$01 : BEQ
	beq	CODE_D8DA0B
	moveq	#$3C, d1			; LDX #$3C
	moveq	#$14, d2			; LDY #$14
CODE_D8DA0B:
	move.b	d1, (W+$0000).w			; STX.w $0000 (X8)
	clr.b	(W+$0001).w
	move.b	d2, (W+$0002).w			; STY.w $0002
CODE_D8DA14:
	jsr	CODE_C1083B			; slot in d1 (X16), Z flag
	bne	CODE_D8DA4B
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	#$32, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$06, d0
	move.b	d0, $01(a0,d1.w)
	clr.b	$02(a0,d1.w)
	moveq	#0, d2				; LDY.w $0000 (Y16; $0001 is 0)
	move.b	(W+$0000).w, d2
	lea	DATA_80C04E, a1
	move.b	(a1,d2.w), d0			; LDA.w DATA_80C04E,y
	move.b	d0, $18(a0,d1.w)
	move.b	2(a1,d2.w), d0			; REP #$20 : LDA.w DATA_80C04E+1,y (LE)
	lsl.w	#8, d0
	move.b	1(a1,d2.w), d0
	move.b	d0, $1A(a0,d1.w)		; STA.w $001A,x
	ror.w	#8, d0
	move.b	d0, $1B(a0,d1.w)
	ror.w	#8, d0
	addq.b	#3, (W+$0000).w			; INC.w $0000 x3 (SEP #$20)
	subq.b	#1, (W+$0002).w
	bne	CODE_D8DA14
CODE_D8DA4B:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C1083B
	bne	CODE_D8DA63
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)
	move.b	#$32, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$08, d0
	move.b	d0, $01(a0,d1.w)
	clr.b	$02(a0,d1.w)
CODE_D8DA63:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

; ---------------------------------------------------------------------------
CODE_D8DB75:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8DB7A_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_D8DB7A,x)

DATA_D8DB7A_68k:
	dc.l	CODE_D8DB80
	dc.l	CODE_D8DBA7
	dc.l	CODE_D8DBB0

CODE_D8DB80:
	move.b	$09(a5), d0
	cmp.b	(W+$1DC9).w, d0
	bne	CODE_D8DBA6
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$40, d0
	move.b	d0, $32(a5)
	move.b	#$F6, d0
	moveq	#3, d2				; LDY #$03
	jsr	CODE_C031B7
	move.b	#$F0, d0
	moveq	#0, d1
	move.b	(W+$0C05).w, d1			; LDX.w $0C05 (X8)
	cmpi.b	#$80, d1
	blo	CODE_D8DBA2			; BCC
	move.b	#$B0, d0
CODE_D8DBA2:
	jsr	CODE_C30EB0
CODE_D8DBA6:
	rts

CODE_D8DBA7:
	subq.b	#1, $32(a5)
	bne	CODE_D8DBAF
	move.b	#$04, d0
	move.b	d0, $03(a5)
CODE_D8DBAF:
	rts

CODE_D8DBB0:
	move.b	(W+$0C02).w, d0
	cmpi.b	#$00, d0
	bne	CODE_D8DBED
	move.b	(W+$0C03).w, d0
	beq	CODE_D8DBED
	move.b	(W+$0C67).w, d0
	btst	#1, d0				; BIT #$02 : BNE
	bne	CODE_D8DBCA
	move.b	#$02, d0
	or.b	d0, (W+$0C67).w			; TSB.w $0C67
	bra	CODE_D8DBED
CODE_D8DBCA:
	move.b	#$25, d0
	jsr	CODE_C030B7
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	$39(a5)
	LDW	(W+$1DFC).w, d0			; REP #$21 : LDA $1DFC (C=0)
	addi.w	#$0080, d0			; ADC #$0080
	STWB	d0, $05(a5), $06(a5)		; STA $05 (odd)
	LDW	(W+$1E00).w, d0			; SEC : LDA $1E00 : SBC #$0030
	subi.w	#$0030, d0
	STW	d0, $08(a5)
CODE_D8DBED:
	rts

; ---------------------------------------------------------------------------
CODE_D8DBEE:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8DBF3_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_D8DBF3,x)

DATA_D8DBF3_68k:
	dc.l	CODE_D8DBFF
	dc.l	CODE_D8DC1C
	dc.l	CODE_D8DC3C
	dc.l	CODE_D8DC53
	dc.l	CODE_D8DC66
	dc.l	CODE_D8DC73

CODE_D8DBFF:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$40, d0
	andi.b	#$BF, $14(a5)			; TRB $14
	move.w	#$FE00, d0			; REP #$20
	STW	d0, $1A(a5)
	clr.w	$18(a5)
	move.b	#$00, d0			; SEP #$20
	move.b	d0, $1C(a5)
CODE_D8DC1C:
	LDW	(W+$1E00).w, d0			; REP #$21 : LDA $1E00 (C=0)
	addi.w	#$0040, d0			; ADC #$0040
	LDW	$08(a5), d3
	cmp.w	d3, d0				; CMP $08
	bhs	CODE_D8DC35			; BCS
	STW	d0, $08(a5)
	move.b	#$04, d0			; SEP #$20
	move.b	d0, $03(a5)
	move.b	#$20, d0
	move.b	d0, $32(a5)
	rts
CODE_D8DC35:
	jsr	CODE_C102A9
	rts

CODE_D8DC3C:
	subq.b	#1, $32(a5)
	bne	CODE_D8DC52
	move.b	#$06, d0
	move.b	d0, $03(a5)
	jsr	CODE_C302C0
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$20, d0
	move.b	d0, $32(a5)
CODE_D8DC52:
	rts

CODE_D8DC53:
	subq.b	#1, $32(a5)
	bne	CODE_D8DC65
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	#$40, d0
	jsr	CODE_C031DA
	move.b	#$60, d0
	move.b	d0, $32(a5)
CODE_D8DC65:
	rts

CODE_D8DC66:
	subq.b	#1, $32(a5)
	bne	CODE_D8DC72
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	move.b	#$06, d0
	move.b	d0, $32(a5)
CODE_D8DC72:
	rts

CODE_D8DC73:
	jsr	CODE_C302D0
	bcc	CODE_D8DC7F			; carry-return convention
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_D8DC7F:
	rts

; ---------------------------------------------------------------------------
CODE_D8DC80:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8DC85_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_D8DC85,x)

DATA_D8DC85_68k:
	dc.l	CODE_D8DC91
	dc.l	CODE_D8DCAA
	dc.l	CODE_D8DCD4
	dc.l	CODE_D8DCE1
	dc.l	CODE_D8DCFF
	dc.l	CODE_D8DD32

CODE_D8DC91:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	d0, $2F(a5)
	clr.b	(W+$00BC).w
	move.b	#$3F, d0
	move.b	d0, (W+$00BD).w
	clr.b	(W+$00BE).w
	clr.b	(W+$00BF).w
	clr.b	(W+$00C0).w
	clr.b	$32(a5)
CODE_D8DCAA:
	move.b	$32(a5), d0			; CLC : LDA $32 : ADC #$08
	addi.b	#$08, d0
	move.b	d0, $32(a5)
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
	cmpi.b	#$1F, d0
	blo	CODE_D8DCD3			; BCC
	move.b	#$1F, d0
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$01, d0
	move.b	d0, $32(a5)
	move.b	d0, $39(a5)
CODE_D8DCD3:
	rts

CODE_D8DCD4:
	subq.b	#1, $32(a5)
	bne	CODE_D8DCE0
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$1F, d0
	move.b	d0, $32(a5)
CODE_D8DCE0:
	rts

CODE_D8DCE1:
	move.b	$32(a5), d0			; SEC : LDA $32 : SBC #$03
	subq.b	#3, d0
	bpl	CODE_D8DCEA
	move.b	#$00, d0
CODE_D8DCEA:
	move.b	d0, $32(a5)
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
	tst.b	d0				; BNE (flags from LDA/SBC; stores keep them)
	bne	CODE_D8DCFE
	move.b	#$08, d0
	move.b	d0, $03(a5)
	clr.b	(W+$00BD).w
CODE_D8DCFE:
	rts

CODE_D8DCFF:
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	moveq	#0, d1				; TAX
	move.b	d0, d1
	lea	DATA_80C176, a0			; REP #$20 : LDA.w DATA_80C176,x : AND #$00FF
	moveq	#0, d0
	move.b	(a0,d1.w), d0
	LDW	(W+$1DFC).w, d3
	add.w	d3, d0				; CLC : ADC.w $1DFC
	STWB	d0, $05(a5), $06(a5)		; STA $05 (odd)
	lea	DATA_80C186, a0
	moveq	#0, d0
	move.b	(a0,d1.w), d0			; LDA.w DATA_80C186,x : AND #$00FF
	LDW	(W+$1E00).w, d3
	add.w	d3, d0				; CLC : ADC.w $1E00
	STW	d0, $08(a5)
	jsr	CODE_C1023D			; SEP #$20
	andi.b	#$03, d0
	moveq	#0, d1				; TAX
	move.b	d0, d1
	lea	DATA_80C196, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $32(a5)
CODE_D8DD32:
	subq.b	#1, $32(a5)
	bne	CODE_D8DD3C
	move.b	#$06, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_D8DD3C:
	rts

; ---------------------------------------------------------------------------
CODE_D8DD3D:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8DD42_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_D8DD42,x)

DATA_D8DD42_68k:
	dc.l	CODE_D8DD48
	dc.l	CODE_D8DD58
	dc.l	CODE_D8DD6B

CODE_D8DD48:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$07, d0
	jsr	CODE_C03C3C
	clr.b	$39(a5)
	move.b	#$20, d0
	move.b	d0, $32(a5)
CODE_D8DD58:
	subq.b	#1, $32(a5)
	bne	CODE_D8DD6A
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$60, d0
	move.b	d0, $32(a5)
	clr.b	$35(a5)
	clr.b	$38(a5)
	clr.b	$2F(a5)
CODE_D8DD6A:
	rts

CODE_D8DD6B:
	subq.b	#1, $32(a5)
	bne	CODE_D8DD75
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_D8DD75:
	rts
