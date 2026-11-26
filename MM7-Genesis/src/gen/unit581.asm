; ---------------------------------------------------------------------------
; unit581: Bank $C2 upper-half routines (CODE_C27832..CODE_C27944,
; CODE_C27A0A..CODE_C27A79; skipping already-ported CODE_C27948..CODE_C27A06).
; D = ???? (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C27832:
	move.b	#$02, d0
	move.b	d0, $32(a5)
CODE_C27836:
	jsr	CODE_C1023D
	move.b	d0, (W+$0000).w
	move.b	#$C0, d0
	move.b	d0, (W+$0002).w
	clr.b	(W+$0003).w
	jsr	CODE_C1023D
	andi.b	#$01, d0
	beq.s	CODE_C2785B
	LDW	(W+$0002).w, d0			; REP #$20 : LDA $0002 : EOR #$FFFF : INC : STA $0002
	neg.w	d0
	STW	d0, (W+$0002).w			; SEP #$20
CODE_C2785B:
	jsr	CODE_C1083B
	bne.s	CODE_C27891
	lea	(W).w, a0			; X16 from CODE_C1083B
	move.b	#$01, d0
	move.b	d0, $00(a0,d1.w)
	move.b	#$18, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$04, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	(W+$0000).w, d0
	move.b	d0, $1A(a0,d1.w)
	andi.b	#$03, d0
	moveq	#0, d2
	move.b	d0, d2				; TAY
	lea	(DATA_80AE2A).l, a1
	move.b	(a1,d2.w), d0
	move.b	d0, $1B(a0,d1.w)
	LDW	(W+$0002).w, d0			; REP #$20 : LDA $0002 : STA $0018,x
	STWB	d0, $18(a0,d1.w), $19(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; LDA $05 : STA $0005,x
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	LDW	$08(a5), d0			; LDA $08 : STA $0008,x
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
CODE_C27891:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	subq.b	#1, $32(a5)
	bne.w	CODE_C27836
	jsr	CODE_C108EF
	rts

CODE_C2789C:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C278B2_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	jsr	CODE_C3054F
	rts

DATA_C278B2_68k:
	dc.l	CODE_C278B8
	dc.l	CODE_C27911
	dc.l	CODE_C27939

CODE_C278B8:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	d0, $29(a5)
	LDW	$34(a5), d1			; REP #$30 : LDX $34
	lea	(W).w, a0
	LDWB	$05(a0,d1.w), $06(a0,d1.w), d0	; LDA $0005,x : STA $05
	STWB	d0, $05(a5), $06(a5)
	LDWB	$08(a0,d1.w), $09(a0,d1.w), d0	; LDA $0008,x : STA $08
	STW	d0, $08(a5)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	$0B(a5), d1			; LDX $0B (X8)
	lea	(DATA_80B004).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0	; BIT $13 (A16: V = bit 6 of $14) : LDA DATA_80B004,x
	btst	#6, $14(a5)
	beq.s	CODE_C278DB
	neg.w	d0
CODE_C278DB:
	LDWB	$05(a5), $06(a5), d3		; CLC : ADC $05 : STA $05
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
	lea	(DATA_80B00C).l, a0		; CLC : LDA DATA_80B00C,x : ADC $08 : STA $08
	LDWB	(a0,d1.w), 1(a0,d1.w), d0
	LDW	$08(a5), d3
	add.w	d3, d0
	STW	d0, $08(a5)
	move.b	$0B(a5), d0			; SEP #$20 : LDA $0B : DEC : DEC
	subq.b	#2, d0
	LDW	$34(a5), d1			; REP #$11 : LDX $34
	lea	(W).w, a0
	add.b	$37(a0,d1.w), d0		; ADC $0037,x (C=0 from REP #$11)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	d0, d1				; TAX (X8)
	lea	(DATA_80B016).l, a0		; BIT $14 : REP #$20 : LDA DATA_80B016,x : BVC
	LDWB	(a0,d1.w), 1(a0,d1.w), d0
	btst	#6, $14(a5)
	beq.s	CODE_C27905
	neg.w	d0
CODE_C27905:
	STW	d0, $18(a5)
	clr.w	$1A(a5)				; STZ $1A : SEP #$20
	move.b	#$30, d0
	move.b	d0, $1C(a5)
	clr.b	$25(a5)
CODE_C27911:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq.s	CODE_C27931
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	clr.b	$29(a5)
	move.b	#$40, d0
	move.b	d0, $32(a5)
	move.w	#$AFF5, d0			; REP #$20 : LDA #DATA_80AFF5 : STA $23 (odd)
	STWB	d0, $23(a5), $24(a5)		; SEP #$20
	rts

CODE_C27931:
	jsr	CODE_C102A9
	bsr.s	CODE_C27A3C
	rts

CODE_C27939:
	subq.b	#1, $32(a5)
	bne.s	CODE_C27943
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C27943:
	rts

CODE_C27944:
	jsr	CODE_C27948
	rts

CODE_C27A0A:
	tst.b	$00(a5)
	beq.s	CODE_C27A3B
	move.b	(W+$0C2F).w, d0
	or.b	(W+$0BCA).w, d0
	bne.s	CODE_C27A3B
	move.w	#$0C00, d1			; REP #$10 : LDX #$0C00
	jsr	CODE_C30371
	move.w	sr, d7				; preserve C across SEP #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.w	d7, ccr
	bcc.s	CODE_C27A3B
	jsr	CODE_C108C5
	bne.s	CODE_C27A39
	lea	(W).w, a0			; X16 from CODE_C108C5
	move.b	#$01, d0
	move.b	d0, $00(a0,d1.w)
	move.b	#$08, d0
	move.b	d0, $0A(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C30C85
CODE_C27A39:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
CODE_C27A3B:
	rts

CODE_C27A3C:
	subq.b	#1, $39(a5)
	bne.s	CODE_C27A65
	move.b	#$04, d0
	move.b	d0, $39(a5)
	jsr	CODE_C1083B
	bne.s	CODE_C27A63
	lea	(W).w, a0			; X16 from CODE_C1083B
	move.b	#$01, d0
	move.b	d0, $00(a0,d1.w)
	move.b	#$18, d0
	move.b	d0, $0A(a0,d1.w)
	clr.b	$0B(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : STA $0005,x
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	LDW	$08(a5), d0			; LDA $08 : STA $0008,x
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
CODE_C27A63:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
CODE_C27A65:
	rts

CODE_C27A66:
	LDW	$34(a5), d1			; REP #$10 : LDX $34
	lea	(W).w, a0
	move.b	$37(a0,d1.w), d3		; BIT $0037,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	tst.b	d3				; BPL
	bpl.s	CODE_C27A79
	addq.b	#1, $36(a5)
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C27A79:
	rts
