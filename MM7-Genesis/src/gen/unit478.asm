; ---------------------------------------------------------------------------
; unit478: Bank $C1 upper routines (CODE_C15C33..CODE_C160DD).
; Skips CODE_C15C37..CODE_C15E3E (already ported in unit173/unit130).
; DB = $80, D = current object (a5) unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C15C33 ------------------------------------------------------------
CODE_C15C33:
	jsr	CODE_C15B59
	rts

; (CODE_C15C37..CODE_C15E3E already ported in unit173.asm and unit130.asm)

; -- CODE_C15E49 ------------------------------------------------------------
; A8 X8 on entry.
CODE_C15E49:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C15E87_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	jsr	CODE_C10301
	move.b	$0E(a5), d0
	bne	CODE_C15E86
	subq.b	#1, (W+$0BC9).w
	; REP #$30
	LDWB	$38(a5), $39(a5), d1
	lea	(W).w, a0
	adda.w	d1, a0
	clr.b	(a0)				; STZ $0000,x (16-bit)
	clr.b	1(a0)
	clr.b	2(a0)				; STZ $0002,x (16-bit)
	clr.b	3(a0)
	clr.b	$0E(a0)				; STZ $000E,x (16-bit)
	clr.b	$0F(a0)
	clr.b	$0C(a0)				; STZ $000C,x (16-bit)
	clr.b	$0D(a0)
	LDWB	$3A(a5), $3B(a5), d1
	lea	(W).w, a0
	adda.w	d1, a0
	clr.b	(a0)				; STZ $0000,x (16-bit)
	clr.b	1(a0)
	clr.b	2(a0)				; STZ $0002,x (16-bit)
	clr.b	3(a0)
	clr.b	$0E(a0)				; STZ $000E,x (16-bit)
	clr.b	$0F(a0)
	clr.b	$0C(a0)				; STZ $000C,x (16-bit)
	clr.b	$0D(a0)
	jmp	CODE_C14F49

CODE_C15E86:
	rts

DATA_C15E87_68k:
	dc.l	CODE_C15E8B
	dc.l	CODE_C15F5E

; -- CODE_C15E8B ------------------------------------------------------------
; A8 X8 on entry.
CODE_C15E8B:
	move.b	$3F(a5), d0
	andi.b	#$3F, d0
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX (X8)
	move.b	(W+$00D2).w, d0
	andi.b	#$01, d0
	bne	CODE_C15E9A
	addq.b	#1, $3F(a5)
CODE_C15E9A:
	; REP #$30
	tst.w	d1				; CPX #$0000
	bne	CODE_C15EA3
	LDWB	$3D(a5), $3E(a5), d0		; DEC $3D (16-bit LE, odd)
	subq.w	#1, d0
	STWB	d0, $3D(a5), $3E(a5)
CODE_C15EA3:
	lea	DATA_80A5F2, a0
	moveq	#0, d0
	move.b	(a0,d1.w), d0			; LDA DATA_80A5F2,x : AND #$00FF
	btst	#7, d0				; BIT #$0080 : BEQ
	beq	CODE_C15EB4
	lsr.w	#1, d0
	ori.w	#$FF80, d0
	bra	CODE_C15EB5

CODE_C15EB4:
	lsr.w	#1, d0
CODE_C15EB5:
	LDWB	$3D(a5), $3E(a5), d3
	add.w	d3, d0				; CLC : ADC $3D
	STWB	d0, $08(a5), $09(a5)
	move.w	#$0C00, d1
	jsr	CODE_C30371
	; REP #$30
	bcc	CODE_C15EDD			; carry-return routine
	move.w	#$0380, d1
	move.w	#$FFF0, d2
	LDWB	(W+$0C05).w, (W+$0C06).w, d0
	LDWB	$05(a5), $06(a5), d3
	sub.w	d3, d0				; SEC : SBC $05 : BMI
	bmi	CODE_C15ED9
	move.w	#$FC80, d1
	move.w	#$0010, d2
CODE_C15ED9:
	STWB	d1, $18(a5), $19(a5)
	STWB	d2, $1D(a5), $1E(a5)
CODE_C15EDD:
	jsr	CODE_C10257
	LDWB	$18(a5), $19(a5), d0
	LDWB	$1D(a5), $1E(a5), d3
	add.w	d3, d0				; CLC : ADC $1D : BMI
	bmi	CODE_C15EEE
	btst	#7, $19(a5)			; BIT $18 (16-bit LE) : BPL
	beq	CODE_C15EF7
	bra	CODE_C15EF2

CODE_C15EEE:
	btst	#7, $19(a5)			; BIT $18 (16-bit LE) : BMI
	bne	CODE_C15EF7
CODE_C15EF2:
	clr.b	$1D(a5)				; STZ $1D (16-bit, odd)
	clr.b	$1E(a5)
	moveq	#0, d0
CODE_C15EF7:
	STWB	d0, $18(a5), $19(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$25(a5), d0
	andi.b	#$0F, d0
	bne	CODE_C15F09
	subq.b	#1, $3C(a5)
	beq	CODE_C15F09
	move.b	$36(a5), d0
	beq	CODE_C15F5D
CODE_C15F09:
	clr.b	$2F(a5,d1.w)			; STZ $2F,x (A8 X8)
	addq.b	#2, $01(a5)			; INC $01 : INC $01
	move.b	#$1C, d0
	jsr	CODE_C031DA
	clr.b	(W+$0BFA).w
	; REP #$30
	move.w	#$15C0, d1
CODE_C15F1D:
	lea	(W).w, a0
	adda.w	d1, a0
	clr.b	(a0)				; STZ $0000,x (16-bit)
	clr.b	1(a0)
	addi.w	#$0020, d1
	cmpi.w	#$16C0, d1
	blo	CODE_C15F1D			; BCC
	move.w	#$0008, d2
	clr.w	(W+$0000).w			; STZ $0000 (16-bit)
CODE_C15F31:
	jsr	CODE_C10854			; returns A8 X16
	bne	CODE_C15F5D
	lea	(W).w, a0
	adda.w	d1, a0
	addq.b	#1, (a0)			; INC $0000,x (A8)
	move.b	#$0E, $0A(a0)
	move.b	(W+$0000).w, d0
	move.b	d0, $0B(a0)
	addq.b	#4, d0
	move.b	d0, (W+$0000).w
	; REP #$20
	clr.b	1(a0)				; STZ $0001,x (16-bit, odd)
	clr.b	2(a0)
	LDWB	$05(a5), $06(a5), d0
	STWB	d0, 5(a0), 6(a0)
	LDWB	$08(a5), $09(a5), d0
	STWB	d0, 8(a0), 9(a0)
	subq.w	#1, d2
	bne	CODE_C15F31
CODE_C15F5D:
	rts

CODE_C15F5E:
	subq.b	#1, (W+$0BC9).w
	addq.l	#4, sp				; PLA : PLA (drop JSR ret)
	jmp	CODE_C14F49

; -- CODE_C15F66 ------------------------------------------------------------
; A8 X8 on entry.
CODE_C15F66:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C15FA9_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C15017
	bcc	CODE_C15F9B			; carry-return routine
	move.b	$0A(a5), d0
	cmpi.b	#$0A, d0
	bne	CODE_C15F80
	; REP #$20
	LDWB	$39(a5), $3A(a5), d0		; DEC $39 (16-bit LE, odd)
	subq.w	#1, d0
	STWB	d0, $39(a5), $3A(a5)
	beq	CODE_C15F97
CODE_C15F80:
	rts

CODE_C15F81:
	addq.l	#4, sp				; PLA : PLA
	bra	CODE_C15F97

CODE_C15F85:
	; REP #$20
	LDWB	$32(a5), $33(a5), d0
	STWB	d0, $05(a5), $06(a5)
	LDWB	$34(a5), $35(a5), d0
	STWB	d0, $08(a5), $09(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C10222
	addq.l	#4, sp				; PLA : PLA
CODE_C15F97:
	jsr	CODE_C10165
CODE_C15F9B:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$0A(a5), d0
	cmpi.b	#$12, d0
	bne	CODE_C15FA6
	subq.b	#1, (W+$0BC9).w
CODE_C15FA6:
	jmp	CODE_C14F49

DATA_C15FA9_68k:
	dc.l	CODE_C16019
	dc.l	CODE_C15FAD

; -- CODE_C15FAD ------------------------------------------------------------
; A8 X8 on entry.
CODE_C15FAD:
	move.b	#$01, d0
	btst	#7, $36(a5)			; BIT $36 : BMI
	bne	CODE_C15F85
	btst	#6, $36(a5)			; BVS
	bne	CODE_C15F85
	and.b	$36(a5), d0			; BNE
	bne	CODE_C15F85
	btst	#6, $17(a5)			; BIT $17 : BVS
	bne	CODE_C16009
	jsr	CODE_C102A9
	jsr	CODE_C10301
	move.b	$25(a5), d0
	move.b	d0, d3
	andi.b	#$0C, d3			; BIT #$0C : BNE
	bne	CODE_C15F81
	btst	#1, d0				; BIT #$02 : BNE
	bne	CODE_C15FDF
	btst	#0, d0				; BIT #$01 : BEQ
	beq	CODE_C16009
	; REP #$30
	LDWB	$1A(a5), $1B(a5), d0
	neg.w	d0				; EOR #$FFFF : INC
	STWB	d0, $1A(a5), $1B(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	bra	CODE_C15FF3

CODE_C15FDF:
	move.b	$3B(a5), $1A(a5)
	move.b	$3C(a5), $1B(a5)
	move.b	$38(a5), d0
	beq	CODE_C15FEF
	cmpi.b	#$03, d0
	bne	CODE_C15FF3
CODE_C15FEF:
	addq.b	#2, d0				; INC : INC
	bra	CODE_C15FFD

CODE_C15FF3:
	move.b	#$01, d0
	moveq	#0, d1
	move.b	$0A(a5), d1
	cmpi.b	#$12, d1
	bne	CODE_C15FFD
	move.b	#$04, d0
CODE_C15FFD:
	move.b	d0, $38(a5)
	jsr	CODE_C03C3C
	move.b	#$52, d0
	jsr	CODE_C031DA
CODE_C16009:
	; REP #$20
	btst	#7, $1B(a5)			; BIT $1A (16-bit LE) : BPL
	beq	CODE_C16018
	move.w	#$FA00, d0
	LDWB	$1A(a5), $1B(a5), d3
	cmp.w	d3, d0				; CMP $1A : BCC
	blo	CODE_C16018
	STWB	d0, $1A(a5), $1B(a5)
CODE_C16018:
	rts

; -- CODE_C16019 ------------------------------------------------------------
; A8 X8 on entry.
CODE_C16019:
	move.b	#$86, d0
	moveq	#$20, d1
	jsr	CODE_C008F4
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, (W+$0000).w
	jsr	CODE_C14FCD
	andi.b	#$BF, $14(a5)			; LDA #$40 : TRB $14
	move.b	(W+$0000).w, d0
	or.b	d0, $14(a5)			; TSB $14
	move.b	#$00, d0
	moveq	#0, d1
	move.b	$0A(a5), d1
	cmpi.b	#$12, d1
	bne	CODE_C1603E
	move.b	#$03, d0
CODE_C1603E:
	move.b	d0, $38(a5)
	jsr	CODE_C03C3C
	jsr	CODE_C03A99
	move.b	#$40, $1C(a5)
	; REP #$30
	move.w	#$0063, d0
	STWB	d0, $39(a5), $3A(a5)
	moveq	#0, d0
	move.b	$0B(a5), d0
	bne	CODE_C1609F
	move.w	#$9F82, d0			; LDA #DATA_809F82
	jsr	CODE_C15055
	jsr	CODE_C108AC			; returns A8 X16, Z=1 on success
	; REP #$30 (preserves Z)
	bne	CODE_C1609F
	; SEP #$20
	addq.b	#1, (W+$0BC8).w
	move.b	$0A(a5), d0
	cmpi.b	#$12, d0
	bne	CODE_C16076
	addq.b	#1, (W+$0BC9).w
CODE_C16076:
	lea	(W).w, a0
	adda.w	d1, a0
	addq.b	#1, (a0)			; INC $0000,x (A8)
	move.b	$0A(a5), $0A(a0)
	move.b	#$01, $0B(a0)
	; REP #$20
	LDWB	$05(a5), $06(a5), d0
	STWB	d0, 5(a0), 6(a0)
	LDWB	$08(a5), $09(a5), d0
	STWB	d0, 8(a0), 9(a0)
	moveq	#0, d0
	move.b	$37(a5), d0
	STWB	d0, $37(a0), $38(a0)
	LDWB	$14(a5), $15(a5), d0
	eori.w	#$0040, d0
	STWB	d0, $14(a0), $15(a0)
CODE_C1609F:
	; REP #$30
	move.w	#$0200, d0
	jsr	CODE_C1504A
	clr.w	$1A(a5)
	moveq	#0, d0
	move.b	$0B(a5), d0
	add.w	d0, d0
	move.w	d0, d1
	lea	DATA_80A6A6, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0
	btst	#6, $14(a5)			; BIT $13 (16-bit LE) : BVC
	beq	CODE_C160BB
	neg.w	d0				; EOR #$FFFF : INC
CODE_C160BB:
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
	move.w	#$A695, d0			; LDA #DATA_80A695
	STWB	d0, $23(a5), $24(a5)
	move.w	#$0400, d1
	moveq	#0, d0
	move.b	$0A(a5), d0
	cmpi.w	#$0012, d0
	bne	CODE_C160DD
	LDWB	(W+$0C41).w, (W+$0C42).w, d0
	andi.w	#$000C, d0
	lsr.w	#1, d0
	move.w	d0, d2
	lea	DATA_80A69E, a0
	LDWB	(a0,d2.w), 1(a0,d2.w), d1
CODE_C160DD:
	STWB	d1, $3B(a5), $3C(a5)
	rts
