; ---------------------------------------------------------------------------
; unit585: Bank $C2 upper-half routines (CODE_C2A699..CODE_C2AA47).
; D = ???? (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C2A699:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2A69E_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2A69E_68k:
	dc.l	CODE_C2A6AA
	dc.l	CODE_C2A6CA
	dc.l	CODE_C2A6EB
	dc.l	CODE_C2A750
	dc.l	CODE_C2A76C
	dc.l	CODE_C2A7BE

CODE_C2A6AA:
	subq.b	#1, $3B(a5)
	bne.s	CODE_C2A6C9
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	cmpi.b	#$0B, d0
	bhs.s	CODE_C2A6C3
	move.b	#$07, d0
	jsr	CODE_C03C3C
	move.b	#$06, d0
	move.b	d0, $03(a5)
	rts

CODE_C2A6C3:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	addq.b	#1, $3A(a5)
CODE_C2A6C9:
	rts

CODE_C2A6CA:
	move.b	$02(a5), d0
	cmpi.b	#$04, d0
	bne.s	CODE_C2A6EA
	move.b	#$04, d0
	move.b	d0, $03(a5)
	clr.b	$3A(a5)
	jsr	CODE_C1023D
	andi.b	#$03, d0
	addq.b	#2, d0
	move.b	d0, $3B(a5)
	move.b	#$FF, d0
	move.b	d0, $34(a5)
	move.b	#$09, d0
	jsr	CODE_C03C3C
CODE_C2A6EA:
	rts

CODE_C2A6EB:
	move.b	#$FF, d0
	move.b	d0, $34(a5)
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	beq.w	CODE_C2A74F
	bpl.s	CODE_C2A70E
	subq.b	#1, $3B(a5)
	bne.w	CODE_C2A74F
	move.b	#$04, d0
	jsr	CODE_C03C3C
	clr.b	$03(a5)
	move.b	#$3C, d0
	move.b	d0, $3B(a5)
	move.b	#$01, d0
	move.b	d0, $34(a5)
	rts

CODE_C2A70E:
	move.b	#$03, d0
	move.b	d0, $0B(a5)
	move.b	#$27, d0
	jsr	CODE_C031DA
CODE_C2A718:
	jsr	CODE_C108C5
	bne.s	CODE_C2A74A
	lea	(W).w, a0			; X16 from CODE_C108C5
	addq.b	#1, $00(a0,d1.w)
	move.b	#$0C, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$02, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	$0B(a5), d0
	move.b	d0, $38(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : SEC : SBC #$0018
	subi.w	#$0018, d0
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	LDW	$08(a5), d0			; LDA $08 : CLC : ADC #$0048
	addi.w	#$0048, d0
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
	subq.b	#1, $0B(a5)			; SEP #$20 : DEC $0B : BNE
	bne.s	CODE_C2A718
CODE_C2A74A:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	bsr.w	CODE_C2A87C
CODE_C2A74F:
	rts

CODE_C2A750:
	jsr	CODE_C03C17
	tst.b	$17(a5)
	bpl.s	CODE_C2A76B
	move.b	#$08, d0
	move.b	d0, $03(a5)
	jsr	CODE_C1023D
	andi.b	#$07, d0
	addq.b	#4, d0
	move.b	d0, $0B(a5)
	move.b	#$08, d0
	move.b	d0, $3B(a5)
CODE_C2A76B:
	rts

CODE_C2A76C:
	subq.b	#1, $3B(a5)
	bne.w	CODE_C2A7BD
	move.b	#$32, d0
	jsr	CODE_C031DA
	jsr	CODE_C108C5
	bne.s	CODE_C2A7A5
	lea	(W).w, a0			; X16 from CODE_C108C5
	addq.b	#1, $00(a0,d1.w)
	move.b	#$0C, d0
	move.b	d0, $0A(a0,d1.w)
	clr.b	$0B(a0,d1.w)
	move.b	$0B(a5), d0
	andi.b	#$03, d0
	addi.b	#$0A, d0
	move.b	d0, $38(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : CLC : ADC #$000E
	addi.w	#$000E, d0
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	LDW	$08(a5), d0			; LDA $08 : CLC : ADC #$0008
	addq.w	#8, d0
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
CODE_C2A7A5:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	bsr.w	CODE_C2A87C
	subq.b	#1, $0B(a5)
	bne.s	CODE_C2A7B9
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	move.b	#$08, d0
	jsr	CODE_C03C3C
	rts

CODE_C2A7B9:
	move.b	#$08, d0
	move.b	d0, $3B(a5)
CODE_C2A7BD:
	rts

CODE_C2A7BE:
	jsr	CODE_C03C17
	tst.b	$17(a5)
	bpl.s	CODE_C2A7D9
	clr.b	$03(a5)
	jsr	CODE_C1023D
	andi.b	#$1F, d0
	addi.b	#$3C, d0
	move.b	d0, $3B(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
CODE_C2A7D9:
	rts

CODE_C2A7DA:
	move.b	$37(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	move.b	#$03, d0
	move.b	d0, $31(a5)
	move.b	#$02, d0
	move.b	d0, $30(a5)
	move.w	#$B399, d0			; REP #$20 : LDA #DATA_80B399 : STA $23 (odd)
	STWB	d0, $23(a5), $24(a5)		; SEP #$20
	jsr	CODE_C30450
	beq.s	CODE_C2A7FC
	bpl.s	CODE_C2A7F8
	rts

CODE_C2A7F8:
	andi.b	#$F1, $14(a5)			; LDA #$0E : TRB $14
CODE_C2A7FC:
	jsr	CODE_C3054F
	clr.b	$30(a5)
	move.w	#$B395, d0			; REP #$20 : LDA #DATA_80B395 : STA $23 (odd)
	STWB	d0, $23(a5), $24(a5)		; SEP #$20
	jsr	CODE_C30450
	jsr	CODE_C3054F
	rts

CODE_C2A814:
	move.b	(W+$0BE8).w, d0
	lsl.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80B355).l, a0		; REP #$20 : LDA DATA_80B355,x : CLC : ADC $05 : STA $05
	LDWB	(a0,d1.w), 1(a0,d1.w), d0
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
	move.b	(W+$0BE8).w, d0			; SEP #$20
	cmpi.b	#$09, d0
	beq.s	CODE_C2A830
	cmpi.b	#$18, d0
	bne.s	CODE_C2A83E
CODE_C2A830:
	move.b	#$1E, d0
	moveq	#$05, d1
	jsr	CODE_C0265B
	move.b	#$31, d0
	jsr	CODE_C031DA
CODE_C2A83E:
	rts

CODE_C2A83F:
	move.b	(W+$0BE8).w, d0
	addq.b	#1, d0
	andi.b	#$1F, d0
	lsl.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : SEC : SBC DATA_80B355,x : STA $05
	lea	(DATA_80B355).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d3
	sub.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
	move.b	(W+$0BE8).w, d0			; SEP #$20
	cmpi.b	#$09, d0
	beq.s	CODE_C2A85E
	cmpi.b	#$18, d0
	bne.s	CODE_C2A86C
CODE_C2A85E:
	move.b	#$1E, d0
	moveq	#$05, d1
	jsr	CODE_C0265B
	move.b	#$31, d0
	jsr	CODE_C031DA
CODE_C2A86C:
	rts

CODE_C2A86D:
	move.b	(W+$0BE8).w, d0
	lsl.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80B315).l, a0		; REP #$20 : LDA DATA_80B315,x : STA $08 : SEP #$20
	LDWB	(a0,d1.w), 1(a0,d1.w), d0
	STW	d0, $08(a5)
	rts

CODE_C2A87C:
	jsr	CODE_C108C5
	bne.s	CODE_C2A895
	lea	(W).w, a0			; X16 from CODE_C108C5
	addq.b	#1, $00(a0,d1.w)
	move.b	#$0C, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$03, d0
	move.b	d0, $0B(a0,d1.w)
	move.w	a5, d0				; REP #$20 : TDC : STA $000C,x
	subi.w	#$8000, d0
	STWB	d0, $0C(a0,d1.w), $0D(a0,d1.w)
CODE_C2A895:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C2A898:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2A89D_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2A89D_68k:
	dc.l	CODE_C2A8AB
	dc.l	CODE_C2A8D6
	dc.l	CODE_C2A91D
	dc.l	CODE_C2A96C
	dc.l	CODE_C2A9B1
	dc.l	CODE_C2A9F0
	dc.l	CODE_C2A96C

CODE_C2A8AB:
	moveq	#0, d1
	move.b	$0B(a5), d1
	lea	(DATA_80B3BD).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $12(a5)
	lea	(DATA_80B3C3).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $0F(a5)
	lea	(DATA_80B3CF).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $14(a5)
	lea	(DATA_80B3C9).l, a0
	move.b	(a0,d1.w), d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(WRAM7E+$7D00).l, a0		; LDA.l $7EFD00,x
	move.b	(a0,d1.w), d0
	move.b	d0, $15(a5)
	lea	(WRAM7E+$7E00).l, a0		; LDA.l $7EFE00,x : TSB $14
	move.b	(a0,d1.w), d0
	or.b	d0, $14(a5)
	move.b	$0B(a5), d0
	addq.b	#1, d0
	lsl.b	#1, d0
	move.b	d0, $01(a5)
	moveq	#0, d1
	move.b	d0, d1				; TAX
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2A89D_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C2A8D6:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2A8DB_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2A8DB_68k:
	dc.l	CODE_C2A8DF
	dc.l	CODE_C2AA33

CODE_C2A8DF:
	moveq	#0, d1
	move.b	(W+$0BE8).w, d1
	lea	(DATA_80B3D5).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $13(a5)
	lea	(DATA_80B3F5).l, a0		; REP #$30 : LDA DATA_80B3F5,x : AND #$00FF
	moveq	#0, d0
	move.b	(a0,d1.w), d0
	beq.s	CODE_C2A8F4
	ori.w	#$FF00, d0
CODE_C2A8F4:
	addi.w	#$0034, d0
	STW	d0, $08(a5)
	LDW	$0C(a5), d1			; LDX $0C
	lea	(W).w, a0
	LDWB	$05(a0,d1.w), $06(a0,d1.w), d0	; LDA $0005,x : SEC : SBC #$0042 : STA $05
	subi.w	#$0042, d0
	STWB	d0, $05(a5), $06(a5)
	LDWB	$08(a0,d1.w), $09(a0,d1.w), d0	; LDA $0008,x : CLC : ADC $08 : STA $08
	LDW	$08(a5), d3
	add.w	d3, d0
	STW	d0, $08(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C03C9E
	tst.b	(W+$0BE9).w
	beq.s	CODE_C2A91C
	move.b	#$02, d0
	move.b	d0, $02(a5)
CODE_C2A91C:
	rts

CODE_C2A91D:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2A922_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2A922_68k:
	dc.l	CODE_C2A926
	dc.l	CODE_C2AA33

CODE_C2A926:
	moveq	#0, d1
	move.b	(W+$0BE8).w, d1
	lea	(DATA_80B425).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $13(a5)
	moveq	#0, d0				; REP #$30 : LDA DATA_80B445 : AND #$00FF
	move.b	(DATA_80B445).l, d0
	beq.s	CODE_C2A93B
	ori.w	#$FF00, d0
CODE_C2A93B:
	STW	d0, $08(a5)
	LDW	$32(a5), d1			; LDX $32
	lea	(W).w, a0
	moveq	#0, d0
	move.b	$13(a0,d1.w), d0		; LDA $0013,x : AND #$00FF : ASL : TAY
	add.w	d0, d0
	move.w	d0, d2
	lea	(DATA_80B41D).l, a1
	LDWB	(a1,d2.w), 1(a1,d2.w), d0	; LDA DATA_80B41D,y : CLC : ADC $08 : CLC : ADC $0008,x
	LDW	$08(a5), d3
	add.w	d3, d0
	LDWB	$08(a0,d1.w), $09(a0,d1.w), d3
	add.w	d3, d0
	STW	d0, $08(a5)
	lea	(DATA_80B415).l, a1
	LDWB	(a1,d2.w), 1(a1,d2.w), d0	; LDA DATA_80B415,y : CLC : ADC $0005,x : STA $05
	LDWB	$05(a0,d1.w), $06(a0,d1.w), d3
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C03C9E
	tst.b	(W+$0BE9).w
	beq.s	CODE_C2A96B
	move.b	#$02, d0
	move.b	d0, $02(a5)
CODE_C2A96B:
	rts

CODE_C2A96C:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2A971_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2A971_68k:
	dc.l	CODE_C2A977
	dc.l	CODE_C2A97F
	dc.l	CODE_C2AA33

CODE_C2A977:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$18, d0
	move.b	d0, $13(a5)
CODE_C2A97F:
	LDW	$32(a5), d1			; REP #$30 : LDX $32
	lea	(W).w, a0
	moveq	#0, d0
	move.b	$13(a0,d1.w), d0		; LDA $0013,x : AND #$00FF : SEC : SBC #$000B : ASL : TAY
	subi.w	#$000B, d0
	add.w	d0, d0
	move.w	d0, d2
	lea	(DATA_80B465).l, a1
	LDWB	(a1,d2.w), 1(a1,d2.w), d0	; LDA DATA_80B465,y : CLC : ADC $0005,x : STA $05
	LDWB	$05(a0,d1.w), $06(a0,d1.w), d3
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
	lea	(DATA_80B47F).l, a1
	LDWB	(a1,d2.w), 1(a1,d2.w), d0	; LDA DATA_80B47F,y : CLC : ADC $0008,x : STA $08
	LDWB	$08(a0,d1.w), $09(a0,d1.w), d3
	add.w	d3, d0
	STW	d0, $08(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C03C9E
	tst.b	(W+$0BE9).w
	beq.s	CODE_C2A9B0
	move.b	#$04, d0
	move.b	d0, $02(a5)
CODE_C2A9B0:
	rts

CODE_C2A9B1:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2A9B6_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2A9B6_68k:
	dc.l	CODE_C2A9BC
	dc.l	CODE_C2A9C6
	dc.l	CODE_C2AA33

CODE_C2A9BC:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	moveq	#0, d0
	jsr	CODE_C03C3C
CODE_C2A9C6:
	LDW	$0C(a5), d1			; REP #$30 : LDX $0C
	lea	(W).w, a0
	LDWB	$05(a0,d1.w), $06(a0,d1.w), d0	; LDA $0005,x : SEC : SBC #$0080 : STA $05
	subi.w	#$0080, d0
	STWB	d0, $05(a5), $06(a5)
	LDWB	$08(a0,d1.w), $09(a0,d1.w), d0	; LDA $0008,x : CLC : ADC #$0031 : STA $08
	addi.w	#$0031, d0
	STW	d0, $08(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	tst.b	(W+$0BE9).w
	beq.s	CODE_C2A9EF
	move.b	#$04, d0
	move.b	d0, $02(a5)
CODE_C2A9EF:
	rts

CODE_C2A9F0:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2A9F5_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2A9F5_68k:
	dc.l	CODE_C2A9F9
	dc.l	CODE_C2AA33

CODE_C2A9F9:
	LDW	$0C(a5), d1			; REP #$30 : LDX $0C
	lea	(W).w, a0
	moveq	#0, d0
	move.b	(W+$0BE8).w, d0			; LDA $0BE8 : AND #$00FF : ASL : TAY
	add.w	d0, d0
	move.w	d0, d2
	lea	(DATA_80B4B9).l, a1
	LDWB	(a1,d2.w), 1(a1,d2.w), d0	; LDA DATA_80B4B9,y : CLC : ADC $0005,x : CLC : ADC #$0010
	LDWB	$05(a0,d1.w), $06(a0,d1.w), d3
	add.w	d3, d0
	addi.w	#$0010, d0
	STWB	d0, $05(a5), $06(a5)
	lea	(DATA_80B4F9).l, a1
	LDWB	(a1,d2.w), 1(a1,d2.w), d0	; LDA DATA_80B4F9,y : CLC : ADC $0008,x : STA $08
	LDWB	$08(a0,d1.w), $09(a0,d1.w), d3
	add.w	d3, d0
	STW	d0, $08(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$0BE8).w, d1			; LDX $0BE8 (X8)
	lea	(DATA_80B499).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $13(a5)
	jsr	CODE_C03C9E
	tst.b	(W+$0BE9).w
	beq.s	CODE_C2AA32
	move.b	#$02, d0
	move.b	d0, $02(a5)
CODE_C2AA32:
	rts

CODE_C2AA33:
	tst.b	(W+$0BE9).w
	bne.s	CODE_C2AA3D
	jsr	CODE_C108EF
	rts

CODE_C2AA3D:
	move.b	(W+$00D2).w, d0
	lsr.b	#1, d0
	bcc.s	CODE_C2AA47
	jsr	CODE_C03C9E
CODE_C2AA47:
	rts
