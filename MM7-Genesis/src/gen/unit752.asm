; ---------------------------------------------------------------------------
; unit752: Bank $C3 upper (shard c3b) object/stage routines. D = a5, DB = $80.
; ---------------------------------------------------------------------------

CODE_C38B99:
	move.b	#$06, d0		; LDA.b #$06
	; STA.b $0F
	move.b	d0, $0F(a5)
	; LDA.l $7EFE99
	move.b	(WRAM7E+$7E99).l, d0
	ori.b	#$20, d0		; ORA.b #$20
	; STA.b $14
	move.b	d0, $14(a5)
	; LDA.l $7EFD99
	move.b	(WRAM7E+$7D99).l, d0
	; STA.b $15
	move.b	d0, $15(a5)
	move.b	#$90, d0		; LDA.b #$90
	; STA.b $12
	move.b	d0, $12(a5)
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	jsr	CODE_C38CF0		; JSR.w CODE_C38CF0
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$07, d0		; AND.b #$07
	lsl.b	#1, d0		; ASL
	lsl.b	#1, d0		; ASL
	move.b	d0, d1		; TAX
	; LDA.w DATA_80CAE4,x
	lea	(DATA_80CAE4).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.w DATA_80CAE4+$02,x
	lea	(DATA_80CAE4+$02).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.b $08
	STW	d0, $08(a5)
	; STZ.b $1D
	clr.b	$1D(a5)
	; STZ.b $1E
	clr.b	$1E(a5)
	; STZ.b $1C
	clr.b	$1C(a5)
	; STZ.b $2E
	clr.b	$2E(a5)
	move.b	#$00, d0		; LDA.b #$00
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
CODE_C38BD9:
	move.b	#$00, d0		; LDA.b #$00
	; STA.b $02
	move.b	d0, $02(a5)
	jsr	CODE_C38CC2		; JSR.w CODE_C38CC2
	move.b	#$80, d0		; LDA.b #$80
	; STA.b $03
	move.b	d0, $03(a5)
	rts		; RTS

CODE_C38BE5:
	move.w	#$CAD2, d0		; LDA.w #DATA_80CAD2
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; LDA.b $1E
	LDW	$1E(a5), d0
	andi.w	#$00FF, d0		; AND.w #$00FF
	btst	#7, d0		; BIT.w #$0080 (Z only)
	beq	CODE_C38BF9		; BEQ.b CODE_C38BF9
	ori.w	#$FF00, d0		; ORA.w #$FF00
CODE_C38BF9:
	; ADC.b $08
	LDW	$08(a5), d3
	add.w	d3, d0
	; STA.b $08
	STW	d0, $08(a5)
	; STZ.b $1E
	clr.b	$1E(a5)
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C38C07,x)
	add.w	d3, d3
	lea	DATA_C38C07_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C38C65:
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS

CODE_C38D67:
	; INC.b $01
	addq.b	#1, $01(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
	; STZ.b $02
	clr.b	$02(a5)
	; LDA.l $7EFD91
	move.b	(WRAM7E+$7D91).l, d0
	; STA.b $15
	move.b	d0, $15(a5)
	; LDA.l $7EFE91
	move.b	(WRAM7E+$7E91).l, d0
	ori.b	#$20, d0		; ORA.b #$20
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$06, d0		; LDA.b #$06
	; STA.b $0F
	move.b	d0, $0F(a5)
	move.b	#$88, d0		; LDA.b #$88
	; STA.b $12
	move.b	d0, $12(a5)
	move.b	#$00, d0		; LDA.b #$00
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	; STZ.b $19
	clr.b	$19(a5)
	move.w	#$CB0D, d0		; LDA.w #DATA_80CB0D
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	rts		; RTS

CODE_C38D93:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3		; JSR.w (DATA_C38D99,x)
	add.w	d3, d3
	lea	DATA_C38D99_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts		; RTS

CODE_C38E1D:
	; INC.b $01
	addq.b	#1, $01(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
	; STZ.b $02
	clr.b	$02(a5)
	; LDA.l $7EFDAA
	move.b	(WRAM7E+$7DAA).l, d0
	; STA.b $15
	move.b	d0, $15(a5)
	; LDA.l $7EFEAA
	move.b	(WRAM7E+$7EAA).l, d0
	ori.b	#$20, d0		; ORA.b #$20
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$06, d0		; LDA.b #$06
	; STA.b $0F
	move.b	d0, $0F(a5)
	move.b	#$95, d0		; LDA.b #$95
	; STA.b $12
	move.b	d0, $12(a5)
	; STZ.b $1C
	clr.b	$1C(a5)
	; STZ.b $1D
	clr.b	$1D(a5)
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$03, d0		; AND.b #$03
	move.b	d0, d1		; TAX
	; STA.b $1A
	move.b	d0, $1A(a5)
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$0C, d0		; AND.b #$0C
	lsl.b	#1, d0		; ASL
	lsl.b	#1, d0		; ASL
	; STA.w $0004
	move.b	d0, (W+$0004).w
	lsl.b	#1, d0		; ASL
	; ADC.w $0004
	add.b	(W+$0004).w, d0
	; STA.b $2E
	move.b	d0, $2E(a5)
	ori.b	#$00, d0		; ORA.b #$00
	beq	CODE_C38E5C		; BEQ.b CODE_C38E5C
	move.b	#$06, d0		; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
CODE_C38E5C:
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$80, d0		; AND.b #$80
	; STA.b $1B
	move.b	d0, $1B(a5)
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$10, d0		; AND.b #$10
	lsr.b	#1, d0		; LSR
	lsr.b	#1, d0		; LSR
	lsr.b	#1, d0		; LSR
	lsr.b	#1, d0		; LSR
	; STA.b $0B
	move.b	d0, $0B(a5)
	jsr	CODE_C38F8F		; JSR.w CODE_C38F8F
	move.b	#$01, d0		; LDA.b #$01
	; STA.b $16
	move.b	d0, $16(a5)
	jsr	CODE_C38E7E		; JSR.w CODE_C38E7E
	bcs	CODE_C38E79		; BCS.b CODE_C38E79
	rts		; RTS
CODE_C38E79:
	move.b	#$04, d0		; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	rts		; RTS

CODE_C38F16:
	; LDY.b $18
	LDW	$18(a5), d2
	; LDA.w $001C,y
	lea	(W+$001C).w, a0
	move.b	(a0,d2.w), d0
	cmpi.b	#$80, d0		; CMP.b #$80
	bne	CODE_C38F23		; BNE.b CODE_C38F23
	bra	CODE_C38F6F		; BRA.b CODE_C38F6F
CODE_C38F23:
	; LDX.b $02
	LDW	$02(a5), d1
	move.w	d1, d3		; JSR.w (DATA_C38F2B,x)
	add.w	d3, d3
	lea	DATA_C38F2B_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts		; RTS
CODE_C38F6F:
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	jsr	CODE_C100F0		; JSL.l CODE_C100F0
	bcs	CODE_C38F83		; BCS.b CODE_C38F83
	; LDA.b $23
	move.b	$23(a5), d0
	; CMP.w $0B7D
	cmp.b	(W+$0B7D).w, d0
	beq	CODE_C38F8D		; BEQ.b CODE_C38F8D
CODE_C38F83:
	move.b	#$FF, d0		; LDA.b #$FF
	; STA.b $1C
	move.b	d0, $1C(a5)
	move.b	#$04, d0		; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
CODE_C38F8D:
	rts		; RTS

CODE_C38FB9:
	; INC.b $01
	addq.b	#1, $01(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
	; STZ.b $02
	clr.b	$02(a5)
	rts		; RTS

CODE_C38FC0:
	jsr	CODE_C108DE		; JSL.l CODE_C108DE
	rts		; RTS

CODE_C38FE7:
	move.b	#$80, d0		; LDA.b #$80
	; STA.b $00
	move.b	d0, $00(a5)
	move.b	#$9B, d0		; LDA.b #$9B
	; STA.b $12
	move.b	d0, $12(a5)
	; LDA.l $7EFDAE
	move.b	(WRAM7E+$7DAE).l, d0
	; STA.b $15
	move.b	d0, $15(a5)
	; LDA.l $7EFEAE
	move.b	(WRAM7E+$7EAE).l, d0
	ori.b	#$30, d0		; ORA.b #$30
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$06, d0		; LDA.b #$06
	; STA.b $0F
	move.b	d0, $0F(a5)
	; STZ.b $26
	clr.b	$26(a5)
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$00, d0		; LDA.b #$00
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	move.b	#$30, d0		; LDA.b #$30
	; STA.b $1C
	move.b	d0, $1C(a5)
	move.w	#$CB1B, d0		; LDA.w #DATA_80CB1B
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; STZ.b $18
	clr.w	$18(a5)
	; STZ.b $1A
	clr.w	$1A(a5)
	rts		; RTS

CODE_C3901D:
	jsr	CODE_C10A4A		; JSL.l CODE_C10A4A
	; LDA.w $0BEE
	move.b	(W+$0BEE).w, d0
	beq	CODE_C39030		; BEQ.b CODE_C39030
	; INC.b $01
	addq.b	#1, $01(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
	move.b	#$31, d0		; LDA.b #$31
	jsr	CODE_C031DA		; JSL.l CODE_C031DA
CODE_C39030:
	rts		; RTS

CODE_C39031:
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	subi.w	#$0004, d0		; SBC.w #$0003 with C=0 (REP #$31 cleared carry): A-3-1
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	cmpi.w	#$0BD0, d0		; CMP.w #$0BD0
	bhs	CODE_C3904A		; BCS.b CODE_C3904A
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; INC.b $01
	move.b	$02(a5), d3
	lsl.w	#8, d3
	move.b	$01(a5), d3
	addq.w	#1, d3
	move.b	d3, $01(a5)
	ror.w	#8, d3
	move.b	d3, $02(a5)
	ror.w	#8, d3
	; INC.b $01
	move.b	$02(a5), d3
	lsl.w	#8, d3
	move.b	$01(a5), d3
	addq.w	#1, d3
	move.b	d3, $01(a5)
	ror.w	#8, d3
	move.b	d3, $02(a5)
	ror.w	#8, d3
	move.w	#$CB20, d0		; LDA.w #DATA_80CB20
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
CODE_C3904A:
	jsr	CODE_C10A4A		; JSL.l CODE_C10A4A
	rts		; RTS

CODE_C3904F:
	jsr	CODE_C102A9		; JSL.l CODE_C102A9
	jsr	CODE_C32F77		; JSL.l CODE_C32F77
	jsr	CODE_C10301		; JSL.l CODE_C10301
	jsr	CODE_C10A4A		; JSL.l CODE_C10A4A
	rts		; RTS

CODE_C392F0:
	; LDX.b $02
	move.b	$02(a5), d1
	bne	CODE_C39319		; BNE.b CODE_C39319
	; INC.b $02
	addq.b	#1, $02(a5)
	move.b	#$06, d0		; LDA.b #$06
	; TSB.b $14
	or.b	d0, $14(a5)		; TSB (Z flag not preserved)
	move.b	#$09, d0		; LDA.b #$09
	; STA.b $12
	move.b	d0, $12(a5)
	; STZ.b $15
	clr.b	$15(a5)
	move.b	#$00, d0		; LDA.b #$00
	; STA.b $0F
	move.b	d0, $0F(a5)
	move.b	#$16, d0		; LDA.b #$16
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $1C
	move.b	d0, $1C(a5)
	move.w	#$00FF, d0		; LDA.w #$00FF
	; STA.b $1A
	STW	d0, $1A(a5)
	; STZ.b $18
	clr.w	$18(a5)
CODE_C39319:
	jsr	CODE_C102A9		; JSL.l CODE_C102A9
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	; LDA.b $17
	move.b	$17(a5), d0
	bpl	CODE_C3932D		; BPL.b CODE_C3932D
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
CODE_C3932D:
	rts		; RTS

CODE_C3944C:
	jsr	CODE_C39450		; JSR.w CODE_C39450
	rts		; RTL

CODE_C3956C:
	; LDA.l $7EFD2F
	move.b	(WRAM7E+$7D2F).l, d0
	; STA.b $15
	move.b	d0, $15(a5)
	; LDA.l $7EFE2F
	move.b	(WRAM7E+$7E2F).l, d0
	ori.b	#$30, d0		; ORA.b #$30
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$00, d0		; LDA.b #$00
	; STA.b $0F
	move.b	d0, $0F(a5)
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$21, d0		; LDA.b #$21
	; STA.b $12
	move.b	d0, $12(a5)
	move.b	#$01, d0		; LDA.b #$01
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	rts		; RTS

CODE_C3958D:
	; LDX.b $18
	LDW	$18(a5), d1
	; LDA.w $0008,x
	lea	(W+$0008).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.b $08
	STW	d0, $08(a5)
CODE_C39596:
	rts		; RTS

CODE_C395A5:
	move.b	#$06, d0		; LDA.b #$06
	; STA.b $0F
	move.b	d0, $0F(a5)
	; LDA.l $7EFD2D
	move.b	(WRAM7E+$7D2D).l, d0
	; STA.b $15
	move.b	d0, $15(a5)
	; LDA.l $7EFE2D
	move.b	(WRAM7E+$7E2D).l, d0
	ori.b	#$20, d0		; ORA.b #$20
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$1F, d0		; LDA.b #$1F
	; STA.b $12
	move.b	d0, $12(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
	; STZ.b $02
	clr.b	$02(a5)
	; LDX.b $1C
	LDW	$1C(a5), d1
	; LDA.w $0032,x
	lea	(W+$0032).w, a0
	move.b	(a0,d1.w), d0
	; STA.b $1E
	move.b	d0, $1E(a5)
	addq.b	#1, d0		; INC
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	andi.w	#$00FF, d1		; PLP restores X8: clear high bytes
	andi.w	#$00FF, d2
	rts		; RTS

CODE_C395D2:
	; LDY.b $1C
	LDW	$1C(a5), d2
	; LDA.w $0005,y
	lea	(W+$0005).w, a0
	move.b	1(a0,d2.w), d0
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0
	tst.w	d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.w $0008,y
	lea	(W+$0008).w, a0
	move.b	1(a0,d2.w), d0
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0
	tst.w	d0
	; STA.b $08
	STW	d0, $08(a5)
	; LDA.w $0014,y
	lea	(W+$0014).w, a0
	move.b	(a0,d2.w), d0
	; STA.b $14
	move.b	d0, $14(a5)
	; LDA.w $003A,y
	lea	(W+$003A).w, a0
	move.b	(a0,d2.w), d0
	bmi	CODE_C395FD		; BMI.b CODE_C395FD
	; LDA.w $0032,y
	lea	(W+$0032).w, a0
	move.b	(a0,d2.w), d0
	; CMP.b $1E
	cmp.b	$1E(a5), d0
	beq	CODE_C39601		; BEQ.b CODE_C39601
	; STA.b $1E
	move.b	d0, $1E(a5)
	addq.b	#1, d0		; INC
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	bra	CODE_C39601		; BRA.b CODE_C39601
CODE_C395FD:
	move.b	#$04, d0		; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
CODE_C39601:
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	jsr	CODE_C100F0		; JSL.l CODE_C100F0
	andi.w	#$00FF, d1		; PLP restores X8: clear high bytes
	andi.w	#$00FF, d2
	rts		; RTS

CODE_C3960F:
	; INC.b $01
	addq.b	#1, $01(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
	; STZ.b $02
	clr.b	$02(a5)
	rts		; RTS

CODE_C39616:
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS

DATA_C38C07_68k:
	dc.l	CODE_C38C6A
	dc.l	CODE_C38CB8

DATA_C38D99_68k:
	dc.l	CODE_C38DAD
	dc.l	CODE_C38D9D

DATA_C38F2B_68k:
	dc.l	CODE_C38F3B
	dc.l	CODE_C38F4D
	dc.l	CODE_C38F59
	dc.l	CODE_C38F33
