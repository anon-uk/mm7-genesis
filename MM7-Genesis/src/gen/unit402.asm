; ---------------------------------------------------------------------------
; unit402: Bank $C0 unported routines CODE_C0159C .. CODE_C01ADA
; Dialogue engine helpers (CODE_C0159C..C015F8) and debug sprite viewer
; (CODE_C018EC..CODE_C01ADA).
; ---------------------------------------------------------------------------

; -- CODE_C0159C: dialogue engine SFX/music command (A8 X8, D=0) ------------
CODE_C0159C:
	moveq	#0, d0
	move.b	(W+$7A).w, d0
	swap	d0
	move.b	(W+$79).w, d0
	lsl.w	#8, d0
	move.b	(W+$78).w, d0
	jsr	GenSnesPtr
	move.b	(a0), d0			; LDA [$78]
	jsr	CODE_C03205
	addq.b	#1, (W+$78).w			; INC $78
	bne	CODE_C015A8
	addq.b	#1, (W+$79).w			; INC $79
CODE_C015A8:
	rts

; -- CODE_C015B9 / C015C4 / C015CD: queue $0500 zero-DMA to VRAM $0800/$0C00 -
CODE_C015B9:
	moveq	#0, d1
	move.b	(W+$CB).w, d1			; LDX $CB (X8)
	move.w	#$0800, d0			; REP #$20 : LDA #$0800
	bra.s	CODE_C015CD

CODE_C015C4:
	moveq	#0, d1
	move.b	(W+$CB).w, d1			; LDX $CB (X8)
	move.w	#$0C00, d0			; REP #$20 : LDA #$0C00

CODE_C015CD:
	lea	(W+$0500).w, a0
	STWB	d0, 1(a0,d1.w), 2(a0,d1.w)	; STA $0501,x
	move.w	#$0800, d0
	STWB	d0, 3(a0,d1.w), 4(a0,d1.w)	; STA $0503,x
	move.w	#$E800, d0
	STWB	d0, 5(a0,d1.w), 6(a0,d1.w)	; STA $0505,x
	move.b	#$80, d0			; SEP #$20
	move.b	d0, 0(a0,d1.w)			; STA $0500,x
	move.b	#$7E, d0
	move.b	d0, 7(a0,d1.w)			; STA $0507,x
	move.b	d1, d0				; TXA : CLC : ADC #$08 : STA $CB
	addq.b	#8, d0
	move.b	d0, (W+$CB).w
	; PHB : LDA #$7E : PHA : PLB : REP #$30 : LDX #$07FE
	move.w	#$07FE, d1
	lea	(WRAM7E+$6800).l, a0		; $7E:E800
CODE_C015F8:
	clr.w	(a0,d1.w)			; STZ $7EE800,x (16, even)
	subq.w	#2, d1
	bpl.s	CODE_C015F8
	; PLB : SEP #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jsr	CODE_C00114
	rts

; -- CODE_C018EC: Debug sprite viewer (A8 X8, D=0 on entry) -----------------
CODE_C018EC:
	move.b	#$07, d0
	move.b	d0, (W+$00CA).w
	jsr	CODE_C039EB
	jsr	CODE_C00114
	move.b	#$04, d0
	jsr	CODE_C008E8
	moveq	#$02, d2
	jsr	CODE_C016D4
	moveq	#$02, d2
	jsr	CODE_C03B83
	jsr	CODE_C00114
	moveq	#$04, d2
	jsr	CODE_C016D4
	move.b	#$05, d0
	jsr	CODE_C008E8
	jsr	CODE_C00114
	move.b	#$01, d0
	move.b	d0, (W+$0BD7).w
	move.l	a5, -(sp)			; REP #$20 : PHD
	move.w	#$0C00, d0			; LDA #$0C00 : TCD
	lea	(W+$0C00).w, a5
	LDW	$0E(a5), d3			; INC $0E (16)
	addq.w	#1, d3
	STW	d3, $0E(a5)
	move.w	#$0080, d0
	STWB	d0, $05(a5), $06(a5)		; STA $05 (odd)
	move.w	#$0070, d0
	STW	d0, $08(a5)			; STA $08 (even)
	clr.b	$79(a5)				; SEP #$20 : STZ $79
	clr.b	$12(a5)				; STZ $12
	jsr	CODE_C01C15
	movea.l	(sp)+, a5			; PLD
	move.b	#$0F, d0
	move.b	d0, (W+$AD).w

CODE_C0193E:
	jsr	CODE_C03D7B
	jsr	CODE_C00114
	move.l	a5, -(sp)			; PHD
	lea	(W+$0C00).w, a5			; PEA #$0C00 : PLD
	bsr	CODE_C01973
	jsr	CODE_C01BA7
	jsr	CODE_C01B61
	jsr	CODE_C01B55
	bsr	CODE_C019A6
	move.b	$73(a5), d0
	beq	CODE_C01960
	jsr	CODE_C03A99
CODE_C01960:
	move.b	(W+$00A6).w, d0
	andi.b	#$20, d0
	beq	CODE_C0196D
	move.b	$79(a5), d0
	eori.b	#$01, d0
	move.b	d0, $79(a5)
CODE_C0196D:
	jsr	CODE_C01C76
	movea.l	(sp)+, a5			; PLD
	bra	CODE_C0193E

; -- CODE_C01973 (D=$0C00, A8 X8) -------------------------------------------
CODE_C01973:
	move.b	(W+$00A2).w, d0
	andi.b	#$80, d0
	beq	CODE_C019A5
	moveq	#0, d1
	move.b	(W+$00A6).w, d1
	move.b	(W+$00A2).w, d0
	andi.b	#$40, d0
	beq	CODE_C01987
	move.b	(W+$00A2).w, d1
CODE_C01987:
	move.b	d1, d0				; TXA
	move.b	d0, d3
	andi.b	#$0C, d3			; BIT #$0C
	beq	CODE_C019A5
	btst	#3, d0				; BIT #$08
	bne	CODE_C01999
	move.b	$12(a5), d0
	addq.b	#1, d0
	cmpi.b	#$9E, d0
	blo	CODE_C019A0
	bra	CODE_C019A2
CODE_C01999:
	move.b	$12(a5), d0
	subq.b	#1, d0
	cmpi.b	#$FF, d0
	beq	CODE_C019A2
CODE_C019A0:
	move.b	d0, $12(a5)
CODE_C019A2:
	jsr	CODE_C01C15
CODE_C019A5:
	rts

; -- CODE_C019A6 (D=$0C00, A8 X8 on entry) ----------------------------------
CODE_C019A6:
	moveq	#0, d1
	move.b	(W+$00CC).w, d1			; LDX $00CC (X8)
	lea	(W+$0600).w, a1
	; 1: $12 -> $084A
	move.b	#$80, d0
	move.b	d0, 0(a1,d1.w)
	move.w	#$084A, d0
	STWB	d0, 1(a1,d1.w), 2(a1,d1.w)
	LDW	$12(a5), d0
	STW	d0, (W+$0000).w
	jsr	CODE_C01B1E
	lea	(W+$0600).w, a1
	move.b	#$04, d0
	move.b	d0, 3(a1,d1.w)
	addq.b	#8, d1
	; 2: $70 -> $086A
	move.b	#$80, d0
	move.b	d0, 0(a1,d1.w)
	move.w	#$086A, d0
	STWB	d0, 1(a1,d1.w), 2(a1,d1.w)
	LDW	$70(a5), d0
	STW	d0, (W+$0000).w
	jsr	CODE_C01B1E
	lea	(W+$0600).w, a1
	move.b	#$04, d0
	move.b	d0, 3(a1,d1.w)
	addq.b	#8, d1
	; 3: $13 -> $088A
	move.b	#$80, d0
	move.b	d0, 0(a1,d1.w)
	move.w	#$088A, d0
	STWB	d0, 1(a1,d1.w), 2(a1,d1.w)
	LDWB	$13(a5), $14(a5), d0
	STW	d0, (W+$0000).w
	jsr	CODE_C01B1E
	lea	(W+$0600).w, a1
	move.b	#$04, d0
	move.b	d0, 3(a1,d1.w)
	addq.b	#8, d1
	; 4: $16 -> $08AA
	move.b	#$80, d0
	move.b	d0, 0(a1,d1.w)
	move.w	#$08AA, d0
	STWB	d0, 1(a1,d1.w), 2(a1,d1.w)
	LDW	$16(a5), d0
	STW	d0, (W+$0000).w
	jsr	CODE_C01B1E
	lea	(W+$0600).w, a1
	move.b	#$04, d0
	move.b	d0, 3(a1,d1.w)
	addq.b	#8, d1
	; 5: $75 -> $0B13
	move.b	#$80, d0
	move.b	d0, 0(a1,d1.w)
	move.w	#$0B13, d0
	STWB	d0, 1(a1,d1.w), 2(a1,d1.w)
	LDWB	$75(a5), $76(a5), d0
	STW	d0, (W+$0000).w
	jsr	CODE_C01B1E
	lea	(W+$0600).w, a1
	move.b	#$04, d0
	move.b	d0, 3(a1,d1.w)
	addq.b	#8, d1
	; 6: $76 -> $0B19
	move.b	#$80, d0
	move.b	d0, 0(a1,d1.w)
	move.w	#$0B19, d0
	STWB	d0, 1(a1,d1.w), 2(a1,d1.w)
	LDW	$76(a5), d0
	STW	d0, (W+$0000).w
	jsr	CODE_C01B1E
	lea	(W+$0600).w, a1
	move.b	#$04, d0
	move.b	d0, 3(a1,d1.w)
	addq.b	#8, d1
	; 7: $77 -> $0B33
	move.b	#$80, d0
	move.b	d0, 0(a1,d1.w)
	move.w	#$0B33, d0
	STWB	d0, 1(a1,d1.w), 2(a1,d1.w)
	LDWB	$77(a5), $78(a5), d0
	STW	d0, (W+$0000).w
	jsr	CODE_C01B1E
	lea	(W+$0600).w, a1
	move.b	#$04, d0
	move.b	d0, 3(a1,d1.w)
	addq.b	#8, d1
	; 8: $78 -> $0B39
	move.b	#$80, d0
	move.b	d0, 0(a1,d1.w)
	move.w	#$0B39, d0
	STWB	d0, 1(a1,d1.w), 2(a1,d1.w)
	LDW	$78(a5), d0
	STW	d0, (W+$0000).w
	jsr	CODE_C01B1E
	lea	(W+$0600).w, a1
	move.b	#$04, d0
	move.b	d0, 3(a1,d1.w)
	addq.b	#8, d1
	; 9: $14 flags (V/H) -> $08CA
	move.b	#$80, d0
	move.b	d0, 0(a1,d1.w)
	move.b	#$28, d0
	move.b	d0, (W+$0001).w
	move.b	d0, (W+$0003).w
	move.b	#$2D, d0
	move.b	d0, (W+$0000).w
	move.b	d0, (W+$0002).w
	move.b	$14(a5), d0
	bpl	CODE_C01ACF
	move.b	#$56, d0
	move.b	d0, (W+$0000).w
CODE_C01ACF:
	move.b	$14(a5), d0
	lsl.b	#2, d0				; ASL : ASL (bit 6 -> C)
	bcc	CODE_C01ADA
	move.b	#$48, d0
	move.b	d0, (W+$0002).w
CODE_C01ADA:
	move.w	#$08CA, d0			; REP #$20
	STWB	d0, 1(a1,d1.w), 2(a1,d1.w)
	LDW	(W+$0000).w, d0
	STWB	d0, 4(a1,d1.w), 5(a1,d1.w)
	LDW	(W+$0002).w, d0
	STWB	d0, 6(a1,d1.w), 7(a1,d1.w)
	move.b	#$04, d0			; SEP #$20
	move.b	d0, 3(a1,d1.w)
	addq.b	#8, d1
	; 10: $17 -> $08EA
	move.b	#$80, d0
	move.b	d0, 0(a1,d1.w)
	move.w	#$08EA, d0
	STWB	d0, 1(a1,d1.w), 2(a1,d1.w)
	LDWB	$17(a5), $18(a5), d0
	STW	d0, (W+$0000).w
	jsr	CODE_C01B1E
	lea	(W+$0600).w, a1
	move.b	#$04, d0
	move.b	d0, 3(a1,d1.w)
	move.b	d1, d0
	addq.b	#8, d0
	move.b	d0, (W+$00CC).w
	rts
