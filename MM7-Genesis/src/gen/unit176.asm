; ---------------------------------------------------------------------------
; unit176: Chain/tether segment positioning (CODE_C16D30..CODE_C16EA7),
; bank C2 wrappers (CODE_C2012A..CODE_C2018E), and enemy AI
; (CODE_C20483..CODE_C2054F). DB = $80, D = a5 (object), A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C16D30: compute 5-point chain segment positions -------------------
; D = object (a5), DB = $80, A8 X8 on entry -> A8 X8 on exit.
CODE_C16D30:
	subq.b	#1, $2C(a5)			; DEC $2C
	bne.s	CODE_C16D55
	move.b	#$01, d0
	move.b	d0, $2C(a5)
	; REP #$31 (A16 X16, CLC)
	moveq	#0, d0
	move.b	$03(a5), d0			; LDA $03 : AND #$00FF
	add.w	d0, d0				; ASL
	move.w	d0, d1				; TAX (X16)
	lea	(DATA_80BAAB).l, a0
	move.b	1(a0,d1.w), d0			; LDA DATA_80BAAB,x (16-bit LE)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; CLC : ADC $05
	STW	d0, (W+$0000).w
	move.b	3(a0,d1.w), d0			; LDA DATA_80BAAB+2,x (16-bit LE)
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0
	LDW	$08(a5), d3
	add.w	d3, d0				; CLC : ADC $08
	STW	d0, (W+$0002).w
	bra.s	CODE_C16D82

CODE_C16D55:
	; REP #$31 (A16 X16, CLC)
	LDW	$32(a5), d1			; LDX $32
	moveq	#0, d0
	move.b	$0D(a5), d0			; LDA $0D : AND #$00FF
	bne.s	CODE_C16D72
	lea	(W).w, a0
	move.b	$06(a0,d1.w), d0		; LDA $0005,x (odd)
	lsl.w	#8, d0
	move.b	$05(a0,d1.w), d0
	STW	d0, (W+$0000).w
	LDW	(W+$1DC8).w, d0
	addi.w	#$FFE0, d0			; CLC : ADC #$FFE0
	STW	d0, (W+$0002).w
	bra.s	CODE_C16D82

CODE_C16D72:
	lea	(W).w, a0
	move.b	$06(a0,d1.w), d0		; LDA $0005,x (odd)
	lsl.w	#8, d0
	move.b	$05(a0,d1.w), d0
	STW	d0, (W+$0000).w
	move.b	$09(a0,d1.w), d0		; LDA $0008,x
	lsl.w	#8, d0
	move.b	$08(a0,d1.w), d0
	addi.w	#$0020, d0			; CLC : ADC #$0020
	STW	d0, (W+$0002).w

CODE_C16D82:
	andi.w	#$00FF, d1			; SEP #$10 (A16 X8)
	andi.w	#$00FF, d2
	LDWB	$05(a5), $06(a5), d0
	LDW	(W+$0000).w, d3
	sub.w	d3, d0				; SEC : SBC $0000
	bpl.s	CODE_C16D90
	neg.w	d0				; EOR #$FFFF : INC
CODE_C16D90:
	move.w	d0, (HW_4204).l			; STA !REGISTER_DividendLo
	moveq	#$06, d1			; LDX #$06
	move.b	d1, d0
	jsr	HwDiv				; STX !REGISTER_Divisor
	LDW	$08(a5), d0
	LDW	(W+$0002).w, d3
	sub.w	d3, d0				; SEC : SBC $0002
	bpl.s	CODE_C16DA4
	neg.w	d0				; EOR #$FFFF : INC
CODE_C16DA4:
	STW	d0, (W+$0006).w
	move.w	(HW_4214).l, d0			; LDA !REGISTER_QuotientLo
	STW	d0, (W+$0004).w
	LDW	(W+$0006).w, d0
	move.w	d0, (HW_4204).l			; STA !REGISTER_DividendLo
	move.b	d1, d0
	jsr	HwDiv				; STX !REGISTER_Divisor
	; REP #$10 (A16 X16)
	moveq	#0, d1				; LDX #$0000
	LDWB	$05(a5), $06(a5), d0
	LDW	(W+$0000).w, d3
	cmp.w	d3, d0				; CMP $0000 : BPL
	bpl.s	CODE_C16DD0
	addq.w	#2, d1				; INX : INX
	STW	d0, (W+$0008).w
	LDW	(W+$0000).w, d0
	STW	d0, (W+$000A).w
	bra.s	CODE_C16DD9

CODE_C16DD0:
	STW	d0, (W+$000A).w
	LDW	(W+$0000).w, d0
	STW	d0, (W+$0008).w
CODE_C16DD9:
	move.w	(HW_4214).l, d0			; LDA !REGISTER_QuotientLo
	STW	d0, (W+$0006).w
	LDW	$08(a5), d0
	LDW	(W+$0002).w, d3
	cmp.w	d3, d0				; CMP $0002 : BPL
	bpl.s	CODE_C16DF5
	addq.w	#4, d1				; INX x4
	STW	d0, (W+$000C).w
	LDW	(W+$0002).w, d0
	STW	d0, (W+$000E).w
	bra.s	CODE_C16DFE

CODE_C16DF5:
	STW	d0, (W+$000E).w
	LDW	(W+$0002).w, d0
	STW	d0, (W+$000C).w
CODE_C16DFE:
	LDW	$34(a5), d2			; LDY $34
	LDWB	$05(a5), $06(a5), d0
	LDW	(W+$0000).w, d3
	add.w	d3, d0				; CLC : ADC $0000
	lsr.w	#1, d0				; LSR
	lea	(W).w, a0
	move.b	d0, $05(a0,d2.w)		; STA $0005,y
	ror.w	#8, d0
	move.b	d0, $06(a0,d2.w)
	ror.w	#8, d0
	STW	d0, (W+$0010).w
	LDW	$08(a5), d0
	LDW	(W+$0002).w, d3
	add.w	d3, d0				; CLC : ADC $0002
	lsr.w	#1, d0				; LSR
	move.b	d0, $08(a0,d2.w)		; STA $0008,y
	ror.w	#8, d0
	move.b	d0, $09(a0,d2.w)
	ror.w	#8, d0
	STW	d0, (W+$0012).w
	move.w	d1, d3				; JSR (DATA_C16E2E,x)
	add.w	d3, d3
	lea	DATA_C16E2E_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	LDW	$36(a5), d1			; LDX $36
	LDW	$3A(a5), d2			; LDY $3A
	bsr.w	CODE_C16E90
	LDW	$38(a5), d1			; LDX $38
	LDW	$3C(a5), d2			; LDY $3C
	bsr.w	CODE_C16E90
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

DATA_C16E2E_68k:
	dc.l	CODE_C16E36
	dc.l	CODE_C16E63
	dc.l	CODE_C16E63
	dc.l	CODE_C16E36

; -- CODE_C16E36: position segments $36 and $38 (same-quadrant diagonal) ----
; A16 X16.
CODE_C16E36:
	LDW	$36(a5), d2			; LDY $36
	LDW	(W+$0008).w, d0
	LDW	(W+$0004).w, d3
	add.w	d3, d0				; CLC : ADC $0004
	lea	(W).w, a0
	move.b	d0, $05(a0,d2.w)		; STA $0005,y
	ror.w	#8, d0
	move.b	d0, $06(a0,d2.w)
	ror.w	#8, d0
	LDW	(W+$000C).w, d0
	LDW	(W+$0006).w, d3
	add.w	d3, d0				; CLC : ADC $0006
	move.b	d0, $08(a0,d2.w)		; STA $0008,y
	ror.w	#8, d0
	move.b	d0, $09(a0,d2.w)
	ror.w	#8, d0
	LDW	$38(a5), d2			; LDY $38
	LDW	(W+$000A).w, d0
	LDW	(W+$0004).w, d3
	sub.w	d3, d0				; SEC : SBC $0004
	move.b	d0, $05(a0,d2.w)		; STA $0005,y
	ror.w	#8, d0
	move.b	d0, $06(a0,d2.w)
	ror.w	#8, d0
	LDW	(W+$000E).w, d0
	LDW	(W+$0006).w, d3
	sub.w	d3, d0				; SEC : SBC $0006
	move.b	d0, $08(a0,d2.w)		; STA $0008,y
	ror.w	#8, d0
	move.b	d0, $09(a0,d2.w)
	ror.w	#8, d0
	rts

; -- CODE_C16E90: midpoint of object X and ($0010, $0012) -> object Y -------
; A16 X16.
CODE_C16E90:
	lea	(W).w, a0
	move.b	$06(a0,d1.w), d0		; LDA $0005,x
	lsl.w	#8, d0
	move.b	$05(a0,d1.w), d0
	LDW	(W+$0010).w, d3
	add.w	d3, d0				; CLC : ADC $0010
	lsr.w	#1, d0				; LSR
	move.b	d0, $05(a0,d2.w)		; STA $0005,y
	ror.w	#8, d0
	move.b	d0, $06(a0,d2.w)
	ror.w	#8, d0
	move.b	$09(a0,d1.w), d0		; LDA $0008,x
	lsl.w	#8, d0
	move.b	$08(a0,d1.w), d0
	LDW	(W+$0012).w, d3
	add.w	d3, d0				; CLC : ADC $0012
	lsr.w	#1, d0				; LSR
	move.b	d0, $08(a0,d2.w)		; STA $0008,y
	ror.w	#8, d0
	move.b	d0, $09(a0,d2.w)
	ror.w	#8, d0
	rts

; -- CODE_C16EA7: spawn 4 sub-objects of type $12 ---------------------------
; D = $1A00 (a5), DB = $80, A8 X8 on entry -> A8 X8 on exit.
CODE_C16EA7:
	moveq	#$03, d2			; LDY #$03
CODE_C16EA9:
	jsr	CODE_C108C5			; returns X16, Z=1 on success
	bne.s	CODE_C16EE8
	lea	(W).w, a0
	move.b	#$12, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	$12(a5), d0
	move.b	d0, $12(a0,d1.w)		; STA $0012,x
	move.b	#$06, d0
	move.b	d0, $0F(a0,d1.w)		; STA $000F,x
	move.b	$15(a5), d0
	move.b	d0, $15(a0,d1.w)		; STA $0015,x
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)		; STA $0014,x
	move.b	d2, d0				; TYA (A8)
	move.b	d0, $0B(a0,d1.w)		; STA $000B,x
	move.w	d0, d2				; TAY (X16: copies 16-bit B:A)
	; REP #$20 (A16 X16)
	LDW	(W+$0000).w, d0
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	(W+$0002).w, d0
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	LDW	$32(a5), d0
	move.b	d0, $0C(a0,d1.w)		; STA $000C,x
	ror.w	#8, d0
	move.b	d0, $0D(a0,d1.w)
	ror.w	#8, d0
	; SEP #$20 (A8 X16)
	subq.w	#1, d2				; DEY (X16)
	bpl.s	CODE_C16EA9
CODE_C16EE8:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

; -- Bank C2 trampolines ----------------------------------------------------
CODE_C2012A:
	jsr	CODE_C16A3C
	rts

CODE_C20148:
	jsr	CODE_C33C28
	rts

CODE_C2018E:
	jsr	CODE_D8D1EE
	rts

; -- CODE_C20483: enemy main handler ----------------------------------------
; D = $1A00 (a5), DB = $80, A8 X8.
CODE_C20483:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C204D3_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_C204D3,x)
	move.b	$0B(a5), d0
	beq.s	CODE_C204A0
	move.b	(W+$0BE8).w, d0
	beq.s	CODE_C204A4
	jsr	CODE_C10165
	move.b	#$00, d0
	jsr	CODE_C107BF
	jsr	CODE_C108EF
	rts

CODE_C204A0:
	jsr	CODE_C10301
CODE_C204A4:
	jsr	CODE_C03C9E
	clr.b	$30(a5)
	jsr	CODE_C30450
	jsr	CODE_C15DB5
	bvs.s	CODE_C204CE
	beq.s	CODE_C204C0
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$06, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C204C0:
	jsr	CODE_C3054F
	move.b	$0B(a5), d0
	bne.s	CODE_C204D2
	jsr	CODE_C100F0
	bcc.s	CODE_C204D2
CODE_C204CE:
	jsr	CODE_C108DE
CODE_C204D2:
	rts

DATA_C204D3_68k:
	dc.l	CODE_C204D7
	dc.l	CODE_C2051A

; -- CODE_C204D7: enemy init ------------------------------------------------
CODE_C204D7:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D09).l, d0		; LDA.l $7EFD09
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E09).l, d0		; LDA.l $7EFE09
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$05, d0
	move.b	d0, $12(a5)
	move.b	#$02, d0
	move.b	d0, $31(a5)
	move.b	#$04, d0
	move.b	d0, $2E(a5)
	; REP #$20 (A16 X8)
	move.w	#$A75A, d0			; LDA #DATA_80A75A (low 16)
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	move.w	#$FFFF, d0
	STW	d0, $1A(a5)
	LDWB	$05(a5), $06(a5), d0
	STWB	d0, $33(a5), $34(a5)		; STA $33 (odd)
	; SEP #$20 (A8 X8)
	clr.b	$29(a5)
	clr.b	$2F(a5)
	jsr	CODE_C30163
	move.b	#$00, d0
	jsr	CODE_C03C3C
	rts

; -- CODE_C2051A: enemy state dispatch --------------------------------------
CODE_C2051A:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C20524_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_C20524,x)
	jsr	CODE_C03C17
	rts

DATA_C20524_68k:
	dc.l	CODE_C2052C
	dc.l	CODE_C20572
	dc.l	CODE_C205B2
	dc.l	CODE_C205D8

; -- CODE_C2052C: enemy sub-state 0 dispatch --------------------------------
CODE_C2052C:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C20531_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C20531,x)

DATA_C20531_68k:
	dc.l	CODE_C20535
	dc.l	CODE_C20550

; -- CODE_C20535: start horizontal walk -------------------------------------
CODE_C20535:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.w	#$00C0, d0			; BIT $14 : REP #$20 : LDA #$00C0 : BVS
	btst	#6, $14(a5)
	bne.s	CODE_C2054B
	move.w	#$FF40, d0
CODE_C2054B:
	STW	d0, $18(a5)
	; SEP #$20
	rts
