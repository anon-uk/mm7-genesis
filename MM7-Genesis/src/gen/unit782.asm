; ---------------------------------------------------------------------------
; unit782: Bank $C3 upper routines (CODE_C3C589..CODE_C3C82F).
; Skips already-ported labels in unit218 (CODE_C3C66F..CODE_C3C6C1).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C3C589:
	jsr	CODE_C03C17
	jsr	CODE_C102A9
	jsr	CODE_C3724D
	LDWB	$08(a5), $09(a5), d0		; REP #$21 : LDA $08
	bmi.s	CODE_C3C589_cc			; BMI -> C=0
	cmpi.w	#$0078, d0			; CMP #$0078 : BCC
	blo.s	CODE_C3C589_cc
	move.w	#$01C8, d0
	STWB	d0, $18(a5), $19(a5)
	move.w	#$0500, d0
	STWB	d0, $1A(a5), $1B(a5)
	ori	#$11, ccr			; preserve C=1 across LDA/STA/SEP
	bra.s	CODE_C3C5AA
CODE_C3C589_cc:
	andi	#$EE, ccr			; C=0
CODE_C3C5AA:
	bcc.s	CODE_C3C5BD			; SEP #$20 : BCC
	move.b	#$5B, d0
	jsr	CODE_C03205
	ori.b	#$08, (W+$0BEE).w		; TSB $0BEE
	move.b	#$04, d0
	move.b	d0, $02(a5)
CODE_C3C5BD:
	rts

CODE_C3C5BE:
	jsr	CODE_C03C17
	jsr	CODE_C102A9
	jsr	CODE_C3724D
	tst.b	$1B(a5)				; LDA $1B : BPL
	bpl.s	CODE_C3C5EA
	LDWB	$08(a5), $09(a5), d0		; REP #$21 : LDA $08
	bmi.s	CODE_C3C5BE_cc			; BMI -> C=0
	cmpi.w	#$0080, d0			; CMP #$0080 : SEP #$20
	blo.s	CODE_C3C5BE_cc
	ori	#$11, ccr			; C=1
	bra.s	CODE_C3C5D9
CODE_C3C5BE_cc:
	andi	#$EE, ccr			; C=0
CODE_C3C5D9:
	bcc.s	CODE_C3C5EA
	move.b	#$06, d0
	move.b	d0, $02(a5)
	move.b	#$12, d0
	jsr	CODE_C03205
	ori.b	#$18, (W+$0BEE).w		; TSB $0BEE
CODE_C3C5EA:
	rts

CODE_C3C5EB:
	move.b	(W+$0BEE).w, d0
	btst	#5, d0				; BIT #$20 : BEQ
	beq.s	CODE_C3C5F8
	addq.l	#4, sp				; PLA : PLA (drop JSR return addr)
	jsr	CODE_C108EF
CODE_C3C5F8:
	rts

CODE_C3C5F9:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3C603_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E
	rts

DATA_C3C603_68k:
	dc.l	CODE_C3C609
	dc.l	CODE_C3C640
	dc.l	CODE_C3C661

CODE_C3C609:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$8D, d0
	move.b	d0, $12(a5)
	move.b	#$26, d0
	move.b	d0, $14(a5)
	move.b	#$80, d0
	move.b	d0, $15(a5)
	move.b	#$00, d0
	move.b	d0, $0F(a5)
	move.b	#$07, d0
	jsr	CODE_C03C3C
	move.w	#$0076, d0			; REP #$20
	STWB	d0, $05(a5), $06(a5)
	move.w	#$0098, d0
	STWB	d0, $08(a5), $09(a5)
	move.w	#$FE80, d0
	STWB	d0, $18(a5), $19(a5)
	move.w	#$0400, d0
	STWB	d0, $1A(a5), $1B(a5)
	move.b	#$31, d0			; SEP #$20
	move.b	d0, $1C(a5)
	rts

CODE_C3C640:
	jsr	CODE_C102A9
	jsr	CODE_C03C17
	tst.b	$1B(a5)				; LDA $1B : BPL
	bpl.s	CODE_C3C660
	LDWB	$08(a5), $09(a5), d0		; REP #$20 : LDA $08
	cmpi.w	#$007C, d0			; CMP #$007C : SEP #$20 : BCC
	blo.s	CODE_C3C660
	move.b	#$04, d0
	move.b	d0, $02(a5)
	ori.b	#$20, (W+$0BE8).w		; TSB $0BE8
CODE_C3C660:
	rts

CODE_C3C661:
	move.b	(W+$0BE8).w, d0
	btst	#4, d0				; BIT #$10 : BEQ
	beq.s	CODE_C3C66E
	addq.l	#4, sp				; PLA : PLA (drop JSR return addr)
	jsr	CODE_C108EF
CODE_C3C66E:
	rts

; CODE_C3C66F..CODE_C3C6C1 already ported in unit218.asm

CODE_C3C6D2:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3C6D8_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

DATA_C3C6D8_68k:
	dc.l	CODE_C3C6E0
	dc.l	CODE_C3C73A
	dc.l	CODE_C3C7AE
	dc.l	CODE_C3C7EF

CODE_C3C6E0:
	move.b	#$02, d0
	moveq	#$04, d1
	jsr	CODE_C0266F
	bsr	CODE_C3C812
	tst.b	$03(a5)
	bne.s	CODE_C3C70B
	addq.b	#1, (W+$0C2F).w
	addq.b	#1, (W+$0BC6).w
	move.b	#$60, d0
	move.b	d0, $18(a5)
	clr.b	$1A(a5)
	move.b	#$F2, d0
	jsr	CODE_C031B7
	addq.b	#1, (W+$0BCA).w
	move.b	#$20, d0
	move.b	d0, $19(a5)
	addq.b	#1, $03(a5)
	rts

CODE_C3C70B:
	subq.b	#1, $18(a5)
	bne.s	CODE_C3C739
	move.b	$19(a5), d0
	lsr.b	#1, d0
	move.b	d0, $18(a5)
	move.w	#$003F, d0			; REP #$20
	STW	d0, (W+$000C).w
	STW	d0, (W+$000E).w
	jsr	CODE_C10148			; SEP #$20
	bsr	CODE_C3C823
	subq.b	#1, $19(a5)
	move.b	$19(a5), d0
	cmpi.b	#$08, d0
	bne.s	CODE_C3C739
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C3C739:
	rts

CODE_C3C73A:
	move.b	#$02, d0
	moveq	#$04, d1
	jsr	CODE_C0266F
	bsr	CODE_C3C812
	tst.b	$03(a5)
	bne.s	CODE_C3C762
	clr.b	$19(a5)
	move.b	#$08, d0
	move.b	d0, $18(a5)
	clr.b	(W+$00BC).w
	move.b	#$3F, d0
	move.b	d0, (W+$00BD).w
	clr.b	(W+$00BE).w
	clr.b	(W+$00BF).w
	clr.b	(W+$00C0).w
	addq.b	#1, $03(a5)
CODE_C3C762:
	subq.b	#1, $18(a5)
	move.b	$18(a5), d0
	andi.b	#$03, d0
	bne.s	CODE_C3C7AD
	move.w	#$003F, d0			; REP #$20
	STW	d0, (W+$000C).w
	STW	d0, (W+$000E).w
	jsr	CODE_C10148			; SEP #$20
	bsr	CODE_C3C823
	tst.b	$18(a5)
	bne.s	CODE_C3C7AD
	move.b	#$08, d0
	move.b	d0, $18(a5)
	addq.b	#1, $19(a5)
	move.b	$19(a5), d0
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
	cmpi.b	#$1F, d0
	bne.s	CODE_C3C7AD
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.l	a5, -(sp)			; PHD
	moveq	#0, d0				; REP #$20 : LDA $0C : TCD
	LDWB	$0C(a5), $0D(a5), d0
	lea	(W).w, a5
	adda.l	d0, a5
	jsr	CODE_C108EF			; SEP #$20
	movea.l	(sp)+, a5			; PLD
CODE_C3C7AD:
	rts

CODE_C3C7AE:
	tst.b	$03(a5)
	bne.s	CODE_C3C7CA
	move.b	#$1F, d0
	move.b	d0, $19(a5)
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
	move.b	#$40, d0
	move.b	d0, $18(a5)
	move.b	#$15, d0
	move.b	d0, (W+$00BA).w
	addq.b	#1, $03(a5)
CODE_C3C7CA:
	subq.b	#1, $18(a5)
	bne.s	CODE_C3C7EE
	move.b	#$04, d0
	move.b	d0, $18(a5)
	subq.b	#1, $19(a5)
	move.b	$19(a5), d0
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
	tst.b	d0				; BNE (from LDA $19)
	bne.s	CODE_C3C7EE
	move.b	#$06, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	(W+$00BD).w
	move.b	#$40, d0
	move.b	d0, $18(a5)
CODE_C3C7EE:
	rts

CODE_C3C7EF:
	tst.b	$03(a5)
	bne.s	CODE_C3C803
	subq.b	#1, $18(a5)
	bne.s	CODE_C3C811
	move.b	#$C0, d0
	move.b	d0, $18(a5)
	move.b	#$2D, d0
	jsr	CODE_C030B7
	addq.b	#1, $03(a5)
CODE_C3C803:
	subq.b	#1, $18(a5)
	bne.s	CODE_C3C811
	move.b	#$10, d0
	jsr	CODE_C30E4E
	jsr	CODE_C108EF
CODE_C3C811:
	rts

CODE_C3C812:
	LDWB	$0C(a5), $0D(a5), d1		; REP #$30 : LDX $0C
	lea	(W).w, a0
	move.b	5(a0,d1.w), $05(a5)		; LDA $0005,x : STA $05
	move.b	6(a0,d1.w), $06(a5)
	move.b	8(a0,d1.w), $08(a5)		; LDA $0008,x : STA $08
	move.b	9(a0,d1.w), $09(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C3C823:
	addq.b	#1, $1A(a5)
	move.b	$1A(a5), d0
	cmpi.b	#$03, d0
	bne.s	CODE_C3C82F
	move.b	#$00, d0
	move.b	d0, $1A(a5)
CODE_C3C82F:
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80D0BC).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C031DA
	rts
