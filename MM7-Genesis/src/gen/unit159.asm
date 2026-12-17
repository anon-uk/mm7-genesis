; ---------------------------------------------------------------------------
; unit159: Text control codes ($04 clear, wait-for-button, $0F flag) and
; Stage Select main loop / initialization / cursor handling
; (CODE_C013BA..CODE_C03402). DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C013BA: text control code $04 (clear N tiles at cursor $F5) -------
; D = $0000, DB = $80, A8 X8.
CODE_C013BA:
	moveq	#0, d0
	move.b	(W+$7A).w, d0
	swap	d0
	move.b	(W+$79).w, d0
	lsl.w	#8, d0
	move.b	(W+$78).w, d0
	jsr	GenSnesPtr			; a0 = [$78]
	move.b	(a0), d0			; LDA [$78]
	moveq	#0, d2
	move.b	d0, d2				; TAY (X8 -> X16 zero-extended)
	LDWB	(W+$CD).w, (W+$CE).w, d1	; REP #$10 : LDX $CD (odd)
	lsl.b	#1, d0				; ASL
	lea	(WRAM7E+$6000).l, a1		; $7EE000
	move.b	d0, 3(a1,d1.w)			; STA.l $7EE003,x
	move.b	#$80, d0
	move.b	d0, (a1,d1.w)			; STA.l $7EE000,x
	LDWB	(W+$F5).w, (W+$F6).w, d0	; REP #$20 : LDA $F5 (odd)
	addi.w	#$0800, d0			; CLC : ADC #$0800
	move.b	d0, 1(a1,d1.w)			; STA.l $7EE001,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, 2(a1,d1.w)
	ror.w	#8, d0
	moveq	#0, d0
	move.b	(a0), d0			; LDA [$78] : AND #$00FF
	LDWB	(W+$F5).w, (W+$F6).w, d3
	add.w	d3, d0				; CLC : ADC $F5
	andi.w	#$07FF, d0
	STWB	d0, (W+$F5).w, (W+$F6).w	; STA $F5 (odd)
	addq.w	#4, d1				; INX x4
	move.w	#$0000, d0			; LDA #$0000
CODE_C013EC:
	clr.b	(a1,d1.w)			; STA.l $7EE000,x (16-bit)
	clr.b	1(a1,d1.w)
	addq.w	#2, d1				; INX : INX
	subq.w	#1, d2				; DEY : BNE
	bne.s	CODE_C013EC
	STWB	d1, (W+$CD).w, (W+$CE).w	; STX $CD (odd)
	LDW	(W+$78).w, d3			; INC $78 (16-bit LE, even)
	addq.w	#1, d3
	STW	d3, (W+$78).w
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C01485: text wait-for-button with blinking prompt -----------------
; D = $0000, DB = $80, A8 X8.
CODE_C01485:
	clr.b	(W+$F8).w			; STZ $F8
CODE_C01487:
	move.b	(W+$F8).w, d0
	andi.b	#$1F, d0
	bne.s	CODE_C0149A
	moveq	#0, d1				; LDX #$00
	move.b	(W+$F8).w, d0
	andi.b	#$20, d0
	bne.s	CODE_C01497
	move.w	#$00FE, d1			; LDX #$FE
CODE_C01497:
	bsr.s	CODE_C014B5
CODE_C0149A:
	move.b	(W+$0C41).w, d0
	andi.b	#$10, d0
	bne.s	CODE_C014AF
	move.b	(W+$0C45).w, d0
	andi.b	#$C0, d0
	bne.s	CODE_C014AF
	addq.b	#1, (W+$F8).w			; INC $F8
	jsr	CODE_C00114
	bra.s	CODE_C01487

CODE_C014AF:
	moveq	#0, d1				; LDX #$00
	bsr.s	CODE_C014B5
	rts

; -- CODE_C014B5: emit 1-tile VRAM write (char X, attr $F7) at $F5+$0800 ----
; D = $0000, DB = $80, A8 X8.
CODE_C014B5:
	move.b	d1, (W+$00).w			; STX $00
	LDWB	(W+$CD).w, (W+$CE).w, d1	; REP #$10 : LDX $CD (odd)
	lea	(WRAM7E+$6000).l, a1		; $7EE000
	move.b	#$80, d0
	move.b	d0, (a1,d1.w)			; STA.l $7EE000,x
	move.b	#$02, d0
	move.b	d0, 3(a1,d1.w)			; STA.l $7EE003,x
	move.b	(W+$00).w, d0
	move.b	d0, 4(a1,d1.w)			; STA.l $7EE004,x
	move.b	(W+$F7).w, d0
	move.b	d0, 5(a1,d1.w)			; STA.l $7EE005,x
	LDWB	(W+$F5).w, (W+$F6).w, d0	; REP #$20 : LDA $F5 (odd)
	addi.w	#$0800, d0			; CLC : ADC #$0800
	move.b	d0, 1(a1,d1.w)			; STA.l $7EE001,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, 2(a1,d1.w)
	ror.w	#8, d0
	move.w	d1, d0				; TXA : CLC : ADC #$0006
	addq.w	#6, d0
	STWB	d0, (W+$CD).w, (W+$CE).w	; STA $CD (odd)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C0158C: text control code $0F (set $F3 = 1) -----------------------
CODE_C0158C:
	move.b	#$01, d0
	move.b	d0, (W+$F3).w
	rts

; -- CODE_C03235: Stage Select main loop ------------------------------------
; D = $0000 on entry -> $1DC0 inside loop. DB = $80, A8 X8.
CODE_C03235:
	move.l	a5, -(sp)			; PHD
CODE_C03236:
	lea	(W+$1DC0).w, a5			; PEA $1DC0 : PLD
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01 : JSR (DATA_C03275,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C03275_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03D7B
	clr.b	(W+$09CA).w
	clr.b	(W+$09CB).w
	move.b	$32(a5), d0
	bne.s	CODE_C03266
	move.b	$01(a5), d0
	cmpi.b	#$02, d0
	beq.s	CODE_C0325A
	cmpi.b	#$06, d0
	beq.s	CODE_C0325A
	cmpi.b	#$08, d0
	bne.s	CODE_C03261
CODE_C0325A:
	move.b	(W+$00A6).w, d0
	andi.b	#$20, d0
	bne.s	CODE_C03268
CODE_C03261:
	jsr	CODE_C00114
	bra.s	CODE_C03236

CODE_C03266:
	movea.l	(sp)+, a5			; PLD
	rts

CODE_C03268:
	moveq	#$08, d2			; LDY #$08
	jsr	CODE_C031AB
	jsr	CODE_C04F72
	clr.b	(W+$1DC1).w
	bra.s	CODE_C03236

DATA_C03275_68k:
	dc.l	CODE_C03285
	dc.l	CODE_C0339A
	dc.l	CODE_C03403
	dc.l	CODE_C034CC
	dc.l	CODE_C034F6
	dc.l	CODE_C03526
	dc.l	CODE_C035B0
	dc.l	CODE_C0374B

; -- CODE_C03285: Stage Select state 0 (init) -------------------------------
; D = $1DC0 on entry, switches to $0000 and restores $1DC0 before exit.
CODE_C03285:
	jsr	CODE_C03D68
	clr.b	(W+$09CA).w
	clr.b	(W+$09CB).w
	clr.b	(W+$09CC).w
	clr.b	(W+$09CD).w
	clr.b	(W+$09CE).w
	clr.b	(W+$09CF).w
	clr.b	(W+$0C0E).w
	clr.b	$32(a5)
	clr.b	$38(a5)
	move.b	#$30, d0
	move.b	d0, $14(a5)
	clr.b	$15(a5)
	clr.b	$0F(a5)
	move.b	#$2C, d0
	move.b	d0, $12(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	lea	(W).w, a5			; PEA $0000 : PLD
	jsr	CODE_C039A0
	jsr	CODE_C039EB
	jsr	CODE_C03A25
	jsr	CODE_C0079D
	movem.l	d0-d2/a0-a1, -(sp)		; Genesis: dedicated palette plan for Stage Select
	moveq	#PLAN_STAGESEL, d0
	jsr	GenSetPlan
	movem.l	(sp)+, d0-d2/a0-a1
	move.b	#$07, d0
	or.b	d0, (W+$CA).w			; TSB $CA
	jsr	CODE_C038B7
	moveq	#$08, d2
	jsr	CODE_C016D4
	move.b	#$04, d0
	jsr	CODE_C008E8
	move.b	#$20, d0
	jsr	CODE_C008E8
	move.b	#$3F, d0
	jsr	CODE_C008E8
	jsr	CODE_C00114
	moveq	#$14, d2
	jsr	CODE_C016D4
	jsr	CODE_C00114
	moveq	#$1E, d2
	jsr	CODE_C016D4
	jsr	CODE_C00114
	clr.b	(W+$09CA).w
	move.b	#$15, d0
	jsr	CODE_C030B7
	move.b	#$5A, d0
	; STA $2108 (!REGISTER_BG2AddressAndSize): skipped on Genesis (see unit159.notes.md)
	bset	#6, (GEN_FLAGS).l		; Genesis: BG2 map is 32x64 (GenScroll4)
	move.b	#$17, d0
	move.b	d0, (W+$00BA).w
	move.b	#$13, d0
	move.b	d0, (W+$00BB).w
	move.b	#$02, d0
	move.b	d0, (W+$00BC).w
	move.b	#$7F, d0
	move.b	d0, (W+$00BD).w
	move.b	(W+$0B7A).w, d0
	bne.s	CODE_C0333D
	moveq	#$0A, d2
	jsr	CODE_C016D4
	jsr	CODE_C00114
	moveq	#$0E, d2
	jsr	CODE_C016D4
	move.b	#$04, d0
	move.b	d0, (W+$1DC4).w
	move.b	#$02, d0
	move.b	d0, (W+$1DC1).w
	move.b	#$01, d0
	andi.b	#$FE, (W+$00BA).w		; TRB $00BA
	andi.b	#$FE, (W+$00BB).w		; TRB $00BB
	bra.s	CODE_C03388

CODE_C0333D:
	move.b	#$01, d0
	move.b	d0, (W+$1DC4).w
	move.b	d0, (W+$1DC7).w
	move.b	(W+$0B7C).w, d0
	bne.s	CODE_C03376
	moveq	#$0A, d2
	jsr	CODE_C016D4
	jsr	CODE_C00114
	moveq	#$0E, d2
	jsr	CODE_C016D4
	move.b	(W+$0B7B).w, d0
	bne.s	CODE_C0336F
	lea	(W+$1DC0).w, a5			; PEA $1DC0 : PLD
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.w	(W+$00D8).w			; REP #$20 : STZ $00D8
	clr.w	(W+$00DA).w			; STZ $00DA : SEP #$20
	rts

CODE_C0336F:
	move.b	#$06, d0
	move.b	d0, (W+$1DC1).w
	bra.s	CODE_C03388

CODE_C03376:
	moveq	#$0C, d2
	jsr	CODE_C016D4
	jsr	CODE_C00114
	moveq	#$0E, d2
	jsr	CODE_C016D4
	move.b	#$08, d0
	move.b	d0, (W+$1DC1).w
CODE_C03388:
	jsr	CODE_C0397E
	lea	(W+$1DC0).w, a5			; PEA $1DC0 : PLD
	clr.w	(W+$00D8).w			; REP #$20 : STZ $00D8
	clr.w	(W+$00DA).w			; STZ $00DA : SEP #$20
	rts

; -- CODE_C0339A: Stage Select state 2 (first 4 bosses cursor & confirm) ----
; D = $1DC0, DB = $80, A8 X8.
CODE_C0339A:
	move.b	$04(a5), d0
	move.b	d0, $1F(a5)
	jsr	CODE_C03C17
	move.b	(W+$00A6).w, d0
	andi.b	#$0C, d0
	beq.s	CODE_C033B3
	moveq	#0, d1				; LDX #$00
	andi.b	#$08, d0
	bne.s	CODE_C033B1
	moveq	#1, d1				; LDX #$01
CODE_C033B1:
	move.b	d1, $04(a5)
CODE_C033B3:
	move.b	(W+$00A6).w, d0
	andi.b	#$03, d0
	beq.s	CODE_C033C4
	moveq	#2, d1				; LDX #$02
	andi.b	#$02, d0
	bne.s	CODE_C033C2
	moveq	#3, d1				; LDX #$03
CODE_C033C2:
	move.b	d1, $04(a5)
CODE_C033C4:
	moveq	#0, d1
	move.b	$04(a5), d1			; LDX $04
	lea	(DATA_809300).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $05(a5)
	lea	(DATA_809305).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $08(a5)
	jsr	CODE_C03C9E
	move.b	$1F(a5), d0
	cmp.b	$04(a5), d0
	beq.s	CODE_C033E0
	move.b	#$14, d0
	jsr	CODE_C03205
CODE_C033E0:
	move.b	(W+$00A6).w, d0
	andi.b	#$50, d0
	beq.s	CODE_C03402
	moveq	#0, d1
	move.b	$04(a5), d1			; LDX $04
	cmpi.b	#$04, d1			; CPX #$04 : BCS
	bhs.s	CODE_C03402
	move.b	#$0A, d0
	move.b	d0, $01(a5)
	lea	(DATA_80930A).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$0B73).w
	moveq	#$08, d2
	jsr	CODE_C031AB
	move.b	#$15, d0
	jsr	CODE_C03205
CODE_C03402:
	rts
