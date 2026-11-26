; ---------------------------------------------------------------------------
; unit171: Solid-object Y pushout, Mega Man stun/freeze/mash-out states,
; and weapon/projectile object (CODE_C10C2D..CODE_C152C3).
; DB = $80 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C10C2D: Solid-object axis pushout (Y axis) ------------------------
; D = ????, DB = $80, A16 X16.
CODE_C10C2D:
	lea	(W).w, a0
	LDWB	$26(a0,d1.w), $27(a0,d1.w), d0	; LDA $0026,x
	andi.w	#$0003, d0
	bne	CODE_C10C72
CODE_C10C35:
	move.w	#$0008, d0
	LDW	(W+$0012).w, d3
	cmp.w	d3, d0				; CMP $0012 : BCS
	bhs	CODE_C10C40
	STW	d0, (W+$0012).w			; STA $0012
CODE_C10C40:
	moveq	#1, d2				; LDY #$0001
	LDW	(W+$0018).w, d0
	LDW	(W+$000E).w, d3
	cmp.w	d3, d0				; CMP $000E (preserve carry before LDA $0012)
	bhs	CODE_C10C40_ge
	moveq	#2, d2				; LDY #$0002
	LDW	(W+$0012).w, d0
	neg.w	d0				; EOR #$FFFF : INC
	bra	CODE_C10C55
CODE_C10C40_ge:
	LDW	(W+$0012).w, d0
CODE_C10C55:
	lea	(W).w, a0
	adda.w	d1, a0
	LDWB	8(a0), 9(a0), d3		; CLC : ADC $0008,x
	add.w	d3, d0
	clr.b	7(a0)				; STZ $0007,x (16-bit LE, odd)
	clr.b	8(a0)
	STWB	d0, 8(a0), 9(a0)		; STA $0008,x
	LDWB	7(a0), 8(a0), d0		; LDA $0007,x
	ori.w	#$00FF, d0			; ORA #$00FF
	STWB	d0, 7(a0), 8(a0)		; STA $0007,x
CODE_C10C68:
	move.w	d2, d0				; TYA
	STW	d0, (W+$0016).w			; STA $0016
	lea	(W).w, a0
	adda.w	d1, a0
	LDWB	$26(a0), $27(a0), d3
	or.w	d3, d0				; ORA $0026,x
	STWB	d0, $26(a0), $27(a0)		; STA $0026,x
CODE_C10C72:
	lea	(W).w, a0
	LDWB	$26(a0,d1.w), $27(a0,d1.w), d0	; LDA $0026,x
	rts					; RTL

; -- CODE_C11ABC: Mega Man trapped/mash state 1 -----------------------------
; D = $0C00 (a5), DB = $80, A8 X8.
CODE_C11ABC:
	moveq	#0, d1
	move.b	$03(a5), d1
	bne	CODE_C11AC9
	move.b	#$27, d0
	jsr	CODE_C03C3C
	bsr	CODE_C11AD5
CODE_C11AC9:
	jsr	CODE_C12226
	bsr	CODE_C12577
	bcs	CODE_C11AD4
	jmp	CODE_C132C0

CODE_C11AD4:
	rts

CODE_C11AD5:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	clr.b	$66(a5)
	jmp	CODE_C11843

; -- CODE_C11CCA: Mega Man stunned timer state ------------------------------
; D = $0C00 (a5), DB = $80, A8 X8.
CODE_C11CCA:
	moveq	#0, d1
	move.b	$03(a5), d1
	bne	CODE_C11CD7
	move.b	#$3B, d0
	jsr	CODE_C03C3C
	bsr	CODE_C11CE3
CODE_C11CD7:
	jsr	CODE_C03C17
	subq.b	#1, $61(a5)
	bne	CODE_C11CE2
	jmp	CODE_C13293

CODE_C11CE2:
	rts

CODE_C11CE3:
	addq.b	#1, $03(a5)
	clr.b	$75(a5)
	; REP #$20 (all even offsets in D=$0C00)
	clr.w	$4C(a5)
	clr.w	$58(a5)
	clr.w	$18(a5)
	clr.w	$1A(a5)
	; SEP #$20
	move.b	#$80, d0
	move.b	d0, $61(a5)
	rts

; -- CODE_C11D1C: Mega Man frozen state (mash to break out) -----------------
; D = $0C00 (a5), DB = $80, A8 X8.
CODE_C11D1C:
	moveq	#0, d1
	move.b	$03(a5), d1
	bne	CODE_C11D29
	move.b	#$27, d0
	jsr	CODE_C03C3C
	bsr	CODE_C11D53
CODE_C11D29:
	jsr	CODE_C12226
	bsr	CODE_C11D5E
	bsr	CODE_C12577
	bcc	CODE_C11D38
	subq.b	#1, $61(a5)
	bne	CODE_C11D3B
CODE_C11D38:
	jsr	CODE_C13293
CODE_C11D3B:
	move.b	$5A(a5), d0
	btst	#1, d0				; BIT #$02
	beq	CODE_C11D48
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	clr.b	$29(a5)
	rts

CODE_C11D48:
	move.b	$61(a5), d0
	cmpi.b	#$C0, d0
	bhs	CODE_C11D52
	jsr	CODE_C102A9
CODE_C11D52:
	rts

CODE_C11D53:
	addq.b	#1, $03(a5)
	move.b	#$C8, d0
	move.b	d0, $61(a5)
	clr.b	$66(a5)
	jmp	CODE_C11843

CODE_C11D5E:
	move.b	#$C4, d0
	moveq	#$10, d1
	jsr	CODE_C008F4
	rts

; -- CODE_C11D67: Mega Man grabbed/stunned state with mash-out --------------
; D = $0C00 (a5), DB = $80, A8 X8.
CODE_C11D67:
	moveq	#0, d1
	move.b	$03(a5), d1
	bne	CODE_C11D71
	bsr	CODE_C11D81
	jsr	CODE_C12466
CODE_C11D71:
	jsr	CODE_C1248C
CODE_C11D74:
	bsr	CODE_C12577
	bcc	CODE_C11D7D
	subq.b	#1, $61(a5)
	bne	CODE_C11D80
CODE_C11D7D:
	jmp	CODE_C13293

CODE_C11D80:
	rts

CODE_C11D81:
	addq.b	#1, $03(a5)
	move.b	#$C8, d0
	move.b	d0, $61(a5)
	clr.b	$66(a5)
	; REP #$20
	clr.w	$4C(a5)
	clr.w	$58(a5)
	clr.w	$18(a5)
	clr.w	$1A(a5)
	; SEP #$20
	rts

; -- CODE_C12577: Mash-out counter ($66); C=0 if >= $12 (escaped), else C=1 -
; D = $0C00 (a5), DB = $80, A8 X8.
CODE_C12577:
	move.b	$46(a5), d0
	andi.b	#$03, d0
	bne	CODE_C12583
	subq.b	#1, $66(a5)
	bpl	CODE_C12583
	clr.b	$66(a5)
CODE_C12583:
	jsr	CODE_C1075E
	add.b	$66(a5), d0			; CLC : ADC $66
	move.b	d0, $66(a5)
	cmpi.b	#$12, d0
	blo	CODE_C12592
	andi	#$EE, ccr			; CLC
	rts

CODE_C12592:
	ori	#$11, ccr			; SEC
	rts

; -- CODE_C15160: Weapon projectile object dispatch -------------------------
; D = $0CC0 (a5), DB = $80, A8 X8.
CODE_C15160:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C151BC_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	addq.b	#1, $3B(a5)
	move.b	$3A(a5), d0
	bne	CODE_C15174
	jsr	CODE_C15017
	bcc	CODE_C151B9
CODE_C15174:
	rts

DATA_C151BC_68k:
	dc.l	CODE_C1526F
	dc.l	CODE_C151C4
	dc.l	CODE_C152CC
	dc.l	CODE_C152C4

CODE_C15175:
	move.b	#$04, d0
	move.b	d0, (W+$0000).w
CODE_C1517A:
	jsr	CODE_C10854
	bne	CODE_C151A4
	lea	(W).w, a0
	adda.w	d1, a0
	addq.b	#1, (a0)			; INC $0000,x
	move.b	#$02, $0A(a0)			; STA $000A,x
	move.b	(W+$0000).w, $0B(a0)		; STA $000B,x
	clr.b	1(a0)				; STZ $0001,x
	; REP #$30
	move.b	$32(a5), 5(a0)			; LDA $32 : STA $0005,x (16-bit LE)
	move.b	$33(a5), 6(a0)
	move.b	$34(a5), 8(a0)			; LDA $34 : STA $0008,x (16-bit LE)
	move.b	$35(a5), 9(a0)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	subq.b	#1, (W+$0000).w			; DEC $0000
	bne	CODE_C1517A
CODE_C151A4:
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	; REP #$20
	move.b	$32(a5), $05(a5)		; LDA $32 : STA $05 (16-bit LE)
	move.b	$33(a5), $06(a5)
	move.b	$34(a5), $08(a5)		; LDA $34 : STA $08 (16-bit LE)
	move.b	$35(a5), $09(a5)
	rts

CODE_C151B9:
	jmp	CODE_C14F49

CODE_C151C4:
	move.b	#$01, d0			; LDA #$01
	btst	#7, $36(a5)			; BIT $36 : BMI
	bne	CODE_C151A4
	btst	#6, $36(a5)			; BVS
	bne	CODE_C15175
	btst	#0, $36(a5)			; BNE (A=$01 & $36)
	bne	CODE_C151A4
	btst	#6, $17(a5)			; BIT $17 : BVC
	beq	CODE_C151ED
	; REP #$30
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; LDA $0C05 (odd)
	LDWB	(W+$0C1F).w, (W+$0C20).w, d3	; SEC : SBC $0C1F (odd)
	sub.w	d3, d0
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; CLC : ADC $05
	STWB	d0, $05(a5), $06(a5)		; STA $05
	LDW	(W+$0C08).w, d0			; LDA $0C08 (even)
	LDWB	(W+$0C21).w, (W+$0C22).w, d3	; SEC : SBC $0C21 (odd)
	sub.w	d3, d0
	LDWB	$08(a5), $09(a5), d3
	add.w	d3, d0				; CLC : ADC $08
	STWB	d0, $08(a5), $09(a5)		; STA $08
	rts

CODE_C151ED:
	jsr	CODE_C102CD
	jsr	CODE_C106D4
	cmpi.b	#$0F, d0
	beq	CODE_C151FB
	blo	CODE_C15248
CODE_C151FB:
	move.b	#$1A, d0
	jsr	CODE_C031DA
	addq.b	#1, $2F(a5)
	addq.b	#1, $3A(a5)
	move.b	#$06, d0
	move.b	d0, $01(a5)
	; REP #$30
	clr.w	$38(a5)				; STZ $38
	move.w	#$000C, d0
	STW	d0, (W+$0000).w			; STA $0000
	clr.b	(W+$0001).w			; STZ $0001 (16-bit, odd)
	clr.b	(W+$0002).w
CODE_C15216:
	jsr	CODE_C108AC
	bne	CODE_C15242
	addq.b	#1, $38(a5)			; INC $38 (8-bit)
	; REP #$20
	lea	(W).w, a0
	adda.w	d1, a0
	LDWB	(a0), 1(a0), d0			; INC $0000,x (16-bit LE)
	addq.w	#1, d0
	STWB	d0, (a0), 1(a0)
	LDW	(W+$0000).w, d0			; LDA $0000
	STWB	d0, $0A(a0), $0B(a0)		; STA $000A,x
	LDWB	$05(a5), $06(a5), d0		; LDA $05
	STWB	d0, 5(a0), 6(a0)		; STA $0005,x
	LDWB	$08(a5), $09(a5), d0		; LDA $08
	STWB	d0, 8(a0), 9(a0)		; STA $0008,x
	move.l	a5, d0				; TDC
	subi.w	#$8000, d0
	STWB	d0, $38(a0), $39(a0)		; STA $0038,x
	LDWB	(W+$0001).w, (W+$0002).w, d0	; INC $0001 (16-bit LE, odd)
	addq.w	#1, d0
	STWB	d0, (W+$0001).w, (W+$0002).w
	cmpi.w	#$0006, d0			; CMP #$0006
	bne	CODE_C15216
CODE_C15242:
	; SEP #$20
	move.b	#$80, d0
	or.b	d0, $09(a5)			; TSB $09
CODE_C15248:
	move.b	$3B(a5), d0
	andi.b	#$03, d0
	bne	CODE_C1526E
	jsr	CODE_C10854
	bne	CODE_C1526E
	lea	(W).w, a0
	adda.w	d1, a0
	addq.b	#1, (a0)			; INC $0000,x
	move.b	#$02, $0A(a0)			; STA $000A,x
	clr.b	$0B(a0)				; STZ $000B,x
	clr.b	1(a0)				; STZ $0001,x
	; REP #$20
	move.b	$05(a5), 5(a0)			; LDA $05 : STA $0005,x
	move.b	$06(a5), 6(a0)
	move.b	$08(a5), 8(a0)			; LDA $08 : STA $0008,x
	move.b	$09(a5), 9(a0)
CODE_C1526E:
	rts

; -- CODE_C1526F: Weapon projectile init ------------------------------------
; D = $0CC0 (a5), DB = $80, A8 X8 -> A16 X16 -> A8 X8.
CODE_C1526F:
	jsr	CODE_C14FCD
	jsr	CODE_C1023D
	move.b	d0, $3B(a5)
	clr.b	$3A(a5)
	move.b	#$01, d0
	; REP #$30
	clr.b	$27(a5)				; STZ $27 (16-bit, odd)
	clr.b	$28(a5)
	clr.b	$29(a5)				; STZ $28 (16-bit, clears $28..$29)
	move.w	#$9F82, d0			; LDA #DATA_809F82
	jsr	CODE_C15055
	moveq	#0, d1				; LDX #$0000
	LDWB	(W+$0C45).w, (W+$0C46).w, d0	; LDA $0C45 (odd)
	move.w	d0, d3
	andi.w	#$000C, d3			; BIT #$000C
	beq	CODE_C15295
	addq.w	#2, d1				; INX : INX
CODE_C15295:
	LDWB	(W+$0C41).w, (W+$0C42).w, d0	; LDA $0C41 (odd)
	andi.w	#$000C, d0
	beq	CODE_C152A4
	addq.w	#1, d1				; INX
	andi.w	#$0008, d0
	bne	CODE_C152A4
	addq.w	#1, d1				; INX
CODE_C152A4:
	move.w	d1, d0				; TXA : ASL : ASL : TAX
	lsl.w	#2, d0
	move.w	d0, d1
	lea	(DATA_80A5BB).l, a0
	LDWB	2(a0,d1.w), 3(a0,d1.w), d0	; LDA DATA_80A5BB+$02,x
	STWB	d0, $1A(a5), $1B(a5)		; STA $1A
	LDWB	(a0,d1.w), 1(a0,d1.w), d0	; LDA DATA_80A5BB,x
	jsr	CODE_C1504A
	move.w	#$A5B2, d0			; LDA #DATA_80A5B2
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	move.w	#$0001, d0
	jsr	CODE_C03C3C
	jsr	CODE_C03A99
	rts
