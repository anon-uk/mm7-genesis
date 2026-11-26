; ---------------------------------------------------------------------------
; unit540: Bank $C2 enemy/boss routines (CODE_C24145..CODE_C24700, unported).
; D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C24145 ------------------------------------------------------------
CODE_C24145:
	tst.b	$17(a5)				; LDA $17 : BPL
	bpl.s	CODE_C24156
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C24156
	bsr.s	CODE_C24261
	move.b	#$0C, d0
	move.b	d0, $01(a5)
	rts

CODE_C24156:
	jsr	CODE_C03C17
	rts

; -- CODE_C24261: spawn 3 helper objects ------------------------------------
CODE_C24261:
	; REP #$10 (A8 X16)
	move.b	#$03, d0
	move.b	d0, (W+$0000).w
	; REP #$20 (A16 X16)
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; LDA $0C05 (odd)
	subi.w	#$0040, d0			; SEC : SBC #$0040
	STW	d0, (W+$0002).w
	LDW	(W+$1DC8).w, d0
	addi.w	#$0010, d0			; CLC : ADC #$0010
	STW	d0, (W+$0004).w
	; SEP #$20 (A8 X16)
CODE_C24280:
	jsr	CODE_C10889
	bne.s	CODE_C242B8
	lea	(W).w, a0
	clr.b	$01(a0,d1.w)			; STZ $0001,x
	addq.b	#1, $38(a5)			; INC $38
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	$0A(a5), d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	move.b	#$40, d0
	move.b	d0, $0B(a0,d1.w)		; STA $000B,x
	; REP #$20 (A16 X16)
	LDW	(W+$0002).w, d0
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	addi.w	#$0040, d0			; CLC : ADC #$0040
	STW	d0, (W+$0002).w
	LDW	(W+$0004).w, d0
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $34(a0,d1.w)		; STA $0034,x
	ror.w	#8, d0
	move.b	d0, $35(a0,d1.w)
	ror.w	#8, d0
	; SEP #$20 (A8 X16)
	subq.b	#1, (W+$0000).w			; DEC $0000
	bne.s	CODE_C24280
CODE_C242B8:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C243DE ------------------------------------------------------------
CODE_C243DE:
	jsr	CODE_C2447F
	addq.b	#1, $14(a5)			; INC $14
	addq.b	#1, $14(a5)			; INC $14
	move.b	$14(a5), d0
	move.b	d0, $32(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	#$01, d0
	move.b	d0, $2E(a5)
	move.b	#$02, d0
	move.b	d0, $30(a5)
	move.b	#$02, d0
	move.b	d0, $31(a5)
	move.b	#$01, d0
	move.b	d0, $29(a5)
	move.b	#$10, d0
	move.b	d0, $37(a5)
	move.b	#$05, d0
	jsr	CODE_C03C3C
	; REP #$20
	move.w	#$ACAE, d0			; LDA #DATA_80ACAE
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	; SEP #$20
	rts

; -- CODE_C24411 ------------------------------------------------------------
CODE_C24411:
	subq.b	#1, $37(a5)			; DEC $37
	bne.s	CODE_C2442C
	move.b	#$5D, d0
	jsr	CODE_C031DA
	move.b	#$04, d0
	move.b	d0, $01(a5)
	; REP #$20
	clr.w	$18(a5)				; STZ $18
	clr.w	$1A(a5)				; STZ $1A
	move.w	#$0040, d0
	STW	d0, $1C(a5)
	; SEP #$20
CODE_C2442C:
	rts

; -- CODE_C2442D ------------------------------------------------------------
CODE_C2442D:
	bsr.w	CODE_C2448E
	rts

; -- CODE_C24431: spawn 6 debris/effect objects -----------------------------
CODE_C24431:
	move.b	#$37, d0
	jsr	CODE_C031DA
	; REP #$10 (A8 X16)
	move.b	#$06, d0
	move.b	d0, (W+$0000).w
CODE_C2443E:
	jsr	CODE_C1083B
	bne.s	CODE_C24470
	lea	(W).w, a0
	clr.b	$01(a0,d1.w)			; STZ $0001,x
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$06, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	move.b	#$11, d0
	move.b	d0, $0B(a0,d1.w)		; STA $000B,x
	jsr	CODE_C1023D
	andi.b	#$87, d0
	lea	(W).w, a0
	move.b	d0, $1C(a0,d1.w)		; STA $001C,x
	; REP #$20 (A16 X16)
	LDWB	$05(a5), $06(a5), d0		; LDA $05 (odd)
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0			; LDA $08 (even)
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	; SEP #$20 (A8 X16)
	subq.b	#1, (W+$0000).w			; DEC $0000
	bne.s	CODE_C2443E
CODE_C24470:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

; -- CODE_C2448E: gravity clamp + vertical move -----------------------------
CODE_C2448E:
	; REP #$20
	LDW	$1A(a5), d0
	LDW	$1C(a5), d3
	sub.w	d3, d0				; SEC : SBC $1C
	bmi.s	CODE_C244A1
	cmpi.w	#$0600, d0
	blo.s	CODE_C244A9			; BCC
	move.w	#$0600, d0
	bra.s	CODE_C244A9

CODE_C244A1:
	cmpi.w	#$FA00, d0
	bhs.s	CODE_C244A9			; BCS
	move.w	#$FA00, d0
CODE_C244A9:
	STW	d0, $1A(a5)
	; SEP #$20
	jsr	CODE_C102CD
	rts

; -- CODE_C245E4 ------------------------------------------------------------
CODE_C245E4:
	tst.b	$03(a5)
	bne.s	CODE_C245FA
	jsr	CODE_C03C17
	tst.b	$17(a5)
	bpl.s	CODE_C24612
	move.b	#$01, d0
	jsr	CODE_C03C3C
	clr.b	$35(a5)
	addq.b	#1, $03(a5)
CODE_C245FA:
	jsr	CODE_C03C17
	tst.b	$17(a5)
	bpl.s	CODE_C24612
	clr.b	$03(a5)
	jsr	CODE_C24778
	bne.s	CODE_C2460E
	move.b	#$06, d0
	move.b	d0, $02(a5)
	rts

CODE_C2460E:
	move.b	#$02, d0
	move.b	d0, $02(a5)
CODE_C24612:
	rts

; -- CODE_C24613 ------------------------------------------------------------
CODE_C24613:
	tst.b	$03(a5)
	bne.s	CODE_C24621
	tst.b	$35(a5)
	bpl.s	CODE_C24631
	move.b	#$30, d0
	move.b	d0, $32(a5)
	addq.b	#1, $03(a5)
CODE_C24621:
	subq.b	#1, $32(a5)
	bne.s	CODE_C24631
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C24631:
	rts

; -- CODE_C24632 ------------------------------------------------------------
CODE_C24632:
	tst.b	$03(a5)
	bne.s	CODE_C24648
	; REP #$20
	LDW	$3A(a5), d0
	STWB	d0, $05(a5), $06(a5)		; STA $05 (odd)
	LDW	$3C(a5), d0
	STW	d0, $08(a5)			; STA $08 (even)
	; SEP #$20
	move.b	#$40, d0
	move.b	d0, $32(a5)
	addq.b	#1, $03(a5)
CODE_C24648:
	subq.b	#1, $32(a5)
	bne.s	CODE_C24652
	move.b	#$00, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C24652:
	rts

; -- CODE_C24653 ------------------------------------------------------------
CODE_C24653:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C24659_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

DATA_C24659_68k:
	dc.l	CODE_C2465F
	dc.l	CODE_C2467B
	dc.l	CODE_C2467B

; -- CODE_C2465F ------------------------------------------------------------
CODE_C2465F:
	; REP #$10
	LDW	$3E(a5), d1			; LDX $3E (even)
	beq.s	CODE_C2466A
	lea	(W).w, a0
	move.b	#$80, d0
	move.b	d0, $35(a0,d1.w)		; STA $0035,x
CODE_C2466A:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	#$02, d0
	jsr	CODE_C107BF
	jsr	CODE_C10165
	jsr	CODE_C108DE
	rts

; -- CODE_C2467B ------------------------------------------------------------
CODE_C2467B:
	jsr	CODE_C100F0
	bcs.s	CODE_C2468B
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2469B_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C3054F
	rts

CODE_C2468B:
	; REP #$10
	LDW	$3E(a5), d1			; LDX $3E (even)
	lea	(W).w, a0
	move.b	#$80, d0
	move.b	d0, $35(a0,d1.w)		; STA $0035,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C108EF
	rts

DATA_C2469B_68k:
	dc.l	CODE_C246A1
	dc.l	CODE_C246C6
	dc.l	CODE_C24705

; -- CODE_C246A1 ------------------------------------------------------------
CODE_C246A1:
	tst.b	$03(a5)
	bne.s	CODE_C246B2
	move.b	#$80, d0
	jsr	CODE_C2474A
	bne.s	CODE_C246B2
	move.b	#$10, d0
	move.b	d0, $32(a5)
	addq.b	#1, $03(a5)
CODE_C246B2:
	tst.b	$35(a5)
	bpl.s	CODE_C246BB
	jsr	CODE_C108EF
	rts

CODE_C246BB:
	subq.b	#1, $32(a5)
	bne.s	CODE_C246C5
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C246C5:
	rts

; -- CODE_C246C6 ------------------------------------------------------------
CODE_C246C6:
	tst.b	$03(a5)
	bne.s	CODE_C246DD
	; REP #$21
	move.w	#$0010, d0
	LDW	$08(a5), d3
	add.w	d3, d0				; ADC $08
	STW	d0, $08(a5)
	; SEP #$20
	move.b	#$3A, d0
	jsr	CODE_C031DA
	addq.b	#1, $03(a5)
CODE_C246DD:
	move.b	#$00, d0
	jsr	CODE_C2474A
	; REP #$21
	move.w	#$0010, d0
	LDW	$08(a5), d3
	add.w	d3, d0				; ADC $08
	STW	d0, $08(a5)
	; SEP #$20
	move.b	#$0A, d0
	move.b	d0, $28(a5)
	move.b	#$00, d0
	jsr	CODE_C106AD
	moveq	#0, d1
	move.b	d0, d1				; TAX
	beq.s	CODE_C24700
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C24700:
	jsr	CODE_C03C9E
	rts
