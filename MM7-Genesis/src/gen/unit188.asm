; ---------------------------------------------------------------------------
; unit188: Object routines in bank $C2 (CODE_C26DDA..CODE_C2701A).
; D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C26DDA ------------------------------------------------------------
CODE_C26DDA:
	move.b	$3D(a5), d0
	beq	CODE_C26DE8
	clr.b	$3D(a5)
	move.b	(W+$0C67).w, d0
	eori.b	#$40, d0
	move.b	d0, (W+$0C67).w
CODE_C26DE8:
	move.b	$17(a5), d0
	bpl	CODE_C26DF5
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne	CODE_C26DF5
	move.b	#$08, d0
	move.b	d0, $02(a5)
CODE_C26DF5:
	rts

; -- CODE_C26DF6 ------------------------------------------------------------
CODE_C26DF6:
	jsr	CODE_C10301
	move.b	$25(a5), d0
	move.b	d0, d3
	andi.b	#$0C, d3			; BIT #$0C (preserves A)
	bne	CODE_C26E3D
	btst	#0, d0				; BIT #$01
	beq	CODE_C26E4F
	move.b	$34(a5), d0
	bpl	CODE_C26E08
CODE_C26E08:
	move.b	#$01, d0
	move.b	d0, $39(a5)
	move.b	#$0F, d0
	moveq	#0, d1
	move.b	$34(a5), d1			; LDX $34
	bmi	CODE_C26E14
	move.b	#$00, d0
CODE_C26E14:
	jsr	CODE_C03C3C
	move.b	#$61, d0
	jsr	CODE_C031DA
	move.b	$34(a5), d0
	bmi	CODE_C26E2D
	move.b	#$06, d0
	move.b	d0, (W+$0002).w
	move.b	d0, (W+$0000).w
	bsr	CODE_C26E50
CODE_C26E2D:
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	clr.b	$18(a5)
	clr.b	$19(a5)
	move.b	#$06, d0
	bra	CODE_C26E4D

CODE_C26E3D:
	clr.b	$18(a5)
	clr.b	$19(a5)
	bra	CODE_C26E47

CODE_C26E43:
	clr.b	$1A(a5)
	clr.b	$1B(a5)
CODE_C26E47:
	move.b	#$10, d0
	move.b	d0, $1C(a5)
	move.b	#$04, d0
CODE_C26E4D:
	move.b	d0, $02(a5)
CODE_C26E4F:
	rts

; -- CODE_C26E50 ------------------------------------------------------------
CODE_C26E50:
	jsr	CODE_C10893			; returns X16 in d1.w, Z=0 if found
	bne	CODE_C26E95
	lea	(W).w, a0
	move.b	#$25, d0
	move.b	d0, $000A(a0,d1.w)
	move.b	d0, (a0,d1.w)
	move.b	$14(a5), d0
	andi.b	#$60, d0
	move.b	d0, $0014(a0,d1.w)
	move.b	$15(a5), d0
	move.b	d0, $0015(a0,d1.w)
	move.b	#$00, d0
	move.b	d0, $0034(a0,d1.w)
	move.b	$12(a5), d0
	move.b	d0, $0012(a0,d1.w)
	move.b	(W+$0002).w, d0
	move.b	d0, $000B(a0,d1.w)
	move.b	(W+$0000).w, d0
	move.b	d0, $000F(a0,d1.w)
	LDW	$08(a5), d0			; REP #$21 : LDA $08
	move.b	d0, $0008(a0,d1.w)		; STA.w $0008,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $0009(a0,d1.w)
	ror.w	#8, d0
	LDWB	$05(a5), $06(a5), d0		; LDA $05
	move.b	d0, $0005(a0,d1.w)		; STA.w $0005,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $0006(a0,d1.w)
	ror.w	#8, d0
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $0037(a0,d1.w)		; STA.w $0037,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $0038(a0,d1.w)
	ror.w	#8, d0
	LDW	$0C(a5), d0			; LDA $0C
	move.b	d0, $000C(a0,d1.w)		; STA.w $000C,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $000D(a0,d1.w)
	ror.w	#8, d0
CODE_C26E95:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C26E98 ------------------------------------------------------------
CODE_C26E98:
	LDW	$1A(a5), d1			; REP #$10 : LDX $1A (even)
	move.b	$32(a5), d0
	beq	CODE_C26EA7
	LDW	(W+$0000).w, d3			; CPX $0000
	cmp.w	d3, d1
	bne	CODE_C26EBC
	bra	CODE_C26EAC

CODE_C26EA7:
	LDW	(W+$0002).w, d3			; CPX $0002
	cmp.w	d3, d1
	bne	CODE_C26EBC
CODE_C26EAC:
	LDW	(W+$0000).w, d1			; LDX $0000
	move.b	$32(a5), d0
	eori.b	#$01, d0
	move.b	d0, $32(a5)
	beq	CODE_C26EBA
	LDW	(W+$0002).w, d1			; LDX $0002
CODE_C26EBA:
	STW	d1, $1A(a5)			; STX $1A (even)
CODE_C26EBC:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

; -- CODE_C26EBF ------------------------------------------------------------
CODE_C26EBF:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C26EDD_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	move.b	$02(a5), d0
	cmpi.b	#$08, d0
	beq	CODE_C26ED8
	jsr	CODE_C100F0
	bcc	CODE_C26EDC
CODE_C26ED8:
	jsr	CODE_C108EF
CODE_C26EDC:
	rts

DATA_C26EDD_68k:
	dc.l	CODE_C26EE1
	dc.l	CODE_C26F39

; -- CODE_C26EE1 ------------------------------------------------------------
CODE_C26EE1:
	move.b	(WRAM7E+$7E0F).l, d0		; LDA.l $7EFE0F
	move.b	d0, $35(a5)
	or.b	$14(a5), d0
	move.b	d0, $14(a5)
	move.b	(WRAM7E+$7D0F).l, d0		; LDA.l $7EFD0F
	move.b	d0, $15(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	#$0B, d0
	move.b	d0, $12(a5)
	clr.b	$2F(a5)
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$04, d0
	move.b	d0, $2E(a5)
	move.b	#$02, d0
	move.b	d0, $30(a5)
	move.b	$39(a5), d0
	lsl.b	#1, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX (X8)
	move.w	#$AE8C, d0			; REP #$20 : LDA #DATA_80AE8C
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	lea	(DATA_80AE9D).l, a0
	move.b	1(a0,d1.w), d0			; LDA.w DATA_80AE9D,x (16-bit LE)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, $1A(a5)			; STA $1A (even)
	lea	(DATA_80AEA7).l, a0
	move.b	1(a0,d1.w), d0			; LDA.w DATA_80AEA7,x (16-bit LE)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	btst	#6, $14(a5)			; BIT $14 : BVS
	bne	CODE_C26F28
	neg.w	d0				; EOR #$FFFF : INC
CODE_C26F28:
	STW	d0, $18(a5)			; STA $18 (even)
	move.b	#$08, d0			; SEP #$20 : LDA #$08
	move.b	d0, $1C(a5)
	move.b	#$20, d0
	move.b	d0, $3A(a5)
	move.b	#$FF, d0
	move.b	d0, $33(a5)
	rts

; -- CODE_C26F39 ------------------------------------------------------------
CODE_C26F39:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C26F9C_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$35(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	jsr	CODE_C30450
	beq	CODE_C26F57
	bpl	CODE_C26F53
	move.b	#$61, d0
	jsr	CODE_C031DA
	bra.w	CODE_C2700F

CODE_C26F53:
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
CODE_C26F57:
	move.b	$02(a5), d0
	cmpi.b	#$06, d0
	beq	CODE_C26F9B
	move.b	(W+$0C2E).w, d0
	beq	CODE_C26F9B
	move.w	#$0C00, d1			; REP #$10 : LDX #$0C00
	jsr	CODE_C30371
	move	sr, d7				; preserve carry across SEP #$10
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move	d7, ccr
	bcc	CODE_C26F9B
	move.b	$14(a5), d0
	move.b	d0, $27(a5)
	move.b	$02(a5), d0
	cmpi.b	#$02, d0
	beq	CODE_C26F87
	cmpi.b	#$08, d0
	beq	CODE_C26F87
	btst	#6, $17(a5)			; BIT $17 : BVS
	bne	CODE_C26F87
	move.b	#$03, d0
	jsr	CODE_C03C3C
CODE_C26F87:
	jsr	CODE_C30163
	move	sr, d7				; preserve carry from CODE_C30163
	move.b	$27(a5), d0
	move.b	d0, $14(a5)
	moveq	#0, d1				; LDX #$00
	move.w	#$00FC, d2			; LDY #$FC
	move	d7, ccr
	bcs	CODE_C26F97
	moveq	#4, d2				; LDY #$04
CODE_C26F97:
	jsr	CODE_C30D9E
CODE_C26F9B:
	rts

DATA_C26F9C_68k:
	dc.l	CODE_C26FA4
	dc.l	CODE_C26FDB
	dc.l	CODE_C26FE9
	dc.l	CODE_C26FDB

; -- CODE_C26FA4 ------------------------------------------------------------
CODE_C26FA4:
	jsr	CODE_C102A9
	move.b	$17(a5), d0
	bpl	CODE_C26FBD
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne	CODE_C26FDA
	move.b	$17(a5), d0
	andi.b	#$01, d0
	bne	CODE_C26FBD
	move.b	#$02, d0
	jsr	CODE_C03C3C
CODE_C26FBD:
	subq.b	#1, $3A(a5)			; DEC $3A
	bne	CODE_C26FDA
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.w	#$0080, d0			; REP #$20 : LDA #$0080
	STW	d0, $1A(a5)			; STA $1A (even)
	btst	#6, $14(a5)			; BIT $14 : BVS
	bne	CODE_C26FD6
	move.w	#$FF80, d0
CODE_C26FD6:
	STW	d0, $18(a5)			; STA $18 (even)
CODE_C26FDA:
	rts					; SEP #$20 : RTS

; -- CODE_C26FDB ------------------------------------------------------------
CODE_C26FDB:
	move.b	$17(a5), d0
	bpl	CODE_C26FE8
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne	CODE_C26FE8
	moveq	#$08, d1			; LDX #$08
	move.b	d1, $02(a5)			; STX $02
CODE_C26FE8:
	rts

; -- CODE_C26FE9 ------------------------------------------------------------
CODE_C26FE9:
	move.w	#$0080, d0			; REP #$20 : LDA #$0080
	STW	d0, (W+$0000).w
	move.w	#$FF80, d0
	STW	d0, (W+$0002).w
	bsr.w	CODE_C26E98			; SEP #$20 : JSL CODE_C26E98
	move.b	$32(a5), d0
	beq	CODE_C27007
	jsr	CODE_C102BD
	bra	CODE_C2700B

CODE_C27007:
	jsr	CODE_C102A9
CODE_C2700B:
	subq.b	#1, $33(a5)			; DEC $33
	bne	CODE_C27019
CODE_C2700F:
	move.b	#$06, d0
	move.b	d0, $02(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
CODE_C27019:
	rts

; -- CODE_C2701A ------------------------------------------------------------
CODE_C2701A:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2708C_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	andi.b	#$0F, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX (X8)
	lea	(DATA_80AEB9).l, a0
	move.b	1(a0,d1.w), d0			; REP #$20 : LDA.w DATA_80AEB9,x (16-bit LE)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	move.b	(W+$0C2E).w, d0			; SEP #$20 : LDA $0C2E
	bne	CODE_C2701A_c1
	jmp	CODE_C27066
CODE_C2701A_c1:
	move.b	$36(a5), d0
	bne	CODE_C2701A_c2
	jmp	CODE_C2704B
CODE_C2701A_c2:
	move.b	(W+$0C25).w, d0
	btst	#0, d0				; BIT #$01
	bne	CODE_C2701A_c3
	jmp	CODE_C27047
CODE_C2701A_c3:
	move.w	#$0080, d1			; LDX #$80
	move.b	d1, $36(a5)			; STX $36
	jmp	CODE_C27075

DATA_C2708C_68k:
	dc.l	CODE_C27094
	dc.l	CODE_C270BB
	dc.l	CODE_C2713D
	dc.l	CODE_C270BB
