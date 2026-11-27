; ---------------------------------------------------------------------------
; unit844: Bank $D8 state tables D8E20A / D8E26E / D8E30D / D8E3C4 / D8E456
;          with their targets (CODE_D8E215..CODE_D8E538).
; D = object slot (a5), DB = $80, A8 X8 unless noted.
; NOTE: `BIT.b $13` while A is 16-bit reads the word $13/$14, so V = bit 14 =
; bit 6 of the byte at $14 (translated as btst #6,$14(a5)).
; ---------------------------------------------------------------------------

CODE_D8E20A:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8E20F_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_D8E20F,x)

DATA_D8E20F_68k:
	dc.l	CODE_D8E215
	dc.l	CODE_D8E240
	dc.l	CODE_D8E249

CODE_D8E215:
	move.b	$09(a5), d0
	cmp.b	(W+$1DC9).w, d0
	bne	CODE_D8E23F
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$40, d0
	move.b	d0, $32(a5)
	move.b	#$F6, d0
	moveq	#3, d2				; LDY #$03
	jsr	CODE_C031B7
	LDW	(W+$1DFC).w, d0			; REP #$21 : LDA $1DFC (C=0)
	addi.w	#$0040, d0			; ADC #$0040
	STW	d0, (W+$0C50).w
	move.b	#$F0, d0			; SEP #$20
	jsr	CODE_C30E73
CODE_D8E23F:
	rts

CODE_D8E240:
	subq.b	#1, $32(a5)
	bne	CODE_D8E248
	move.b	#$04, d0
	move.b	d0, $03(a5)
CODE_D8E248:
	rts

CODE_D8E249:
	jsr	CODE_C30312
	bcs	CODE_D8E26D			; carry-return convention
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$17, d0
	move.b	d0, (W+$00BA).w
	move.w	#$0500, d0			; REP #$20
	STW	d0, (W+$1E00).w
	addi.w	#$0066, d0			; CLC : LDA $1E00 : ADC #$0066
	STW	d0, $08(a5)
CODE_D8E26D:
	rts

; ---------------------------------------------------------------------------
CODE_D8E26E:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8E273_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_D8E273,x)

DATA_D8E273_68k:
	dc.l	CODE_D8E27F
	dc.l	CODE_D8E2A5
	dc.l	CODE_D8E2B7
	dc.l	CODE_D8E2CA
	dc.l	CODE_D8E2F7
	dc.l	CODE_D8E300

CODE_D8E27F:
	move.b	#$02, d0
	move.b	d0, $32(a5)
	move.b	#$01, d0
	jsr	CODE_D8E6C8
	move.b	#$10, d0
	jsr	CODE_C03C3C
	move.b	#$40, d0
	andi.b	#$BF, $14(a5)			; TRB $14
	move.b	#$0A, d0
	move.b	d0, $32(a5)
CODE_D8E296:
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$00, d0
	move.b	d0, $0B(a5)
	move.b	#$11, d0
	move.b	d0, $3D(a5)
	rts

CODE_D8E2A5:
	move.b	$38(a5), d0
	eori.b	#$01, d0
	move.b	d0, $38(a5)
	subq.b	#1, $32(a5)
	bne	CODE_D8E296
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$3C, d0
	move.b	d0, $32(a5)
CODE_D8E2B7:
	subq.b	#1, $32(a5)
	bne	CODE_D8E2C9
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$2F, d0
	jsr	CODE_C031DA
	move.b	#$04, d0
	move.b	d0, $32(a5)
CODE_D8E2C9:
	rts

CODE_D8E2CA:
	subq.b	#1, $32(a5)
	bne	CODE_D8E2F6
	move.b	#$08, d0
	move.b	d0, $03(a5)
	jsr	CODE_C302C0
	clr.b	$32(a5)
	move.b	#$00, d0
	jsr	CODE_D8E6C8
	move.b	#$0C, d0
	jsr	CODE_C03C3C
	move.b	$34(a5), d0
	andi.b	#$F1, d0
	ori.b	#$0E, d0
	move.b	d0, $34(a5)
	move.b	#$2C, d0
	move.b	d0, $32(a5)
	clr.b	$2F(a5)
	move.b	#$40, d0
	andi.b	#$BF, (W+$0BEC).w		; TRB.w $0BEC
CODE_D8E2F6:
	rts

CODE_D8E2F7:
	subq.b	#1, $32(a5)
	bne	CODE_D8E2FF
	move.b	#$0A, d0
	move.b	d0, $03(a5)
CODE_D8E2FF:
	rts

CODE_D8E300:
	jsr	CODE_C302D0
	bcc	CODE_D8E30C			; carry-return convention
	move.b	#$06, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_D8E30C:
	rts

; ---------------------------------------------------------------------------
CODE_D8E30D:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8E312_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_D8E312,x)

DATA_D8E312_68k:
	dc.l	CODE_D8E316
	dc.l	CODE_D8E32E

CODE_D8E316:
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	lea	DATA_80C2B5, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $3A(a5)
	lea	DATA_80C305, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $3C(a5)
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$01, d0
	move.b	d0, $39(a5)
	move.b	d0, $3B(a5)
	clr.b	$0B(a5)
CODE_D8E32E:
	subq.b	#1, $39(a5)
	bne	CODE_D8E395
	moveq	#0, d1
	move.b	$3A(a5), d1			; LDX $3A
	move.b	$0B(a5), d0
	bpl	CODE_D8E349
	move.b	$3D(a5), d0
	andi.b	#$0F, d0
	add.b	d0, d0				; ASL
	move.b	d0, $02(a5)
	move.b	$3D(a5), d0
	andi.b	#$F0, d0
	lsr.b	#3, d0				; LSR x3
	move.b	d0, $03(a5)
	rts

CODE_D8E349:
	lea	DATA_80C365, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $0B(a5)
	andi.b	#$7F, d0
	move.b	d0, $39(a5)
	lea	DATA_80C215, a0			; REP #$20 : LDA.w DATA_80C215,x : AND #$00FF
	moveq	#0, d0
	move.b	(a0,d1.w), d0
	btst	#7, d0				; BIT #$0080 : BEQ
	beq	CODE_D8E362
	ori.w	#$FF00, d0
CODE_D8E362:
	btst	#6, $14(a5)			; BIT.b $13 (A16): V = bit 6 of $14 ; BVC
	beq	CODE_D8E36A
	neg.w	d0				; EOR #$FFFF : INC
CODE_D8E36A:
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; CLC : ADC $05
	STWB	d0, $05(a5), $06(a5)		; STA $05
	lea	DATA_80C265, a0
	moveq	#0, d0
	move.b	(a0,d1.w), d0			; LDA.w DATA_80C265,x : AND #$00FF
	btst	#7, d0				; BIT #$0080 : BEQ
	beq	CODE_D8E37D
	ori.w	#$FF00, d0
CODE_D8E37D:
	LDW	$08(a5), d3
	add.w	d3, d0				; CLC : ADC $08
	STW	d0, $08(a5)
	lea	DATA_80C2B5, a0			; SEP #$20
	move.b	(a0,d1.w), d0
	moveq	#0, d2
	move.b	$38(a5), d2			; LDY $38 : BNE
	bne	CODE_D8E390
	move.b	d0, (W+$0BE8).w
	bra	CODE_D8E393
CODE_D8E390:
	move.b	d0, (W+$0BE9).w
CODE_D8E393:
	addq.b	#1, $3A(a5)
CODE_D8E395:
	subq.b	#1, $3B(a5)
	bne	CODE_D8E3C3
	moveq	#0, d1
	move.b	$3C(a5), d1			; LDX $3C
	lea	DATA_80C3B5, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $3B(a5)
	lea	DATA_80C305, a0
	move.b	(a0,d1.w), d0
	moveq	#0, d2
	move.b	$38(a5), d2			; LDY $38 : BNE
	bne	CODE_D8E3AC
	move.b	d0, (W+$0BE9).w
	bra	CODE_D8E3AF
CODE_D8E3AC:
	move.b	d0, (W+$0BE8).w
CODE_D8E3AF:
	addq.b	#1, $3C(a5)
	cmpi.b	#$44, d0
	bne	CODE_D8E3C3
	move.b	#$4D, d0
	jsr	CODE_C031DA
	move.b	#$08, d0
	moveq	#1, d1				; LDX #$01
	jsr	CODE_C0265B
CODE_D8E3C3:
	rts

; ---------------------------------------------------------------------------
CODE_D8E3C4:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8E3C9_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_D8E3C9,x)

DATA_D8E3C9_68k:
	dc.l	CODE_D8E3D3
	dc.l	CODE_D8E3E2
	dc.l	CODE_D8E3F1
	dc.l	CODE_D8E417
	dc.l	CODE_D8E445

CODE_D8E3D3:
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$01, d0
	move.b	d0, $0B(a5)
	move.b	#$13, d0
	move.b	d0, $3D(a5)
	rts

CODE_D8E3E2:
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$02, d0
	move.b	d0, $0B(a5)
	move.b	#$23, d0
	move.b	d0, $3D(a5)
	rts

CODE_D8E3F1:
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	d0, $29(a5)
	move.w	#$0180, d0			; REP #$20 : LDA #$0180 (BIT $14 : BVS)
	btst	#6, $14(a5)
	bne	CODE_D8E403
	move.w	#$FE80, d0
CODE_D8E403:
	STW	d0, $18(a5)
	move.w	#$0400, d0
	STW	d0, $1A(a5)
	move.w	#$C20A, d0			; LDA #DATA_80C20A : STA $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.b	#$58, d0			; SEP #$20
	move.b	d0, $1C(a5)
	clr.b	$25(a5)
CODE_D8E417:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_D8E43C
	clr.b	$29(a5)
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$03, d0
	move.b	d0, $0B(a5)
	move.b	#$43, d0
	move.b	d0, $3D(a5)
	move.b	#$4D, d0
	jsr	CODE_C031DA
	move.b	#$08, d0
	moveq	#1, d1				; LDX #$01
	jsr	CODE_C0265B
	rts
CODE_D8E43C:
	jsr	CODE_C102A9
	jsr	CODE_C10301
	rts

CODE_D8E445:
	jsr	CODE_D8E785
	bcs	CODE_D8E44F			; carry-return convention
	move.b	#$02, d0
	move.b	d0, $03(a5)
	rts
CODE_D8E44F:
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts

; ---------------------------------------------------------------------------
CODE_D8E456:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8E45B_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_D8E45B,x)

DATA_D8E45B_68k:
	dc.l	CODE_D8E467
	dc.l	CODE_D8E476
	dc.l	CODE_D8E4A3
	dc.l	CODE_D8E4F9
	dc.l	CODE_D8E509
	dc.l	CODE_D8E538

CODE_D8E467:
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$02, d0
	move.b	d0, $0B(a5)
	move.b	#$14, d0
	move.b	d0, $3D(a5)
	rts

CODE_D8E476:
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	d0, $29(a5)
	move.w	#$07FF, d0			; REP #$20
	STW	d0, $1A(a5)
	clr.w	$18(a5)
	move.w	#$C20A, d0			; LDA #DATA_80C20A : STA $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	clr.b	$25(a5)				; SEP #$20
	LDW	(W+$1DFC).w, d0			; REP #$21 : LDA $1DFC (C=0)
	addi.w	#$0080, d0			; ADC #$0080
	LDWB	(W+$0C05).w, (W+$0C06).w, d3
	cmp.w	d3, d0				; CMP.w $0C05
	bhs	CODE_D8E476_ge			; BCS (flags must survive SEP/LDA)
	move.b	#$E0, d0
	bra	CODE_D8E4A1
CODE_D8E476_ge:
	move.b	#$20, d0
CODE_D8E4A1:
	move.b	d0, $33(a5)
CODE_D8E4A3:
	LDW	(W+$1E00).w, d0			; REP #$20 : SEC : LDA $1E00 : SBC #$0060
	subi.w	#$0060, d0
	LDW	$08(a5), d3
	cmp.w	d3, d0				; CMP $08
	blo	CODE_D8E4F4			; SEP #$20 : BCC
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$40, d0
	andi.b	#$BF, $14(a5)			; TRB $14
	moveq	#0, d1
	move.b	$33(a5), d1			; LDX $33 : BMI
	bmi	CODE_D8E4C0
	or.b	d0, $14(a5)			; TSB $14
CODE_D8E4C0:
	move.b	d1, d0				; TXA
	andi.w	#$00FF, d0			; REP #$21 : AND #$00FF
	LDW	(W+$1DFC).w, d3
	add.w	d3, d0				; ADC.w $1DFC (C=0)
	STWB	d0, $05(a5), $06(a5)		; STA $05
	move.w	#$F801, d0
	STW	d0, $1A(a5)
	move.w	#$0D75, d0			; REP #$10 : BIT.b $13 (A16 -> bit 6 of $14) : BVC
	move.w	#$0183, d1
	btst	#6, $14(a5)
	beq	CODE_D8E4E2
	move.w	#$0D8B, d0
	move.w	#$0483, d1
CODE_D8E4E2:
	move.b	d0, (W+$1E37).w			; STA.w $1E37 (odd)
	ror.w	#8, d0
	move.b	d0, (W+$1E38).w
	ror.w	#8, d0
	move.b	d1, (W+$1E39).w			; STX.w $1E39 (odd, X16)
	ror.w	#8, d1
	move.b	d1, (W+$1E3A).w
	ror.w	#8, d1
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$40, d0
	move.b	d0, $32(a5)
	move.b	#$15, d0
	move.b	d0, (W+$00BA).w
	rts
CODE_D8E4F4:
	jsr	CODE_C10270
	rts

CODE_D8E4F9:
	subq.b	#1, $32(a5)
	bne	CODE_D8E508
	move.b	#$08, d0
	move.b	d0, $03(a5)
	clr.b	$25(a5)
	move.b	#$17, d0
	move.b	d0, (W+$00BA).w
CODE_D8E508:
	rts

CODE_D8E509:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_D8E52F
	move.b	#$31, d0
	jsr	CODE_C031DA
	move.b	#$10, d0
	moveq	#2, d1				; LDX #$02
	jsr	CODE_C0265B
	clr.b	(W+$0BEA).w
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$03, d0
	move.b	d0, $0B(a5)
	move.b	#$54, d0
	move.b	d0, $3D(a5)
	rts
CODE_D8E52F:
	jsr	CODE_C10270
	jsr	CODE_C10301
	rts

CODE_D8E538:
	move.b	$05(a5), d0
	and.b	(W+$0C05).w, d0			; AND.w $0C05
	andi.b	#$80, d0
	bne	CODE_D8E554
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	moveq	#0, d1				; TAX
	move.b	d0, d1
	lea	DATA_80C425, a0
	move.b	(a0,d1.w), d0
	bne	CODE_D8E560
CODE_D8E54D:
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts
CODE_D8E554:
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	DATA_80C425, a0
	move.b	(a0,d1.w), d0
	bne	CODE_D8E54D
CODE_D8E560:
	move.b	#$06, d0
	move.b	d0, $02(a5)
	move.b	#$02, d0
	move.b	d0, $03(a5)
	rts
