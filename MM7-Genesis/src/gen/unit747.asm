; ---------------------------------------------------------------------------
; unit747: Bank $C3 upper (shard c3b) object/stage routines. D = a5, DB = $80.
; ---------------------------------------------------------------------------

CODE_C38B8D:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JSR.w (DATA_C38B93,x)
	add.w	d3, d3
	lea	DATA_C38B93_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts		; RTS

CODE_C38D5B:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JSR.w (DATA_C38D63,x)
	add.w	d3, d3
	lea	DATA_C38D63_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	andi.w	#$00FF, d1		; PLP restores X8 (assumed): clear high bytes
	andi.w	#$00FF, d2
	rts		; RTS

CODE_C38E06:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JSR.w (DATA_C38E15,x)
	add.w	d3, d3
	lea	DATA_C38E15_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	; LDA.w $0B7D
	move.b	(W+$0B7D).w, d0
	; STA.b $23
	move.b	d0, $23(a5)
	andi.w	#$00FF, d1		; PLP restores X8 (assumed): clear high bytes
	andi.w	#$00FF, d2
	rts		; RTS

CODE_C38FD5:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JSR.w (DATA_C38FDF,x)
	add.w	d3, d3
	lea	DATA_C38FDF_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS

CODE_C390E4:
	; LDA.b $01
	move.b	$01(a5), d0
	bne	CODE_C39127		; BNE.b CODE_C39127
	; INC.b $01
	addq.b	#1, $01(a5)
	move.b	#$80, d0		; LDA.b #$80
	; STA.b $00
	move.b	d0, $00(a5)
	move.b	#$2F, d0		; LDA.b #$2F
	; STA.b $12
	move.b	d0, $12(a5)
	; LDA.l $7EFD3D
	move.b	(WRAM7E+$7D3D).l, d0
	; STA.b $15
	move.b	d0, $15(a5)
	; LDA.l $7EFE3D
	move.b	(WRAM7E+$7E3D).l, d0
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$06, d0		; LDA.b #$06
	; STA.b $0F
	move.b	d0, $0F(a5)
	; LDX.b $0B
	move.b	$0B(a5), d1
	; LDA.w DATA_80CB29,x
	lea	(DATA_80CB29).l, a0
	move.b	(a0,d1.w), d0
	; TSB.b $14
	or.b	d0, $14(a5)		; TSB (Z flag not preserved)
	; LDA.w DATA_80CB2D,x
	lea	(DATA_80CB2D).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	; STA.w $0000
	STW	d0, (W+$0000).w
	; LDA.b $08
	LDW	$08(a5), d0
	; STA.w $0002
	STW	d0, (W+$0002).w
	jsr	CODE_C02C9C		; JSL.l CODE_C02C9C
	rts		; RTS
CODE_C39127:
	; LDA.w $0BC3
	move.b	(W+$0BC3).w, d0
	bne	CODE_C39134		; BNE.b CODE_C39134
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	; LDA.b $17
	move.b	$17(a5), d0
	bmi	CODE_C3913C		; BMI.b CODE_C3913C
CODE_C39134:
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	; LDA.b $0E
	move.b	$0E(a5), d0
	bne	CODE_C39152		; BNE.b CODE_C39152
CODE_C3913C:
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	; STA.w $0000
	STW	d0, (W+$0000).w
	; LDA.b $08
	LDW	$08(a5), d0
	; STA.w $0002
	STW	d0, (W+$0002).w
	jsr	CODE_C02C83		; JSL.l CODE_C02C83
CODE_C39152:
	rts		; RTS

CODE_C391E1:
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS

CODE_C392E9:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C392EE,x)
	add.w	d3, d3
	lea	DATA_C392EE_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3932E:
	jsr	CODE_C100F0		; JSL.l CODE_C100F0
	bcc	CODE_C39338		; BCC.b CODE_C39338
	jsr	CODE_C108DE		; JSL.l CODE_C108DE
CODE_C39338:
	rts		; RTS

CODE_C39550:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JSR.w (DATA_C39566,x)
	add.w	d3, d3
	lea	DATA_C39566_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	; BIT.b $09
	tst.b	$09(a5)		; BIT: N only. Z form needs: move.b mem,d3 / and.b d0,d3
	bpl	CODE_C39565		; BPL.b CODE_C39565
	jsr	CODE_C108DE		; JSL.l CODE_C108DE
CODE_C39565:
	rts		; RTS

CODE_C39597:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JSR.w (DATA_C3959D,x)
	add.w	d3, d3
	lea	DATA_C3959D_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts		; RTS

CODE_C39703:
	; LDA.b $01
	move.b	$01(a5), d0
	bne	CODE_C3971F		; BNE.b CODE_C3971F
	move.b	#$1B, d0		; LDA.b #$1B
	; STA.b $12
	move.b	d0, $12(a5)
	move.b	#$04, d0		; LDA.b #$04
	; STA.b $0F
	move.b	d0, $0F(a5)
	; LDA.l $7EFE29
	move.b	(WRAM7E+$7E29).l, d0
	ori.b	#$20, d0		; ORA.b #$20
	; STA.b $14
	move.b	d0, $14(a5)
	; LDA.l $7EFD29
	move.b	(WRAM7E+$7D29).l, d0
	; STA.b $15
	move.b	d0, $15(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
CODE_C3971F:
	; LDA.b $0B
	move.b	$0B(a5), d0
	bmi	CODE_C39749		; BMI.b CODE_C39749
	; LDA.b $02
	move.b	$02(a5), d0
	bne	CODE_C3973B		; BNE.b CODE_C3973B
	move.w	a5, d0		; TDC
	subi.w	#$8000, d0
	lsr.b	#1, d0		; LSR
	lsr.b	#1, d0		; LSR
	lsr.b	#1, d0		; LSR
	lsr.b	#1, d0		; LSR
	lsr.b	#1, d0		; LSR
	andi.b	#$01, d0		; AND.b #$01
	; MANUAL: ADC.b #$03
	move.b	#$03, d3
	addx.b	d3, d0		; ADC.b #$03
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	move.b	#$08, d0		; LDA.b #$08
	; STA.b $1C
	move.b	d0, $1C(a5)
	; INC.b $02
	addq.b	#1, $02(a5)
CODE_C3973B:
	; DEC.b $1C
	subq.b	#1, $1C(a5)
	bne	CODE_C39744		; BNE.b CODE_C39744
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS
CODE_C39744:
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS
CODE_C39749:
	; LDA.b $02
	move.b	$02(a5), d0
	bne	CODE_C3976B		; BNE.b CODE_C3976B
	move.b	#$02, d0		; LDA.b #$02
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	; LDX.b $18
	LDW	$18(a5), d1
	; LDA.w $0014,x
	lea	(W+$0014).w, a0
	move.b	(a0,d1.w), d0
	andi.b	#$40, d0		; AND.b #$40
	; ORA.b $14
	or.b	$14(a5), d0
	; STA.b $14
	move.b	d0, $14(a5)
	; LDA.w $003E,x
	lea	(W+$003E).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.b $1A
	STW	d0, $1A(a5)
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	; INC.b $02
	addq.b	#1, $02(a5)
CODE_C3976B:
	; LDX.b $18
	LDW	$18(a5), d1
	; LDA.w $0000,x
	lea	(W+$0000).w, a0
	move.b	(a0,d1.w), d0
	beq	CODE_C39786		; BEQ.b CODE_C39786
	; LDX.b $1A
	LDW	$1A(a5), d1
	; LDA.w $0000,x
	lea	(W+$0000).w, a0
	move.b	(a0,d1.w), d0
	beq	CODE_C39786		; BEQ.b CODE_C39786
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS
CODE_C39786:
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS

CODE_C3978D:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JSR.w (DATA_C39797,x)
	add.w	d3, d3
	lea	DATA_C39797_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS

CODE_C39923:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JSR.w (DATA_C39942,x)
	add.w	d3, d3
	lea	DATA_C39942_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	; LDA.b $0B
	move.b	$0B(a5), d0
	bmi	CODE_C39933		; BMI.b CODE_C39933
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	andi.b	#$02, d0		; AND.b #$02
	bne	CODE_C39941		; BNE.b CODE_C39941
CODE_C39933:
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	jsr	CODE_C100F0		; JSL.l CODE_C100F0
	bcc	CODE_C39941		; BCC.b CODE_C39941
CODE_C3993D:
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
CODE_C39941:
	rts		; RTS

CODE_C39A89:
	; LDA.w $0BC3
	move.b	(W+$0BC3).w, d0
	bne	CODE_C39A9F		; BNE.b CODE_C39A9F
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JSR.w (DATA_C39AA4,x)
	add.w	d3, d3
	lea	DATA_C39AA4_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	; LDA.b $17
	move.b	$17(a5), d0
	; TSB.b $02
	or.b	d0, $02(a5)		; TSB (Z flag not preserved)
	; LDA.b $00
	move.b	$00(a5), d0
	beq	CODE_C39AA3		; BEQ.b CODE_C39AA3
CODE_C39A9F:
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
CODE_C39AA3:
	rts		; RTS

CODE_C39BC9:
	; LDX.b $0B
	move.b	$0B(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C39BCE,x)
	add.w	d3, d3
	lea	DATA_C39BCE_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C39D0A:
	; LDX.b $01
	move.b	$01(a5), d1
	bne	CODE_C39D17		; BNE.b CODE_C39D17
	move.b	#$08, d0		; LDA.b #$08
	; STA.b $01
	move.b	d0, $01(a5)
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	rts		; RTS
CODE_C39D17:
	; LDX.b $02
	LDW	$02(a5), d1
	; LDA.w $0005,x
	lea	(W+$0005).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.w $0008,x
	lea	(W+$0008).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.b $08
	STW	d0, $08(a5)
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS

CODE_C3A09E:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3A0A3,x)
	add.w	d3, d3
	lea	DATA_C3A0A3_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3A579:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3A57E,x)
	add.w	d3, d3
	lea	DATA_C3A57E_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3A723:
	move.b	#$04, d0		; LDA.b #$04
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	move.b	#$0E, d0		; LDA.b #$0E
	; STA.b $01
	move.b	d0, $01(a5)
	jmp	CODE_C3A556		; JMP.w CODE_C3A556

CODE_C3A730:
	move.b	#$05, d0		; LDA.b #$05
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	; LDA.b $14
	move.b	$14(a5), d0
	addi.b	#$04, d0		; ADC.b #$04
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$0E, d0		; LDA.b #$0E
	; STA.b $01
	move.b	d0, $01(a5)
	jmp	CODE_C3A556		; JMP.w CODE_C3A556

CODE_C3A801:
	; LDX.b $0B
	move.b	$0B(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3A806,x)
	add.w	d3, d3
	lea	DATA_C3A806_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3A94B:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JSR.w (DATA_C3A951,x)
	add.w	d3, d3
	lea	DATA_C3A951_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts		; RTS

CODE_C3AEDF:
	; LDA.b $01
	move.b	$01(a5), d0
	bne	CODE_C3AF3D		; BNE.b CODE_C3AF3D
	; LDA.b $18 : LSR : SEC : STA $0000   (SEC carry survives JSL C1023D: it ends with PLP)
	LDW	$18(a5), d0
	lsr.w	#1, d0
	STW	d0, (W+$0000).w
	jsr	CODE_C1023D		; JSL.l CODE_C1023D
	STW	d0, (W+$0002).w		; STA $0002
	LDW	$18(a5), d3
	and.w	d3, d0			; AND $18
	LDW	(W+$0000).w, d3
	move.b	$06(a5), d4		; preload $05 word for the ADC
	lsl.w	#8, d4
	move.b	$05(a5), d4
	sub.w	d3, d0			; SBC $0000 with C=1 (68k C/X = borrow)
	eori	#$11, ccr		; X = SNES carry = NOT borrow
	addx.w	d4, d0			; ADC $05
	STWB	d0, $05(a5), $06(a5)	; STA $05
	LDW	$1A(a5), d0
	lsr.w	#1, d0			; LSR ; SEC
	STW	d0, (W+$0000).w
	LDW	(W+$0002).w, d0
	ror.w	#8, d0			; XBA
	LDW	$1A(a5), d3
	and.w	d3, d0			; AND $1A
	LDW	(W+$0000).w, d3
	LDW	$08(a5), d4		; preload $08 for the ADC
	sub.w	d3, d0			; SBC $0000 with C=1
	eori	#$11, ccr		; X = SNES carry
	addx.w	d4, d0			; ADC $08
	STW	d0, $08(a5)		; STA $08
	move.b	#$26, d0		; LDA.b #$26
	jsr	CODE_C302A5		; JSL.l CODE_C302A5
	; INC.b $14
	addq.b	#1, $14(a5)
	; INC.b $14
	addq.b	#1, $14(a5)
	move.b	#$04, d0		; LDA.b #$04
	; STA.b $0F
	move.b	d0, $0F(a5)
	jsr	CODE_C1023D		; JSL.l CODE_C1023D
	; STA.b $1D
	move.b	d0, $1D(a5)
	move.b	#$10, d0		; LDA.b #$10
	; STA.b $1C
	move.b	d0, $1C(a5)
	; LDA.b $0B
	move.b	$0B(a5), d0
	move.b	d0, d1		; TAX
	cmpi.b	#$03, d0		; CMP.b #$03
	bne	CODE_C3AF35		; BNE.b CODE_C3AF35
	move.b	#$80, d0		; LDA.b #$80
	; TSB.b $0B
	or.b	d0, $0B(a5)		; TSB (Z flag not preserved)
CODE_C3AF35:
	; LDA.w DATA_80D014,x
	lea	(DATA_80D014).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	rts		; RTS
CODE_C3AF3D:
	jsr	CODE_C102BD		; JSL.l CODE_C102BD
	; INC.b $1D
	addq.b	#1, $1D(a5)
	; LDA.b $1D
	move.b	$1D(a5), d0
	andi.b	#$1F, d0		; AND.b #$1F
	lsr.b	#1, d0		; LSR
	move.b	d0, d1		; TAX
	move.b	#$00, d0		; LDA.b #$00
	ror.w	#8, d0		; XBA
	tst.b	d0
	; LDA.w DATA_80CFF4,x
	lea	(DATA_80CFF4).l, a0
	move.b	(a0,d1.w), d0
	bpl	CODE_C3AF55		; BPL.b CODE_C3AF55
	ror.w	#8, d0		; XBA
	tst.b	d0
	move.b	#$FF, d0		; LDA.b #$FF
	ror.w	#8, d0		; XBA
	tst.b	d0
CODE_C3AF55:
	; BIT.b $0A
	tst.b	$0B(a5)		; BIT.w: N only (bit 15)
	bpl	CODE_C3AF5C		; BPL.b CODE_C3AF5C
	lsl.w	#1, d0		; ASL
CODE_C3AF5C:
	; ADC.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.b $1A
	LDW	$1A(a5), d0
	cmpi.w	#$00E0, d0		; CMP.w #$00E0
	blo	CODE_C3AF6D		; BCC.b CODE_C3AF6D
	move.w	#$0100, d0		; LDA.w #$0100
	; STA.b $1A
	STW	d0, $1A(a5)
CODE_C3AF6D:
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	bcc	CODE_C3AF79		; BCC.b CODE_C3AF79
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
CODE_C3AF79:
	rts		; RTS

CODE_C3AF7A:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JSR.w (DATA_C3AF82,x)
	add.w	d3, d3
	lea	DATA_C3AF82_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts		; RTS

CODE_C3B0B6:
	; LDA.b $01
	move.b	$01(a5), d0
	bne	CODE_C3B0D7		; BNE.b CODE_C3B0D7
	move.b	#$3D, d0		; LDA.b #$3D
	; STA.b $12
	move.b	d0, $12(a5)
	; LDA.l $7EFD4A
	move.b	(WRAM7E+$7D4A).l, d0
	; STA.b $15
	move.b	d0, $15(a5)
	; LDA.l $7EFE4A
	move.b	(WRAM7E+$7E4A).l, d0
	ori.b	#$30, d0		; ORA.b #$30
	; STA.b $14
	move.b	d0, $14(a5)
	; STZ.b $0F
	clr.b	$0F(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
	move.b	#$01, d0		; LDA.b #$01
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	rts		; RTS
CODE_C3B0D7:
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	; LDA.b $17
	move.b	$17(a5), d0
	bpl	CODE_C3B0EC		; BPL.b CODE_C3B0EC
	; LDA.b $16
	move.b	$16(a5), d0
	subq.b	#1, d0		; DEC
	bne	CODE_C3B0EC		; BNE.b CODE_C3B0EC
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
CODE_C3B0EC:
	rts		; RTS

CODE_C3B0ED:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3B0F2,x)
	add.w	d3, d3
	lea	DATA_C3B0F2_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3B124:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3B129,x)
	add.w	d3, d3
	lea	DATA_C3B129_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3B18B:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3B190,x)
	add.w	d3, d3
	lea	DATA_C3B190_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C38B93_68k:
	dc.l	CODE_C38B99
	dc.l	CODE_C38BE5
	dc.l	CODE_C38C65

DATA_C38D63_68k:
	dc.l	CODE_C38D67
	dc.l	CODE_C38D93

DATA_C38E15_68k:
	dc.l	CODE_C38E1D
	dc.l	CODE_C38F16
	dc.l	CODE_C38FB9
	dc.l	CODE_C38FC0

DATA_C38FDF_68k:
	dc.l	CODE_C38FE7
	dc.l	CODE_C3901D
	dc.l	CODE_C39031
	dc.l	CODE_C3904F

DATA_C392EE_68k:
	dc.l	CODE_C392F0

DATA_C39566_68k:
	dc.l	CODE_C3956C
	dc.l	CODE_C39596
	dc.l	CODE_C3958D

DATA_C3959D_68k:
	dc.l	CODE_C395A5
	dc.l	CODE_C395D2
	dc.l	CODE_C3960F
	dc.l	CODE_C39616

DATA_C39797_68k:
	dc.l	CODE_C3979B
	dc.l	CODE_C397E2

DATA_C39942_68k:
	dc.l	CODE_C3994A
	dc.l	CODE_C3999D
	dc.l	CODE_C399C1
	dc.l	CODE_C399D2

DATA_C39AA4_68k:
	dc.l	CODE_C39AAA
	dc.l	CODE_C39AEC
	dc.l	CODE_C39BB8

DATA_C39BCE_68k:
	dc.l	CODE_C39BD4
	dc.l	CODE_C39C54
	dc.l	CODE_C39CB4

DATA_C3A0A3_68k:
	dc.l	CODE_C3A0A7
	dc.l	CODE_C3A0D7

DATA_C3A57E_68k:
	dc.l	CODE_C3A590
	dc.l	CODE_C3A612
	dc.l	CODE_C3A613
	dc.l	CODE_C3A63E
	dc.l	CODE_C3A659
	dc.l	CODE_C3A670
	dc.l	CODE_C3A69A
	dc.l	CODE_C3A6CC
	dc.l	CODE_C3A700

DATA_C3A806_68k:
	dc.l	CODE_C3A80C
	dc.l	CODE_C3A84E
	dc.l	CODE_C3A8EB

DATA_C3A951_68k:
	dc.l	CODE_C3A95B
	dc.l	CODE_C3AA45
	dc.l	CODE_C3AA8A
	dc.l	CODE_C3AAF0
	dc.l	CODE_C3ABAC

DATA_C3AF82_68k:
	dc.l	CODE_C3AF8A
	dc.l	CODE_C3AFA0
	dc.l	CODE_C3B0AA
	dc.l	CODE_C3B0B1

DATA_C3B0F2_68k:
	dc.l	CODE_C3B0F8
	dc.l	CODE_C3B10F
	dc.l	CODE_C3B11F

DATA_C3B129_68k:
	dc.l	CODE_C3B12D
	dc.l	CODE_C3B153

DATA_C3B190_68k:
	dc.l	CODE_C3B196
	dc.l	CODE_C3B1C4
	dc.l	CODE_C3B24F
