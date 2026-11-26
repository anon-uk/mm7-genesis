; ---------------------------------------------------------------------------
; unit193: Boss state machine routines in bank $C2 (CODE_C280C9..CODE_C28319).
; D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C280C9 ------------------------------------------------------------
CODE_C280C9:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C280E2_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	tst.b	$33(a5)				; LDA $33 : BEQ
	beq	CODE_C280D8
	subq.b	#1, $33(a5)			; DEC $33
CODE_C280D8:
	move.b	(W+$0C63).w, d0
	andi.b	#$80, d0
	beq	CODE_C280E1
	or.b	d0, $3C(a5)			; TSB $3C
CODE_C280E1:
	rts

DATA_C280E2_68k:
	dc.l	CODE_C280EC
	dc.l	CODE_C28108
	dc.l	CODE_C28132
	dc.l	CODE_C2816F
	dc.l	CODE_C2818B

; -- CODE_C280EC ------------------------------------------------------------
CODE_C280EC:
	jsr	CODE_C30163
	move.b	#$FF, d0
	move.b	d0, $33(a5)
CODE_C280F4:
	move.b	#$02, d0
	moveq	#0, d1
	move.b	$3C(a5), d1			; LDX $3C
	beq	CODE_C280FC
	move.b	#$08, d0
CODE_C280FC:
	move.b	d0, $03(a5)
	move.b	#$07, d0
	jsr	CODE_C03C3C
	move.b	#$10, d0
	move.b	d0, $32(a5)
CODE_C28108:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C28131
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$08, d0
	jsr	CODE_C03C3C
	move.w	#$0200, d0			; BIT $14 : REP #$20 : LDA #$0200
	btst	#6, $14(a5)			; BVS
	bne	CODE_C28122
	move.w	#$FE00, d0
CODE_C28122:
	STW	d0, $18(a5)			; STA $18 (even)
	move.w	#$0600, d0
	STW	d0, $1A(a5)			; STA $1A (even)
	move.b	#$40, d0			; SEP #$20 : LDA #$40
	move.b	d0, $1C(a5)
	addq.b	#1, $29(a5)			; INC $29
CODE_C28131:
	rts

; -- CODE_C28132 ------------------------------------------------------------
CODE_C28132:
	move.b	$25(a5), d0
	andi.b	#$0C, d0
	beq	CODE_C2814E
	move.b	$14(a5), d0
	eori.b	#$40, d0
	move.b	d0, $14(a5)
	move.w	#$0200, d0			; BIT $14 : REP #$20 : LDA #$0200
	btst	#6, $14(a5)			; BVS
	bne	CODE_C2814A
	move.w	#$FE00, d0
CODE_C2814A:
	STW	d0, $18(a5)			; STA $18 (even) : SEP #$20
CODE_C2814E:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C2816A
	move.b	#$06, d0
	move.b	d0, $03(a5)
	clr.b	$29(a5)
	move.b	#$09, d0
	jsr	CODE_C03C3C
	move.b	#$10, d0
	move.b	d0, $32(a5)
	move.b	#$4D, d0
	jsr	CODE_C031DA
CODE_C2816A:
	jsr	CODE_C102A9
	rts

; -- CODE_C2816F ------------------------------------------------------------
CODE_C2816F:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C2818A
	move.b	$33(a5), d0
	bne	CODE_C2817A
	bra.w	CODE_C280F4

CODE_C2817A:
	clr.b	$3C(a5)
	move.b	$3F(a5), d0
	bne	CODE_C28184
	move.b	#$14, d0
	bra	CODE_C28186

CODE_C28184:
	move.b	#$12, d0
CODE_C28186:
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C2818A:
	rts

; -- CODE_C2818B ------------------------------------------------------------
CODE_C2818B:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C281D0
	move.b	#$04, d0
	move.b	d0, $03(a5)
	clr.b	$3C(a5)
	jsr	CODE_C30163
	move.b	#$08, d0
	jsr	CODE_C03C3C
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : SEC : LDA $05
	LDWB	(W+$0C05).w, (W+$0C06).w, d3	; SBC $0C05
	sub.w	d3, d0
	bpl	CODE_C281AF
	neg.w	d0				; EOR #$FFFF : INC
CODE_C281AF:
	ror.w	#8, d0				; XBA
	andi.w	#$FF00, d0
	lsr.w	#6, d0				; LSR x6
	btst	#6, $14(a5)			; BIT $13 (A16: V = bit 6 of $14) : BVS
	bne	CODE_C281C1
	neg.w	d0				; EOR #$FFFF : INC
CODE_C281C1:
	STW	d0, $18(a5)			; STA $18 (even)
	move.w	#$0700, d0
	STW	d0, $1A(a5)			; STA $1A (even)
	move.b	#$40, d0			; SEP #$20 : LDA #$40
	move.b	d0, $1C(a5)
	addq.b	#1, $29(a5)			; INC $29
CODE_C281D0:
	rts

; -- CODE_C281D1 ------------------------------------------------------------
CODE_C281D1:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C281D7_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

DATA_C281D7_68k:
	dc.l	CODE_C281DD
	dc.l	CODE_C281EF
	dc.l	CODE_C28208

; -- CODE_C281DD ------------------------------------------------------------
CODE_C281DD:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	jsr	CODE_C30163
	move.b	#$05, d0
	jsr	CODE_C03C3C
	move.b	#$10, d0
	move.b	d0, $32(a5)
CODE_C281EF:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C28207
	move.b	#$04, d0
	move.b	d0, $03(a5)
	clr.b	$3F(a5)
	addq.b	#1, $38(a5)			; INC $38
	move.b	#$0C, d0
	move.b	d0, (W+$0000).w
	jsr	CODE_C2868D
	move.b	#$30, d0
	move.b	d0, $32(a5)
CODE_C28207:
	rts

; -- CODE_C28208 ------------------------------------------------------------
CODE_C28208:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C28212
	move.b	#$14, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C28212:
	rts

; -- CODE_C28213 ------------------------------------------------------------
CODE_C28213:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C28226_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	move.b	(W+$0C63).w, d0
	andi.b	#$80, d0
	beq	CODE_C28225
	or.b	d0, $3C(a5)			; TSB $3C
CODE_C28225:
	rts

DATA_C28226_68k:
	dc.l	CODE_C28244
	dc.l	CODE_C2825A
	dc.l	CODE_C28275
	dc.l	CODE_C2829F
	dc.l	CODE_C282CA
	dc.l	CODE_C282D1
	dc.l	CODE_C282E6
	dc.l	CODE_C2831A
	dc.l	CODE_C28351
	dc.l	CODE_C28367
	dc.l	CODE_C2839A
	dc.l	CODE_C283A4
	dc.l	CODE_C283B7
	dc.l	CODE_C283D7
	dc.l	CODE_C283E2

; -- CODE_C28244 ------------------------------------------------------------
CODE_C28244:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	jsr	CODE_C30163
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$20, d0
	move.b	d0, $32(a5)
	move.b	#$03, d0
	move.b	d0, $33(a5)
CODE_C2825A:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C28274
CODE_C2825E:
	move.b	#$04, d0
	btst	#6, $3C(a5)			; BIT $3C : BVS
	bne	CODE_C28268
	tst.b	$3C(a5)				; BPL
	bpl	CODE_C28268
	move.b	#$1C, d0
CODE_C28268:
	move.b	d0, $03(a5)
	move.b	#$07, d0
	jsr	CODE_C03C3C
	move.b	#$10, d0
	move.b	d0, $32(a5)
CODE_C28274:
	rts

; -- CODE_C28275 ------------------------------------------------------------
CODE_C28275:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C2829E
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$08, d0
	jsr	CODE_C03C3C
	move.w	#$0200, d0			; BIT $14 : REP #$20 : LDA #$0200
	btst	#6, $14(a5)			; BVS
	bne	CODE_C2828F
	move.w	#$FE00, d0
CODE_C2828F:
	STW	d0, $18(a5)			; STA $18 (even)
	move.w	#$0600, d0
	STW	d0, $1A(a5)			; STA $1A (even)
	move.b	#$40, d0			; SEP #$20 : LDA #$40
	move.b	d0, $1C(a5)
	addq.b	#1, $29(a5)			; INC $29
CODE_C2829E:
	rts

; -- CODE_C2829F ------------------------------------------------------------
CODE_C2829F:
	move.b	$25(a5), d0
	andi.b	#$0C, d0
	beq	CODE_C282A9
	move.b	#$0A, d0
	move.b	d0, $03(a5)
CODE_C282A9:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C282C5
	move.b	#$08, d0
CODE_C282B1:
	move.b	d0, $03(a5)
	clr.b	$29(a5)
	move.b	#$09, d0
	jsr	CODE_C03C3C
	move.b	#$10, d0
	move.b	d0, $32(a5)
	move.b	#$4D, d0
	jsr	CODE_C031DA
CODE_C282C5:
	jsr	CODE_C102A9
	rts

; -- CODE_C282CA ------------------------------------------------------------
CODE_C282CA:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C282D0
	bra	CODE_C2825E

CODE_C282D0:
	rts

; -- CODE_C282D1 ------------------------------------------------------------
CODE_C282D1:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C282E1
	move.b	#$4D, d0
	jsr	CODE_C031DA
	move.b	#$0C, d0
	bra	CODE_C282B1

CODE_C282E1:
	jsr	CODE_C102A9
	rts

; -- CODE_C282E6 ------------------------------------------------------------
CODE_C282E6:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C28319
CODE_C282EA:
	move.b	$14(a5), d0
	eori.b	#$40, d0
	move.b	d0, $14(a5)
	move.w	#$0340, d0			; BIT $14 : REP #$20 : LDA #$0340
	btst	#6, $14(a5)			; BVS
	bne	CODE_C282FC
	move.w	#$FCC0, d0
CODE_C282FC:
	STW	d0, $18(a5)			; STA $18 (even)
	move.w	#$0700, d0
	STW	d0, $1A(a5)			; STA $1A (even)
	move.b	#$40, d0			; SEP #$20 : LDA #$40
	move.b	d0, $1C(a5)
	addq.b	#1, $29(a5)			; INC $29
CODE_C2830B:
	move.b	#$0E, d0
	move.b	d0, $03(a5)
	move.b	#$08, d0
	jsr	CODE_C03C3C
	move.b	#$08, d0
	move.b	d0, $32(a5)
CODE_C28319:
	rts
