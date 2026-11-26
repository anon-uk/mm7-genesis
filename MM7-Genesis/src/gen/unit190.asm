; ---------------------------------------------------------------------------
; unit190: Object routines in bank $C2 (CODE_C2729C..CODE_C27C04).
; D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C2729C ------------------------------------------------------------
CODE_C2729C:
	jsr	CODE_C10301
	move.b	$25(a5), d0
	andi.b	#$0C, d0			; BIT #$0C
	beq	CODE_C272BC
	LDW	$18(a5), d0			; REP #$20 : LDA $18
	neg.w	d0				; EOR #$FFFF : INC
	STW	d0, $18(a5)			; STA $18
	move.b	$1B(a5), d0			; SEP #$20 : LDA $1B
	bmi	CODE_C272BC
	beq	CODE_C272BC
	clr.b	$1A(a5)
	clr.b	$1B(a5)
CODE_C272BC:
	rts

; -- CODE_C27948: angle/speed -> velocity vector via Mode 7 multiply --------
CODE_C27948:
	LDW	$36(a5), d0			; PHP : REP #$20 : LDA $36 (even)
	lsl.w	#2, d0				; ROL : ROL (bits 10..8 = bit0($37), bit7..6($36))
	ror.w	#8, d0				; SEP #$20 : XBA
	andi.b	#$07, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX (X8)
	move.b	$36(a5), d0
	andi.b	#$3F, d0
	move.b	d0, (W+$0000).w
	lea	(DATA_80AFCB).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$0001).w
	bpl	CODE_C2796D
	move.b	#$40, d0
	sub.b	(W+$0000).w, d0			; SEC : SBC $0000
	move.b	d0, (W+$0000).w
CODE_C2796D:
	move.b	(W+$0000).w, d0
	lsl.b	#1, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX (X8)
	clr.b	(W+$0003).w
	lea	(DATA_80AF49).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$0002).w
	bne	CODE_C27980
	addq.b	#1, (W+$0003).w
CODE_C27980:
	lea	(DATA_80AF49+1).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$0004).w
	clr.b	(W+$0005).w
	btst	#6, (W+$0001).w			; REP #$10 : BIT $0001 : BVC
	beq	CODE_C2799C
	LDW	(W+$0002).w, d1			; LDX $0002
	LDW	(W+$0004).w, d2			; LDY $0004
	STW	d1, (W+$0004).w			; STX $0004
	STW	d2, (W+$0002).w			; STY $0002
CODE_C2799C:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	(W+$0002).w, d0			; M7A low
	jsr	Hw211B
	move.b	(W+$0003).w, d0			; M7A high
	jsr	Hw211B
	move.b	(W+$0006).w, d0			; M7B (preceding STZ $211C overwritten)
	jsr	Hw211C
	move.b	(HW_2134+2).l, d0		; $2135 (product mid)
	move.b	d0, (W+$0002).w
	move.b	(HW_2134+1).l, d0		; $2136 (product hi)
	move.b	d0, (W+$0003).w
	move.b	(W+$0004).w, d0			; M7A low
	jsr	Hw211B
	move.b	(W+$0005).w, d0			; M7A high
	jsr	Hw211B
	move.b	(W+$0007).w, d0			; M7B (preceding STZ $211C overwritten)
	jsr	Hw211C
	move.b	(HW_2134+2).l, d0		; $2135 (product mid)
	move.b	d0, (W+$0004).w
	move.b	(HW_2134+1).l, d0		; $2136 (product hi)
	move.b	d0, (W+$0005).w
	LDW	(W+$0000).w, d0			; REP #$20 : LDA $0000
	andi.w	#$0100, d0
	beq	CODE_C279F4
	LDW	(W+$0004).w, d0
	neg.w	d0				; EOR #$FFFF : INC
	STW	d0, (W+$0004).w
CODE_C279F4:
	LDW	(W+$0000).w, d0
	andi.w	#$0200, d0
	beq	CODE_C27A06
	LDW	(W+$0002).w, d0
	neg.w	d0				; EOR #$FFFF : INC
	STW	d0, (W+$0002).w
CODE_C27A06:
	rts					; SEP #$20 : PLP : RTS

; -- CODE_C27A7A ------------------------------------------------------------
CODE_C27A7A:
	move.b	$34(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C27B45_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$01(a5), d0
	cmpi.b	#$04, d0
	bne	CODE_C27A8A
	rts

CODE_C27A8A:
	move.b	$02(a5), d0
	cmpi.b	#$16, d0
	bne	CODE_C27A99
	move.b	(W+$00D2).w, d0
	andi.b	#$07, d0
	cmpi.b	#$07, d0
	bne	CODE_C27A9D
CODE_C27A99:
	jsr	CODE_C03C9E
CODE_C27A9D:
	moveq	#0, d1
	move.b	$35(a5), d1			; LDX $35
	lea	(DATA_80B0C8).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $30(a5)
	move.b	$2E(a5), d0
	move.b	d0, $37(a5)
	move.b	(W+$0C2E).w, d0
	beq	CODE_C27B1E
	jsr	CODE_C30450
	beq	CODE_C27B1E
	bcs	CODE_C27B1E
	bpl	CODE_C27AD0
	move.b	$36(a5), d0
	bne	CODE_C27B22
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$3A(a5)
	clr.b	$3F(a5)
	move.b	$14(a5), d0
	andi.b	#$0E, d0
	move.b	d0, (W+$0000).w
	jsr	CODE_C21090
	rts

CODE_C27AD0:
	move.b	(W+$0BDE).w, d0
	cmpi.b	#$04, d0
	beq	CODE_C27AFD
	move.b	$3F(a5), d0
	beq	CODE_C27AFD
	move.b	$0C(a5), d0
	bne	CODE_C27AF7
	move.b	#$40, d0
	move.b	d0, $0C(a5)
	move.b	$37(a5), d0
	sub.b	$2E(a5), d0			; SEC : SBC $2E
	move.b	d0, (W+$0000).w
	move.b	$3F(a5), d0
	sub.b	(W+$0000).w, d0			; SEC : SBC $0000
	bpl	CODE_C27AF5
	move.b	#$00, d0
CODE_C27AF5:
	move.b	d0, $3F(a5)
CODE_C27AF7:
	move.b	$37(a5), d0
	move.b	d0, $2E(a5)
	bra	CODE_C27B1E

CODE_C27AFD:
	move.b	$36(a5), d0
	bne	CODE_C27B22
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
	move.b	#$40, d0
	move.b	d0, $36(a5)
	move.b	#$19, d0
	jsr	CODE_C031DA
	move.b	(W+$0BDE).w, d0
	cmpi.b	#$04, d0
	bne	CODE_C27B38
	move.b	#$16, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	bra	CODE_C27B38

CODE_C27B1E:
	move.b	$36(a5), d0
	beq	CODE_C27B38
CODE_C27B22:
	move.b	$37(a5), d0
	move.b	d0, $2E(a5)
	subq.b	#1, $36(a5)			; DEC $36
	move.b	$02(a5), d0
	cmpi.b	#$16, d0
	beq	CODE_C27B38
	move.b	$36(a5), d0
	andi.b	#$01, d0
	beq	CODE_C27B38
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
CODE_C27B38:
	jsr	CODE_C3054F
	beq	CODE_C27B3E
CODE_C27B3E:
	move.b	$0C(a5), d0
	beq	CODE_C27B44
	subq.b	#1, $0C(a5)			; DEC $0C
CODE_C27B44:
	rts

DATA_C27B45_68k:
	dc.l	CODE_C27B4B
	dc.l	CODE_C27BAF
	dc.l	CODE_C284C4

; -- CODE_C27B4B ------------------------------------------------------------
CODE_C27B4B:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$45, d0
	move.b	d0, $12(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	#$40, d0
	move.b	d0, $15(a5)
	move.w	#$C481, d0			; REP #$20 : LDA #DATA_81C481
	STW	d0, $2C(a5)			; STA $2C (even)
	move.w	#$B092, d0			; LDA #DATA_80B092
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	LDW	(W+$1DFA).w, d0			; CLC : LDA $1DFA
	addi.w	#$00C0, d0			; ADC #$00C0
	STWB	d0, $05(a5), $06(a5)		; STA $05 (odd)
	LDW	(W+$1DFE).w, d0			; CLC : LDA $1DFE
	addi.w	#$00F0, d0			; ADC #$00F0
	STW	d0, $08(a5)			; STA $08 (even)
	move.b	#$63, d0			; SEP #$20 : LDA #$63
	moveq	#$40, d1			; LDX #$40
	jsr	CODE_C008F4
	move.b	#$28, d0			; LDA #$08 : ORA #$20
	move.b	d0, $14(a5)
	move.b	#$08, d0
	move.b	d0, $34(a5)
	move.b	#$1C, d0
	move.b	d0, $2E(a5)
	move.b	#$04, d0
	move.b	d0, $31(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	jsr	CODE_C03A99
	clr.b	$35(a5)
	clr.b	$2F(a5)
	clr.b	$36(a5)
	clr.b	$3F(a5)
	clr.b	$0C(a5)
	clr.b	$3C(a5)
	move.b	#$80, d0
	move.b	d0, $3E(a5)
CODE_C27BAF:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C27BBD_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	rts

DATA_C27BBD_68k:
	dc.l	CODE_C27BD5
	dc.l	CODE_C27C18
	dc.l	CODE_C27D2B
	dc.l	CODE_C27E15
	dc.l	CODE_C27E87
	dc.l	CODE_C27F06
	dc.l	CODE_C27F56
	dc.l	CODE_C28064
	dc.l	CODE_C280C9
	dc.l	CODE_C281D1
	dc.l	CODE_C28213
	dc.l	CODE_C28428

; -- CODE_C27BD5 ------------------------------------------------------------
CODE_C27BD5:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C27BDA_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C27BDA_68k:
	dc.l	CODE_C27BE0
	dc.l	CODE_C27BFC
	dc.l	CODE_C27C05

; -- CODE_C27BE0 ------------------------------------------------------------
CODE_C27BE0:
	move.b	#$F6, d0
	moveq	#3, d2				; LDY #$03
	jsr	CODE_C031B7
	jsr	CODE_C30353
	bcs	CODE_C27C04
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$40, d0
	move.b	d0, $32(a5)
	move.b	#$F0, d0
	jsr	CODE_C30EB0
CODE_C27BFC:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C27C04
	move.b	#$04, d0
	move.b	d0, $03(a5)
CODE_C27C04:
	rts
