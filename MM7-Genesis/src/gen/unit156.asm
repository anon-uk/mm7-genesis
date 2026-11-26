; ---------------------------------------------------------------------------
; unit156: hitbox/platform collision (CODE_C10AB1..C10CA4), weapon change
; (CODE_C12C9B..C12D08), and Rush spawn check/trigger (CODE_C13001..C13062).
; ---------------------------------------------------------------------------

; -- CODE_C10AB1 (A16 X16, DB=80, D=0C80) ------------------------------------
; Reached from CODE_C10A7E (unit155); PHP/PLP is width-only (A8 X8 on return).
CODE_C10AB1:
	tst.b	$26(a5)				; BIT.b $25 (16-bit N = bit 7 of $26)
	bpl.s	CODE_C10ABF
	ori.b	#$04, $26(a5)			; LDA #$0004 : TSB $26
	move.w	#$0080, d0
	andi.b	#$7F, $26(a5)			; TRB $26
CODE_C10ABF:
	andi.w	#$00FF, d1			; PLP (restore X8)
	andi.w	#$00FF, d2
	andi	#$EE, ccr			; CLC
	rts

; -- CODE_C10AC2: object-to-object hitbox overlap (A16 X16, DB=80, D=obj) ----
; Returns C=X=0 on overlap, C=X=1 on no overlap.
CODE_C10AC2:
	move.l	a5, -(sp)			; PHD
	move.w	d1, -(sp)			; PHX
	lea	(W).w, a0
	move.b	$05(a5), (W+$0000).w		; LDA $05 : STA $0000
	move.b	$06(a5), (W+$0001).w
	move.b	$08(a5), (W+$0002).w		; LDA $08 : STA $0002
	move.b	$09(a5), (W+$0003).w
	move.b	5(a0,d1.w), (W+$0004).w		; LDA $0005,x : STA $0004
	move.b	6(a0,d1.w), (W+$0005).w
	move.b	8(a0,d1.w), (W+$0006).w		; LDA $0008,x : STA $0006
	move.b	9(a0,d1.w), (W+$0007).w
	move.b	$14(a5), (W+$0008).w		; LDA $14 : STA $0008
	move.b	$15(a5), (W+$0009).w
	move.b	$14(a0,d1.w), (W+$0009).w	; LDA $0014,x : STA $0009
	move.b	$15(a0,d1.w), (W+$000A).w
	move.b	$24(a0,d1.w), d2		; LDY $0023,x
	lsl.w	#8, d2
	move.b	$23(a0,d1.w), d2
	move.b	$24(a5), d1			; LDX $23
	lsl.w	#8, d1
	move.b	$23(a5), d1
	lea	(SNESROM).l, a1			; a1 = bank $80 + X
	moveq	#0, d3
	move.w	d1, d3
	adda.l	d3, a1
	lea	(SNESROM).l, a2			; a2 = bank $80 + Y
	moveq	#0, d3
	move.w	d2, d3
	adda.l	d3, a2
	; SEP #$20 : PEA $0000 : PLD (D = $0000)
	move.b	8(a2), d0			; LDA $0008,y
	move.b	d0, (W+$0014).w
	clr.b	(W+$0015).w
	move.b	6(a1), d0			; LDA $0006,x : CLC : ADC $0006,y
	add.b	6(a2), d0
	move.b	d0, (W+$000A).w
	move.b	d0, (W+$0010).w
	clr.b	(W+$000B).w
	clr.b	(W+$0011).w
	move.b	7(a2), d0			; LDA $0007,y : STA $1A
	move.b	d0, (W+$001A).w
	add.b	7(a1), d0			; CLC : ADC $0007,x
	move.b	d0, (W+$000C).w
	move.b	d0, (W+$0012).w
	clr.b	(W+$000D).w
	clr.b	(W+$0013).w
	clr.b	(W+$001B).w
	; REP #$30
	LDW	(W+$0010).w, d0			; ASL $10
	add.w	d0, d0
	STW	d0, (W+$0010).w
	LDW	(W+$0012).w, d0			; ASL $12
	add.w	d0, d0
	STW	d0, (W+$0012).w
	move.b	4(a1), d0			; LDA $0004,x : sign-extend byte
	ext.w	d0
CODE_C10B2F:
	btst	#6, (W+$0008).w			; BIT $07 (16-bit V = bit 6 of $08)
	beq.s	CODE_C10B37
	neg.w	d0				; EOR #$FFFF : INC
CODE_C10B37:
	LDW	(W+$0000).w, d3			; CLC : ADC $00 : STA $0E : STA $1C
	add.w	d3, d0
	STW	d0, (W+$000E).w
	STW	d0, (W+$001C).w
	move.b	4(a2), d0			; LDA $0004,y : sign-extend byte
	ext.w	d0
CODE_C10B4C:
	btst	#6, (W+$0009).w			; BIT $08 (16-bit V = bit 6 of $09)
	beq.s	CODE_C10B54
	neg.w	d0
CODE_C10B54:
	LDW	(W+$0004).w, d3			; CLC : ADC $04 : STA $1E
	add.w	d3, d0
	STW	d0, (W+$001E).w
	LDW	(W+$000E).w, d3			; SEC : SBC $0E : STA $00
	sub.w	d3, d0
	STW	d0, (W+$0000).w
	LDW	(W+$000A).w, d3			; CLC : ADC $0A
	add.w	d3, d0
	LDW	(W+$0010).w, d4			; CMP $10 : BCS CODE_C10BC2 (C=1)
	cmp.w	d4, d0
	bhs	CODE_C10BC2_sec
	cmp.w	d3, d0				; CMP $0A : BCC CODE_C10B70
	blo.s	CODE_C10B70
	neg.w	d0				; EOR #$FFFF : INC : CLC : ADC $10
	add.w	d4, d0
CODE_C10B70:
	STW	d0, (W+$0010).w
	move.b	5(a1), d0			; LDA $0005,x : sign-extend byte
	ext.w	d0
CODE_C10B80:
	tst.b	(W+$0008).w			; BIT $07 (16-bit N = bit 7 of $08)
	bpl.s	CODE_C10B88
	neg.w	d0
CODE_C10B88:
	LDW	(W+$0002).w, d3			; CLC : ADC $02 : STA $0E
	add.w	d3, d0
	STW	d0, (W+$000E).w
	move.b	5(a2), d0			; LDA $0005,y : sign-extend byte
	ext.w	d0
CODE_C10B9B:
	tst.b	(W+$0009).w			; BIT $08 (16-bit N = bit 7 of $09)
	bpl.s	CODE_C10BA3
	neg.w	d0
CODE_C10BA3:
	LDW	(W+$0006).w, d3			; CLC : ADC $06 : STA $18
	add.w	d3, d0
	STW	d0, (W+$0018).w
	LDW	(W+$000E).w, d3			; SEC : SBC $0E : STA $02
	sub.w	d3, d0
	STW	d0, (W+$0002).w
	LDW	(W+$000C).w, d3			; CLC : ADC $0C
	add.w	d3, d0
	LDW	(W+$0012).w, d4			; CMP $12 : BCS CODE_C10BC2 (C=1)
	cmp.w	d4, d0
	bhs.s	CODE_C10BC2_sec
	cmp.w	d3, d0				; CMP $0C : BCC CODE_C10BBF
	blo.s	CODE_C10BBF
	neg.w	d0				; EOR #$FFFF : INC : CLC : ADC $12
	add.w	d4, d0
CODE_C10BBF:
	STW	d0, (W+$0012).w
CODE_C10BC2:
	move.w	(sp)+, d1			; PLX
	movea.l	(sp)+, a5			; PLD
	andi	#$EE, ccr			; CLC
CODE_C10BC4:
	rts

CODE_C10BC2_sec:
	move.w	(sp)+, d1			; PLX
	movea.l	(sp)+, a5			; PLD
	ori	#$11, ccr			; SEC (from BCS)
	rts

; -- CODE_C10C76: carry standing player with platform delta (A16 X16) --------
CODE_C10C76:
	moveq	#0, d0
	move.b	$26(a5), d0			; LDA $26 : AND #$00FF
	beq	CODE_C10CA4
	andi.w	#$007F, d0
	beq.s	CODE_C10C84
	move.b	$27(a5), d3			; DEC $26 (16-bit LE)
	lsl.w	#8, d3
	move.b	$26(a5), d3
	subq.w	#1, d3
	move.b	d3, $26(a5)
	lsr.w	#8, d3
	move.b	d3, $27(a5)
CODE_C10C84:
	lea	(W).w, a0
	moveq	#0, d0
	move.b	$25(a0,d1.w), d0		; LDA $0025,x : AND #$000F
	andi.w	#$000F, d0
	bne.s	CODE_C10CA4
	move.b	$06(a5), d0			; LDA $05 : SEC : SBC $1F
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	$20(a5), d3
	lsl.w	#8, d3
	move.b	$1F(a5), d3
	sub.w	d3, d0
	move.b	6(a0,d1.w), d3			; CLC : ADC $0005,x : STA $0005,x
	lsl.w	#8, d3
	move.b	5(a0,d1.w), d3
	add.w	d3, d0
	move.b	d0, 5(a0,d1.w)
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, 6(a0,d1.w)
	move.b	$09(a5), d0			; LDA $08 : SEC : SBC $21
	lsl.w	#8, d0
	move.b	$08(a5), d0
	move.b	$22(a5), d3
	lsl.w	#8, d3
	move.b	$21(a5), d3
	sub.w	d3, d0
	move.b	9(a0,d1.w), d3			; CLC : ADC $0008,x : STA $0008,x
	lsl.w	#8, d3
	move.b	8(a0,d1.w), d3
	add.w	d3, d0
	move.b	d0, 8(a0,d1.w)
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, 9(a0,d1.w)
CODE_C10CA4:
	rts

; -- CODE_C12C9B: apply selected weapon ($0BC7) palette/HUD/slot (A8 X8) -----
CODE_C12C9B:
	moveq	#0, d1
	move.b	(W+$0BC7).w, d1			; LDX $0BC7
	lea	(DATA_809FCE).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$0BCF).w
	lea	(DATA_809FDD).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$0BD6).w
	lea	(DATA_809FEC).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$0C5E).w
	move.b	(W+$0C02).w, d0
	cmpi.b	#$28, d0
	beq.s	CODE_C12CD5
	cmpi.b	#$38, d0
	beq.s	CODE_C12CD5
	cmpi.b	#$2A, d0
	beq.s	CODE_C12CD5
	move.b	(W+$0C4F).w, d0
	btst	#3, d0				; BIT #$08
	bne.s	CODE_C12CD5
	lea	(DATA_809FEC).l, a0
	move.b	(a0,d1.w), d0
	moveq	#$10, d1
	jsr	CODE_C008F4
CODE_C12CD5:
	moveq	#0, d1
	move.b	(W+$0BC7).w, d1
	lea	(DATA_809FFB).l, a0
	move.b	(a0,d1.w), d0
	moveq	#$20, d1
	jsr	CODE_C008F4
	moveq	#0, d1
	move.b	(W+$0BC7).w, d1
	lea	(DATA_80A00A).l, a0
	move.b	(a0,d1.w), d0
	bmi.s	CODE_C12CEE
	moveq	#0, d2
	move.b	d0, d2				; TAY
	jsr	CODE_C03A3A
CODE_C12CEE:
	move.b	(W+$0BC7).w, d0
	cmpi.b	#$09, d0
	bne.s	CODE_C12D07
	move.b	#$01, (W+$0C80).w
	move.b	#$02, (W+$0C8A).w
	move.b	(W+$0C14).w, d0
	andi.b	#$30, d0
	move.b	d0, (W+$0C94).w
CODE_C12D07:
	rts

; -- CODE_C12D08: call CODE_C12D16 with D=$0C00 (A8 X8) ----------------------
CODE_C12D08:
	move.w	sr, -(sp)			; PHP
	move.l	a5, -(sp)			; PHD
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	lea	(W+$0C00).w, a5			; PEA $0C00 : PLD
	jsr	CODE_C12D16
	movea.l	(sp)+, a5			; PLD
	move.w	(sp)+, ccr			; PLP
	rts

; -- CODE_C13001: check if Rush item can be summoned (A8 X8, D=0C00) ---------
; Returns C=X=0 if ok, C=X=1 if not. Preserves A, X, Y.
CODE_C13001:
	move.w	d0, -(sp)			; PHA
	move.w	d1, -(sp)			; PHX
	move.w	d2, -(sp)			; PHY
	move.b	(W+$0BC7).w, d0
	moveq	#$06, d1
	cmpi.b	#$0A, d0
	beq.s	CODE_C1301F
	moveq	#$04, d1
	cmpi.b	#$0B, d0
	beq.s	CODE_C1301F
	moveq	#$02, d1
	cmpi.b	#$0C, d0
	beq.s	CODE_C1301F
	moveq	#$00, d1
	cmpi.b	#$0E, d0
	bne.s	CODE_C1303B
CODE_C1301F:
	moveq	#0, d2
	move.b	(W+$0C80).w, d2			; LDY $0C80
	bne.s	CODE_C1303B
	add.b	d0, d0				; ASL : TAY
	moveq	#0, d2
	move.b	d0, d2
	lea	(W+$0B82).w, a0			; REP #$20 : LDA $0B82,y
	move.b	1(a0,d2.w), d0
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0
	andi.w	#$7FFF, d0
	lea	(DATA_80A0B8).l, a0		; SEC : SBC DATA_80A0B8,x
	move.b	1(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	sub.w	d3, d0
	bmi.s	CODE_C1303B			; SEP #$20 : BMI (tests 16-bit N)
	move.w	(sp)+, d2			; PLY
	move.w	(sp)+, d1			; PLX
	move.w	(sp)+, d0			; PLA
	andi	#$EE, ccr			; CLC
	rts

CODE_C1303B:
	move.w	(sp)+, d2			; PLY
	move.w	(sp)+, d1			; PLX
	move.w	(sp)+, d0			; PLA
	ori	#$11, ccr			; SEC
	rts

; -- CODE_C13040: summon Rush into slot $0C80 and return to caller's caller --
CODE_C13040:
	bsr.s	CODE_C13001
	bcs.s	CODE_C13062
	move.w	#$0C80, d1			; REP #$10 : LDX #$0C80
	move.b	d0, (W+$0C8B).w			; STA $000B,x
	move.b	#$01, (W+$0C80).w		; STA $0000,x
	move.b	#$01, (W+$0C8A).w		; STA $000A,x
	move.b	$14(a5), d0			; LDA $14 : AND #$30 : STA $0014,x
	andi.b	#$30, d0
	move.b	d0, (W+$0C94).w
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	addq.l	#4, sp				; PLA : PLA (drop caller return addr)
CODE_C13062:
	rts
