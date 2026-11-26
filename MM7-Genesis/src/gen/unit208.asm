; ---------------------------------------------------------------------------
; unit208: Effect spawner (CODE_C2FF33), angle/distance/visibility/boss-HP
; & player-status helpers (CODE_C30000..CODE_C30C14). DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C2FF33:
	jsr	CODE_C1083B
	bne.s	CODE_C2FF59
	lea	(W).w, a1
	move.b	#$01, d0
	move.b	d0, (a1,d1.w)
	move.b	#$25, d0
	move.b	d0, $0A(a1,d1.w)
	move.b	#$82, d0
	move.b	d0, $0B(a1,d1.w)
	move.b	$32(a5), d0
	move.b	d0, $14(a1,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 (odd)
	STWB	d0, $05(a1,d1.w), $06(a1,d1.w)
	LDW	$08(a5), d0
	STWB	d0, $08(a1,d1.w), $09(a1,d1.w)
CODE_C2FF59:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C30000 / CODE_C30020: 32-direction angle calculation (atan2) ------
CODE_C30000:
	move.l	a5, -(sp)			; PHP : PHD
	andi.w	#$00FF, d1			; REP #$20 : SEP #$11 (X8 + SEC)
	andi.w	#$00FF, d2
	LDWB	$05(a5), $06(a5), d0		; LDA $05 (odd)
	STW	d0, (W+$0000).w
	LDW	$08(a5), d0
	STW	d0, (W+$0002).w
	lea	(W).w, a5			; LDA #$0000 : TCD
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; LDA $0C05 (odd)
	STW	d0, (W+$0004).w
	LDW	(W+$0C08).w, d0
	STW	d0, (W+$0006).w
	bra.s	CODE_C3002A

CODE_C30020:
	move.l	a5, -(sp)			; PHP : PHD
	andi.w	#$00FF, d1			; REP #$20 : SEP #$11 (X8 + SEC)
	andi.w	#$00FF, d2
	lea	(W).w, a5			; LDA #$0000 : TCD
CODE_C3002A:
	moveq	#0, d1				; LDX #$00
	LDW	(W+$0004).w, d0
	LDW	(W+$0000).w, d3
	sub.w	d3, d0				; SBC $00 (C=1 from SEP #$11)
	bhs.s	CODE_C30038			; BCS
	neg.w	d0				; EOR #$FFFF : INC
	moveq	#$20, d1			; LDX #$20
CODE_C30038:
	STW	d0, (W+$0008).w
	LDW	(W+$0002).w, d0
	LDW	(W+$0006).w, d3
	sub.w	d3, d0				; SEC : SBC $06
	bhs.s	CODE_C30038_pos			; BCS (check before STW)
	neg.w	d0				; EOR #$FFFF : INC
	STW	d0, (W+$000A).w
	move.w	d1, d0				; TXA : ORA #$0010 : TAX
	ori.w	#$0010, d0
	move.b	d0, d1
	bra.s	CODE_C3004E
CODE_C30038_pos:
	STW	d0, (W+$000A).w
CODE_C3004E:
	LDW	(W+$000A).w, d0
	LDW	(W+$0008).w, d3
	cmp.w	d3, d0				; CMP $08 : BCS
	bhs.s	CODE_C30061
	STW	d3, (W+$000A).w			; swap $08 and $0A
	STW	d0, (W+$0008).w
	move.w	d1, d0				; TXA : ORA #$0008 : TAX
	ori.w	#$0008, d0
	move.b	d0, d1
CODE_C30061:
	LDW	(W+$0008).w, d3			; ASL $08 x3
	lsl.w	#3, d3
	STW	d3, (W+$0008).w
	LDW	(W+$000A).w, d0
	lsl.w	#1, d0
	STW	d0, (W+$000C).w
	moveq	#4, d2				; LDY #$04
CODE_C3006E:
	LDW	(W+$000A).w, d0
	LDW	(W+$0008).w, d3
	cmp.w	d3, d0				; CMP $08 : BCS
	bhs.s	CODE_C3007E
	LDW	(W+$000C).w, d3			; ADC $0C (C=0 since BCS not taken)
	add.w	d3, d0
	STW	d0, (W+$000A).w
	addq.b	#1, d1				; INX
	subq.b	#1, d2				; DEY : BNE
	bne.s	CODE_C3006E
CODE_C3007E:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	lea	(DATA_809449).l, a0
	move.b	(a0,d1.w), d0
	movea.l	(sp)+, a5			; PLD : PLP
	rts

CODE_C301CB:
	LDW	$08(a5), d0			; REP #$30 : LDA $08
	LDW	(W+$0C08).w, d3
	sub.w	d3, d0				; SEC : SBC $0C08
	bhs.s	CODE_C301D9			; BCS
	neg.w	d0				; EOR #$FFFF : INC
CODE_C301D9:
	STW	d0, (W+$0002).w
	cmp.w	d0, d2				; CPY $0002
	bhs.s	CODE_C301CB_cs
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	andi	#$EE, ccr			; SNES C=0
	rts
CODE_C301CB_cs:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	ori	#$11, ccr			; SNES C=1
	rts

CODE_C301E2:
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 (odd)
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d3	; SEC : SBC $1DC5 (odd)
	sub.w	d3, d0
	addi.w	#$0100, d0
	cmpi.w	#$0300, d0
	bhs.s	CODE_C301E2_cs			; BCS
	LDW	$08(a5), d0
	LDW	(W+$1DC8).w, d3
	sub.w	d3, d0				; SEC : SBC $1DC8
	addi.w	#$0100, d0
	cmpi.w	#$0300, d0
	bhs.s	CODE_C301E2_cs
	andi	#$EE, ccr			; SNES C=0
	bra.s	CODE_C30200
CODE_C301E2_cs:
	ori	#$11, ccr			; SNES C=1
CODE_C30200:
	rts

CODE_C302C0:
	move.l	a5, d0				; REP #$20 : TDC
	subi.w	#$8000, d0
	STW	d0, (W+$0BD4).w
	moveq	#$02, d1
	move.b	d1, (W+$0BD0).w
	clr.b	$2E(a5)				; SEP #$20 : STZ $2E
	rts

CODE_C302D0:
	move.b	(W+$00D2).w, d0
	lsr.b	#1, d0				; LSR : BCC (C=X=bit0)
	bcc.s	CODE_C302EA
	move.b	#$10, d0
	jsr	CODE_C031DA
	move.b	$2E(a5), d0
	addq.b	#1, d0
	move.b	d0, $2E(a5)
	cmpi.b	#$1C, d0			; CMP #$1C : BCC
	blo.s	CODE_C302D0_cc
	jsr	CODE_C30EE7
	ori	#$11, ccr			; SEC
	bra.s	CODE_C302EA
CODE_C302D0_cc:
	andi	#$EE, ccr			; SNES C=0
CODE_C302EA:
	rts

CODE_C302EB:
	clr.b	(W+$0BEF).w
	move.b	(W+$0C02).w, d0
	cmpi.b	#$00, d0
	bne.s	CODE_C30310
	move.b	(W+$0C03).w, d0
	beq.s	CODE_C30310
	move.b	(W+$0C67).w, d0
	btst	#1, d0				; BIT #$02 : BNE
	bne.s	CODE_C30308
	move.b	#$02, d0
	or.b	d0, (W+$0C67).w			; TSB $0C67
	bra.s	CODE_C30310

CODE_C30308:
	move.b	#$1F, d0
	jsr	CODE_C030B7
	andi	#$EE, ccr			; CLC
	rts

CODE_C30310:
	ori	#$11, ccr			; SEC
	rts

CODE_C30353:
	move.b	#$09, d0
	cmp.b	(W+$0B73).w, d0			; CMP $0B73 : BCC
	blo.s	CODE_C30353_cc
	move.b	(W+$0B73).w, d0
	lsl.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(W+$0B83).w, a0
	move.b	(a0,d1.w), d0
	bpl.s	CODE_C30353_cc			; CLC : BPL
	move.b	#$10, d0
	jsr	CODE_C30E4E
	jsr	CODE_C108EF
	ori	#$11, ccr			; SEC
	bra.s	CODE_C30370
CODE_C30353_cc:
	andi	#$EE, ccr			; SNES C=0
CODE_C30370:
	rts

CODE_C30872:
	jsr	CODE_C07643
	rts

CODE_C309EC:
	andi.w	#$00FF, d1			; PHP : SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$0C02).w, d0
	cmpi.b	#$3A, d0
	beq.s	CODE_C30A0F
	move.b	(W+$0C5A).w, d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_C30A0F
	move.b	#$07, d0
	jsr	CODE_C30FBA
	bcs.s	CODE_C30A0F
	move.b	#$3A, d0
	move.b	d0, (W+$0C02).w
	clr.b	(W+$0C03).w
	clr.b	(W+$0C29).w
CODE_C30A0F:
	rts

CODE_C30A11:
	andi.w	#$00FF, d1			; PHP : SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$0C02).w, d0
	cmpi.b	#$38, d0
	beq.s	CODE_C30A2D
	move.b	#$07, d0
	jsr	CODE_C30FBA
	bcs.s	CODE_C30A2D
	move.b	#$38, d0
	move.b	d0, (W+$0C02).w
	clr.b	(W+$0C03).w
	move.b	d0, (W+$0C29).w
CODE_C30A2D:
	rts

CODE_C30A4A:
	andi.w	#$00FF, d1			; PHP : SEP #$30
	andi.w	#$00FF, d2
	move.b	#$07, d0
	jsr	CODE_C30FBA
	bcs.s	CODE_C30A6D
	move.b	(W+$0C5A).w, d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_C30A6D
	move.b	(W+$0C02).w, d0
	cmpi.b	#$34, d0
	beq.s	CODE_C30A6D
	move.b	#$34, d0
	move.b	d0, (W+$0C02).w
	clr.b	(W+$0C03).w
	move.b	d0, (W+$0C29).w
CODE_C30A6D:
	rts

CODE_C30AD3:
	andi.w	#$00FF, d1			; PHP : SEP #$30
	andi.w	#$00FF, d2
	move.b	d0, (W+$0000).w
	move.b	#$05, d0
	jsr	CODE_C30FBA
	bcs.s	CODE_C30AF4
	move.b	#$0C, d0
	jsr	CODE_C03205
	move.b	(W+$0C2E).w, d0
	sub.b	(W+$0000).w, d0			; SEC : SBC $0000
	bpl.s	CODE_C30AF1
	move.b	#$00, d0
CODE_C30AF1:
	move.b	d0, (W+$0C2E).w
CODE_C30AF4:
	rts

CODE_C30BEC:
	andi.w	#$00FF, d1			; PHP : SEP #$30
	andi.w	#$00FF, d2
	move.b	#$25, d0
	jsr	CODE_C30FBA
	bcs.s	CODE_C30C13
	andi.b	#$BF, (W+$0C14).w		; LDA #$40 : TRB $0C14
	move.b	$14(a5), d0
	andi.b	#$40, d0
	or.b	d0, (W+$0C14).w			; TSB $0C14
	move.b	#$2C, d0
	move.b	d0, (W+$0C02).w
	clr.b	(W+$0C03).w
	move.b	d0, (W+$0C29).w
	clr.b	(W+$0C30).w
	clr.b	(W+$0C2F).w
CODE_C30C13:
	rts
