; ---------------------------------------------------------------------------
; unit583: Bank $C2 upper-half routines (CODE_C2A068..CODE_C2A38D).
; D = ???? (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C2A068:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2A099_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C30450
	beq.s	CODE_C2A094
	bcs.s	CODE_C2A094
	bpl.s	CODE_C2A094
	jsr	CODE_C10165
	jsr	CODE_C107BF
CODE_C2A081:
	moveq	#0, d0				; REP #$30 : LDA $3C : AND #$00FF
	move.b	$3C(a5), d0
	beq.s	CODE_C2A08F
	LDW	$32(a5), d1			; LDX $32
	lea	(W).w, a0
	clr.b	$34(a0,d1.w)			; STZ $0034,x (16-bit)
	clr.b	$35(a0,d1.w)
CODE_C2A08F:
	andi.w	#$00FF, d1			; keep X8 invariant on exit
	andi.w	#$00FF, d2
	jsr	CODE_C108EF
	rts

CODE_C2A094:
	jsr	CODE_C03C9E
	rts

DATA_C2A099_68k:
	dc.l	CODE_C2A0A5
	dc.l	CODE_C2A0F3
	dc.l	CODE_C2A175
	dc.l	CODE_C2A1AC
	dc.l	CODE_C2A1EE
	dc.l	CODE_C2A0E5

CODE_C2A0A5:
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.w	d0, -(sp)			; PHA
	jsr	CODE_C3024A
	move.w	(sp)+, d0			; PLA
	or.b	d0, $14(a5)			; TSB $14
	move.b	#$08, d0
	move.b	d0, $0F(a5)
	moveq	#0, d1
	move.b	$0B(a5), d1
	lea	(DATA_80B2CE).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	clr.w	$3C(a5)				; REP #$30 : STZ $3C
	moveq	#0, d0
	move.b	$0B(a5), d0
	add.w	d0, d0
	move.w	d0, d1				; TAX (X16)
	lea	(DATA_80B2BD).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0	; LDA DATA_80B2BD,x : STA $23 (odd)
	STWB	d0, $23(a5), $24(a5)
	move.w	#$0100, d0
	STW	d0, $1A(a5)
	clr.w	$34(a5)
	clr.w	$3A(a5)
	move.w	#$0001, d0
	STW	d0, $36(a5)
	LDWB	$05(a5), $06(a5), d0		; LDA $05 : STA $38
	STW	d0, $38(a5)
	rts

CODE_C2A0E5:
	tst.b	(W+$0BE8).w
	beq.s	CODE_C2A0EE
	move.b	#$02, d0
	move.b	d0, $01(a5)
CODE_C2A0EE:
	jsr	CODE_C10A4A
	rts

CODE_C2A0F3:
	tst.b	(W+$0BE8).w
	bne.s	CODE_C2A0FD
	move.b	#$0A, d0
	move.b	d0, $01(a5)
	rts

CODE_C2A0FD:
	LDW	$34(a5), d3			; REP #$30 : INC $34
	addq.w	#1, d3
	STW	d3, $34(a5)
	jsr	CODE_C10270
	LDW	$0E(a5), d0			; LDA $0E (16-bit)
	beq.s	CODE_C2A14F
	jsr	CODE_C10A4A
	bcs.s	CODE_C2A132
	LDW	$32(a5), d1			; LDX $32
	lea	(W).w, a0
	moveq	#0, d0
	move.b	$39(a0,d1.w), d0		; LDA $0039,x : AND #$00FF
	bne.s	CODE_C2A132
	LDW	$34(a5), d0
	cmpi.w	#$006C, d0
	bne.s	CODE_C2A14F
	LDWB	$01(a5), $02(a5), d3		; INC $01 : INC $01 (16-bit, odd)
	addq.w	#2, d3
	STWB	d3, $01(a5), $02(a5)
	move.w	#$0220, d0			; LDA #$0220 : BIT $13 (A16: V = bit 6 of $14) : BVC
	btst	#6, $14(a5)
	beq.s	CODE_C2A12F
	neg.w	d0
CODE_C2A12F:
	STW	d0, $18(a5)
	rts

CODE_C2A132:
	LDW	(W+$0C26).w, d0
	andi.w	#$0002, d0
	beq.s	CODE_C2A14F
	LDWB	(W+$0C25).w, (W+$0C26).w, d3	; ORA $0C25 (odd, 16-bit)
	or.w	d3, d0
	andi.w	#$0001, d0
	beq.s	CODE_C2A14F
	LDW	$3A(a5), d0			; INC $3A : LDA $3A
	addq.w	#1, d0
	STW	d0, $3A(a5)
	cmpi.w	#$0003, d0
	bne.s	CODE_C2A14F
	jsr	CODE_C30ABC
CODE_C2A14F:
	LDW	$34(a5), d0
	cmpi.w	#$0058, d0
	blo.s	CODE_C2A166
	cmpi.w	#$0070, d0
	bhs.s	CODE_C2A166
	moveq	#0, d0				; LDA $00D2 : AND #$0001
	move.b	(W+$00D2).w, d0
	andi.w	#$0001, d0
	LDW	$38(a5), d3			; CLC : ADC $38 : STA $05
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
CODE_C2A166:
	LDW	$08(a5), d0
	LDW	(W+$1DC8).w, d3			; SEC : SBC $1DC8
	sub.w	d3, d0
	andi.w	#$FF00, d0
	beq.s	CODE_C2A174
	bra.w	CODE_C2A081

CODE_C2A174:
	rts

CODE_C2A175:
	tst.b	(W+$0BE8).w
	bne.s	CODE_C2A187
	move.b	#$08, d0
	move.b	d0, $01(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	clr.b	$18(a5)
	clr.b	$19(a5)
	rts

CODE_C2A187:
	jsr	CODE_C10257			; REP #$30
	jsr	CODE_C10270
	LDW	$08(a5), d0
	cmpi.w	#$0158, d0
	bhs.s	CODE_C2A1AB
	LDWB	$01(a5), $02(a5), d3		; INC $01 : INC $01 (16-bit, odd)
	addq.w	#2, d3
	STWB	d3, $01(a5), $02(a5)
	clr.w	$18(a5)
	clr.w	$1A(a5)
	LDW	$32(a5), d1			; LDX $32
	lea	(W).w, a0
	move.w	a5, d0				; TDC : STA $0034,x
	subi.w	#$8000, d0
	STWB	d0, $34(a0,d1.w), $35(a0,d1.w)
	LDW	$3C(a5), d3			; INC $3C
	addq.w	#1, d3
	STW	d3, $3C(a5)
	clr.b	$36(a0,d1.w)			; STZ $0036,x (16-bit)
	clr.b	$37(a0,d1.w)
CODE_C2A1AB:
	rts

CODE_C2A1AC:
	tst.b	(W+$0BE8).w
	bne.s	CODE_C2A1C1
	move.b	#$08, d0
	move.b	d0, $01(a5)
	clr.w	$1A(a5)				; REP #$30
	clr.w	$18(a5)
	LDW	$32(a5), d1			; LDX $32
	lea	(W).w, a0
	clr.b	$34(a0,d1.w)			; STZ $0034,x (16-bit)
	clr.b	$35(a0,d1.w)
	rts

CODE_C2A1C1:
	subq.b	#1, $36(a5)
	bne.s	CODE_C2A1ED
	jsr	CODE_C1023D
	andi.b	#$1F, d0
	addi.b	#$20, d0
	move.b	d0, $36(a5)
	jsr	CODE_C108C5
	bne.s	CODE_C2A1ED
	lea	(W).w, a0			; X16 from CODE_C108C5
	addq.b	#1, $00(a0,d1.w)
	move.b	#$09, d0
	move.b	d0, $0A(a0,d1.w)
	clr.b	$01(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$30 : LDA $05 : STA $0005,x
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	LDW	$08(a5), d0			; LDA $08 : STA $0008,x
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
CODE_C2A1ED:
	rts

CODE_C2A1EE:
	jsr	CODE_C102A9			; REP #$30
	LDW	$08(a5), d0
	bra.w	CODE_C2A166

CODE_C2A1F9:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2A233_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	tst.b	$0E(a5)
	beq.s	CODE_C2A20E
	jsr	CODE_C10A4A
CODE_C2A20E:
	LDW	$34(a5), d1			; REP #$30 : LDX $34
	beq.s	CODE_C2A230
	lea	(W).w, a0
	LDWB	$05(a5), $06(a5), d0		; LDA $05 : STA $0005,x
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	LDW	$08(a5), d0			; LDA $08 : CLC : ADC #$001A : CLC : ADC $36
	addi.w	#$001A, d0
	LDW	$36(a5), d3
	add.w	d3, d0
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
	addq.w	#1, d3				; INC $36
	STW	d3, $36(a5)
	move.w	#$0004, d0			; LDA #$0004 : CMP $36 : BCS
	cmp.w	d3, d0
	bhs.s	CODE_C2A230
	STW	d0, $36(a5)
CODE_C2A230:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

DATA_C2A233_68k:
	dc.l	CODE_C2A23B
	dc.l	CODE_C2A317
	dc.l	CODE_C2A2AE
	dc.l	CODE_C2A2A4

CODE_C2A23B:
	jsr	CODE_C3024A
	move.b	#$05, d0
	move.b	d0, $38(a5)
	jsr	CODE_C03C3C
	ori.b	#$30, $14(a5)			; LDA #$30 : TSB $14
	andi.b	#$BF, $14(a5)			; LDA #$40 : TRB $14
	clr.b	$39(a5)
	move.w	#$FFB0, d1			; REP #$30 : LDX #$FFB0
	moveq	#0, d0
	move.b	$0B(a5), d0
	andi.w	#$007F, d0
	bne.s	CODE_C2A269
	LDWB	$01(a5), $02(a5), d3		; INC $01 : INC $01 (16-bit, odd)
	addq.w	#2, d3
	STWB	d3, $01(a5), $02(a5)
	ori.b	#$40, $14(a5)			; LDA #$0040 : TSB $14
	moveq	#0, d1
CODE_C2A269:
	move.w	d1, d0				; TXA : CLC : ADC $05 : STA $32
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0
	STW	d0, $32(a5)
	move.w	#$00B8, d0			; LDA #$00B8 : BIT $13 (A16: V = bit 6 of $14) : BVS
	btst	#6, $14(a5)
	bne.s	CODE_C2A27A
	neg.w	d0
CODE_C2A27A:
	STW	d0, $18(a5)
	clr.w	$34(a5)
	move.w	#$B2D1, d0			; LDA #DATA_80B2D1 : STA $23 (odd)
	STWB	d0, $23(a5), $24(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$01(a5), d0
	move.b	d0, $3A(a5)
	move.b	#$06, d0
	move.b	d0, $01(a5)
	rts

CODE_C2A28E:
	tst.b	(W+$0BE8).w
	bne.s	CODE_C2A2A3
	move.b	d1, $3A(a5)			; STX $3A (X8)
	move.b	#$06, d0
	move.b	d0, $01(a5)
	move.b	#$05, d0
	move.b	d0, $38(a5)
	jsr	CODE_C03C3C
	addq.l	#4, sp				; PLA : PLA (drop 68k return address)
CODE_C2A2A3:
	rts

CODE_C2A2A4:
	tst.b	(W+$0BE8).w
	beq.s	CODE_C2A2AD
	move.b	$3A(a5), d0
	move.b	d0, $01(a5)
CODE_C2A2AD:
	rts

CODE_C2A2AE:
	bsr.s	CODE_C2A28E
	jsr	CODE_C10257			; REP #$30
	LDW	$32(a5), d0
	addi.w	#$0050, d0
	LDWB	$05(a5), $06(a5), d3
	cmp.w	d3, d0				; CMP $05 : BCS
	bhs.s	CODE_C2A315
	STWB	d0, $05(a5), $06(a5)
	LDW	$18(a5), d0
	neg.w	d0
	STW	d0, $18(a5)
	eori.b	#$40, $14(a5)			; LDA $14 : EOR #$0040 : STA $14
	LDWB	$01(a5), $02(a5), d3		; DEC $01 : DEC $01 (16-bit, odd)
	subq.w	#2, d3
	STWB	d3, $01(a5), $02(a5)
	bsr.w	CODE_C2A36E
	move.w	#$FF8C, d0
	STW	d0, (W+$0000).w
	moveq	#0, d0
	move.b	$0B(a5), d0
	andi.w	#$007F, d0
	bne.s	CODE_C2A315
CODE_C2A2E6:
	jsr	CODE_C10893
	bne.s	CODE_C2A315
	lea	(W).w, a0			; X16 from CODE_C10893
	addq.b	#1, $00(a0,d1.w)
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)
	move.w	a5, d0				; REP #$30 : TDC : STA $0032,x
	subi.w	#$8000, d0
	STWB	d0, $32(a0,d1.w), $33(a0,d1.w)
	move.w	#$002E, d0
	STWB	d0, $0A(a0,d1.w), $0B(a0,d1.w)
	clr.b	$01(a0,d1.w)			; STZ $0001,x (16-bit)
	clr.b	$02(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; LDA $05 : CLC : ADC $0000 : STA $0005,x
	LDW	(W+$0000).w, d3
	add.w	d3, d0
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	LDW	$08(a5), d0			; LDA $08 : CLC : ADC #$00A0 : STA $0008,x
	addi.w	#$00A0, d0
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
CODE_C2A315:
	bra.s	CODE_C2A34B

CODE_C2A317:
	bsr.w	CODE_C2A28E
	jsr	CODE_C10257			; REP #$30
	LDW	$32(a5), d0
	LDWB	$05(a5), $06(a5), d3
	cmp.w	d3, d0				; CMP $05 : BCC
	blo.s	CODE_C2A315
	STWB	d0, $05(a5), $06(a5)
	LDW	$18(a5), d0
	neg.w	d0
	STW	d0, $18(a5)
	eori.b	#$40, $14(a5)
	LDWB	$01(a5), $02(a5), d3		; INC $01 : INC $01 (16-bit, odd)
	addq.w	#2, d3
	STWB	d3, $01(a5), $02(a5)
	bsr.s	CODE_C2A36E
	move.w	#$0074, d0
	STW	d0, (W+$0000).w
	moveq	#0, d0
	move.b	$0B(a5), d0
	andi.w	#$007F, d0
	bne.s	CODE_C2A2E6
CODE_C2A34B:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	clr.b	$39(a5)
	jsr	CODE_C30F35
	bcc.s	CODE_C2A35F
	move.b	$34(a5), d0
	or.b	$35(a5), d0
	bne.s	CODE_C2A361
	moveq	#0, d0
	bra.s	CODE_C2A363

CODE_C2A35F:
	addq.b	#1, $39(a5)
CODE_C2A361:
	move.b	#$01, d0
CODE_C2A363:
	cmp.b	$38(a5), d0
	beq.s	CODE_C2A36D
	move.b	d0, $38(a5)
	jsr	CODE_C03C3C
CODE_C2A36D:
	rts

CODE_C2A36E:
	LDW	$34(a5), d1			; A16/X16: LDX $34
	beq.s	CODE_C2A38D
	clr.w	$34(a5)
	lea	(W).w, a0
	moveq	#0, d0
	move.b	$00(a0,d1.w), d0
	beq.s	CODE_C2A38D
	moveq	#0, d0
	move.b	$0A(a0,d1.w), d0
	cmpi.w	#$002E, d0
	bne.s	CODE_C2A38D
	LDWB	$01(a0,d1.w), $02(a0,d1.w), d3	; INC $0001,x : INC $0001,x (16-bit, odd)
	addq.w	#2, d3
	STWB	d3, $01(a0,d1.w), $02(a0,d1.w)
CODE_C2A38D:
	rts
