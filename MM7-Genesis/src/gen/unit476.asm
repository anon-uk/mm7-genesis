; ---------------------------------------------------------------------------
; unit476: Bank $C1 upper routines (CODE_C157E8..CODE_C159DD).
; DB = $80, D = current object (a5) unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C157E8 ------------------------------------------------------------
; A8 X8 on entry.
CODE_C157E8:
	andi.b	#$3F, $14(a5)			; LDA #$C0 : TRB $14
	move.b	(W+$0C14).w, d0
	andi.b	#$C0, d0
	or.b	d0, $14(a5)			; TSB $14
	addq.b	#1, $3C(a5)
	move.b	#$10, d0
	cmp.b	$3C(a5), d0			; CMP $3C : BCS
	bhs	CODE_C1580D
	move.b	d0, $3C(a5)
	subq.b	#1, $37(a5)
	beq	CODE_C15805
	move.b	$02(a5), d0
	beq	CODE_C1580D
CODE_C15805:
	move.b	#$04, $01(a5)
	move.b	#$02, $0F(a5)
CODE_C1580D:
	; REP #$20
	move.w	#$0400, d0
	jsr	CODE_C1504A
	LDWB	(W+$0C05).w, (W+$0C06).w, d0
	STWB	d0, $05(a5), $06(a5)
	LDW	(W+$0C08).w, d0
	STWB	d0, $08(a5), $09(a5)
	; SEP #$20
	clr.b	$14(a5)
	move.b	(W+$0C14).w, d0
	andi.b	#$70, d0
	ori.b	#$04, d0
	or.b	d0, $14(a5)			; TSB $14
	move.b	#$04, (W+$0004).w
	bra	CODE_C1591C

; -- CODE_C15834 ------------------------------------------------------------
CODE_C15834:
	; REP #$30
	LDW	(W+$0BE2).w, d0
	LDWB	$08(a5), $09(a5), d3
	cmp.w	d3, d0				; CMP $08 : BCS
	bhs	CODE_C15846
	jsr	CODE_C1083B			; returns A8 X16
	bne	CODE_C15846
	bsr	CODE_C159DD
CODE_C15846:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C102A9
	subq.b	#3, $3C(a5)			; DEC $3C x3 : BPL
	bpl	CODE_C158BD
	; REP #$30
	LDW	(W+$0BE2).w, d0
	LDWB	$08(a5), $09(a5), d3
	cmp.w	d3, d0				; CMP $08 : BCC
	blo	CODE_C158A5
	move.w	#$1640, d1
	clr.w	(W+$0000).w			; STZ $0000 (16-bit)
CODE_C15863:
	; SEP #$20 (A8 X16)
	lea	(W).w, a0
	adda.w	d1, a0
	move.b	(a0), d0
	beq	CODE_C15874
	move.b	$0A(a0), d0
	cmpi.b	#$03, d0
	bne	CODE_C15874
	subq.b	#1, (W+$0BFA).w
CODE_C15874:
	; REP #$20 (A16 X16)
	move.w	#$0001, d0
	STWB	d0, (a0), 1(a0)
	move.w	#$0003, d0
	STWB	d0, $0A(a0), $0B(a0)
	clr.b	1(a0)				; STZ $0001,x (16-bit, odd)
	clr.b	2(a0)
	LDW	(W+$0000).w, d0
	STWB	d0, 2(a0), 3(a0)
	LDWB	$05(a5), $06(a5), d0
	STWB	d0, 5(a0), 6(a0)
	LDWB	$08(a5), $09(a5), d0
	STWB	d0, 8(a0), 9(a0)
	LDW	(W+$0000).w, d0			; INC $0000 (16-bit LE)
	addq.w	#1, d0
	STW	d0, (W+$0000).w
	addi.w	#$0020, d1			; TXA : CLC : ADC #$0020 : TAX
	cmpi.w	#$16C0, d1
	blo	CODE_C15863			; BCC
	bra	CODE_C158B6

CODE_C158A5:
	move.w	#$000C, d2
CODE_C158A8:
	jsr	CODE_C1083B			; returns A8 X16
	bne	CODE_C158B6
	bsr	CODE_C159DD
	; REP #$30
	subq.w	#1, d2
	bne	CODE_C158A8
CODE_C158B6:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	addq.l	#4, sp				; PLA : PLA (drop JSR ret to C156C5)
	jmp	CODE_C156E5

CODE_C158BD:
	move.b	#$08, (W+$0004).w
	bra	CODE_C1591C

; -- CODE_C158C5 ------------------------------------------------------------
; A8 X8 on entry.
CODE_C158C5:
	jsr	CODE_C15AE4
	jsr	CODE_C102CD
	jsr	CODE_C10301
	move.b	$25(a5), d0
	move.b	d0, d3
	andi.b	#$0C, d3			; BIT #$0C : BEQ
	beq	CODE_C158DA
	moveq	#$08, d1
	move.b	d1, $01(a5)
CODE_C158DA:
	btst	#1, d0				; BIT #$02 : BEQ
	beq	CODE_C15917
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	move.b	#$14, $28(a5)
	move.b	#$00, d0
	jsr	CODE_C106AD
	cmpi.b	#$35, d0
	bne	CODE_C15906
	jsr	CODE_C02C9C
	move.b	#$0C, $0C(a5)
	move.b	$05(a5), d0
	move.b	$1F(a5), d3
	eor.b	d3, d0
	andi.b	#$10, d0
	beq	CODE_C15917
	jsr	CODE_C101F3
	bra	CODE_C15917

CODE_C15906:
	subq.b	#1, $0C(a5)
	bne	CODE_C15917
	move.b	#$06, $0C(a5)
	jsr	CODE_C10854			; returns A8 X16
	bne	CODE_C15917
	jsr	CODE_C15AA0
CODE_C15917:
	move.b	#$0D, (W+$0004).w
CODE_C1591C:
	clr.b	(W+$0005).w
	; REP #$30
	LDWB	$3C(a5), $3D(a5), d0
	STW	d0, (W+$0002).w
	LDWB	$05(a5), $06(a5), d0
	STW	d0, (W+$0010).w
	LDWB	$08(a5), $09(a5), d0
	STW	d0, (W+$0012).w
	LDW	(W+$0004).w, d0
	btst	#6, $14(a5)			; BIT $13 (16-bit LE) : BVS
	bne	CODE_C1593B
	neg.w	d0				; EOR #$FFFF : INC
CODE_C1593B:
	LDWB	$3D(a5), $3E(a5), d3
	add.w	d3, d0				; ADC $3D (no CLC in SNES)
	bpl	CODE_C15945
	addi.w	#$0168, d0
	bra	CODE_C1594E

CODE_C15945:
	cmpi.w	#$0168, d0
	blo	CODE_C1594E			; BCC
	subi.w	#$0168, d0
CODE_C1594E:
	STWB	d0, $3D(a5), $3E(a5)
	STW	d0, (W+$0000).w
	move.l	a5, -(sp)			; PHD : PEA $0000 : PLD
	lea	(W).w, a5
	jsr	CODE_D88E74
	movea.l	(sp)+, a5			; PLD
	STW	d2, (W+$0000).w			; STY $0000
	STW	d1, (W+$0002).w			; STX $0002
	jsr	CODE_C15A35
	LDW	(W+$0008).w, d1
	lea	(W).w, a0
	adda.w	d1, a0
	LDW	(W+$0014).w, d0
	STWB	d0, 5(a0), 6(a0)
	LDW	(W+$0016).w, d0
	STWB	d0, 8(a0), 9(a0)
	LDW	(W+$000A).w, d1
	lea	(W).w, a0
	adda.w	d1, a0
	LDW	(W+$0010).w, d0
	LDW	(W+$0002).w, d3
	sub.w	d3, d0
	STWB	d0, 5(a0), 6(a0)
	LDW	(W+$0012).w, d0
	LDW	(W+$0000).w, d3
	add.w	d3, d0
	STWB	d0, 8(a0), 9(a0)
	LDW	(W+$000C).w, d1
	lea	(W).w, a0
	adda.w	d1, a0
	LDW	(W+$0010).w, d0
	LDW	(W+$0000).w, d3
	sub.w	d3, d0
	STWB	d0, 5(a0), 6(a0)
	LDW	(W+$0012).w, d0
	LDW	(W+$0002).w, d3
	sub.w	d3, d0
	STWB	d0, 8(a0), 9(a0)
	LDW	(W+$000E).w, d1
	lea	(W).w, a0
	adda.w	d1, a0
	LDW	(W+$0010).w, d0
	LDW	(W+$0002).w, d3
	add.w	d3, d0
	STWB	d0, 5(a0), 6(a0)
	LDW	(W+$0012).w, d0
	LDW	(W+$0000).w, d3
	sub.w	d3, d0
	STWB	d0, 8(a0), 9(a0)
	rts

; -- CODE_C159BB ------------------------------------------------------------
; A8 X8 on entry.
CODE_C159BB:
	move.b	(W+$00D2).w, d0
	andi.b	#$03, d0
	bne	CODE_C159DC
	jsr	CODE_C1083B			; returns A8 X16
	bne	CODE_C159DC
	bsr	CODE_C159DD
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	subq.b	#1, $37(a5)
	bne	CODE_C159DC
	move.b	$0B(a5), d0
	bne	CODE_C159D8
	jmp	CODE_C14F49

CODE_C159D8:
	jsr	CODE_C108EF
CODE_C159DC:
	rts

; -- CODE_C159DD ------------------------------------------------------------
; A8 X16 on entry (d1.w = allocated object ptr); returns A16 X16.
CODE_C159DD:
	lea	(W).w, a0
	adda.w	d1, a0
	addq.b	#1, (a0)			; INC $0000,x (A8)
	move.b	#$29, $0A(a0)
	move.b	#$02, $0B(a0)
	clr.b	1(a0)
	; REP #$20
	jsr	CODE_C1023D
	andi.w	#$001F, d0
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0
	subi.w	#$000F, d0
	lea	(W).w, a0			; reload a0 after CODE_C1023D
	adda.w	d1, a0
	STWB	d0, 5(a0), 6(a0)
	jsr	CODE_C1023D
	andi.w	#$000F, d0
	LDWB	$08(a5), $09(a5), d3
	add.w	d3, d0
	subi.w	#$0007, d0
	lea	(W).w, a0			; reload a0 after CODE_C1023D
	adda.w	d1, a0
	STWB	d0, 8(a0), 9(a0)
	rts
