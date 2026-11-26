; ---------------------------------------------------------------------------
; unit702: Bank $C3 Slash Man AI — attack states (CODE_C34943..CODE_C34B3D).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C34943:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3494D_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	rts

DATA_C3494D_68k:
	dc.l	CODE_C34959
	dc.l	CODE_C3497D
	dc.l	CODE_C349B5
	dc.l	CODE_C349DF
	dc.l	CODE_C34A29
	dc.l	CODE_C34A5C

CODE_C34959:
	clr.b	$38(a5)
	clr.b	$3D(a5)
CODE_C3495D:
	move.b	$3D(a5), d0
	cmpi.b	#$02, d0
	blo.s	CODE_C34966
	bra	CODE_C34A6B

CODE_C34966:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$0E, d0
	jsr	CODE_C03C3C
	move.b	#$06, d0
	move.b	d0, $32(a5)
	move.w	#$BD27, d0			; REP #$20 : LDA #DATA_80BD27
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd) : SEP #$20
CODE_C3497D:
	subq.b	#1, $32(a5)
	bne.s	CODE_C349B4
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	addq.b	#1, $29(a5)
	jsr	CODE_C1023D
	andi.b	#$01, d0
	lsl.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80BD83).l, a0		; BIT $14 : REP #$20 : LDA DATA_80BD83,x
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	btst	#6, $14(a5)			; BVS
	bne.s	CODE_C349A2
	neg.w	d0
CODE_C349A2:
	STW	d0, $18(a5)
	lea	(DATA_80BD87).l, a0		; LDA DATA_80BD87,x
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, $1A(a5)
	move.w	#$BD30, d0			; LDA #DATA_80BD30
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd) : SEP #$20
	move.b	#$60, d0
	move.b	d0, $1C(a5)
CODE_C349B4:
	rts

CODE_C349B5:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq.s	CODE_C349DA
	move.b	#$06, d0
	move.b	d0, $03(a5)
	clr.b	$29(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$06, d0
	move.b	d0, $32(a5)
	move.w	#$BD27, d0			; REP #$20 : LDA #DATA_80BD27
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd) : SEP #$20
	move.b	#$4E, d0
	jsr	CODE_C031DA
CODE_C349DA:
	jsr	CODE_C102A9
	rts

CODE_C349DF:
	subq.b	#1, $32(a5)
	bne.s	CODE_C34A28
	jsr	CODE_C30163
	move.b	$14(a5), d0
	lsl.b	#1, d0
	andi.b	#$80, d0
	move.b	d0, (W+$0000).w
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05
	LDWB	(W+$0C05).w, (W+$0C06).w, d3	; SEC : SBC $0C05 (odd)
	sub.w	d3, d0
	ror.w	#8, d0				; XBA : SEP #$20
	andi.b	#$80, d0
	cmp.b	(W+$0000).w, d0
	beq.s	CODE_C34A04
	bra	CODE_C3495D

CODE_C34A04:
	moveq	#$50, d1
	moveq	#$40, d2
	jsr	CODE_C30189
	bcs.s	CODE_C34A11
	bra	CODE_C3495D

CODE_C34A11:
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	#$06, d0
	jsr	CODE_C03C3C
	move.b	#$18, d0
	move.b	d0, $32(a5)
	move.w	#$BD4B, d0			; REP #$20 : LDA #DATA_80BD4B
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd) : SEP #$20
CODE_C34A28:
	rts

CODE_C34A29:
	subq.b	#1, $32(a5)
	bne.s	CODE_C34A5B
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	move.b	#$10, d0
	move.b	d0, $32(a5)
	jsr	CODE_C10893			; returns Z=1, X16 = new slot
	bne.s	CODE_C34A59
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$50, d0
	move.b	d0, $0A(a0,d1.w)
	clr.b	$0B(a0,d1.w)
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05
	STWB	d0, 5(a0,d1.w), 6(a0,d1.w)	; STA $0005,x
	LDW	$08(a5), d0			; LDA $08
	STWB	d0, 8(a0,d1.w), 9(a0,d1.w)	; STA $0008,x
CODE_C34A59:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
CODE_C34A5B:
	rts

CODE_C34A5C:
	subq.b	#1, $32(a5)
	bne.s	CODE_C34A71
	addq.b	#1, $38(a5)
	move.b	$38(a5), d0
	cmpi.b	#$05, d0
	bhs.s	CODE_C34A6B
	bra	CODE_C3495D

CODE_C34A6B:
	move.b	#$06, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C34A71:
	rts

CODE_C34A72:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C34A7C_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	rts

DATA_C34A7C_68k:
	dc.l	CODE_C34A84
	dc.l	CODE_C34A9F
	dc.l	CODE_C34ACE
	dc.l	CODE_C34B0B

CODE_C34A84:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$0E, d0
	jsr	CODE_C03C3C
	move.b	#$06, d0
	move.b	d0, $32(a5)
	move.b	#$01, d0
	move.b	d0, $35(a5)
	move.w	#$BD27, d0			; REP #$20 : LDA #DATA_80BD27
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd) : SEP #$20
CODE_C34A9F:
	subq.b	#1, $32(a5)
	bne.s	CODE_C34ACD
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	addq.b	#1, $29(a5)
	move.w	#$0600, d0			; BIT $14 : REP #$20 : LDA #$0600
	btst	#6, $14(a5)			; BVC
	beq.s	CODE_C34ABB
	move.w	#$FA00, d0
CODE_C34ABB:
	STW	d0, $18(a5)
	move.w	#$07FF, d0
	STW	d0, $1A(a5)
	move.w	#$BD30, d0			; LDA #DATA_80BD30
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd) : SEP #$20
	move.b	#$40, d0
	move.b	d0, $1C(a5)
CODE_C34ACD:
	rts

CODE_C34ACE:
	LDW	(W+$1E00).w, d0			; REP #$21 : LDA $1E00
	addi.w	#$0018, d0			; ADC #$0018 (C=0)
	LDW	$08(a5), d3
	cmp.w	d3, d0				; CMP $08 : SEP #$20 : BCC
	blo.s	CODE_C34AE3
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts

CODE_C34AE3:
	move.b	$25(a5), d0
	andi.b	#$0C, d0
	beq.s	CODE_C34B06
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$05, d0
	jsr	CODE_C03C3C
	move.b	#$10, d0
	move.b	d0, $32(a5)
	move.w	#$BD42, d0			; REP #$20 : LDA #DATA_80BD42
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd) : SEP #$20
	move.b	#$4E, d0
	jsr	CODE_C031DA
CODE_C34B06:
	jsr	CODE_C102A9
	rts

CODE_C34B0B:
	subq.b	#1, $32(a5)
	bne.s	CODE_C34B3D
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
	move.b	$14(a5), d0
	eori.b	#$40, d0
	move.b	d0, $14(a5)
	move.w	#$0600, d0			; BIT $14 : REP #$20 : LDA #$0600
	btst	#6, $14(a5)			; BVC
	beq.s	CODE_C34B2B
	move.w	#$FA00, d0
CODE_C34B2B:
	STW	d0, $18(a5)
	move.w	#$07FF, d0
	STW	d0, $1A(a5)
	move.w	#$BD39, d0			; LDA #DATA_80BD39
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd) : SEP #$20
	move.b	#$40, d0
	move.b	d0, $1C(a5)
CODE_C34B3D:
	rts
