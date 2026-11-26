; ---------------------------------------------------------------------------
; unit505: Bank $C2 enemy routine (CODE_C2220B..CODE_C224DE).
; D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C2220B:
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C22210_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C22210_68k:
	dc.l	CODE_C22216
	dc.l	CODE_C22216
	dc.l	CODE_C224DF

CODE_C22216:
	move.b	$34(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C22241_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	move.b	#$02, d0
	move.b	d0, $30(a5)
	jsr	CODE_C30450
	beq	CODE_C2223C
	bpl	CODE_C22238
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
	rts

CODE_C22238:
	andi.b	#$F1, $14(a5)			; LDA #$0E : TRB $14
	move.b	#$0E, d0
CODE_C2223C:
	jsr	CODE_C3054F
	rts

DATA_C22241_68k:
	dc.l	CODE_C22247
	dc.l	CODE_C22285
	dc.l	CODE_C2245B

CODE_C22247:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+($FD25-$8000)).l, d0	; LDA $7EFD25
	move.b	d0, $15(a5)
	move.b	(WRAM7E+($FE25-$8000)).l, d0	; LDA $7EFE25
	move.b	d0, $34(a5)
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$17, d0
	move.b	d0, $12(a5)
	move.b	#$10, d0
	move.b	d0, $2E(a5)
	move.b	#$02, d0
	move.b	d0, $31(a5)
	jsr	CODE_C30163
	; REP #$20
	move.w	#$A9DD, d0			; LDA #DATA_80A9DD
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	; SEP #$20
	clr.b	$29(a5)
	clr.b	$35(a5)
	clr.b	$2F(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	rts

CODE_C22285:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C222A2_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C100F0
	bcc	CODE_C22299
	jsr	CODE_C108DE
	rts

CODE_C22299:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

DATA_C222A2_68k:
	dc.l	CODE_C222A8
	dc.l	CODE_C222D6
	dc.l	CODE_C223B7

CODE_C222A8:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C222AD_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C222AD_68k:
	dc.l	CODE_C222B1
	dc.l	CODE_C222BB

CODE_C222B1:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
CODE_C222BB:
	move.b	$13(a5), d0
	cmpi.b	#$0C, d0
	bne	CODE_C222D5
	moveq	#0, d1
	move.b	#$A0, d1			; LDX #$A0
	move.b	$0B(a5), d0
	beq	CODE_C222C9
	moveq	#$60, d1			; LDX #$60
CODE_C222C9:
	jsr	CODE_C301B4
	bcc	CODE_C222D5
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C222D5:
	rts

CODE_C222D6:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C222DB_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C222DB_68k:
	dc.l	CODE_C222E5
	dc.l	CODE_C222F6
	dc.l	CODE_C22364
	dc.l	CODE_C22379
	dc.l	CODE_C223A6

CODE_C222E5:
	move.b	#$02, d0
	move.b	d0, $03(a5)
CODE_C222E9:
	moveq	#0, d1
	move.b	$35(a5), d1			; LDX $35
	lea	(DATA_80AA01).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	move.b	#$18, d0
	move.b	d0, $32(a5)
CODE_C222F6:
	subq.b	#1, $32(a5)
	bne	CODE_C22363
	moveq	#0, d1
	move.b	$35(a5), d1			; LDX $35
	; REP #$20 : LDA DATA_80AA0D,x : AND #$00FF : STA $0000 : SEP #$20
	lea	(DATA_80AA0D).l, a0
	moveq	#0, d0
	move.b	(a0,d1.w), d0
	STW	d0, (W+$0000).w
	jsr	CODE_C10889			; returns X16 in d1, Z=1 on success
	bne	CODE_C222E9
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)			; STA $0000,x
	move.b	#$0D, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	move.b	#$04, d0
	move.b	d0, $0B(a0,d1.w)		; STA $000B,x
	move.b	(WRAM7E+($FE25-$8000)).l, d0	; LDA $7EFE25
	move.b	d0, $34(a0,d1.w)		; STA $0034,x
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)		; STA $0014,x
	; REP #$21 (A16, X16, C=0)
	LDW	$08(a5), d0
	LDW	(W+$0000).w, d3
	add.w	d3, d0				; ADC $0000 (C=0)
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	LDWB	$05(a5), $06(a5), d0
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$35(a5), d0
	lsl.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	; REP #$20
	lea	(DATA_80A9D7).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	lea	(DATA_80AA10).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	LDW	$08(a5), d3
	add.w	d3, d0				; CLC : ADC $08
	STW	d0, $08(a5)
	; SEP #$20
	move.b	#$04, d0
	move.b	d0, $03(a5)
	moveq	#0, d1
	move.b	$35(a5), d1			; LDX $35
	lea	(DATA_80AA04).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	move.b	#$10, d0
	move.b	d0, $32(a5)
	addq.b	#1, $35(a5)
CODE_C22363:
	rts

CODE_C22364:
	subq.b	#1, $32(a5)
	bne	CODE_C22378
	move.b	#$06, d0
	move.b	d0, $03(a5)
	; REP #$20
	clr.w	$1A(a5)				; STZ $1A (even)
	; SEP #$20
	move.b	#$C0, d0
	move.b	d0, $1C(a5)
	addq.b	#1, $29(a5)
CODE_C22378:
	rts

CODE_C22379:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C22394
	move.b	#$08, d0
	move.b	d0, $03(a5)
	clr.b	$29(a5)
	moveq	#0, d1
	move.b	$35(a5), d1			; LDX $35
	lea	(DATA_80AA09).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $32(a5)
	lea	(DATA_80AA06).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	rts

CODE_C22394:
	jsr	CODE_C10270
	; REP #$21 (A16, C=0)
	LDW	$1C(a5), d0			; LDA $1C (even)
	ori.w	#$FF00, d0
	LDW	$1A(a5), d3
	add.w	d3, d0				; ADC $1A (C=0)
	STW	d0, $1A(a5)
	; SEP #$20
	rts

CODE_C223A6:
	subq.b	#1, $32(a5)
	bne	CODE_C223B6
	clr.b	$03(a5)
	move.b	$35(a5), d0
	cmpi.b	#$03, d0
	bne	CODE_C223B6
	move.b	#$04, d0
	move.b	d0, $02(a5)
CODE_C223B6:
	rts

CODE_C223B7:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C223C5_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	; REP #$20
	move.w	#$FA00, d0
	jsr	CODE_C225B6
	rts

DATA_C223C5_68k:
	dc.l	CODE_C223CD
	dc.l	CODE_C223DB
	dc.l	CODE_C223F8
	dc.l	CODE_C22422

CODE_C223CD:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$05, d0
	jsr	CODE_C03C3C
	move.b	#$60, d0
	move.b	d0, $32(a5)
CODE_C223DB:
	subq.b	#1, $32(a5)
	bne	CODE_C223F7
	jsr	CODE_C30163
CODE_C223E3:
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$06, d0
	jsr	CODE_C03C3C
	move.b	#$10, d0
	move.b	d0, $32(a5)
	move.b	#$4E, d0
	jsr	CODE_C031DA
CODE_C223F7:
	rts

CODE_C223F8:
	subq.b	#1, $32(a5)
	bne	CODE_C22421
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$07, d0
	jsr	CODE_C03C3C
	; BIT $14 : REP #$20 : LDA #$0200 : BVS + : LDA #$FE00
	move.w	#$0200, d0
	btst	#6, $14(a5)
	bne	CODE_C22412
	move.w	#$FE00, d0
CODE_C22412:
	STW	d0, $18(a5)
	move.w	#$0673, d0
	STW	d0, $1A(a5)
	; SEP #$20
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	addq.b	#1, $29(a5)
CODE_C22421:
	rts

CODE_C22422:
	move.b	$25(a5), d0
	andi.b	#$01, d0
	beq	CODE_C22434
	; REP #$20
	LDW	$1A(a5), d0
	neg.w	d0				; EOR #$FFFF : INC
	STW	d0, $1A(a5)
	; SEP #$20
CODE_C22434:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	bne	CODE_C223E3
	move.b	$25(a5), d0
	andi.b	#$0C, d0
	beq	CODE_C22456
	eori.b	#$40, $14(a5)
	; BIT $14 : REP #$20 : LDA #$0200 : BVS + : LDA #$FE00
	move.w	#$0200, d0
	btst	#6, $14(a5)
	bne	CODE_C22452
	move.w	#$FE00, d0
CODE_C22452:
	STW	d0, $18(a5)
	; SEP #$20
CODE_C22456:
	jsr	CODE_C102A9
	rts

CODE_C2245B:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C22460_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C22460_68k:
	dc.l	CODE_C22464
	dc.l	CODE_C224C5

CODE_C22464:
	moveq	#0, d1
	move.b	$35(a5), d1			; LDX $35
	cmpi.b	#$03, d1
	beq	CODE_C224B6
	move.b	#$02, d0
	sub.b	$35(a5), d0			; SEC : SBC $35
	move.b	d0, $33(a5)
	clr.b	$32(a5)
CODE_C22473:
	moveq	#0, d1
	move.b	$32(a5), d1			; LDX $32
	; REP #$21 (A16, C=0)
	lea	(DATA_80AA16).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	LDW	$08(a5), d3
	add.w	d3, d0				; ADC $08 (C=0)
	STW	d0, $08(a5)
	; SEP #$20
	jsr	CODE_C10165
	addq.b	#2, $32(a5)			; INC $32 : INC $32
	subq.b	#1, $33(a5)			; DEC $33 : BPL
	bpl	CODE_C22473
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$07, d0
	jsr	CODE_C03C3C
	move.b	$35(a5), d0
	lsl.b	#1, d0				; ASL (C=0 since $35 in 0..2)
	moveq	#0, d1
	move.b	d0, d1				; TAX
	; REP #$20
	lea	(DATA_80AA1C).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	LDW	$08(a5), d3
	add.w	d3, d0				; ADC $08 (C=0 from ASL)
	STW	d0, $08(a5)
	move.w	#$A9F8, d0			; LDA #DATA_80A9F8
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	move.w	#$0500, d0
	STW	d0, $1A(a5)
	; SEP #$20
	addq.b	#1, $29(a5)
	move.b	#$08, d0
	move.b	d0, $32(a5)
	rts

CODE_C224B6:
	jsr	CODE_C10165
	move.b	#$01, d0
	jsr	CODE_C107BF
	jsr	CODE_C108DE
	rts

CODE_C224C5:
	subq.b	#1, $32(a5)
	bne	CODE_C224D2
	jsr	CODE_C10165
	jsr	CODE_C108DE
	rts

CODE_C224D2:
	jsr	CODE_C10270
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts
