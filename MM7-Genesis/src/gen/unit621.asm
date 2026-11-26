; ---------------------------------------------------------------------------
; unit621: Bank $C2 routines CODE_C2CE43..CODE_C2D129.
; D = object slot (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C2CE43:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2CE48_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2CE48_68k:
	dc.l	CODE_C2CE4E
	dc.l	CODE_C2CEDB
	dc.l	CODE_C2D555

CODE_C2CE4E:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2CE53_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2CE53_68k:
	dc.l	CODE_C2CE59
	dc.l	CODE_C2CE76
	dc.l	CODE_C2CE7F

CODE_C2CE59:
	move.b	#$F6, d0
	moveq	#$03, d2
	jsr	CODE_C031B7
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$40, d0
	move.b	d0, $35(a5)
	jsr	CODE_C30353
	bcs.s	CODE_C2CE75
	move.b	#$F0, d0
	jsr	CODE_C30EB0
CODE_C2CE75:
	rts

CODE_C2CE76:
	subq.b	#1, $35(a5)
	bne.s	CODE_C2CE7E
	move.b	#$04, d0
	move.b	d0, $02(a5)
CODE_C2CE7E:
	rts

CODE_C2CE7F:
	jsr	CODE_C302EB
	bcs.s	CODE_C2CEDA
	clr.b	$02(a5)
	move.b	#$40, d0
	move.b	d0, $15(a5)
	move.b	#$0A, d0
	move.b	d0, $33(a5)
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$08, d0
	move.b	d0, $0F(a5)
	move.b	#$58, d0
	move.b	d0, $12(a5)
	clr.b	$2E(a5)
	move.b	#$04, d0
	move.b	d0, $31(a5)
	move.b	#$0B, d0
	move.b	d0, $30(a5)
	clr.b	$2F(a5)
	clr.b	$32(a5)
	move.w	#$C9AD, d0			; REP #$20 : LDA #DATA_81C9AD
	STW	d0, $2C(a5)
	LDW	(W+$1DC8).w, d0
	subi.w	#$0030, d0
	STW	d0, $08(a5)
	move.w	#$B8F6, d0			; LDA #DATA_80B8F6
	STWB	d0, $23(a5), $24(a5)
	move.b	#$04, d0			; SEP #$20
	move.b	d0, $38(a5)
	move.b	#$7B, d0
	moveq	#$50, d1
	jsr	CODE_C008F4
	move.b	#$0B, d0
	jsr	CODE_C03C3C
	jsr	CODE_C03A99
	move.b	#$02, d0
	move.b	d0, $01(a5)
CODE_C2CEDA:
	rts

CODE_C2CEDB:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2D02B_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	move.b	$02(a5), d0
	cmpi.b	#$0A, d0
	bne.s	CODE_C2CEF8
	move.b	$17(a5), d0
	andi.b	#$08, d0
	beq.s	CODE_C2CEF8
	move.b	#$7E, d0
	moveq	#$50, d1
	jsr	CODE_C008F4
CODE_C2CEF8:
	move.b	$17(a5), d0
	andi.b	#$07, d0
	lsl.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80B8E8).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0	; REP #$20 : LDA DATA_80B8E8,x
	STWB	d0, $23(a5), $24(a5)
	move.b	$33(a5), d0			; SEP #$20
	or.b	d0, $14(a5)			; TSB $14
	move.b	$2E(a5), d0
	move.b	d0, $34(a5)
	moveq	#$0B, d1
	move.b	$02(a5), d0
	cmpi.b	#$04, d0
	beq.s	CODE_C2CF29
	cmpi.b	#$0C, d0
	bne.s	CODE_C2CF29
	bra.s	CODE_C2CF27

CODE_C2CF1D:
	move.b	$03(a5), d0
	cmpi.b	#$08, d0
	bmi.s	CODE_C2CF29
	cmpi.b	#$0C, d0
	bpl.s	CODE_C2CF29
CODE_C2CF27:
	moveq	#0, d1
CODE_C2CF29:
	move.b	d1, $30(a5)
	move.b	$02(a5), d0
	cmpi.b	#$08, d0
	bne.s	CODE_C2CF3B
	move.b	$03(a5), d0
	cmpi.b	#$0E, d0
	beq.s	CODE_C2CF3B
	cmpi.b	#$06, d0
	bpl.s	CODE_C2CFA3
CODE_C2CF3B:
	move.b	(W+$0C2E).w, d0
	beq.s	CODE_C2CFA6
	jsr	CODE_C30450
	beq.s	CODE_C2CFA6
	bpl.s	CODE_C2CF55
	move.b	$32(a5), d0
	bne.s	CODE_C2CFA6
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	jmp	CODE_C2D555

CODE_C2CF55:
	move.b	$32(a5), d0
	bne.s	CODE_C2CFA6
	move.b	#$3C, d0
	move.b	d0, $32(a5)
	move.b	(W+$0BDE).w, d0
	cmpi.b	#$04, d0
	beq.s	CODE_C2CF68
	cmpi.b	#$0D, d0
	bne.s	CODE_C2CF75
CODE_C2CF68:
	move.b	#$0C, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	$32(a5)
	jsr	CODE_C2D4CC
	bra.s	CODE_C2CFA6

CODE_C2CF75:
	cmpi.b	#$13, d0
	bne.s	CODE_C2CF84
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	jsr	CODE_C2D44C
	bra.s	CODE_C2CFCA

CODE_C2CF84:
	move.b	(W+$0BDE).w, d0
	cmpi.b	#$0A, d0
	beq.s	CODE_C2CF8F
	cmpi.b	#$12, d0
	bne.s	CODE_C2CF93
CODE_C2CF8F:
	clr.b	$32(a5)
	bra.s	CODE_C2CFCA

CODE_C2CF93:
	move.b	$30(a5), d0
	beq.s	CODE_C2CFCA
	move.b	#$19, d0
	jsr	CODE_C031DA
	andi.b	#$F1, $14(a5)			; LDA #$0E : TRB $14
	bra.s	CODE_C2CFCA

CODE_C2CFA3:
	jsr	CODE_C2D632
CODE_C2CFA6:
	move.b	$32(a5), d0
	beq.s	CODE_C2CFCA
	move.b	$34(a5), d0
	move.b	d0, $2E(a5)
	move.b	$32(a5), d0
	andi.b	#$01, d0
	bne.s	CODE_C2CFBA
	move.b	$33(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	bra.s	CODE_C2CFC8

CODE_C2CFBA:
	move.b	$02(a5), d0
	cmpi.b	#$0A, d0
	beq.s	CODE_C2CFC8
	move.b	$30(a5), d0
	beq.s	CODE_C2CFC8
	andi.b	#$F1, $14(a5)			; LDA #$0E : TRB $14
CODE_C2CFC8:
	subq.b	#1, $32(a5)
CODE_C2CFCA:
	move.b	$02(a5), d0
	cmpi.b	#$0C, d0
	beq.s	CODE_C2CFDA
	cmpi.b	#$08, d0
	bne.s	CODE_C2D01E
	move.b	$03(a5), d0
	cmpi.b	#$02, d0
	bne.s	CODE_C2D022
CODE_C2CFDA:
	move.b	(W+$0C2E).w, d0
	beq.s	CODE_C2D01E
	move.b	(W+$0C2F).w, d0
	or.b	(W+$0BCA).w, d0
	bne.s	CODE_C2D01E
	LDWB	$23(a5), $24(a5), d1		; REP #$10 : LDX $23 : STX $3A
	STW	d1, $3A(a5)
	move.w	#$B935, d1			; LDX #DATA_80B935 : STX $23
	STWB	d1, $23(a5), $24(a5)
	move.w	#$0C00, d1
	jsr	CODE_C30371
	move	sr, d7				; preserve carry across SEP #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move	d7, ccr
	bcc.s	CODE_C2D016
	LDW	$3A(a5), d0			; REP #$20 : LDA $3A : STA $23
	STWB	d0, $23(a5), $24(a5)
	jsr	CODE_C30BBE			; SEP #$20
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$0B, d0
	move.b	d0, $30(a5)
	jsr	CODE_C2D30E
	bra.s	CODE_C2D022

CODE_C2D016:
	LDW	$3A(a5), d0			; REP #$20 : LDA $3A : STA $23
	STWB	d0, $23(a5), $24(a5)
CODE_C2D01E:
	jsr	CODE_C3054F
CODE_C2D022:
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

DATA_C2D02B_68k:
	dc.l	CODE_C2D039
	dc.l	CODE_C2D11B
	dc.l	CODE_C2D12A
	dc.l	CODE_C2D20D
	dc.l	CODE_C2D268
	dc.l	CODE_C2D44C
	dc.l	CODE_C2D4CC

CODE_C2D039:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2D03E_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2D03E_68k:
	dc.l	CODE_C2D04A
	dc.l	CODE_C2D05F
	dc.l	CODE_C2D0BC
	dc.l	CODE_C2D0F3
	dc.l	CODE_C2D107
	dc.l	CODE_C2D110

CODE_C2D04A:
	clr.w	$1A(a5)				; REP #$20 : STZ $1A : STZ $18
	clr.w	$18(a5)
	move.b	#$40, d0			; SEP #$20
	move.b	d0, $1C(a5)
	clr.b	$37(a5)
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	d0, $29(a5)
	rts

CODE_C2D05F:
	move.b	$37(a5), d0
	beq.s	CODE_C2D081
	move.b	$29(a5), d0
	bne.s	CODE_C2D06B
	move.b	#$01, d0
	move.b	d0, $29(a5)
CODE_C2D06B:
	move.b	$13(a5), d0
	cmpi.b	#$07, d0
	bne.s	CODE_C2D081
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C2D081
	LDW	$08(a5), d0			; REP #$21 : LDA $08 : ADC #$FFD9
	addi.w	#$FFD9, d0
	STW	d0, $08(a5)
CODE_C2D081:
	jsr	CODE_C102A9
	LDW	$1A(a5), d0			; REP #$21 : LDA $1A : CMP #$FA00
	cmpi.w	#$FA00, d0
	shs	d4				; save SNES carry for ADC #$0060
	bpl.s	CODE_C2D093
	move.w	#$FA00, d0
	STW	d0, $1A(a5)
CODE_C2D093:
	LDW	(W+$1DC8).w, d0			; LDA $1DC8 : ADC #$0060 (live carry)
	addi.w	#$0060, d0
	tst.b	d4
	beq.s	CODE_C2D093_nc
	addq.w	#1, d0
CODE_C2D093_nc:
	LDW	$08(a5), d3
	cmp.w	d3, d0				; CMP $08 / SEP #$20 / BPL
	bpl.s	CODE_C2D0BB
	jsr	CODE_C10301
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02
	beq.s	CODE_C2D0BB
	clr.b	$29(a5)
	move.b	#$0C, d0
	jsr	CODE_C03C3C
	move.b	#$4E, d0
	jsr	CODE_C031DA
	move.b	#$04, d0
	move.b	d0, $03(a5)
CODE_C2D0BB:
	rts

CODE_C2D0BC:
	jsr	CODE_C2D58A
	bne.s	CODE_C2D0F2
	moveq	#$0D, d2
	moveq	#$06, d1
	move.b	$37(a5), d0
	cmpi.b	#$02, d0
	beq.s	CODE_C2D0EB
	addq.b	#1, $37(a5)
	move.b	$37(a5), d0
	lsl.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80B93E).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0	; REP #$20 : LDA DATA_80B93E,x
	STW	d0, $1A(a5)
	move.w	#$0100, d0
	STW	d0, $18(a5)
	clr.b	$1D(a5)				; A16 STZ $1D (odd -> 2 bytes)
	clr.b	$1E(a5)
	move.b	#$5A, d0			; SEP #$20
	jsr	CODE_C031DA
	moveq	#$02, d1
	moveq	#$10, d2
CODE_C2D0EB:
	move.b	d1, $03(a5)
	move.b	d2, d0
	jsr	CODE_C03C3C
CODE_C2D0F2:
	rts

CODE_C2D0F3:
	jsr	CODE_C2D58A
	bne.s	CODE_C2D106
	move.b	#$0E, d0
	jsr	CODE_C03C3C
	jsr	CODE_C302C0
	move.b	#$08, d0
	move.b	d0, $03(a5)
CODE_C2D106:
	rts

CODE_C2D107:
	jsr	CODE_C2D58A
	bne.s	CODE_C2D106
	move.b	#$0A, d0
	move.b	d0, $03(a5)
CODE_C2D110:
	jsr	CODE_C302D0
	bcc.s	CODE_C2D106
	clr.b	$37(a5)
	jmp	CODE_C2D60A

CODE_C2D11B:
	jsr	CODE_C30163
	subq.b	#1, $35(a5)
	bne.s	CODE_C2D129
	move.b	$38(a5), d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C2D129:
	rts
