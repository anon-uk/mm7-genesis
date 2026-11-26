; ---------------------------------------------------------------------------
; unit672: Bank $C3 enemy handlers (CODE_C36071..CODE_C3693F, stub list c3a).
; D = current object (a5), DB = $80. Entry A8 X8 unless noted.
; INC/DEC/STZ on memory use the accumulator width (M flag).
; ROM tables at odd offsets are read byte-wise.
; ---------------------------------------------------------------------------

; -- CODE_C36071: init (A8 X8) -------------------------------------------------
CODE_C36071:
	move.b	(WRAM7E+$7D36).l, d0		; LDA $7EFD36
	move.b	d0, $15(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	#$28, d0
	move.b	d0, $12(a5)
	move.b	#$02, d0
	move.b	d0, $01(a5)
	clr.b	$2F(a5)
	move.b	$0B(a5), d0
	bmi	CODE_C360ED			; BMI -> JMP / BRA
CODE_C3608E:
	move.b	#$40, d0
	move.b	d0, d3				; TRB $14
	not.b	d3
	and.b	d3, $14(a5)
	move.b	#$20, d0
	move.b	d0, $33(a5)
	move.b	#$02, d0
	move.b	d0, $31(a5)
	move.b	#$01, d0
	move.b	d0, $2E(a5)
	move.b	#$02, d0
	move.b	d0, $30(a5)
	move.b	$0B(a5), d0
	move.b	d0, $35(a5)
	andi.b	#$FF, d0			; AND #$FF (opcode bytes 29 FF 0A: listing showed AND.w #$0AFF)
	add.b	d0, d0				; ASL
	add.b	d0, d0				; ASL
	moveq	#0, d1				; TAX
	move.b	d0, d1
	; REP #$20 (A16)
	clr.w	$1C(a5)				; STZ $1C (16-bit)
	clr.b	$1D(a5)				; STZ $1D (16-bit at odd addr: $1D,$1E)
	clr.b	$1E(a5)
	lea	(DATA_80E893).l, a0		; odd ROM offset: byte reads
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0			; LDA DATA_80E893,x
	STW	d0, $18(a5)
	move.b	3(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0			; LDA DATA_80E893+$02,x
	STW	d0, $1A(a5)
	move.w	#$C70E, d0			; LDA #DATA_80C70E
	STWB	d0, $23(a5), $24(a5)
	move.b	(DATA_80C737+1).l, d0		; LDA DATA_80C737 (odd)
	lsl.w	#8, d0
	move.b	(DATA_80C737).l, d0
	LDW	$08(a5), d3
	add.w	d3, d0				; CLC : ADC $08
	STW	d0, $08(a5)
	moveq	#0, d2				; LDY #$00
	moveq	#0, d0
	move.b	$35(a5), d0			; LDA $35 : AND #$001F
	andi.w	#$001F, d0
	cmpi.w	#$0004, d0
	bne	CODE_C360D8
	moveq	#2, d2				; LDY #$02
CODE_C360D8:
	lea	(DATA_80C733).l, a0
	move.b	1(a0,d2.w), d0
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0			; LDA DATA_80C733,y (odd)
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; CLC : ADC $05
	STWB	d0, $05(a5), $06(a5)
	; SEP #$20 (A8)
	clr.b	$02(a5)
	move.b	#$27, d0
	jsr	CODE_C03205
	jmp	CODE_C36293
CODE_C360ED:
	move.b	#$03, d0
	move.b	d0, $31(a5)
	move.b	d0, $2E(a5)
	clr.b	$30(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	$0B(a5), d0
	andi.b	#$3F, d0
	move.b	d0, $35(a5)
	move.b	#$1C, d0
	sub.b	$35(a5), d0			; SEC : SBC $35
	jsr	CODE_C03C3C
	moveq	#0, d1
	move.b	$35(a5), d1			; LDX $35
	lea	(DATA_80C751).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $33(a5)
	move.b	d1, d0				; TXA
	add.b	d0, d0				; ASL
	moveq	#0, d1				; TAX
	move.b	d0, d1
	; REP #$20 (A16)
	clr.b	$1D(a5)				; STZ $1D (16-bit at odd addr)
	clr.b	$1E(a5)
	lea	(DATA_80C739).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0			; LDA DATA_80C739,x (odd)
	STW	d0, $18(a5)
	lea	(DATA_80C73F).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0			; LDA DATA_80C73F,x (odd)
	STW	d0, $1A(a5)
	lea	(DATA_80C712).l, a0
	LDW	(a0,d1.w), d0			; LDA DATA_80C712,x (even)
	STWB	d0, $23(a5), $24(a5)
	lea	(DATA_80C74B).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0			; LDA DATA_80C74B,x (odd)
	LDW	$08(a5), d3
	add.w	d3, d0				; CLC : ADC $08
	STW	d0, $08(a5)
	btst	#6, $0B(a5)			; LDA $0B : BIT #$0040
	bne	CODE_C36145
	LDW	$18(a5), d0
	neg.w	d0				; EOR #$FFFF : INC
	STW	d0, $18(a5)
	lea	(DATA_80C745).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0			; LDA DATA_80C745,x (odd)
	neg.w	d0				; EOR #$FFFF : INC
	bra	CODE_C36148
CODE_C36145:
	lea	(DATA_80C745).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
CODE_C36148:
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; CLC : ADC $05
	STWB	d0, $05(a5), $06(a5)
	; SEP #$20 (A8)
	move.b	$14(a5), d0
	eori.b	#$40, d0
	move.b	d0, $14(a5)
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$2E, d0
	jsr	CODE_C03205
	rts

CODE_C36162:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JSR (DATA_C36175,x)
	add.w	d3, d3
	lea	DATA_C36175_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	; REP #$10
	LDW	$36(a5), d1			; LDX $36
	lea	(W).w, a0
	move.b	$35(a0,d1.w), d0		; LDA $0035,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	tst.b	d0				; N from LDA
	bpl	CODE_C36174
	clr.b	$2E(a5)
CODE_C36174:
	rts

DATA_C36175_68k:
	dc.l	CODE_C3617B
	dc.l	CODE_C36194
	dc.l	CODE_C361AE

; -- CODE_C36293 --------------------------------------------------------------
CODE_C36293:
	move.b	$35(a5), d0
	addq.b	#2, d0				; INC : INC
	andi.b	#$1F, d0
	lsr.b	#1, d0				; LSR
	lsr.b	#1, d0				; LSR
	andi.b	#$07, d0
	addi.b	#$0F, d0			; CLC : ADC #$0F
	jsr	CODE_C03C3C
	rts

; -- CODE_C362AE --------------------------------------------------------------
CODE_C362AE:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$02, d0
	move.b	d0, $31(a5)
	move.b	d0, $2E(a5)
	clr.b	$30(a5)
	clr.b	$34(a5)
	clr.b	$38(a5)
	clr.b	$33(a5)
	; REP #$20 (A16)
	clr.w	$1A(a5)				; STZ $1A
	LDWB	$05(a5), $06(a5), d0
	STW	d0, $3A(a5)			; STA $3A (even)
	LDW	$08(a5), d0
	STW	d0, $3C(a5)
	LDW	$14(a5), d0
	andi.w	#$0040, d0
	beq	CODE_C362DF
	move.w	#$0400, d0
	STW	d0, $18(a5)
	move.w	#$FFF0, d0
	STWB	d0, $1D(a5), $1E(a5)		; STA $1D (odd)
	bra	CODE_C362E9
CODE_C362DF:
	move.w	#$FC00, d0
	STW	d0, $18(a5)
	move.w	#$0010, d0
	STWB	d0, $1D(a5), $1E(a5)
CODE_C362E9:
	LDW	$08(a5), d0
	subi.w	#$0004, d0			; SEC : SBC #$0004
	STW	d0, $08(a5)
	move.w	#$C754, d0			; LDA #DATA_80C754
	STWB	d0, $23(a5), $24(a5)
	; SEP #$20 (A8)
	move.b	#$40, d0
	move.b	d0, d3				; TRB $14
	not.b	d3
	and.b	d3, $14(a5)
	move.b	#$2E, d0
	jsr	CODE_C03205
	move.b	#$0B, d0
	jsr	CODE_C03C3C
	rts
CODE_C36309:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JSR (DATA_C3632D,x)
	add.w	d3, d3
	lea	DATA_C3632D_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C3054F
	jsr	CODE_C30450
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	move.b	$38(a5), d0
	beq	CODE_C3632C
	jsr	CODE_C100F0
	bcc	CODE_C3632C
	jsr	CODE_C108EF
CODE_C3632C:
	rts

DATA_C3632D_68k:
	dc.l	CODE_C36333
	dc.l	CODE_C36389
	dc.l	CODE_C36389

; -- CODE_C363F3 / CODE_C36402 ------------------------------------------------
CODE_C363F3:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$01, d0
	move.b	d0, $2F(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	clr.b	$30(a5)
	rts
CODE_C36402:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JSR (DATA_C36416,x)
	add.w	d3, d3
	lea	DATA_C36416_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	; REP #$20
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; LDA $0C05 (odd)
	STWB	d0, $05(a5), $06(a5)
	LDW	(W+$0C08).w, d0
	STW	d0, $08(a5)
	; SEP #$20
	rts

DATA_C36416_68k:
	dc.l	CODE_C36418

; -- CODE_C36441 --------------------------------------------------------------
CODE_C36441:
	addq.b	#1, $01(a5)			; INC $01
	addq.b	#1, $01(a5)
	move.b	(WRAM7E+$7D24).l, d0		; LDA $7EFD24
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E24).l, d0		; LDA $7EFE24
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$16, d0
	move.b	d0, $12(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	move.b	d0, $1C(a5)			; STA $1C (A from callee)
	move.b	#$01, d0
	move.b	d0, $31(a5)
	move.b	#$08, d0
	move.b	d0, $0F(a5)
	; REP #$30 (A16 X16)
	move.w	#$0040, d0
	STW	d0, $1C(a5)
	clr.w	$18(a5)				; STZ $18
	clr.w	$1A(a5)				; STZ $1A
	jsr	CODE_C1023D
	andi.w	#$0003, d0
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; CLC : ADC $05
	STWB	d0, $05(a5), $06(a5)
	move.w	#$C758, d0			; LDA #DATA_80C758
	STWB	d0, $23(a5), $24(a5)
	rts					; returns A16 X16
CODE_C36484:
	jsr	CODE_C102A9
	rts

; -- CODE_C36618 --------------------------------------------------------------
CODE_C36618:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3				; JSR (DATA_C36639,x)
	add.w	d3, d3
	lea	DATA_C36639_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$01(a5), d0
	cmpi.b	#$04, d0
	beq	CODE_C36635
	jsr	CODE_C03C17
	jsr	CODE_C3054F
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc	CODE_C36638
CODE_C36635:
	jmp	CODE_C36718
CODE_C36638:
	rts

DATA_C36639_68k:
	dc.l	CODE_C3663F
	dc.l	CODE_C366BA
	dc.l	CODE_C36718

CODE_C36718:
	jsr	CODE_C108EF
	rts

CODE_C3671D:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3				; JSR (DATA_C36752,x)
	add.w	d3, d3
	lea	DATA_C36752_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	; REP #$10
	move.w	#$0C00, d1			; LDX #$0C00
	jsr	CODE_C30371
	move.w	sr, d7				; keep carry across SEP #$10
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.w	d7, ccr
	bcc	CODE_C36744
	move.b	(W+$0C02).w, d0
	cmpi.b	#$2A, d0
	beq	CODE_C36740
	move.b	#$50, d0
	jsr	CODE_C031DA
CODE_C36740:
	jsr	CODE_C30C15
CODE_C36744:
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc	CODE_C36751
	jmp	CODE_C36718
CODE_C36751:
	rts

DATA_C36752_68k:
	dc.l	CODE_C3675A
	dc.l	CODE_C367C9
	dc.l	CODE_C367E3
	dc.l	CODE_C36718

; -- CODE_C36876 --------------------------------------------------------------
CODE_C36876:
	move.b	#$32, d0
	jsr	CODE_C302A5
	move.b	#$70, d0
	or.b	d0, $14(a5)			; TSB $14
	clr.b	$0F(a5)
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	lea	(DATA_80C7C0).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	move.b	$0B(a5), d0
	addq.b	#1, d0				; INC
	add.b	d0, d0				; ASL
	move.b	d0, $01(a5)
	moveq	#0, d1				; TAX
	move.b	d0, d1
	move.w	d1, d3				; JMP (DATA_C3686C,x)
	add.w	d3, d3
	lea	DATA_C3686C_c3a_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3686C_c3a_68k:
	dc.l	CODE_C36876
	dc.l	CODE_C36895
	dc.l	CODE_C368FD
	dc.l	CODE_C368FE
	dc.l	CODE_C3693F

CODE_C36895:
	move.b	$02(a5), d0
	bne	CODE_C368C1
	addq.b	#1, $02(a5)			; INC $02
	move.b	$38(a5), d0
	add.b	d0, d0				; ASL
	add.b	d0, d0				; ASL
	moveq	#0, d1				; TAX
	move.b	d0, d1
	; REP #$20 (A16)
	lea	(DATA_80E913).l, a0		; odd ROM offset: byte reads
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, $18(a5)
	move.b	3(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0			; DATA_80E913+$02,x
	STW	d0, $1A(a5)
	move.w	#$C7D0, d0			; LDA #DATA_80C7D0
	STWB	d0, $23(a5), $24(a5)
	; SEP #$20 (A8)
	move.b	#$0A, d0
	move.b	d0, $3A(a5)
	move.b	#$03, d0
	move.b	d0, $39(a5)
	move.b	#$03, d0
	move.b	d0, $31(a5)
	move.b	d0, $2E(a5)
CODE_C368C1:
	subq.b	#1, $3A(a5)			; DEC $3A
	bne	CODE_C368E2
	subq.b	#1, $39(a5)			; DEC $39
	beq	CODE_C368F8
	move.b	$39(a5), d0
	jsr	CODE_C03C3C
	move.b	#$0A, d0
	move.b	d0, $3A(a5)
	; REP #$20 (A16): value computed in A is not stored
	LDWB	$39(a5), $3A(a5), d0
	andi.w	#$00FF, d0
	add.w	d0, d0				; ASL
	add.w	d0, d0				; ASL
	addi.w	#$C7C8, d0			; CLC : ADC #$C7C8
	; SEP #$20 (A8)
CODE_C368E2:
	jsr	CODE_C03C17
	jsr	CODE_C102CD
	jsr	CODE_C3054F
	bne	CODE_C368F8
	jsr	CODE_C03C9E
	move.b	$0E(a5), d0
	bne	CODE_C368FC
CODE_C368F8:
	jsr	CODE_C108EF
CODE_C368FC:
	rts
CODE_C368FD:
	rts
CODE_C368FE:
	move.b	$02(a5), d0
	bne	CODE_C36924
	addq.b	#1, $02(a5)			; INC $02
	move.b	$38(a5), d0
	add.b	d0, d0				; ASL x4
	add.b	d0, d0
	add.b	d0, d0
	add.b	d0, d0
	moveq	#0, d1				; TAX
	move.b	d0, d1
	; REP #$20 (A16)
	lea	(DATA_80E913).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, $18(a5)
	move.b	3(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0
	STW	d0, $1A(a5)
	move.w	#$C7C4, d0			; LDA #DATA_80C7C4
	STWB	d0, $23(a5), $24(a5)
	; SEP #$20 (A8)
	move.b	#$04, d0
	move.b	d0, $31(a5)
	move.b	d0, $2E(a5)
CODE_C36924:
	jsr	CODE_C102CD
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	move.b	$0E(a5), d0
	beq	CODE_C3693A
	jsr	CODE_C3054F
	beq	CODE_C3693E
CODE_C3693A:
	jsr	CODE_C108EF
CODE_C3693E:
	rts
CODE_C3693F:
	; REP #$30 (A16 X16)
	LDW	$0C(a5), d1			; LDX $0C
	lea	(W).w, a0
	move.b	$06(a0,d1.w), d0		; LDA $0005,x (odd)
	lsl.w	#8, d0
	move.b	$05(a0,d1.w), d0
	STWB	d0, $05(a5), $06(a5)
	move.w	$08(a0,d1.w), d0		; LDA $0008,x (even)
	ror.w	#8, d0
	STW	d0, $08(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bpl	CODE_C3695C
	jsr	CODE_C108EF
	rts
CODE_C3695C:
	jsr	CODE_C03C9E
	rts
