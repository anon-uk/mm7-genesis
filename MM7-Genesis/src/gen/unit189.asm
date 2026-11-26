; ---------------------------------------------------------------------------
; unit189: Object routines in bank $C2 (CODE_C27047..CODE_C2726D).
; D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C27047 ------------------------------------------------------------
CODE_C27047:
	move.b	$36(a5), d0
	bmi	CODE_C27075
CODE_C2704B:
	clr.b	$36(a5)
	jsr	CODE_C10A7E
	bcc	CODE_C27066
	move.b	#$01, d0
	move.b	d0, $36(a5)
	LDWB	$23(a5), $24(a5), d0		; REP #$20 : LDA $23
	cmpi.w	#$AEE0, d0			; CMP #DATA_80AEE0 : SEP #$20
	bne	CODE_C27073
	moveq	#1, d1				; LDX #$01
	bra	CODE_C27075

CODE_C27066:
	moveq	#2, d1				; LDX #$02
	LDWB	$23(a5), $24(a5), d0		; REP #$20 : LDA $23
	cmpi.w	#$AEE9, d0			; CMP #DATA_80AEE9 : SEP #$20
	beq	CODE_C27075
CODE_C27073:
	moveq	#3, d1				; LDX #$03
CODE_C27075:
	move.b	d1, $34(a5)			; STX $34
	jsr	CODE_C03C9E
	move.b	$01(a5), d0
	cmpi.b	#$08, d0
	beq	CODE_C27087
	jsr	CODE_C100F0
	bcc	CODE_C2708B
CODE_C27087:
	jsr	CODE_C108EF
CODE_C2708B:
	rts

; -- CODE_C27094 ------------------------------------------------------------
CODE_C27094:
	move.b	(WRAM7E+$7E0F).l, d0		; LDA.l $7EFE0F
	or.b	$14(a5), d0
	move.b	d0, $14(a5)
	move.b	(WRAM7E+$7D0F).l, d0		; LDA.l $7EFD0F
	move.b	d0, $15(a5)
	move.b	#$0B, d0
	move.b	d0, $12(a5)
	move.b	d0, $29(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	#$05, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $01(a5)
	clr.b	$34(a5)
	clr.b	$36(a5)
	rts

; -- CODE_C270BB ------------------------------------------------------------
CODE_C270BB:
	move.b	$01(a5), d0
	cmpi.b	#$06, d0
	beq	CODE_C270EE
	move.b	$34(a5), d0
	bmi	CODE_C270EA
	cmpi.b	#$03, d0
	beq	CODE_C270EA
	cmpi.b	#$01, d0
	beq	CODE_C270D5
	move.b	#$06, d0
	jsr	CODE_C03C3C
	bra	CODE_C27107

CODE_C270D5:
	LDW	(W+$0C08).w, d0			; REP #$21 : LDA $0C08
	addi.w	#$0007, d0			; ADC #$0007 (C=0 from REP #$21)
	STW	d0, (W+$0C08).w			; STA $0C08
	move.b	#$07, d0			; SEP #$20 : LDA #$07
	jsr	CODE_C03C3C
	bra	CODE_C27107

CODE_C270EA:
	btst	#6, $17(a5)			; BIT $17 : BVS
	bne	CODE_C270F2
CODE_C270EE:
	move.b	$17(a5), d0
	bpl	CODE_C2713C
CODE_C270F2:
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne	CODE_C2713C
	btst	#6, $17(a5)			; BIT $17 : BVC
	beq	CODE_C27107
	LDW	$08(a5), d0			; REP #$21 : LDA $08
	addi.w	#$FFF8, d0			; ADC #$FFF8
	STW	d0, $08(a5)			; STA $08
	rts					; SEP #$20 : RTS

CODE_C27107:
	move.b	$01(a5), d0
	cmpi.b	#$06, d0
	bne	CODE_C27112
	move.b	#$08, d0
	move.b	d0, $01(a5)
	rts

CODE_C27112:
	LDWB	$23(a5), $24(a5), d0		; REP #$20 : LDA $23
	cmpi.w	#$AEE0, d0			; CMP #DATA_80AEE0 : SEP #$20
	beq	CODE_C27121
	move.b	#$07, d0
	bra	CODE_C27123

CODE_C27121:
	move.b	#$06, d0
CODE_C27123:
	jsr	CODE_C03C3C
	move.w	#$0020, d0			; REP #$20 : LDA #$0020
	STW	d0, $1A(a5)			; STA $1A (even)
	clr.w	$18(a5)				; STZ $18
	clr.b	$1D(a5)				; STZ $1D (odd, 16-bit)
	clr.b	$1E(a5)
	move.b	#$20, d0			; SEP #$20 : LDA #$20
	move.b	d0, $1C(a5)
	move.b	#$04, d0
	move.b	d0, $01(a5)
CODE_C2713C:
	rts

; -- CODE_C2713D ------------------------------------------------------------
CODE_C2713D:
	move.b	$34(a5), d0
	bmi	CODE_C27164
	cmpi.b	#$03, d0
	beq	CODE_C27164
	cmpi.b	#$01, d0
	beq	CODE_C27151
	move.b	#$06, d0
	jsr	CODE_C03C3C
	bra	CODE_C27164

CODE_C27151:
	LDW	(W+$0C08).w, d0			; REP #$21 : LDA $0C08
	addi.w	#$0007, d0			; ADC #$0007
	STW	d0, (W+$0C08).w
	move.b	#$07, d0			; SEP #$20 : LDA #$07
	jsr	CODE_C03C3C
CODE_C27164:
	move.b	$17(a5), d0
	andi.b	#$0F, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX (X8)
	lea	(DATA_80AEB9).l, a0
	move.b	1(a0,d1.w), d0			; REP #$20 : LDA.w DATA_80AEB9,x (16-bit LE)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	jsr	CODE_C102BD			; SEP #$20 : JSL CODE_C102BD
	move.b	#$F1, d0
	move.b	d0, $28(a5)
	move.b	#$00, d0
	jsr	CODE_C106AD
	tst.b	d0				; CMP #$00 : BEQ
	beq	CODE_C27195
	move.b	#$04, d0
	jsr	CODE_C03C3C
	move.b	#$61, d0
	jsr	CODE_C031DA
	move.b	#$06, d0
	move.b	d0, $01(a5)
	rts

CODE_C27195:
	LDW	$1A(a5), d0			; REP #$20 : LDA $1A
	cmpi.w	#$0200, d0
	blo	CODE_C271A3			; BCC
	move.w	#$0200, d0
	STW	d0, $1A(a5)
CODE_C271A3:
	rts					; SEP #$20 : RTS

; -- CODE_C271A6 ------------------------------------------------------------
CODE_C271A6:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C271D6_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$01(a5), d0
	cmpi.b	#$06, d0
	beq	CODE_C271BF
	cmpi.b	#$08, d0
	beq	CODE_C271D1
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	bra	CODE_C271CB

CODE_C271BF:
	move.b	$32(a5), d0
	cmpi.b	#$10, d0
	bne	CODE_C271D5
	jsr	CODE_C10165
	bra	CODE_C271D5

CODE_C271CB:
	jsr	CODE_C100F0
	bcc	CODE_C271D5
CODE_C271D1:
	jsr	CODE_C108EF
CODE_C271D5:
	rts

DATA_C271D6_68k:
	dc.l	CODE_C271DE
	dc.l	CODE_C2721C
	dc.l	CODE_C27238
	dc.l	CODE_C27260

; -- CODE_C271DE ------------------------------------------------------------
CODE_C271DE:
	move.b	(WRAM7E+$7E0F).l, d0		; LDA.l $7EFE0F
	or.b	$14(a5), d0
	move.b	d0, $14(a5)
	move.b	(WRAM7E+$7D0F).l, d0		; LDA.l $7EFD0F
	move.b	d0, $15(a5)
	move.b	#$0B, d0
	move.b	d0, $12(a5)
	move.b	#$09, d0
	jsr	CODE_C03C3C
	moveq	#0, d1				; REP #$20 : LDX $34 (X8)
	move.b	$34(a5), d1
	bne	CODE_C27200
	clr.w	$18(a5)				; STZ $18 (A16)
	clr.w	$1A(a5)				; STZ $1A (A16)
CODE_C27200:
	move.w	#$AE90, d0			; LDA #DATA_80AE90
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	move.b	#$01, d0			; SEP #$20 : LDA #$01
	move.b	d0, $2E(a5)
	move.b	d0, $2F(a5)
	move.b	d0, $29(a5)
	move.b	#$04, d0
	move.b	d0, $31(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	#$02, d0
	move.b	d0, $01(a5)
	rts

; -- CODE_C2721C ------------------------------------------------------------
CODE_C2721C:
	bsr	CODE_C2726D
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02
	beq	CODE_C27237
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$14, d0
	move.b	d0, $32(a5)
	move.b	#$01, d0
	move.b	d0, $33(a5)
	move.b	#$12, d0
	jsr	CODE_C03C3C
CODE_C27237:
	rts

; -- CODE_C27238 ------------------------------------------------------------
CODE_C27238:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C2725F
	subq.b	#1, $33(a5)			; DEC $33
	bpl	CODE_C27251
	move.b	#$06, d0
	move.b	d0, $01(a5)
	move.b	#$10, d0
	move.b	d0, $32(a5)
	move.b	#$F2, d0			; LDA #DATA_80AEF2
	move.b	d0, $23(a5)
	move.b	#$AE, d0			; LDA #DATA_80AEF2>>8
	move.b	d0, $24(a5)
	rts

CODE_C27251:
	moveq	#0, d1
	move.b	$33(a5), d1			; LDX $33
	lea	(DATA_80AE9B).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $32(a5)
	lea	(DATA_80AE99).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
CODE_C2725F:
	rts

; -- CODE_C2726D ------------------------------------------------------------
CODE_C2726D:
	LDW	$1A(a5), d0			; REP #$20 : LDA $1A
	cmpi.w	#$FB00, d0			; CMP #$FB00 : BPL
	bpl	CODE_C2727B
	move.w	#$FB00, d0
	STW	d0, $1A(a5)
CODE_C2727B:
	jsr	CODE_C102A9			; SEP #$20 : JSL CODE_C102A9
	move.b	$0B(a5), d0
	cmpi.b	#$08, d0
	beq	CODE_C2726D_eq8
	jmp	CODE_C2729C
CODE_C2726D_eq8:
	clr.b	$25(a5)
	move.b	#$08, d0
	move.b	d0, $28(a5)
	move.b	#$00, d0
	jsr	CODE_C106AD
	tst.b	d0				; CMP #$00 : BEQ
	bne	CODE_C2726D_nz
	jmp	CODE_C272BC
CODE_C2726D_nz:
	move.b	#$02, d0
	move.b	d0, $25(a5)
	rts
