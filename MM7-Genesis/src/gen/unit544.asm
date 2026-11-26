; ---------------------------------------------------------------------------
; unit544: Bank $C2 enemy/boss routines (CODE_C24DF3..CODE_C25046).
; D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C24DF3: offscreen check + despawn parent and 2 child objects ------
CODE_C24DF3:
	; REP #$20
	LDW	$08(a5), d0
	LDW	(W+$1DC8).w, d3
	sub.w	d3, d0				; SEC : SBC $1DC8
	addi.w	#$0040, d0			; CLC : ADC #$0040
	cmpi.w	#$0160, d0
	blo.s	CODE_C24E1C			; BCC
	move.l	a5, -(sp)			; PHD
	moveq	#0, d0
	LDW	$32(a5), d0			; LDA $32 : PHA : PLD
	lea	(W).w, a5
	adda.l	d0, a5
	jsr	CODE_C108DE
	movea.l	(sp)+, a5			; PLD
	move.l	a5, -(sp)			; PHD
	moveq	#0, d0
	LDW	$34(a5), d0			; LDA $34 : PHA : PLD
	lea	(W).w, a5
	adda.l	d0, a5
	jsr	CODE_C108DE
	movea.l	(sp)+, a5			; PLD
	jsr	CODE_C108DE
CODE_C24E1C:
	rts

; -- CODE_C24E1D ------------------------------------------------------------
CODE_C24E1D:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C24E22_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C24E22_68k:
	dc.l	CODE_C24E28
	dc.l	CODE_C24E7D
	dc.l	CODE_C2516A

; -- CODE_C24E28 ------------------------------------------------------------
CODE_C24E28:
	jsr	CODE_C3024A
	move.b	(WRAM7E+($FE36-$8000)).l, d0	; LDA $7EFE36
	move.b	d0, $32(a5)
	clr.b	$39(a5)
	move.b	$0B(a5), d0
	andi.b	#$03, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80AD69).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $3A(a5)
	clr.b	$3B(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	; REP #$20
	clr.w	$1A(a5)				; STZ $1A
	move.w	#$AD5D, d0			; LDA #DATA_80AD5D
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	LDWB	$05(a5), $06(a5), d0		; LDA $05 (odd)
	STW	d0, $36(a5)			; STA $36 (even)
	clr.w	$3C(a5)				; STZ $3C (even)
	clr.w	$02(a5)				; STZ $02 (even)
	clr.w	$34(a5)				; STZ $34 (even)
	clr.b	$3D(a5)				; STZ $3D (odd)
	clr.b	$3E(a5)
	clr.b	$33(a5)				; STZ $33 (odd)
	clr.b	$34(a5)
	; REP #$10 : LDX #$0C00 : LDA $05 : CMP $0005,x : SEP #$30 : BPL
	moveq	#0, d1				; X8 high byte = 0 (X=$0C00 -> $00 after SEP #$30)
	andi.w	#$00FF, d2
	LDWB	$05(a5), $06(a5), d0
	LDWB	(W+$0C05).w, (W+$0C06).w, d3
	cmp.w	d3, d0
	bpl.s	CODE_C24E73
	move.b	#$01, d0
	move.b	d0, $34(a5)
	ori.b	#$40, $14(a5)			; LDA #$40 : TSB $14
CODE_C24E73:
	jsr	CODE_C2539C
	jsr	CODE_C253AB
	jsr	CODE_C250DD
	rts

; -- CODE_C24E7D ------------------------------------------------------------
CODE_C24E7D:
	; REP #$20
	moveq	#0, d0
	move.b	$02(a5), d0			; LDA $02 : AND #$00FF
	cmpi.w	#$0002, d0
	beq.s	CODE_C24E9A
	LDW	(W+$00D2).w, d0
	andi.w	#$0001, d0
	bne.s	CODE_C24E9A
	move.w	#$AD61, d0			; LDA #DATA_80AD61
	STWB	d0, $23(a5), $24(a5)
	moveq	#$02, d1			; LDX #$02
	bra.s	CODE_C24EA1

CODE_C24E9A:
	move.w	#$AD5D, d0			; LDA #DATA_80AD5D
	STWB	d0, $23(a5), $24(a5)
	moveq	#$00, d1			; LDX #$00
CODE_C24EA1:
	move.b	d1, $30(a5)			; STX $30 (X8)
	; SEP #$20
	move.b	$32(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	move.b	$02(a5), d0
	cmpi.b	#$10, d0
	bpl.s	CODE_C24EE9
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C24EEE_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C3054F
	jsr	CODE_C30450
	beq.s	CODE_C24ED8
	bcs.s	CODE_C24ED8
	bpl.s	CODE_C24ED4
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$33(a5)
	jsr	CODE_C10165
	move.b	#$02, d0
	jsr	CODE_C107BF
	bra.s	CODE_C24EE4

CODE_C24ED4:
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
CODE_C24ED8:
	jsr	CODE_C03C72
	tst.b	$0E(a5)
	bne.s	CODE_C24EE8
	jsr	CODE_C108DE
CODE_C24EE4:
	ori.b	#$80, $35(a5)			; LDA #$80 : TSB $35
CODE_C24EE8:
	rts

CODE_C24EE9:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C24EEE_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C24EEE_68k:
	dc.l	CODE_C24F02
	dc.l	CODE_C24F13
	dc.l	CODE_C24F28
	dc.l	CODE_C24F39
	dc.l	CODE_C24F4E
	dc.l	CODE_C24F96
	dc.l	CODE_C24FC8
	dc.l	CODE_C25197
	dc.l	CODE_C25198
	dc.l	CODE_C2529C

; -- CODE_C24F02 ------------------------------------------------------------
CODE_C24F02:
	move.b	$35(a5), d0
	cmpi.b	#$03, d0
	bne.s	CODE_C24F12
	clr.b	$35(a5)
	move.b	#$04, d0
	move.b	d0, $33(a5)
	move.b	#$02, d0
	move.b	d0, $02(a5)
CODE_C24F12:
	rts

; -- CODE_C24F13 ------------------------------------------------------------
CODE_C24F13:
	subq.b	#1, $33(a5)
	bne.s	CODE_C24F27
	eori.b	#$01, $34(a5)
	eori.b	#$40, $14(a5)
	move.b	#$04, d0
	move.b	d0, $02(a5)
CODE_C24F27:
	rts

; -- CODE_C24F28 ------------------------------------------------------------
CODE_C24F28:
	move.b	$35(a5), d0
	cmpi.b	#$03, d0
	bne.s	CODE_C24F38
	clr.b	$35(a5)
	move.b	#$2C, d0
	move.b	d0, $33(a5)
	move.b	#$06, d0
	move.b	d0, $02(a5)
CODE_C24F38:
	rts

; -- CODE_C24F39 ------------------------------------------------------------
CODE_C24F39:
	subq.b	#1, $33(a5)
	bne.s	CODE_C24F4D
	tst.b	$1A(a5)
	beq.s	CODE_C24F46
	jsr	CODE_C250C5
	bra.s	CODE_C24F49

CODE_C24F46:
	jsr	CODE_C250D2
CODE_C24F49:
	jsr	CODE_C03C17
CODE_C24F4D:
	rts

; -- CODE_C24F4E ------------------------------------------------------------
CODE_C24F4E:
	move.b	$13(a5), d0
	cmpi.b	#$06, d0
	bne.s	CODE_C24F5C
	move.b	#$08, d0
	moveq	#$01, d1			; LDX #$01
	jsr	CODE_C0265B
CODE_C24F5C:
	tst.b	$17(a5)
	bpl.s	CODE_C24F65
	move.b	$16(a5), d0
	subq.b	#1, d0
	beq.s	CODE_C24F78
CODE_C24F65:
	move.b	$13(a5), d0
	cmp.b	$38(a5), d0
	beq.s	CODE_C24F91
	move.b	d0, $38(a5)
	jsr	CODE_C25047
	move.b	#$31, d0
	jsr	CODE_C03205
	bra.s	CODE_C24F91

CODE_C24F78:
	jsr	CODE_C25072
	bne.s	CODE_C24F82
	jsr	CODE_C250DD
	bra.s	CODE_C24F91

CODE_C24F82:
	jsr	CODE_C2509C
	tst.b	$1A(a5)
	beq.s	CODE_C24F8E
	jsr	CODE_C250D2
	bra.s	CODE_C24F91

CODE_C24F8E:
	jsr	CODE_C250C5
CODE_C24F91:
	jsr	CODE_C03C17
	rts

; -- CODE_C24F96 ------------------------------------------------------------
CODE_C24F96:
	move.b	$13(a5), d0
	cmpi.b	#$08, d0
	bne.s	CODE_C24FA4
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C24FA4
	jsr	CODE_C250F0
CODE_C24FA4:
	tst.b	$17(a5)
	bpl.s	CODE_C24FC3
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C24FC3
	addq.b	#1, $39(a5)
	move.b	$39(a5), d0
	cmpi.b	#$02, d0
	bmi.s	CODE_C24FC3
	clr.b	$39(a5)
	tst.b	$1A(a5)
	beq.s	CODE_C24FC0
	jsr	CODE_C2508B
	bra.s	CODE_C24FC3

CODE_C24FC0:
	jsr	CODE_C250DD
CODE_C24FC3:
	jsr	CODE_C03C17
	rts

; -- CODE_C24FC8 ------------------------------------------------------------
CODE_C24FC8:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C24FD2_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	rts

DATA_C24FD2_68k:
	dc.l	CODE_C24FDA
	dc.l	CODE_C24FF5
	dc.l	CODE_C25012
	dc.l	CODE_C25031

; -- CODE_C24FDA ------------------------------------------------------------
CODE_C24FDA:
	tst.b	$39(a5)
	bne.s	CODE_C24FE1
	jsr	CODE_C2512B
CODE_C24FE1:
	tst.b	$17(a5)
	bpl.s	CODE_C24FF4
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C24FF4
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$0B, d0
	jsr	CODE_C03C3C
CODE_C24FF4:
	rts

; -- CODE_C24FF5 ------------------------------------------------------------
CODE_C24FF5:
	move.b	$39(a5), d0
	cmpi.b	#$01, d0
	bne.s	CODE_C24FFE
	jsr	CODE_C2512B
CODE_C24FFE:
	tst.b	$17(a5)
	bpl.s	CODE_C25011
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C25011
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$0D, d0
	jsr	CODE_C03C3C
CODE_C25011:
	rts

; -- CODE_C25012 ------------------------------------------------------------
CODE_C25012:
	move.b	$39(a5), d0
	cmpi.b	#$02, d0
	bne.s	CODE_C2501B
	jsr	CODE_C2512B
CODE_C2501B:
	tst.b	$17(a5)
	bpl.s	CODE_C25030
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C25030
	move.b	#$06, d0
	move.b	d0, $03(a5)
	clr.b	$39(a5)
	move.b	#$0E, d0
	jsr	CODE_C03C3C
CODE_C25030:
	rts

; -- CODE_C25031 ------------------------------------------------------------
CODE_C25031:
	tst.b	$17(a5)
	bpl.s	CODE_C25046
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C25046
	tst.b	$1A(a5)
	bne.s	CODE_C25043
	jsr	CODE_C2508B
	bra.s	CODE_C25046

CODE_C25043:
	jsr	CODE_C250DD
CODE_C25046:
	rts
