; ---------------------------------------------------------------------------
; unit500: Bank $C2 thunks & enemy/boss routines
;   CODE_C2010C..CODE_C201C0 (unported thunks)
;   CODE_C20369..CODE_C20482
;   CODE_C20572..CODE_C205B1, CODE_C205D8..CODE_C205F9
;   CODE_C20EB8..CODE_C20F34, CODE_C21031, CODE_C2108C..CODE_C21090
;   CODE_C215E4..CODE_C215EA
; D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- Bank $C2 JSL/RTS thunks (unported subset of C2010C..C201C0) -----------
CODE_C2010C:
	jsr	CODE_C311CF
	rts

CODE_C20111:
	jsr	CODE_C31A37
	rts

CODE_C20116:
	jsr	CODE_C32077
	rts

CODE_C20125:
	jsr	CODE_D89EDC
	rts

CODE_C2012F:
	jsr	CODE_D8A07D
	rts

CODE_C20134:
	jsr	CODE_C33352
	rts

CODE_C20139:
	jsr	CODE_D8A17A
	rts

CODE_C20143:
	jsr	CODE_C2F844
	rts

CODE_C2014D:
	jsr	CODE_D8A1D2
	rts

CODE_C20152:
	jsr	CODE_D8A2EB
	rts

CODE_C20157:
	jsr	CODE_C33E14
	rts

CODE_C2015C:
	jsr	CODE_D8ABB7
	rts

CODE_C20161:
	jsr	CODE_C34647
	rts

CODE_C20166:
	jsr	CODE_D8BAB3
	rts

CODE_C2016B:
	jsr	CODE_C35098
	rts

CODE_C20170:
	jsr	CODE_D8BE59
	rts

CODE_C20175:
	jsr	CODE_C35321
	rts

CODE_C2017A:
	jsr	CODE_D8CE2D
	rts

CODE_C2017F:
	jsr	CODE_C35574
	rts

CODE_C20184:
	jsr	CODE_D8CF8A
	rts

CODE_C20189:
	jsr	CODE_C06C12
	rts

CODE_C20193:
	jsr	CODE_C356B4
	rts

CODE_C20198:
	jsr	CODE_D8DA66
	rts

CODE_C2019D:
	jsr	CODE_C16EEB
	rts

CODE_C201A2:
	jsr	CODE_D8E09B
	rts

CODE_C201A7:
	jsr	CODE_C17CB3
	rts

CODE_C201AC:
	jsr	CODE_D8E7B1
	rts

CODE_C201B1:
	jsr	CODE_C35896
	rts

CODE_C201BB:
	jsr	CODE_D8ED98
	rts

CODE_C201C0:
	jsr	CODE_D8EE70
	rts

; -- CODE_C20369..CODE_C20482 -----------------------------------------------
CODE_C20369:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2036E_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2036E_68k:
	dc.l	CODE_C20372
	dc.l	CODE_C20391

CODE_C20372:
	jsr	CODE_C3024A
	move.b	$14(a5), d0
	andi.b	#$0E, d0
	move.b	d0, $32(a5)
	move.b	#$02, d0
	move.b	d0, $2D(a5)
	move.b	#$56, d0			; #DATA_80A756 lo
	move.b	d0, $23(a5)
	move.b	#$A7, d0			; #DATA_80A756 hi
	move.b	d0, $24(a5)
CODE_C20388:
	move.b	#$01, d0
	move.b	d0, $03(a5)
	jsr	CODE_C03C3C
	rts

CODE_C20391:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C203CD_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$32(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	jsr	CODE_C30450
	beq	CODE_C203B2
CODE_C203A0:
	bpl	CODE_C203AE
	jsr	CODE_C10165
	move.b	#$04, d0
	jsr	CODE_C107BF
	bra	CODE_C203C8

CODE_C203AE:
	andi.b	#$F1, $14(a5)			; LDA #$0E : TRB $14
	move.b	#$0E, d0
CODE_C203B2:
	jsr	CODE_C3054F
	move.b	$03(a5), d0
	bne	CODE_C203BE
	jsr	CODE_C03C17
CODE_C203BE:
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc	CODE_C203CC
CODE_C203C8:
	jsr	CODE_C108DE
CODE_C203CC:
	rts

DATA_C203CD_68k:
	dc.l	CODE_C203D5
	dc.l	CODE_C203F8
	dc.l	CODE_C20410
	dc.l	CODE_C2041F

CODE_C203D5:
	moveq	#0, d1
	move.b	#$80, d1			; LDX #$80
	jsr	CODE_C301B4
	bcc	CODE_C203ED
	; REP #$20
	LDW	(W+$0C08).w, d0
	LDW	$08(a5), d3
	sub.w	d3, d0				; SEC : SBC $08
	addi.w	#$0010, d0			; CLC : ADC #$0010 (N from bit 15)
	; SEP #$20
	bpl	CODE_C203F2
CODE_C203ED:
	move.b	$03(a5), d0
	beq	CODE_C20388
	rts

CODE_C203F2:
	clr.b	$03(a5)
	move.b	#$02, d0
	move.b	d0, $02(a5)
CODE_C203F8:
	move.b	$17(a5), d0
CODE_C203FA:
	bpl	CODE_C2040F
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne	CODE_C2040F
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$08, d0
	move.b	d0, $2C(a5)
CODE_C2040F:
	rts

CODE_C20410:
	subq.b	#1, $2C(a5)
	bne	CODE_C2041E
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$06, d0
	move.b	d0, $02(a5)
CODE_C2041E:
	rts

CODE_C2041F:
	move.b	$17(a5), d0
	andi.b	#$03, d0
	beq	CODE_C2042D
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne	CODE_C2042D
	bra	CODE_C20434

CODE_C2042D:
	tst.b	$17(a5)				; BIT $17 : BPL
	bpl	CODE_C20433
	clr.b	$02(a5)
CODE_C20433:
	rts

CODE_C20434:
	moveq	#0, d1
	move.b	$17(a5), d1			; LDX $17
	move.b	$2D(a5), d0
	beq	CODE_C20444
	move.b	#$14, d0
	cmpi.b	#$02, d1
	beq	CODE_C2044C
	move.b	#$0C, d0
	bra	CODE_C2044C

CODE_C20444:
	move.b	#$18, d0
	cmpi.b	#$02, d1
	beq	CODE_C2044C
	move.b	#$08, d0
CODE_C2044C:
	moveq	#$04, d1			; LDX #$04
	jsr	CODE_C1077E
	bcc	CODE_C20475
	; REP #$10 (X16)
	LDW	(W+$0000).w, d1			; LDX $0000
	move.w	#$FFF0, d2			; LDY #$FFF0
	move.b	$17(a5), d0
	lsr.b	#1, d0
	bne	CODE_C20464
	move.w	#$0010, d2			; LDY #$0010
CODE_C20464:
	; REP #$21 (A16, C=0)
	move.w	d2, d0				; TYA
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; ADC $05 (C=0)
	lea	(W).w, a0
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	addi.w	#$0003, d0			; CLC : ADC #$0003
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
CODE_C20475:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$17(a5), d0
	lsr.b	#1, d0
	bne	CODE_C20482
	eori.b	#$02, $2D(a5)			; LDA $2D : EOR #$02 : STA $2D
	move.b	$2D(a5), d0
CODE_C20482:
	rts

; -- CODE_C20572..CODE_C205B1 -----------------------------------------------
CODE_C20572:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C20577_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C20577_68k:
	dc.l	CODE_C2057B
	dc.l	CODE_C20590

CODE_C2057B:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	; BIT $14 : REP #$20 : LDA #$0280 : BVS + : LDA #$FD80
	move.w	#$0280, d0
	btst	#6, $14(a5)
	bne	CODE_C2058B
	move.w	#$FD80, d0
CODE_C2058B:
	STW	d0, $18(a5)			; STA $18 (even)
	; SEP #$20
	rts

CODE_C20590:
	jsr	CODE_C10257
	; REP #$21 (A16, C=0)
	LDW	(W+$0C08).w, d0
	addi.w	#$0007, d0			; ADC #$0007
	LDW	$08(a5), d3
	cmp.w	d3, d0				; CMP $08
	; SEP #$20
	beq	CODE_C205A6
	move.b	#$00, d0
	bra	CODE_C205AD

CODE_C205A6:
	jsr	CODE_C205FA
	bcc	CODE_C205B1
	jmp	CODE_C205CD			; external (already ported)

CODE_C205AD:
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C205B1:
	rts

; -- CODE_C205D8..CODE_C205F9 -----------------------------------------------
CODE_C205D8:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C205DD_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C205DD_68k:
	dc.l	CODE_C205E1
	dc.l	CODE_C205EF

CODE_C205E1:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$60, d0
	move.b	d0, $32(a5)
CODE_C205EF:
	subq.b	#1, $32(a5)
	bne	CODE_C205F9
	clr.b	$02(a5)
	clr.b	$03(a5)
	bra	CODE_C205A6

CODE_C205F9:
	rts

; -- CODE_C20EB8..CODE_C20F34 -----------------------------------------------
CODE_C20EB8:
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02 : BNE
	bne	CODE_C20ECE
	move.b	d0, d3
	andi.b	#$0C, d3			; BIT #$0C : BEQ
	beq	CODE_C20EC6
	clr.b	$18(a5)
	clr.b	$19(a5)
CODE_C20EC6:
	jsr	CODE_C102A9
	jsr	CODE_C10301
CODE_C20ECE:
	move.b	$32(a5), d0
	cmpi.b	#$11, d0
	bne	CODE_C20EE9
	move.b	#$06, d0
	move.b	d0, $0B(a5)
	move.b	#$03, d0
	move.b	d0, (W+$0000).w
CODE_C20EDD:
	jsr	CODE_C20F58
	subq.b	#1, (W+$0000).w			; DEC $0000 : BPL
	bpl	CODE_C20EDD
	move.b	#$08, d0
	move.b	d0, $36(a5)
CODE_C20EE9:
	subq.b	#1, $32(a5)
	bne	CODE_C20F13
	move.b	#$01, d0
	move.b	d0, $32(a5)
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq	CODE_C20F13
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$0C, d0
	jsr	CODE_C03C3C
	move.b	#$4E, d0
	jsr	CODE_C031DA
	move.b	#$08, d0
	move.b	d0, $34(a5)
	move.b	#$50, d0
	move.b	d0, $37(a5)
	clr.b	$3B(a5)
	clr.b	$3D(a5)
CODE_C20F13:
	rts

CODE_C20F14:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C20F19_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C20F19_68k:
	dc.l	CODE_C20F1D
	dc.l	CODE_C20F34

CODE_C20F1D:
	move.b	$38(a5), d0
	move.b	d0, (W+$0000).w
	bsr	CODE_C21090
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$09, d0
	jsr	CODE_C03C3C
	jsr	CODE_C03A99
	rts

CODE_C20F34:
	rts

; -- CODE_C21031: Boss spawn variant (entered from C20F58 in X16) -----------
CODE_C21031:
	; REP #$20 (A16 X16)
	move.w	d2, d1				; TYX
	lea	(W).w, a0
	LDWB	$05(a5), $06(a5), d0
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	moveq	#0, d0
	move.b	(W+$0000).w, d0			; LDA $0000 : AND #$00FF
	lsl.w	#2, d0				; ASL : ASL
	move.w	d0, d2				; TAY
	lea	(DATA_80A81C).l, a1
	move.b	1(a1,d2.w), d0			; LDA DATA_80A81C,y
	lsl.w	#8, d0
	move.b	(a1,d2.w), d0
	move.b	d0, $18(a0,d1.w)		; STA $0018,x
	ror.w	#8, d0
	move.b	d0, $19(a0,d1.w)
	ror.w	#8, d0
	move.b	3(a1,d2.w), d0			; LDA DATA_80A81C+2,y
	lsl.w	#8, d0
	move.b	2(a1,d2.w), d0
	move.b	d0, $1A(a0,d1.w)		; STA $001A,x
	ror.w	#8, d0
	move.b	d0, $1B(a0,d1.w)
	ror.w	#8, d0
	move.w	#$0001, d0
	move.b	d0, $34(a0,d1.w)		; STA $0034,x
	clr.b	$35(a0,d1.w)
	LDWB	(W+$0BDF).w, (W+$0BE0).w, d0	; LDA $0BDF (odd)
	move.b	d0, $3B(a0,d1.w)		; STA $003B,x
	ror.w	#8, d0
	move.b	d0, $3C(a0,d1.w)
	ror.w	#8, d0
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C2108C..CODE_C21090: Boss defeat explosion spawner ----------------
CODE_C2108C:
	bsr	CODE_C21090
	rts

CODE_C21090:
	addq.b	#1, (W+$0BCA).w			; INC $0BCA
	jsr	CODE_C1083B			; returns X16 in d1
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$20, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	move.b	(W+$0000).w, d0
	move.b	d0, $1C(a0,d1.w)		; STA $001C,x
	; REP #$20 (A16 X16)
	LDWB	$05(a5), $06(a5), d0
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $0C(a0,d1.w)		; STA $000C,x
	ror.w	#8, d0
	move.b	d0, $0D(a0,d1.w)
	ror.w	#8, d0
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C30C59
	rts

; -- CODE_C215E4..CODE_C215EA -----------------------------------------------
CODE_C215E4:
	move.b	$03(a5), d0
	bne	CODE_C215EA
	addq.b	#1, $03(a5)
CODE_C215EA:
	jsr	CODE_C03C17
	rts
