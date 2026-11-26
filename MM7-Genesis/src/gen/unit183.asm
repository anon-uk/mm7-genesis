; ---------------------------------------------------------------------------
; unit183: Tumbling enemy update, breakable block/object, and hover/turret
; enemy init (CODE_C21760..CODE_C2289F). D = object (a5), DB = $80, A8 X8.
; ---------------------------------------------------------------------------

; -- CODE_C21760: tumbling enemy active update ------------------------------
CODE_C21760:
	clr.b	$19(a5)
	move.b	$33(a5), d0
	bne.s	CODE_C21770
	move.b	$34(a5), d0
	cmpi.b	#$0A, d0
	bne.s	CODE_C21792
	move.b	#$F4, d0
	bra.s	CODE_C21778

CODE_C21770:
	move.b	$34(a5), d0
	cmpi.b	#$00, d0
	bne.s	CODE_C21792
	move.b	#$0C, d0
CODE_C21778:
	moveq	#$11, d1			; LDX #$11
	move.b	d1, $28(a5)			; STX $28
	jsr	CODE_C106AD
	tst.b	d0				; INC : DEC : BEQ
	beq.s	CODE_C2178C
	move.b	#$4E, d0
	jsr	CODE_C031DA
	bra.s	CODE_C21792

CODE_C2178C:
	move.b	$33(a5), d0
	eori.b	#$01, d0
	move.b	d0, $33(a5)
CODE_C21792:
	subq.b	#1, $32(a5)			; DEC $32
	bne.w	CODE_C217E5
	moveq	#0, d1
	move.b	#$FF, d1			; LDX #$FF
	move.b	$33(a5), d0
	bne.s	CODE_C2179E
	moveq	#$01, d1			; LDX #$01
CODE_C2179E:
	move.b	d1, d0				; TXA
	add.b	$34(a5), d0			; CLC : ADC $34
	bmi.s	CODE_C217AC
	cmpi.b	#$0E, d0			; CMP #$0E : BCC
	blo.s	CODE_C217AE
	move.b	#$00, d0
	bra.s	CODE_C217AE

CODE_C217AC:
	move.b	#$0D, d0
CODE_C217AE:
	move.b	d0, $34(a5)
	lsl.b	#2, d0				; ASL : ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80A8B5).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $13(a5)
	move.b	1(a0,d1.w), d0
	move.b	d0, $32(a5)
	moveq	#0, d2
	move.b	$33(a5), d2			; LDY $33
	beq.s	CODE_C217C2
	addq.b	#1, d1				; INX (X8)
CODE_C217C2:
	move.b	2(a0,d1.w), d0
	move.b	d0, $19(a5)
	jsr	CODE_C10257
	move.b	$34(a5), d0
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80A8ED).l, a0
	move.b	1(a0,d1.w), d0
	move.b	d0, $28(a5)
	move.b	(a0,d1.w), d0
	jsr	CODE_C106AD
	tst.b	d0				; INC : DEC : BEQ
	beq.s	CODE_C217E5
	move.b	$33(a5), d0
	eori.b	#$01, d0
	move.b	d0, $33(a5)
CODE_C217E5:
	bsr.s	CODE_C217E9
	rts

; -- CODE_C217E9: update hitbox pointer $23 from $13 * 9 + DATA_80A849 ------
CODE_C217E9:
	; REP #$20 (A16 X8)
	moveq	#0, d0
	move.b	$13(a5), d0			; LDA $13 : AND #$00FF
	STW	d0, (W+$0000).w
	lsl.w	#3, d0				; ASL x3
	LDW	(W+$0000).w, d3
	add.w	d3, d0				; CLC : ADC $0000
	addi.w	#$A849, d0			; CLC : ADC #DATA_80A849
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	; SEP #$20
	rts

; -- CODE_C21CB8: breakable object main handler -----------------------------
CODE_C21CB8:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C21CF5_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_C21CF5,x)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$34(a5), d0
	cmpi.b	#$04, d0
	bne.s	CODE_C21CC9
	jsr	CODE_C3054F
CODE_C21CC9:
	move.b	$01(a5), d0
	cmpi.b	#$06, d0
	beq.s	CODE_C21CD3
	jsr	CODE_C30450
CODE_C21CD3:
	jsr	CODE_C03C17
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C21CE6
	btst	#6, $17(a5)			; BIT $17 : BVC
	beq.s	CODE_C21CE6
	move.b	#$10, d0
	jsr	CODE_C031DA
CODE_C21CE6:
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc.s	CODE_C21CF4
	jsr	CODE_C108DE
CODE_C21CF4:
	rts

DATA_C21CF5_68k:
	dc.l	CODE_C21CFF
	dc.l	CODE_C21D2B
	dc.l	CODE_C21D47
	dc.l	CODE_C21D92
	dc.l	CODE_C21D57

CODE_C21CFF:
	jsr	CODE_C3024A
	move.b	#$08, d0
	move.b	d0, $34(a5)
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	lea	(DATA_80A96F).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $36(a5)
	lea	(DATA_80A972).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $32(a5)
	jsr	CODE_C03C3C
	move.b	$0B(a5), d0
	lsl.b	#3, d0				; ASL x3
	add.b	$0B(a5), d0			; CLC : ADC $0B
	; REP #$30 (A16 X16)
	andi.w	#$00FF, d0
	addi.w	#$A975, d0			; CLC : ADC #DATA_80A975
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	rts

CODE_C21D2B:
	jsr	CODE_C10A4A
	bcc.s	CODE_C21D46
	move.b	(W+$0016).w, d0
	and.b	$36(a5), d0
	beq.s	CODE_C21D46
	move.b	#$04, d0
	move.b	d0, $01(a5)
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	lea	(DATA_80A972).l, a0
	move.b	(a0,d1.w), d0
	addq.b	#1, d0				; INC
	jsr	CODE_C03C3C
CODE_C21D46:
	rts

CODE_C21D47:
	moveq	#$00, d1			; LDX #$00
	jsr	CODE_C10A4A
	move.b	$17(a5), d0
	bpl.s	CODE_C21D91
	move.b	$16(a5), d0
	cmpi.b	#$01, d0
	bne.s	CODE_C21D91
CODE_C21D57:
	move.b	#$1C, d0
	jsr	CODE_C031DA
	move.b	#$08, d0
	move.b	d0, $34(a5)
	move.b	#$06, d0
	move.b	d0, $01(a5)
	clr.b	$33(a5)
	jsr	CODE_C1023D
	andi.b	#$1C, d0
	move.b	d0, $35(a5)
	move.b	(WRAM7E+$7D0D).l, d0		; LDA.l $7EFD0D
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E0D).l, d0		; LDA.l $7EFE0D
	andi.b	#$01, d0
	ori.b	#$36, d0
	move.b	d0, $14(a5)
	move.b	#$09, d0
	move.b	d0, $12(a5)
	move.b	#$15, d0
	jsr	CODE_C03C3C
	move.b	#$90, d0			; LDA #DATA_80A990 (lo)
	move.b	d0, $23(a5)
	move.b	#$A9, d0			; LDA #DATA_80A990>>8 (hi)
	move.b	d0, $24(a5)
CODE_C21D91:
	rts

CODE_C21D92:
	jsr	CODE_C1083B			; returns X16, Z=1 on success
	bne.s	CODE_C21DB6
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$07, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	move.b	$35(a5), d0
	move.b	d0, $0B(a0,d1.w)		; STA $000B,x
	clr.b	$01(a0,d1.w)			; STZ $0001,x
	; REP #$20 (A16 X16)
	LDWB	$05(a5), $06(a5), d0
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	; SEP #$20 (A8 X16)
CODE_C21DB6:
	move.b	$35(a5), d0
	addq.b	#4, d0				; CLC : ADC #$04
	move.b	d0, $35(a5)
	subq.b	#1, $34(a5)			; DEC $34
	bne.s	CODE_C21DC7
	addq.l	#4, sp				; PLA : PLA (drop JSR return addr)
	jsr	CODE_C108DE
CODE_C21DC7:
	rts

; -- CODE_C22802: enemy main dispatch ---------------------------------------
CODE_C22802:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2280A_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_C2280A,x)
	rts

DATA_C2280A_68k:
	dc.l	CODE_C22812
	dc.l	CODE_C22967
	dc.l	CODE_C22A54
	dc.l	CODE_C22A5B

CODE_C22812:
	; PHP (width save)
	move.b	$0B(a5), d0
	cmpi.b	#$02, d0
	beq.w	CODE_C22864
	jsr	CODE_C228B4
	bcs.s	CODE_C2285E
	jsr	CODE_C3024A
	clr.b	$02(a5)
	move.b	$14(a5), d0
	move.b	d0, $33(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	clr.b	$32(a5)
	move.b	#$10, d0
	move.b	d0, $3A(a5)
	; REP #$20 (A16 X8)
	move.w	#$AA52, d0			; LDA #DATA_80AA52 (low 16)
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	moveq	#0, d0
	move.b	$0B(a5), d0			; LDA $0B : AND #$00FF
	bne.s	CODE_C22850
	move.w	#$0080, d0
	STW	d0, $38(a5)
	move.w	#$FFC0, d0
	STW	d0, $1A(a5)
	clr.w	$36(a5)				; STZ $36 (A16)
	bra.s	CODE_C2285C

CODE_C22850:
	move.w	#$0080, d0
	STW	d0, $36(a5)
	move.w	#$FFC0, d0
	STW	d0, $18(a5)
	clr.w	$38(a5)				; STZ $38 (A16)
CODE_C2285C:
	; PLP
	rts

CODE_C2285E:
	move.b	#$04, d0
	move.b	d0, $01(a5)
	; PLP
	rts

CODE_C22864:
	addq.b	#2, $01(a5)			; INC $01 : INC $01
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	#$09, d0
	move.b	d0, $12(a5)
	move.b	#$02, d0
	move.b	d0, $0F(a5)
	move.b	#$14, d0
	jsr	CODE_C03C3C
	clr.b	$15(a5)
	move.b	(W+$0C14).w, d0
	andi.b	#$30, d0
	ori.b	#$06, d0
	move.b	d0, $14(a5)
	move.b	#$02, d0
	move.b	d0, $31(a5)
	; REP #$20 (A16 X8)
	move.w	#$AA56, d0			; LDA #DATA_80AA56 (low 16)
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	moveq	#0, d0
	move.b	$3B(a5), d0			; LDA $3B : AND #$00FF
	cmpi.w	#$00FF, d0
	beq.s	CODE_C22864_zero
	jmp	CODE_C228A0			; BNE CODE_C228A0 (unit184)
CODE_C22864_zero:
	clr.w	$18(a5)				; STZ $18 (A16)
	clr.w	$1A(a5)				; STZ $1A (A16)
	jmp	CODE_C228B2			; BRA CODE_C228B2 (unit184)
