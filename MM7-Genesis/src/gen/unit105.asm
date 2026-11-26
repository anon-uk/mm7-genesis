; ---------------------------------------------------------------------------
; unit105: bank C0 camera / scroll helpers (CODE_C02277 .. CODE_C0243A).
; Translated from build/work/unit105.txt.
; All routines run A16 X8 with D = $1DC0 (a5 = W+$1DC0, even), except
; CODE_C0243A, which sets D = $1E10 itself. Odd direct-page words use byte
; moves (LDWB/STWB); even ones use LDW/STW.
; ---------------------------------------------------------------------------

; -- CODE_C02277: $30 += A (A16) ---------------------------------------------
CODE_C02277:
	LDW	$30(a5), d3
	add.w	d3, d0				; CLC : ADC $30
	move	sr, d7				; keep carry (C = X = SNES carry) for the caller
	STW	d0, $30(a5)
	move	d7, ccr
	rts

; -- CODE_C0227D: counter step for $2E -> $05 ----------------------------------
CODE_C0227D:
	move.b	$29(a5), d1			; LDX $29
	beq	CODE_C02292
	subq.b	#1, d1				; DEX
	move.b	d1, $29(a5)			; STX $29
	bne	CODE_C0228E
	move.b	d1, $2D(a5)			; STX $2D (X = 0)
	moveq	#$02, d1			; LDX #$02
	move.b	d1, $2C(a5)
	bra	CODE_C02292

CODE_C0228E:
	move.b	$2D(a5), d1			; LDX $2D
	bne	CODE_C022A6
CODE_C02292:
	LDW	$2E(a5), d0			; LDA $2E
	STWB	d0, $05(a5), $06(a5)		; STA $05
	move.b	$2B(a5), d1			; LDX $2B
	subq.b	#1, d1				; DEX
	move.b	d1, $2B(a5)			; STX $2B
	bne	CODE_C022A5
	moveq	#$01, d1
	move.b	d1, $2D(a5)
	move.b	$2C(a5), d1
	move.b	d1, $2B(a5)
CODE_C022A5:
	rts

CODE_C022A6:
	moveq	#0, d0				; LDA $2A : AND #$00FF
	move.b	$2A(a5), d0
	LDW	$2E(a5), d3
	add.w	d3, d0				; CLC : ADC $2E
	STWB	d0, $05(a5), $06(a5)		; STA $05
	move.b	$2B(a5), d1			; LDX $2B
	subq.b	#1, d1
	move.b	d1, $2B(a5)
	bne	CODE_C022BF
	moveq	#$00, d1
	move.b	d1, $2D(a5)
	move.b	$2C(a5), d1
	move.b	d1, $2B(a5)
CODE_C022BF:
	rts

; -- CODE_C022C0: counter step for $30 -> $08 ----------------------------------
CODE_C022C0:
	move.b	$24(a5), d1			; LDX $24
	beq	CODE_C022D5
	subq.b	#1, d1
	move.b	d1, $24(a5)
	bne	CODE_C022D1
	move.b	d1, $28(a5)			; STX $28 (X = 0)
	moveq	#$02, d1
	move.b	d1, $27(a5)
	bra	CODE_C022D5

CODE_C022D1:
	move.b	$28(a5), d1			; LDX $28
	bne	CODE_C022EA
CODE_C022D5:
	LDW	$30(a5), d0			; LDA $30
	STW	d0, $08(a5)			; STA $08
	move.b	$26(a5), d1			; LDX $26
	subq.b	#1, d1
	move.b	d1, $26(a5)
	bne	CODE_C022E9
	move.b	$28(a5), d1			; LDX $28 : INX : STX $28
	addq.b	#1, d1
	move.b	d1, $28(a5)
	move.b	$27(a5), d1
	move.b	d1, $26(a5)
CODE_C022E9:
	rts

CODE_C022EA:
	moveq	#0, d0				; LDA $25 : AND #$00FF
	move.b	$25(a5), d0
	LDW	$30(a5), d3
	add.w	d3, d0				; CLC : ADC $30
	STW	d0, $08(a5)			; STA $08
	move.b	$26(a5), d1
	subq.b	#1, d1
	move.b	d1, $26(a5)
	bne	CODE_C02303
	moveq	#$00, d1
	move.b	d1, $28(a5)
	move.b	$27(a5), d1
	move.b	d1, $26(a5)
CODE_C02303:
	rts

; -- CODE_C02304: move $32/$34/$36/$38 toward $3A/$3C/$3E/$40 ------------------
; then clamp $2E/$30 between them. Signed (BMI/BPL) compares.
CODE_C02304:
	LDW	$32(a5), d0			; LDA $32
	LDW	$3A(a5), d3
	cmp.w	d3, d0				; CMP $3A
	beq	CODE_C0233B
	move.w	d3, d0				; LDA $3A
	LDWB	$05(a5), $06(a5), d3
	cmp.w	d3, d0				; CMP $05
	bmi	CODE_C02328
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; LDA $0C05
	LDWB	(W+$0C1F).w, (W+$0C20).w, d3
	sub.w	d3, d0				; SEC : SBC $0C1F
	bpl.s	CODE_C0231C
	moveq	#0, d0				; LDA #$0000
CODE_C0231C:
	LDW	$42(a5), d3
	add.w	d3, d0				; CLC : ADC $42
	LDW	$32(a5), d3
	add.w	d3, d0				; CLC : ADC $32
	LDW	$3A(a5), d3
	cmp.w	d3, d0				; CMP $3A
	bmi	CODE_C02339
	bra	CODE_C02337

CODE_C02328:
	LDW	$32(a5), d0			; LDA $32
	LDWB	$05(a5), $06(a5), d3
	cmp.w	d3, d0				; CMP $05
	bmi.s	CODE_C02330
	move.w	d3, d0				; LDA $05
CODE_C02330:
	LDW	$42(a5), d3
	sub.w	d3, d0				; SEC : SBC $42
	LDW	$3A(a5), d3
	cmp.w	d3, d0				; CMP $3A
	bpl	CODE_C02339
CODE_C02337:
	LDW	$3A(a5), d0			; LDA $3A
CODE_C02339:
	STW	d0, $32(a5)			; STA $32
CODE_C0233B:
	LDW	$34(a5), d0			; LDA $34
	LDW	$3C(a5), d3
	cmp.w	d3, d0				; CMP $3C
	beq	CODE_C02372
	move.w	d3, d0				; LDA $3C
	LDWB	$05(a5), $06(a5), d3
	cmp.w	d3, d0				; CMP $05
	bpl	CODE_C0235F
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; LDA $0C05
	LDWB	(W+$0C1F).w, (W+$0C20).w, d3
	sub.w	d3, d0				; SEC : SBC $0C1F
	bmi.s	CODE_C02353
	moveq	#0, d0				; LDA #$0000
CODE_C02353:
	LDW	$42(a5), d3
	sub.w	d3, d0				; SEC : SBC $42
	LDW	$34(a5), d3
	add.w	d3, d0				; CLC : ADC $34
	LDW	$3C(a5), d3
	cmp.w	d3, d0				; CMP $3C
	bpl	CODE_C02370
	bra	CODE_C0236E

CODE_C0235F:
	LDW	$34(a5), d0			; LDA $34
	LDWB	$05(a5), $06(a5), d3
	cmp.w	d3, d0				; CMP $05
	bpl.s	CODE_C02367
	move.w	d3, d0				; LDA $05
CODE_C02367:
	LDW	$42(a5), d3
	add.w	d3, d0				; CLC : ADC $42
	LDW	$3C(a5), d3
	cmp.w	d3, d0				; CMP $3C
	bmi	CODE_C02370
CODE_C0236E:
	LDW	$3C(a5), d0			; LDA $3C
CODE_C02370:
	STW	d0, $34(a5)			; STA $34
CODE_C02372:
	LDW	$36(a5), d0			; LDA $36
	LDW	$3E(a5), d3
	cmp.w	d3, d0				; CMP $3E
	beq	CODE_C023A9
	move.w	d3, d0				; LDA $3E
	LDW	$08(a5), d3
	cmp.w	d3, d0				; CMP $08
	bmi	CODE_C02396
	LDW	(W+$0C08).w, d0			; LDA $0C08
	LDWB	(W+$0C21).w, (W+$0C22).w, d3
	sub.w	d3, d0				; SEC : SBC $0C21
	bpl.s	CODE_C0238A
	moveq	#0, d0				; LDA #$0000
CODE_C0238A:
	LDW	$42(a5), d3
	add.w	d3, d0				; CLC : ADC $42
	LDW	$36(a5), d3
	add.w	d3, d0				; CLC : ADC $36
	LDW	$3E(a5), d3
	cmp.w	d3, d0				; CMP $3E
	bmi	CODE_C023A7
	bra	CODE_C023A5

CODE_C02396:
	LDW	$36(a5), d0			; LDA $36
	LDW	$08(a5), d3
	cmp.w	d3, d0				; CMP $08
	bmi.s	CODE_C0239E
	move.w	d3, d0				; LDA $08
CODE_C0239E:
	LDW	$42(a5), d3
	sub.w	d3, d0				; SEC : SBC $42
	LDW	$3E(a5), d3
	cmp.w	d3, d0				; CMP $3E
	bpl	CODE_C023A7
CODE_C023A5:
	LDW	$3E(a5), d0			; LDA $3E
CODE_C023A7:
	STW	d0, $36(a5)			; STA $36
CODE_C023A9:
	LDW	$38(a5), d0			; LDA $38
	LDW	$40(a5), d3
	cmp.w	d3, d0				; CMP $40
	beq	CODE_C023E0
	move.w	d3, d0				; LDA $40
	LDW	$08(a5), d3
	cmp.w	d3, d0				; CMP $08
	bpl	CODE_C023CD
	LDW	(W+$0C08).w, d0			; LDA $0C08
	LDWB	(W+$0C21).w, (W+$0C22).w, d3
	sub.w	d3, d0				; SEC : SBC $0C21
	bmi.s	CODE_C023C1
	moveq	#0, d0				; LDA #$0000
CODE_C023C1:
	LDW	$42(a5), d3
	sub.w	d3, d0				; SEC : SBC $42
	LDW	$38(a5), d3
	add.w	d3, d0				; CLC : ADC $38
	LDW	$40(a5), d3
	cmp.w	d3, d0				; CMP $40
	bpl	CODE_C023DE
	bra	CODE_C023DC

CODE_C023CD:
	LDW	$38(a5), d0			; LDA $38
	LDW	$08(a5), d3
	cmp.w	d3, d0				; CMP $08
	bpl.s	CODE_C023D5
	move.w	d3, d0				; LDA $08
CODE_C023D5:
	LDW	$42(a5), d3
	add.w	d3, d0				; CLC : ADC $42
	LDW	$40(a5), d3
	cmp.w	d3, d0				; CMP $40
	bmi	CODE_C023DE
CODE_C023DC:
	LDW	$40(a5), d0			; LDA $40
CODE_C023DE:
	STW	d0, $38(a5)			; STA $38
CODE_C023E0:
	LDW	$32(a5), d0			; LDA $32
	LDW	$2E(a5), d3
	cmp.w	d3, d0				; CMP $2E
	bpl.s	CODE_C023E8
	STW	d0, $2E(a5)
CODE_C023E8:
	LDW	$34(a5), d0			; LDA $34
	LDW	$2E(a5), d3
	cmp.w	d3, d0				; CMP $2E
	bmi.s	CODE_C023F0
	STW	d0, $2E(a5)
CODE_C023F0:
	LDW	$36(a5), d0			; LDA $36
	LDW	$30(a5), d3
	cmp.w	d3, d0				; CMP $30
	bpl.s	CODE_C023F8
	STW	d0, $30(a5)
CODE_C023F8:
	LDW	$38(a5), d0			; LDA $38
	LDW	$30(a5), d3
	cmp.w	d3, d0				; CMP $30
	bmi.s	CODE_C02400
	STW	d0, $30(a5)
CODE_C02400:
	rts

; -- CODE_C02401: keep $2E/$30 within [$1F/$21 - $14, $1F/$21 + $12] -------------
CODE_C02401:
	LDW	$2E(a5), d0			; LDA $2E
	LDWB	$1F(a5), $20(a5), d3
	sub.w	d3, d0				; SEC : SBC $1F
	bmi	CODE_C02412
	LDW	$12(a5), d3
	cmp.w	d3, d0				; CMP $12
	bls	CODE_C0241D			; BEQ / BCC
	move.w	d3, d0				; LDA $12
	bra	CODE_C02418

CODE_C02412:
	LDW	$14(a5), d3
	cmp.w	d3, d0				; CMP $14
	bhs	CODE_C0241D			; BCS
	move.w	d3, d0				; LDA $14
CODE_C02418:
	LDWB	$1F(a5), $20(a5), d3
	add.w	d3, d0				; CLC : ADC $1F
	STW	d0, $2E(a5)
CODE_C0241D:
	LDW	$30(a5), d0			; LDA $30
	LDWB	$21(a5), $22(a5), d3
	sub.w	d3, d0				; SEC : SBC $21
	bmi	CODE_C0242E
	LDW	$12(a5), d3
	cmp.w	d3, d0				; CMP $12
	bls	CODE_C02439			; BEQ / BCC
	move.w	d3, d0				; LDA $12
	bra	CODE_C02434

CODE_C0242E:
	LDW	$14(a5), d3
	cmp.w	d3, d0				; CMP $14
	bhs	CODE_C02439			; BCS
	move.w	d3, d0				; LDA $14
CODE_C02434:
	LDWB	$21(a5), $22(a5), d3
	add.w	d3, d0				; CLC : ADC $21
	STW	d0, $30(a5)
CODE_C02439:
	rts

; -- CODE_C0243A: camera update (D = $1E10), dispatch on mode $01 ---------------
CODE_C0243A:
	move.l	a5, -(sp)			; PHD
	move.w	#$1E10, d0			; REP : LDA #$1E10
	lea	(W+$1E10).w, a5			; TCD
	LDWB	$05(a5), $06(a5), d0		; LDA $05
	STWB	d0, $1F(a5), $20(a5)		; STA $1F
	LDW	$08(a5), d0			; LDA $08
	STWB	d0, $21(a5), $22(a5)		; STA $21
	move.b	$01(a5), d1			; LDX $01 (X8)
	move.w	d1, d3				; JSR (DATA_C02468,x)
	add.w	d3, d3
	lea	DATA_C02468_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C0260E
	move.b	$01(a5), d1			; SEP : LDX $01
	move.w	d1, d3				; JSR (DATA_C02480,x)
	add.w	d3, d3
	lea	DATA_C02480_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	LDWB	$05(a5), $06(a5), d0		; REP : LDA $05
	STW	d0, (W+$00B2).w			; STA $00B2
	LDW	$08(a5), d0			; LDA $08
	STW	d0, (W+$00B4).w			; STA $00B4
	movea.l	(sp)+, a5			; PLD
	rts

DATA_C02468_68k:
	dc.l	CODE_C02498, CODE_C024D4, CODE_C024E7, CODE_C024F8
	dc.l	CODE_C0251B, CODE_C02530, CODE_C0254F, CODE_C025FB
	dc.l	CODE_C025FB, CODE_C02561, CODE_C02573, CODE_C0258B

DATA_C02480_68k:
	dc.l	CODE_C027B6, CODE_C027B6, CODE_C027B6, CODE_C027B6
	dc.l	CODE_C027B6, CODE_C027B6, CODE_C027B6, CODE_C027DB
	dc.l	CODE_C027B6, CODE_C027B6, CODE_C027B6, CODE_C027B6
