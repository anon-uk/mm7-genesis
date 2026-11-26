; ---------------------------------------------------------------------------
; unit404: Bank $C0 unported routines CODE_C01FEA .. CODE_C0294A
; Demo recorder/playback (CODE_C01FEA..C020DE), Bank $C0 wrappers
; (CODE_C0218B..C02199), BG2 scroll handlers (CODE_C024F8..C025FB),
; and BG2 split-band streaming (CODE_C027DB, CODE_C02868, CODE_C02918..C0294A).
; ---------------------------------------------------------------------------

; -- CODE_C01FEA: Demo recorder dispatch (A8 X8, D=0) -----------------------
DATA_C01FF2_68k:
	dc.l	CODE_C01FF8
	dc.l	CODE_C0203F
	dc.l	CODE_C020A0

CODE_C01FEA:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	moveq	#0, d1
	move.b	(W+$1FEA).w, d1			; LDX $1FEA
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C01FF2_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

; -- CODE_C01FF8: Demo recorder init (dev-kit SRAM $30:6000 writes skipped) -
CODE_C01FF8:
	move.b	#$02, d0
	move.b	d0, (W+$1FEA).w
	; PHB : REP #$30 : MVN $30:6000 <- $00:0B72 (len $42) skipped (dev-kit SRAM)
	; STA.l $306041 / $306043 / $306045 / $306100..$306102 skipped
	LDW	(W+$00FA).w, d0
	move.w	#$0100, d0
	STWB	d0, (W+$1FE1).w, (W+$1FE2).w	; STA $1FE1 (odd)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$00D2).w, d0
	move.b	#$00, d0
	move.b	d0, (W+$1FE6).w
	move.b	d0, (W+$1FE7).w
	move.b	d0, (W+$1FE3).w
	rts

; -- CODE_C0203F: Demo recorder frame (dev-kit SRAM $30:6000 writes skipped)
CODE_C0203F:
	LDWB	(W+$1FE1).w, (W+$1FE2).w, d1	; REP #$10 : LDX $1FE1
	move.b	(W+$1FE3).w, d0
	addq.b	#1, d0
	move.b	d0, (W+$1FE3).w
	; STA.l $306002,x skipped
	cmpi.b	#$FF, d0
	bhs	CODE_C02063
	move.b	(W+$0C40).w, d0
	cmp.b	(W+$1FE6).w, d0
	bne	CODE_C02063
	move.b	(W+$0C41).w, d0
	cmp.b	(W+$1FE7).w, d0
	beq	CODE_C0209E
CODE_C02063:
	LDWB	(W+$1FE1).w, (W+$1FE2).w, d0	; REP #$20 : LDA $1FE1
	addq.w	#3, d0				; INC : INC : INC
	STWB	d0, (W+$1FE1).w, (W+$1FE2).w	; STA $1FE1
	; STA.l $306043 skipped
	move.w	d0, d1				; TAX
	cmpi.w	#$1FFC, d1			; SEP #$20 : CPX #$1FFC
	bhs	CODE_C02099
	move.b	(W+$0C40).w, d0
	move.b	d0, (W+$1FE6).w
	; STA.l $306000,x skipped
	move.b	(W+$0C41).w, d0
	move.b	d0, (W+$1FE7).w
	; STA.l $306001,x skipped
	move.b	#$00, d0
	move.b	d0, (W+$1FE3).w
	; STA.l $306002,x skipped
	bra	CODE_C0209E
CODE_C02099:
	move.b	#$04, d0
	move.b	d0, (W+$1FEA).w
CODE_C0209E:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
CODE_C020A0:
	rts

; -- CODE_C020A1: Demo playback per-frame input (A8 X8, D=0) ----------------
CODE_C020A1:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	subq.b	#1, (W+$1FE3).w			; DEC $1FE3
	bne	CODE_C020C4
	moveq	#0, d2				; REP #$10 : LDY $1FE1
	LDWB	(W+$1FE1).w, (W+$1FE2).w, d2
	moveq	#0, d0
	move.b	(W+$FE).w, d0
	swap	d0
	move.b	(W+$FD).w, d0
	lsl.w	#8, d0
	move.b	(W+$FC).w, d0
	jsr	GenSnesPtr			; a0 = [$FC]
	move.b	(a0,d2.l), d0			; LDA [$FC],y
	move.b	d0, (W+$1FE6).w
	addq.w	#1, d2				; INY
	move.b	(a0,d2.l), d0
	move.b	d0, (W+$1FE7).w
	addq.w	#1, d2
	move.b	(a0,d2.l), d0
	move.b	d0, (W+$1FE3).w
	addq.w	#1, d2
	STWB	d2, (W+$1FE1).w, (W+$1FE2).w	; STY $1FE1
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
CODE_C020C4:
	LDW	(W+$0C40).w, d0			; REP #$20 : LDA $0C40
	STW	d0, (W+$0C42).w			; STA $0C42
	LDW	(W+$1FE6).w, d0			; LDA $1FE6
	STW	d0, (W+$0C40).w			; STA $0C40
	LDW	(W+$0C42).w, d3			; EOR $0C42
	eor.w	d3, d0
	LDW	(W+$0C40).w, d3			; AND $0C40
	and.w	d3, d0
	STW	d0, (W+$0C44).w			; STA $0C44
	rts

; -- CODE_C020DE: Demo playback init (D=0) ----------------------------------
CODE_C020DE:
	; PHB : REP #$30 : LDX $FC : LDY #$0B72 : LDA #$0041 : MVN $00,$C4 : PLB
	moveq	#0, d0
	move.b	(W+$FE).w, d0
	swap	d0
	move.b	(W+$FD).w, d0
	lsl.w	#8, d0
	move.b	(W+$FC).w, d0
	jsr	GenSnesPtr			; a0 = $C4:($FC)
	lea	(W+$0B72).w, a1
	moveq	#$41, d3			; $42 bytes
CODE_C020DE_mvn:
	move.b	(a0)+, (a1)+
	dbf	d3, CODE_C020DE_mvn
	; restore a0 = [$FC] for [$FC],y reads below
	jsr	GenSnesPtr
	LDW	(W+$00FA).w, d0
	STW	d0, (W+$1FE8).w
	move.w	#$0103, d0
	STWB	d0, (W+$1FE1).w, (W+$1FE2).w
	moveq	#0, d2
	move.w	#$0041, d2			; LDY #$0041
	LDWB	(a0,d2.l), 1(a0,d2.l), d0	; LDA [$FC],y (16)
	STW	d0, (W+$00FA).w
	addq.w	#2, d2
	LDWB	(a0,d2.l), 1(a0,d2.l), d0
	STW	d0, (W+$1FE4).w
	addq.w	#2, d2
	move.b	(a0,d2.l), d0			; SEP #$20 : LDA [$FC],y
	move.b	d0, (W+$00D2).w
	move.w	#$0100, d2			; REP #$10 : LDY #$0100
	move.b	(a0,d2.l), d0
	move.b	d0, (W+$1FE6).w
	addq.w	#1, d2
	move.b	(a0,d2.l), d0
	move.b	d0, (W+$1FE7).w
	addq.w	#1, d2
	move.b	(a0,d2.l), d0
	move.b	d0, (W+$1FE3).w
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

; -- Bank $C0 JSL wrappers --------------------------------------------------
CODE_C0218B:
	move.l	a5, -(sp)			; PHD
	lea	(W).w, a5			; PEA #$0000 : PLD
	jsr	CODE_C03D7B
	movea.l	(sp)+, a5			; PLD
	rts

CODE_C02195:
	jsr	CODE_C0243A
	rts

CODE_C02199:
	move.l	a5, -(sp)			; PHD
	lea	(W+$1DC0).w, a5			; PEA #$1DC0 : PLD
	jsr	CODE_C027B6
	movea.l	(sp)+, a5			; PLD
	rts

; -- BG2 scroll handlers (A16 X8, D=$1E10 in a5) ----------------------------
CODE_C024F8:
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; LDA $1DC5
	LDWB	(W+$1DDF).w, (W+$1DE0).w, d3	; SEC : SBC $1DDF
	sub.w	d3, d0
	LDWB	$05(a5), $06(a5), d3		; CLC : ADC $05
	add.w	d3, d0
	LDWB	$2F(a5), $30(a5), d3		; CLC : ADC $2F
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)		; STA $05
	LDW	(W+$1DC8).w, d0			; LDA $1DC8
	LDWB	(W+$1DE1).w, (W+$1DE2).w, d3	; SEC : SBC $1DE1
	sub.w	d3, d0
	LDW	$08(a5), d3			; CLC : ADC $08
	add.w	d3, d0
	LDWB	$31(a5), $32(a5), d3		; CLC : ADC $31
	add.w	d3, d0
	STW	d0, $08(a5)			; STA $08
	clr.b	$2F(a5)				; STZ $2F (16, odd)
	clr.b	$30(a5)
	clr.b	$31(a5)				; STZ $31 (16, odd)
	clr.b	$32(a5)
	rts

CODE_C0251B:
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0
	lsr.w	#2, d0				; LSR : LSR
	LDWB	$27(a5), $28(a5), d3
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
	LDW	(W+$1DC8).w, d0
	lsr.w	#2, d0				; LSR : LSR
	LDWB	$29(a5), $2A(a5), d3
	add.w	d3, d0
	STW	d0, $08(a5)
	rts

CODE_C0254F:
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0
	add.w	d0, d0				; ASL
	LDWB	$27(a5), $28(a5), d3
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
	LDW	(W+$1DC8).w, d0
	LDWB	$29(a5), $2A(a5), d3
	add.w	d3, d0
	STW	d0, $08(a5)
	rts

CODE_C02573:
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0
	lsr.w	#1, d0				; LSR
	STWB	d0, $05(a5), $06(a5)
	lsr.w	#1, d0				; LSR
	LDWB	$05(a5), $06(a5), d3		; CLC : ADC $05
	add.w	d3, d0
	LDWB	$27(a5), $28(a5), d3		; CLC : ADC $27
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
	LDW	(W+$1DC8).w, d0
	LDWB	$29(a5), $2A(a5), d3
	add.w	d3, d0
	STW	d0, $08(a5)
	rts

CODE_C025FB:
	LDWB	$05(a5), $06(a5), d0
	LDWB	$2F(a5), $30(a5), d3
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
	LDW	$08(a5), d0
	LDWB	$31(a5), $32(a5), d3
	add.w	d3, d0
	STW	d0, $08(a5)
	clr.b	$2F(a5)
	clr.b	$30(a5)
	clr.b	$31(a5)
	clr.b	$32(a5)
	rts

; -- CODE_C027DB: split-band BG2 scroll streaming dispatch (D=$1E10) --------
CODE_C027DB:
	LDWB	$05(a5), $06(a5), d0		; REP #$30 : LDA $05
	LDWB	$1F(a5), $20(a5), d3		; CMP $1F
	cmp.w	d3, d0
	beq	CODE_C027ED
	bmi	CODE_C027EA
	bsr	CODE_C02918
	bra	CODE_C027ED
CODE_C027EA:
	jsr	CODE_C0297E
CODE_C027ED:
	LDW	$08(a5), d0			; LDA $08
	LDWB	$21(a5), $22(a5), d3		; CMP $21
	cmp.w	d3, d0
	beq	CODE_C027FD
	bmi	CODE_C027FA
	jsr	CODE_C029DC
	bra	CODE_C027FD
CODE_C027FA:
	jsr	CODE_C02A0C
CODE_C027FD:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C02868: initial BG2 full-screen tilemap stream (D=$1E10 inside) ---
CODE_C02868:
	move.l	a5, -(sp)			; PHP : PHD
	lea	(W+$1E10).w, a5			; REP #$30 : LDA #$1E10 : TCD
	LDWB	$05(a5), $06(a5), d0
	STW	d0, $0E(a5)			; STA $0E (even)
	LDW	$08(a5), d0
	STW	d0, $10(a5)			; STA $10 (even)
	LDWB	$05(a5), $06(a5), d0
	subi.w	#$0100, d0
	STWB	d0, $05(a5), $06(a5)
	subi.w	#$0010, d0
	STWB	d0, $1F(a5), $20(a5)
	moveq	#4, d2				; LDY #$0004
CODE_C02889:
	moveq	#4, d1				; LDX #$0004
CODE_C0288C:
	move.w	d1, -(sp)			; PHX
	move.w	d2, -(sp)			; PHY
	jsr	CODE_C028BC
	move.w	(sp)+, d2			; PLY
	move.w	(sp)+, d1			; PLX
	LDWB	$05(a5), $06(a5), d0
	addi.w	#$0010, d0
	STWB	d0, $05(a5), $06(a5)
	subq.w	#1, d1				; DEX
	bpl	CODE_C0288C
	jsr	CODE_C00114
	subq.w	#1, d2				; DEY
	bne	CODE_C02889
	jsr	CODE_C028BC
	LDW	$0E(a5), d0
	STWB	d0, $05(a5), $06(a5)
	STWB	d0, $1F(a5), $20(a5)
	STW	d0, (W+$00B2).w
	LDW	$10(a5), d0
	STW	d0, $08(a5)
	STWB	d0, $21(a5), $22(a5)
	STW	d0, (W+$00B4).w
	movea.l	(sp)+, a5			; PLD : PLP
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts

; -- CODE_C02918 / CODE_C0294A: split-band BG2 right-scroll stream (A16 X16)
CODE_C02918:
	LDWB	$1F(a5), $20(a5), d0
	lsr.w	#1, d0
	andi.w	#$FFF0, d0
	STW	d0, (W+$0000).w
	LDWB	$05(a5), $06(a5), d0
	lsr.w	#1, d0
	andi.w	#$FFF0, d0
	LDW	(W+$0000).w, d3
	cmp.w	d3, d0
	beq	CODE_C0294A
	LDWB	$05(a5), $06(a5), d0
	lsr.w	#1, d0
	addi.w	#$0100, d0
	andi.w	#$FFF0, d0
	STW	d0, (W+$0000).w
	LDW	$08(a5), d0
	andi.w	#$FFF0, d0
	STW	d0, (W+$0002).w
	move.w	#$000A, d0
	STW	d0, (W+$0004).w
	jsr	CODE_C02A38
CODE_C0294A:
	LDWB	$1F(a5), $20(a5), d0
	andi.w	#$FFF0, d0
	STW	d0, (W+$0000).w
	LDWB	$05(a5), $06(a5), d0
	andi.w	#$FFF0, d0
	LDW	(W+$0000).w, d3
	cmp.w	d3, d0
	bne.s	CODE_C0294A_cont
	jmp	CODE_C028EB
CODE_C0294A_cont:
	LDWB	$05(a5), $06(a5), d0
	addi.w	#$0100, d0
	andi.w	#$FFF0, d0
	STW	d0, (W+$0000).w
	LDW	$08(a5), d0
	andi.w	#$FFF0, d0
	addi.w	#$00A0, d0
	STW	d0, (W+$0002).w
	move.w	#$0005, d0
	STW	d0, (W+$0004).w
	jsr	CODE_C02A38
	rts
