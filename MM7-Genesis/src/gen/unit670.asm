; ---------------------------------------------------------------------------
; unit670: Bank $C3 object handlers (CODE_C31E0B..CODE_C33591, stub list c3a).
; D = current object (a5), DB = $80. Entry A8 X8 unless noted.
; INC/DEC/STZ/ASL on memory use the accumulator width (M flag), not the
; ".b/.w" address-mode suffix.
; ---------------------------------------------------------------------------

CODE_C31E0B:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JMP (DATA_C31E10,x)
	add.w	d3, d3
	lea	DATA_C31E10_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C31E10_68k:
	dc.l	CODE_C31E16
	dc.l	CODE_C31E65
	dc.l	CODE_C31EE7

CODE_C32083:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JMP (DATA_C32088,x)
	add.w	d3, d3
	lea	DATA_C32088_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C32088_68k:
	dc.l	CODE_C3208E
	dc.l	CODE_C320AB
	dc.l	CODE_C320B4

; -- CODE_C32116: player-like object main handler -----------------------------
CODE_C32116:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JSR (DATA_C322DE,x)
	add.w	d3, d3
	lea	DATA_C322DE_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C30C39
	move.b	$17(a5), d0
	andi.b	#$20, d0
	beq	CODE_C32134
	move.b	$16(a5), d0
	subq.b	#1, d0				; DEC
	bne	CODE_C32134
	move.b	#$6C, d0
	jsr	CODE_C031DA
CODE_C32134:
	move.b	$02(a5), d0
	cmpi.b	#$04, d0
	bne	CODE_C32168
	move.b	$03(a5), d0
	cmpi.b	#$10, d0			; CMP / BMI (N of A-M)
	bmi	CODE_C32168
	move.b	$0C(a5), d0
	lsr.b	#1, d0				; LSR
	moveq	#0, d1				; TAX
	move.b	d0, d1
	lea	(DATA_80B08B).l, a0
	move.b	(a0,d1.w), d0
	cmp.b	$13(a5), d0
	beq	CODE_C32159
	addq.b	#1, $0C(a5)			; INC $0C
	addq.b	#1, $0C(a5)
	move.b	$0C(a5), d0
	cmpi.b	#$0E, d0
	bne	CODE_C32159
	move.b	#$02, d0
	move.b	d0, $0C(a5)
CODE_C32159:
	; REP #$21 (A16, carry clear)
	moveq	#0, d1
	move.b	$0C(a5), d1			; LDX $0C (X8)
	lea	(DATA_80B076).l, a0
	LDW	(a0,d1.w), d0			; LDA DATA_80B076,x
	LDW	(W+$0C08).w, d3
	add.w	d3, d0				; ADC $0C08 (C=0)
	STW	d0, (W+$0C08).w
	; SEP #$20 (A8)
CODE_C32168:
	move.b	$14(a5), d0
	andi.b	#$F1, d0
	or.b	$35(a5), d0
	move.b	d0, $14(a5)
	move.b	#$09, d0
	move.b	d0, $30(a5)
	move.b	$17(a5), d0
	andi.b	#$10, d0
	beq	CODE_C32193
	clr.b	$30(a5)
	move.b	$14(a5), d0
	andi.b	#$F1, d0
	move.b	d0, (W+$0000).w
	moveq	#$0A, d1			; LDX #$0A
	move.b	$17(a5), d0
	andi.b	#$08, d0
	beq	CODE_C3218D
	moveq	#$0C, d1			; LDX #$0C
CODE_C3218D:
	move.b	d1, d0				; TXA
	or.b	(W+$0000).w, d0
	move.b	d0, $14(a5)
CODE_C32193:
	move.b	$17(a5), d0
	andi.b	#$07, d0
	add.b	d0, d0				; ASL
	moveq	#0, d1				; TAX
	move.b	d0, d1
	; REP #$20 (A16)
	lea	(DATA_80B02E).l, a0
	LDW	(a0,d1.w), d0			; LDA DATA_80B02E,x
	STWB	d0, $23(a5), $24(a5)
	; SEP #$20 (A8)
	move.b	$2E(a5), d0
	move.b	d0, $3C(a5)
	move.b	(W+$0C2E).w, d0
	bne	CODE_C321AE
	bra	CODE_C32253
CODE_C321AE:
	jsr	CODE_C30450
	bne	CODE_C321B7
	bra	CODE_C32253
CODE_C321B7:
	bpl	CODE_C321C9			; flags from CODE_C30450
	move.b	$3D(a5), d0
	beq	CODE_C321C0
	bra	CODE_C32253
CODE_C321C0:
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	jmp	CODE_C3290E
CODE_C321C9:
	move.b	$30(a5), d0
	bne	CODE_C321D0
	bra	CODE_C32253
CODE_C321D0:
	move.b	$3D(a5), d0
	bne	CODE_C32253
	move.b	$02(a5), d0
	cmpi.b	#$04, d0
	bne	CODE_C321E4
	move.b	$03(a5), d0
	cmpi.b	#$0E, d0
	beq	CODE_C321E4
	cmpi.b	#$04, d0
	bpl	CODE_C3222C			; N of A-4
CODE_C321E4:
	move.b	(W+$0BDE).w, d0
	cmpi.b	#$0A, d0
	beq	CODE_C321FB
	cmpi.b	#$0F, d0
	beq	CODE_C321F3
	cmpi.b	#$08, d0
	bne	CODE_C3222C
CODE_C321F3:
	move.b	#$01, d0
	move.b	d0, $3B(a5)
	move.b	d0, $0D(a5)
	bra	CODE_C32271
CODE_C321FB:
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	$25(a5)
	; REP #$10 (X16)
	LDWB	(W+$0BDF).w, (W+$0BE0).w, d1	; LDX $0BDF (odd)
	lea	(W).w, a0
	; REP #$20 (A16)
	move.w	#$0300, d0
	STW	d0, $1A(a5)
	btst	#6, $14(a0,d1.w)		; BIT $0014,x : V = bit 6
	bne	CODE_C321FB_v
	move.w	#$FE00, d0
	bra	CODE_C3221A
CODE_C321FB_v:
	move.w	#$0200, d0
CODE_C3221A:
	STW	d0, $18(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	d0, $29(a5)
	clr.b	$3B(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
CODE_C3222C:
	move.b	(W+$0BDE).w, d0
	cmpi.b	#$08, d0
	beq	CODE_C32237
	cmpi.b	#$0F, d0
	bne	CODE_C3223B
CODE_C32237:
	clr.b	$3D(a5)
	bra	CODE_C32253
CODE_C3223B:
	move.b	$3D(a5), d0
	bne	CODE_C32253
	move.b	#$3C, d0
	move.b	d0, $3D(a5)
	move.b	$30(a5), d0
	beq	CODE_C32271
	move.b	#$19, d0
	jsr	CODE_C031DA
	move.b	#$0E, d0
	move.b	d0, d3				; TRB $14
	not.b	d3
	and.b	d3, $14(a5)
	bra	CODE_C32271
CODE_C32253:
	move.b	$3D(a5), d0
	beq	CODE_C32271
	move.b	$3C(a5), d0
	move.b	d0, $2E(a5)
	move.b	$3D(a5), d0
	andi.b	#$01, d0
	bne	CODE_C32267
	move.b	$35(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	bra	CODE_C3226F
CODE_C32267:
	move.b	$30(a5), d0
	beq	CODE_C3226F
	move.b	#$0E, d0
	move.b	d0, d3				; TRB $14
	not.b	d3
	and.b	d3, $14(a5)
CODE_C3226F:
	subq.b	#1, $3D(a5)			; DEC $3D
CODE_C32271:
	move.b	$02(a5), d0
	cmpi.b	#$06, d0
	beq	CODE_C3227D
	cmpi.b	#$0C, d0
	bne	CODE_C32285
	bra	CODE_C32281
CODE_C3227D:
	move.b	$0D(a5), d0
	beq	CODE_C32299
CODE_C32281:
	move.b	$3F(a5), d0
	bne	CODE_C32299
CODE_C32285:
	move.b	$3B(a5), d0
	beq	CODE_C32299
	move.b	#$0C, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	$0D(a5)
	clr.w	$1A(a5)				; REP #$20 : STZ $1A : STZ $18
	clr.w	$18(a5)
	; SEP #$20
CODE_C32299:
	move.b	$02(a5), d0
	cmpi.b	#$04, d0
	bne	CODE_C322C4
	move.b	$03(a5), d0
	cmpi.b	#$0A, d0
	bne	CODE_C322BE
	tst.b	$37(a5)				; BIT $37 / BMI
	bmi	CODE_C322BE
	move.b	(W+$0C2F).w, d0
	or.b	(W+$0BCA).w, d0
	bne	CODE_C322D5
	move.w	#$0C00, d1			; REP #$10 : LDX #$0C00
	jsr	CODE_C30371
	bcc	CODE_C322D5
	bra	CODE_C322CA
CODE_C322BE:
	move.b	$03(a5), d0
	cmpi.b	#$10, d0
	bpl	CODE_C322D5			; N of A-$10
CODE_C322C4:
	jsr	CODE_C3054F
	bra	CODE_C322D5
CODE_C322CA:
	jsr	CODE_C30BEC
	move.b	#$10, d0
	move.b	d0, $03(a5)
	jsr	CODE_C325C6
CODE_C322D5:
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

DATA_C322DE_68k:
	dc.l	CODE_C322EC
	dc.l	CODE_C32376
	dc.l	CODE_C32381
	dc.l	CODE_C32633
	dc.l	CODE_C32784
	dc.l	CODE_C3280B
	dc.l	CODE_C3284D

CODE_C3290E:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JMP (DATA_C32913,x)
	add.w	d3, d3
	lea	DATA_C32913_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C32913_68k:
	dc.l	CODE_C32917
	dc.l	CODE_C3293A

; -- CODE_C32EEB ---------------------------------------------------------------
CODE_C32EEB:
	; REP #$30 (A16 X16)
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; LDA $0C05 (odd)
	cmpi.w	#$10EF, d0
	blo	CODE_C32EF8
	LDW	(W+$00F2).w, d3			; INC $00F2 (16-bit)
	addq.w	#1, d3
	STW	d3, (W+$00F2).w
CODE_C32EF8:
	rts
CODE_C32EF9:
	move.b	#$0C, d0
	bra	CODE_C32EFF
CODE_C32EFD:
	move.b	#$0B, d0
CODE_C32EFF:
	jmp	CODE_C32F21
CODE_C32F02:
	jsr	CODE_C30971
	bra	CODE_C32F0C
CODE_C32F08:
	jsr	CODE_C3096A
CODE_C32F0C:
	addq.b	#1, (W+$00F1).w			; INC $00F1
	jsr	CODE_C1083B
	bne	CODE_C32F20
	lea	(W).w, a0
	addq.b	#1, 0(a0,d1.w)			; INC $0000,x
	move.b	#$1A, d0
	move.b	d0, $0A(a0,d1.w)
	addq.b	#1, (W+$00F2).w			; INC $00F2
CODE_C32F20:
	rts

CODE_C33060:
	jsr	CODE_C33064
	rts

; -- CODE_C332CE ---------------------------------------------------------------
CODE_C332CE:
	move.b	$02(a5), d0
	bne	CODE_C332DC
	move.b	#$02, d0
	move.b	d0, (W+$0BEF).w
CODE_C332D7:
	move.b	#$04, d0
	move.b	d0, $01(a5)
	rts
CODE_C332DC:
	move.b	$14(a5), d0
	eori.b	#$40, d0
	move.b	d0, $14(a5)
	bra	CODE_C332D7
CODE_C332E4:
	rts

CODE_C332F0:
	move.b	$16(a5), d0
	subq.b	#1, d0				; DEC
	bne	CODE_C33316
	tst.b	$17(a5)				; BIT $17 / BPL (V kept as bit 6)
	bpl	CODE_C3330E
	addq.b	#1, $02(a5)			; INC $02
	addq.b	#1, $02(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	; REP #$20 (A16)
	move.w	#$0800, d0
	STW	d0, $1A(a5)
	move.w	#$FF00, d0
	STW	d0, $18(a5)
	rts
CODE_C3330E:
	btst	#6, $17(a5)			; BVC (V = bit 6 of $17)
	beq	CODE_C33316
	move.b	#$45, d0
	jsr	CODE_C031DA
CODE_C33316:
	move.b	#$01, d0
	jmp	CODE_C33347

CODE_C3331B:
	; REP #$30 (A16 X16)
	jsr	CODE_C102A9
	LDW	$36(a5), d1			; LDX $36
	LDWB	$05(a5), $06(a5), d0
	lea	(W).w, a0
	move.b	$06(a0,d1.w), d3		; CMP $0005,x (odd)
	lsl.w	#8, d3
	move.b	$05(a0,d1.w), d3
	cmp.w	d3, d0
	bhs	CODE_C33331
	LDW	$02(a5), d3			; INC $02 : INC $02 (A16 => 16-bit)
	addq.w	#2, d3
	STW	d3, $02(a5)
	LDW	(W+$00F2).w, d3			; INC $00F2 (16-bit)
	addq.w	#1, d3
	STW	d3, (W+$00F2).w
CODE_C33331:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$03, d0
	jmp	CODE_C33347

CODE_C33338:
	move.b	(W+$0BEF).w, d0
	andi.b	#$20, d0
	beq	CODE_C33342
	jmp	CODE_C3312D
CODE_C33342:
	move.b	#$04, d0
	jmp	CODE_C33347

CODE_C3335F:
	jsr	CODE_C3024A
	clr.b	$02(a5)
	clr.b	$03(a5)
	move.b	$0B(a5), d0
	addq.b	#1, d0				; INC
	add.b	d0, d0				; ASL
	move.b	d0, $01(a5)
	moveq	#0, d1				; TAX
	move.b	d0, d1
	move.w	d1, d3				; JMP (DATA_C33357,x)
	add.w	d3, d3
	lea	DATA_C33357_c3a_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C33357_c3a_68k:
	dc.l	CODE_C3335F
	dc.l	CODE_C33371
	dc.l	CODE_C33450
	dc.l	CODE_C33591

CODE_C33371:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JSR (DATA_C33398,x)
	add.w	d3, d3
	lea	DATA_C33398_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C30450
	beq	CODE_C3338E
	bcs	CODE_C3338E
	bmi	CODE_C33388
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	bra	CODE_C3338E
CODE_C33388:
	move.b	#$06, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C3338E:
	move.b	$2E(a5), d0
	move.b	d0, (W+$0BEA).w
	jsr	CODE_C03CC4
	rts

DATA_C33398_68k:
	dc.l	CODE_C333A0
	dc.l	CODE_C333C9
	dc.l	CODE_C333CE
	dc.l	CODE_C333EA

CODE_C33450:
	move.b	$02(a5), d0
	cmpi.b	#$0A, d0
	bhs	CODE_C3345F
	move.b	(W+$0BEA).w, d0
	bne	CODE_C3345F
	move.b	#$0A, d0
	move.b	d0, $02(a5)
CODE_C3345F:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JSR (DATA_C33469,x)
	add.w	d3, d3
	lea	DATA_C33469_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03CC4
	rts

DATA_C33469_68k:
	dc.l	CODE_C3347B
	dc.l	CODE_C33497
	dc.l	CODE_C334A6
	dc.l	CODE_C334C1
	dc.l	CODE_C33511
	dc.l	CODE_C33526
	dc.l	CODE_C33535
	dc.l	CODE_C33557
	dc.l	CODE_C33577

CODE_C33591:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JSR (DATA_C335BC,x)
	add.w	d3, d3
	lea	DATA_C335BC_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	(W+$0BEA).w, d0
	beq	CODE_C335A9
	jsr	CODE_C3054F
	jsr	CODE_C30450
	beq	CODE_C335B7
	bcs	CODE_C335B7
	bpl	CODE_C335B7
CODE_C335A9:
	jsr	CODE_C10165
	move.b	#$01, d0
	jsr	CODE_C107BF
	jmp	CODE_C108EF
CODE_C335B7:
	jsr	CODE_C03C9E
	rts

DATA_C335BC_68k:
	dc.l	CODE_C335C6
	dc.l	CODE_C335F1
	dc.l	CODE_C335FE
	dc.l	CODE_C3361D
	dc.l	CODE_C3363A

CODE_C33E1D:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3				; JMP (DATA_C33E22,x)
	add.w	d3, d3
	lea	DATA_C33E22_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C33E22_68k:
	dc.l	CODE_C33E28
	dc.l	CODE_C33E9E
	dc.l	CODE_C34357

CODE_C34370:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3				; JMP (DATA_C34375,x)
	add.w	d3, d3
	lea	DATA_C34375_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C34375_68k:
	dc.l	CODE_C3437B
	dc.l	CODE_C3437B
	dc.l	CODE_C3453A
