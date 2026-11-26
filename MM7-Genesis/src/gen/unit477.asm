; ---------------------------------------------------------------------------
; unit477: Bank $C1 upper routines (CODE_C15A12..CODE_C15C32).
; DB = $80, D = current object (a5) unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C15A12 ------------------------------------------------------------
; A8 X8 on entry -> REP #$10 (A8 X16).
CODE_C15A12:
	; REP #$10
	move.b	#$06, $0F(a5)
	LDWB	$38(a5), $39(a5), d1
	lea	(W).w, a0
	adda.w	d1, a0
	move.b	8(a0), d0
	cmp.b	$08(a5), d0			; CMP $08 : BCS
	bhs	CODE_C15A25
	subq.b	#2, $0F(a5)			; DEC $0F : DEC $0F
CODE_C15A25:
	move.b	$14(a0), d0
	eori.b	#$40, d0
	move.b	d0, $14(a5)
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

; -- CODE_C15A35 ------------------------------------------------------------
; A16 X16 on entry.
CODE_C15A35:
	moveq	#0, d1
	moveq	#0, d2
CODE_C15A39:
	moveq	#0, d0
	move.b	$38(a5,d1.w), d0		; LDA $38,x : AND #$00FF
	lsl.w	#4, d0				; ASL x4
	lea	(W+$0008).w, a0
	STWB	d0, (a0,d2.w), 1(a0,d2.w)
	addq.w	#1, d1
	addq.w	#2, d2
	cmpi.w	#$0008, d2
	blo	CODE_C15A39			; BCC
	rts

; -- CODE_C15A4E ------------------------------------------------------------
; A8 X8 on entry (PHP / REP #$30 ... PLP).
CODE_C15A4E:
	; PHP : REP #$30
	moveq	#0, d0
	move.b	(W+$0B73).w, d0
	andi.w	#$007F, d0
	cmpi.w	#$0005, d0
	bne	CODE_C15A9E
	moveq	#0, d0
	move.b	$3F(a5), d0
	bne	CODE_C15A9E
	clr.b	$27(a5)				; STZ $27 (16-bit, odd)
	clr.b	$28(a5)
	jsr	CODE_C106D4
	addq.w	#1, d2
	STW	d2, (W+$0004).w
	cmpi.w	#$000C, d0
	beq	CODE_C15A7A
	cmpi.w	#$000B, d0
	bne	CODE_C15A9E
	clr.w	(W+$0004).w
CODE_C15A7A:
	jsr	CODE_C1083B			; returns A8 X16
	bne	CODE_C15A9E
	; REP #$20
	LDWB	$3F(a5), $40(a5), d0		; INC $3F (16-bit LE, odd)
	addq.w	#1, d0
	STWB	d0, $3F(a5), $40(a5)
	lea	(W).w, a0
	adda.w	d1, a0
	LDWB	(a0), 1(a0), d0			; INC $0000,x (16-bit LE)
	addq.w	#1, d0
	STWB	d0, (a0), 1(a0)
	move.w	#$0011, d0
	STWB	d0, $0A(a0), $0B(a0)
	clr.b	1(a0)				; STZ $0001,x (16-bit, odd)
	clr.b	2(a0)
	LDWB	$08(a5), $09(a5), d0
	STWB	d0, 8(a0), 9(a0)
	LDWB	$05(a5), $06(a5), d0
	STWB	d0, 5(a0), 6(a0)
	jsr	CODE_C02CB5
CODE_C15A9E:
	andi.w	#$00FF, d1			; PLP (restores A8 X8)
	andi.w	#$00FF, d2
	rts

; -- CODE_C15AA0 ------------------------------------------------------------
; A8 X16 on entry (d1.w = allocated object ptr); returns A8 X8.
CODE_C15AA0:
	lea	(W).w, a0
	adda.w	d1, a0
	addq.b	#1, (a0)			; INC $0000,x (A8)
	move.b	#$01, $0B(a0)
	move.b	#$03, $0A(a0)
	clr.b	1(a0)
	move.b	$14(a5), d0
	eori.b	#$40, d0
	move.b	d0, $14(a0)
	; REP #$21 (A16, C=0)
	LDWB	$05(a5), $06(a5), d0
	STWB	d0, 5(a0), 6(a0)
	LDWB	$08(a5), $09(a5), d0
	addi.w	#$0010, d0			; ADC #$0010 (C=0 from REP #$21)
	STWB	d0, 8(a0), 9(a0)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C15AC9 ------------------------------------------------------------
; A8 X8 on entry.
CODE_C15AC9:
	move.b	#$01, d0
	btst	#7, $36(a5)			; BIT $36 : BMI
	bne	CODE_C15AD9
	btst	#6, $36(a5)			; BVS
	bne	CODE_C15AD9
	and.b	$36(a5), d0			; BEQ
	beq	CODE_C15AE3
	clr.b	$36(a5)
	clr.b	$2F(a5)
	bra	CODE_C15ADD

CODE_C15AD9:
	move.b	#$08, $01(a5)
CODE_C15ADD:
	move.b	#$1D, d0
	jsr	CODE_C031DA
CODE_C15AE3:
	rts

; -- CODE_C15AE4 ------------------------------------------------------------
; A8 X8 on entry (PHP / REP #$30 ... PLP).
CODE_C15AE4:
	; PHP : REP #$30
	LDWB	$1A(a5), $1B(a5), d0
	subi.w	#$0030, d0
	cmpi.w	#$FB00, d0			; CMP #$FB00 : BCS
	bhs	CODE_C15AF5
	move.w	#$FB00, d0
CODE_C15AF5:
	STWB	d0, $1A(a5), $1B(a5)
	andi.w	#$00FF, d1			; PLP (restores A8 X8)
	andi.w	#$00FF, d2
	rts

; -- CODE_C15AF9 ------------------------------------------------------------
CODE_C15AF9:
	jmp	CODE_C14F36

; -- CODE_C15AFC ------------------------------------------------------------
; A8 X8 on entry.
CODE_C15AFC:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C15B1E_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcs	CODE_C15B28			; carry-return routine
	rts

CODE_C15B10:
	addq.l	#4, sp				; PLA : PLA (drop JSR ret)
	move.b	$0A(a5), d0
	cmpi.b	#$0F, d0
	bne	CODE_C15B1B
	clr.b	(W+$0BC9).w
CODE_C15B1B:
	jmp	CODE_C14F49

DATA_C15B1E_68k:
	dc.l	CODE_C15B86
	dc.l	CODE_C15B2D
	dc.l	CODE_C15B10

CODE_C15B24:
	jsr	CODE_C10222
CODE_C15B28:
	move.b	#$04, $01(a5)
	rts

; -- CODE_C15B2D ------------------------------------------------------------
; A8 X8 on entry.
CODE_C15B2D:
	jsr	CODE_C10257
	move.b	#$01, d0
	btst	#7, $36(a5)			; BIT $36 : BMI
	bne	CODE_C15B24
	btst	#6, $36(a5)			; BVS
	bne	CODE_C15B24
	and.b	$36(a5), d0			; BNE
	bne	CODE_C15B24
	move.b	$0A(a5), d0
	cmpi.b	#$0F, d0
	beq	CODE_C15B85
	; REP #$30
	move.w	#$0C00, d1
	jsr	CODE_C30371
	bcc	CODE_C15B59			; carry-return routine
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	btst	#7, $17(a5)			; BIT $17 : BPL
	beq	CODE_C15B59
	move.b	#$01, (W+$0C5F).w
	bra	CODE_C15B28

CODE_C15B59:
	move.b	$03(a5), d0
	cmpi.b	#$07, d0			; CMP #$07 : BCS
	bhs	CODE_C15B85
	; REP #$20
	LDWB	$05(a5), $06(a5), d0
	STW	d0, (W+$0000).w
	LDWB	$08(a5), $09(a5), d0
	STW	d0, (W+$0002).w
	jsr	CODE_C106C4
	cmpi.w	#$0030, d0			; CMP #$0030 : BCC
	blo	CODE_C15B85
	LDWB	$18(a5), $19(a5), d0
	neg.w	d0				; EOR #$FFFF : INC
	STWB	d0, $18(a5), $19(a5)
	LDWB	$14(a5), $15(a5), d0
	eori.w	#$0040, d0
	STWB	d0, $14(a5), $15(a5)
	LDWB	$03(a5), $04(a5), d0		; INC $03 (16-bit LE, odd)
	addq.w	#1, d0
	STWB	d0, $03(a5), $04(a5)
CODE_C15B85:
	rts

; -- CODE_C15B86 ------------------------------------------------------------
; A8 X8 on entry.
CODE_C15B86:
	move.b	#$80, $00(a5)
	clr.b	$03(a5)
	jsr	CODE_C14FCD
	clr.b	$38(a5)
	clr.b	$39(a5)
	clr.b	$3A(a5)
	move.b	#$02, d0
	moveq	#0, d1
	move.b	$0A(a5), d1
	cmpi.b	#$0F, d1
	bne	CODE_C15BA7
	move.b	d1, $03(a5)
	move.b	#$04, $38(a5)
	move.b	#$04, $39(a5)
	move.b	#$06, d0
CODE_C15BA7:
	jsr	CODE_C03C3C
	jsr	CODE_C03A99
	; REP #$30
	move.w	#$0400, d0
	jsr	CODE_C1504A
	move.w	#$A67B, d0			; LDA #DATA_80A67B
	LDWB	$39(a5), $3A(a5), d3
	add.w	d3, d0
	STWB	d0, $23(a5), $24(a5)
	move.w	#$9F82, d0			; LDA #DATA_809F82
	jsr	CODE_C15055
	move.w	#$15C0, d1
CODE_C15BC8:
	lea	(W).w, a0
	adda.w	d1, a0
	moveq	#0, d0
	move.b	$0A(a0), d0			; LDA $000A,x : AND #$00FF
	cmpi.w	#$0005, d0
	bne	CODE_C15BD6
	clr.b	(a0)				; STZ $0000,x (16-bit)
	clr.b	1(a0)
CODE_C15BD6:
	addi.w	#$0020, d1
	cmpi.w	#$16C0, d1
	blo	CODE_C15BC8			; BCC
	move.w	#$0004, d2
	move.w	#$0003, d0
	STW	d0, (W+$0000).w
CODE_C15BEA:
	jsr	CODE_C10854			; returns A8 X16
	bne	CODE_C15C32
	lea	(W).w, a0
	adda.w	d1, a0
	addq.b	#1, (a0)			; INC $0000,x (A8)
	addq.b	#1, (W+$0BFA).w
	move.b	#$06, $0A(a0)
	move.b	$38(a5), $0B(a0)
	; REP #$20
	clr.b	1(a0)				; STZ $0001,x (16-bit, odd)
	clr.b	2(a0)
	LDW	(W+$0000).w, d0
	STWB	d0, 2(a0), 3(a0)
	LDWB	$14(a5), $15(a5), d0
	STWB	d0, $14(a0), $15(a0)
	LDWB	$18(a5), $19(a5), d0
	STWB	d0, $18(a0), $19(a0)
	LDWB	$05(a5), $06(a5), d0
	STWB	d0, 5(a0), 6(a0)
	LDWB	$08(a5), $09(a5), d0
	STWB	d0, 8(a0), 9(a0)
	move.l	a5, d0				; TDC
	subi.w	#$8000, d0
	STWB	d0, $1A(a0), $1B(a0)
	LDW	(W+$0000).w, d0
	addq.w	#2, d0
	STW	d0, (W+$0000).w
	LDWB	$38(a5), $39(a5), d0		; INC $38 (16-bit LE)
	addq.w	#1, d0
	STWB	d0, $38(a5), $39(a5)
	subq.w	#1, d2
	bne	CODE_C15BEA
CODE_C15C32:
	rts
