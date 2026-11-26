; ---------------------------------------------------------------------------
; unit185: Mini-boss / multi-part enemy handlers and projectile spawners
; (CODE_C23F48..CODE_C241DC). D = object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C23F48..CODE_C23F61: tail of CODE_C23F14 --------------------------
CODE_C23F48:
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
CODE_C23F4C:
	jsr	CODE_C3054F
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc.s	CODE_C23F61
CODE_C23F5A:
	jsr	CODE_C24473
	jsr	CODE_C108EF
CODE_C23F61:
	rts

; -- CODE_C23F62: multi-part enemy main entry -------------------------------
CODE_C23F62:
	move.b	$32(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	tst.b	$0B(a5)				; BIT $0B : BPL
	bpl.s	CODE_C23F6D
	bra.w	CODE_C23FEE

CODE_C23F6D:
	btst	#6, $0B(a5)			; BVS CODE_C23F14 (unit184)
	beq.s	CODE_C23F6D_nov
	jmp	CODE_C23F14
CODE_C23F6D_nov:
	move.b	$01(a5), d0
	beq.s	CODE_C23F77
	move.b	$33(a5), d0
	bne.s	CODE_C23F94
CODE_C23F77:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2404E_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_C2404E,x)
	move.b	$2E(a5), d0
	move.b	d0, $3E(a5)
	jsr	CODE_C30450
	beq.s	CODE_C23FCF
	bpl.s	CODE_C23FC9
	addq.b	#1, $33(a5)			; INC $33
	move.b	#$30, d0
	move.b	d0, $36(a5)
	jsr	CODE_C02655
	bra.s	CODE_C23FD3

CODE_C23F94:
	subq.b	#1, $36(a5)			; DEC $36
	move.b	$36(a5), d0
	beq.s	CODE_C23FB9
	bmi.s	CODE_C23FC4
	andi.b	#$01, d0
	move.b	d0, $3B(a5)
	move.b	$36(a5), d0
	andi.b	#$03, d0
	bne.s	CODE_C23FD3
	; REP #$20 (A16 X8)
	move.w	#$001F, d0
	STW	d0, (W+$000C).w
	STW	d0, (W+$000E).w
	; SEP #$20
	jsr	CODE_C10111
	bra.s	CODE_C23FD3

CODE_C23FB9:
	move.b	#$02, d0
	jsr	CODE_C107BF
	move.b	#$80, d0
	move.b	d0, $33(a5)
	rts

CODE_C23FC4:
	jsr	CODE_C108DE
	rts

CODE_C23FC9:
	clr.b	$3D(a5)
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
CODE_C23FCF:
	jsr	CODE_C3054F
CODE_C23FD3:
	move.b	$3B(a5), d0
	bne.s	CODE_C23FDB
	jsr	CODE_C03C9E
CODE_C23FDB:
	jsr	CODE_C100F0
	bcc.s	CODE_C23FED
	move.b	$33(a5), d0
	bne.s	CODE_C23FE9
	move.b	#$FF, d0
	move.b	d0, $36(a5)
CODE_C23FE9:
	move.b	#$FF, d0
	move.b	d0, $33(a5)
CODE_C23FED:
	rts

DATA_C2404E_68k:
	dc.l	CODE_C2406C
	dc.l	CODE_C240B9
	dc.l	CODE_C240E6
	dc.l	CODE_C2410E
	dc.l	CODE_C2412F
	dc.l	CODE_C24145
	dc.l	CODE_C2415B

; -- CODE_C23FEE: sub-enemy variant 1 handler ($0B bit 7 set) ---------------
CODE_C23FEE:
	; REP #$10 (A8 X16)
	move.b	$32(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	LDW	$34(a5), d1			; LDX $34
	beq.s	CODE_C24008
	lea	(W).w, a0
	move.b	$33(a0,d1.w), d0		; LDA $0033,x
	beq.s	CODE_C24008
	moveq	#0, d1				; LDX #$0000
	STW	d1, $34(a5)
	move.b	$01(a5), d0
	cmpi.b	#$08, d0			; CMP #$08 : BCC
	blo.s	CODE_C24024
CODE_C24008:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2405C_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_C2405C,x)
	jsr	CODE_C10301
	jsr	CODE_C30450
	jsr	CODE_C15DB5
	bvs.s	CODE_C24044
	beq.s	CODE_C24032
	bpl.s	CODE_C2402E
	jsr	CODE_C24473
CODE_C24024:
	addq.b	#1, $33(a5)			; INC $33
	jsr	CODE_C24431
	jsr	CODE_C108EF
	rts

CODE_C2402E:
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
CODE_C24032:
	move.b	$33(a5), d0
	bne.s	CODE_C2404D
	jsr	CODE_C3054F
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc.s	CODE_C2404D
CODE_C24044:
	jsr	CODE_C24473
	addq.b	#1, $33(a5)			; INC $33
	jsr	CODE_C108EF
CODE_C2404D:
	rts

DATA_C2405C_68k:
	dc.l	CODE_C242BB
	dc.l	CODE_C242EA
	dc.l	CODE_C24314
	dc.l	CODE_C2433D
	dc.l	CODE_C2437B

; -- CODE_C2406C..CODE_C241DC: main enemy states & spawners -----------------
CODE_C2406C:
	jsr	CODE_C2447F
	move.b	$30(a5), d0
	move.b	d0, $3C(a5)
	clr.b	$3D(a5)
	clr.b	$33(a5)
	clr.b	$36(a5)
	jsr	CODE_C30163
	move.b	#$20, d0
	bsr.s	CODE_C240AE
	bsr.s	CODE_C2408F
	; REP #$20 (A16 X8)
	move.w	#$AC9C, d0			; LDA #DATA_80AC9C (low 16)
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	; SEP #$20
	rts

CODE_C2408F:
	; REP #$10 (A8 X16)
	jsr	CODE_C1083B			; returns X16, Z=1 on success
	bne.s	CODE_C240AB
	lea	(W).w, a0
	clr.b	$01(a0,d1.w)			; STZ $0001,x
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	clr.b	$0B(a0,d1.w)			; STZ $000B,x
	move.b	#$0B, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	; REP #$20 (A16 X16)
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $02(a0,d1.w)		; STA $0002,x
	ror.w	#8, d0
	move.b	d0, $03(a0,d1.w)
	ror.w	#8, d0
CODE_C240AB:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C240AE:
	move.b	d0, $37(a5)
	move.b	#$00, d0
	move.b	d0, $13(a5)
	move.b	#$02, d0
	move.b	d0, $01(a5)
	rts

CODE_C240B9:
	move.b	#$00, d0
	move.b	d0, $13(a5)
	subq.b	#1, $37(a5)			; DEC $37
	bne.s	CODE_C240E5
	move.b	#$20, d0
	move.b	d0, $37(a5)
	jsr	CODE_C02655
	move.b	$0B(a5), d0
	andi.b	#$01, d0
	bne.s	CODE_C240D5
	moveq	#$04, d2			; LDY #$04
	move.b	#$07, d0
	bra.s	CODE_C240D9

CODE_C240D5:
	moveq	#$0A, d2			; LDY #$0A
	move.b	#$08, d0
CODE_C240D9:
	move.b	d2, $01(a5)			; STY $01
	jsr	CODE_C03C3C
	move.b	#$57, d0
	jsr	CODE_C031DA
CODE_C240E5:
	rts

CODE_C240E6:
	move.b	$17(a5), d0
	bmi.s	CODE_C240EF
	jsr	CODE_C03C17
	rts

CODE_C240EF:
	move.b	$0B(a5), d0
	andi.b	#$01, d0
	bne.s	CODE_C24103
	move.b	#$06, d0
	move.b	d0, $01(a5)
	move.b	#$09, d0
	jsr	CODE_C03C3C
	jsr	CODE_C2421E
	rts

CODE_C24103:
	move.b	#$0A, d0
	move.b	d0, $01(a5)
	move.b	#$08, d0
	jsr	CODE_C03C3C
	rts

CODE_C2410E:
	subq.b	#1, $37(a5)			; DEC $37
	bne.s	CODE_C24121
	move.b	$38(a5), d0
	beq.s	CODE_C24137
	move.b	#$08, d0
	move.b	d0, $01(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	rts

CODE_C24121:
	move.b	$37(a5), d0
	andi.b	#$03, d0
	bne.s	CODE_C2412A
	bsr.s	CODE_C2417A
CODE_C2412A:
	jsr	CODE_C03C17
	rts

CODE_C2412F:
	move.b	$38(a5), d0
	beq.s	CODE_C24137
	move.b	$17(a5), d0
	bpl.s	CODE_C24140
CODE_C24137:
	move.b	#$00, d0
	move.b	d0, $13(a5)
	move.b	#$0C, d0
	move.b	d0, $01(a5)
	rts

CODE_C24140:
	jsr	CODE_C03C17
	rts

CODE_C2415B:
	move.b	$38(a5), d0
	bne.s	CODE_C24179
	move.b	$0B(a5), d0
	andi.b	#$02, d0
	beq.s	CODE_C2416B
	move.b	$0B(a5), d0
	eori.b	#$01, d0
	move.b	d0, $0B(a5)
CODE_C2416B:
	moveq	#$01, d2			; LDY #$01
	move.b	$0B(a5), d0
	andi.b	#$01, d0
	beq.s	CODE_C24175
	moveq	#$01, d2			; LDY #$01
CODE_C24175:
	move.b	d2, d0				; TYA
	bsr.w	CODE_C240AE
CODE_C24179:
	rts

CODE_C2417A:
	; REP #$10 (A8 X16)
	jsr	CODE_C1083B			; returns X16, Z=1 on success
	bne.w	CODE_C241DA
	lea	(W).w, a0
	clr.b	$01(a0,d1.w)			; STZ $0001,x
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$01, d0
	move.b	d0, $0B(a0,d1.w)		; STA $000B,x
	move.b	#$0B, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)		; STA $0014,x
	; REP #$20 (A16 X16)
	jsr	CODE_C1023D
	andi.w	#$000F, d0
	subq.w	#8, d0				; SEC : SBC #$0008
	STW	d0, (W+$0000).w
	jsr	CODE_C1023D
	andi.w	#$000F, d0
	subq.w	#8, d0				; SEC : SBC #$0008
	STW	d0, (W+$0002).w
	move.w	#$0038, d0
	btst	#6, $14(a5)			; BIT $13 (A16: V = bit 6 of $14) : BVS
	bne.s	CODE_C241BF
	move.w	#$FFC8, d0
CODE_C241BF:
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; CLC : ADC $05
	LDW	(W+$0000).w, d3
	add.w	d3, d0				; CLC : ADC $0000
	lea	(W).w, a0
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	addi.w	#$FFFA, d0			; CLC : ADC #$FFFA
	LDW	(W+$0002).w, d3
	add.w	d3, d0				; CLC : ADC $0002
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $02(a0,d1.w)		; STA $0002,x
	ror.w	#8, d0
	move.b	d0, $03(a0,d1.w)
	ror.w	#8, d0
CODE_C241DA:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts
