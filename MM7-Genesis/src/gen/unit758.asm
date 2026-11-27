; ---------------------------------------------------------------------------
; unit758: Bank $C3 upper (shard c3b) object/stage routines. D = a5, DB = $80.
; ---------------------------------------------------------------------------

CODE_C3E06F:
	jsr	CODE_C100F0		; JSL.l CODE_C100F0
	bcc	CODE_C3E079		; BCC.b CODE_C3E079
	jsr	CODE_C108DE		; JSL.l CODE_C108DE
CODE_C3E079:
	rts		; RTS
CODE_C3E07A:
	move.b	#$1E, d0		; LDA.b #$1E
	; STA.b $03
	move.b	d0, $03(a5)
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	; SBC.w $0C05
	move.b	(W+$0C06).w, d3
	lsl.w	#8, d3
	move.b	(W+$0C05).w, d3
	sub.w	d3, d0
	cmpi.w	#$0009, d0		; CMP.w #$0009
	bpl	CODE_C3E06F		; BPL.b CODE_C3E06F
	; LDA.w $0C25
	move.b	(W+$0C25).w, d0
	andi.b	#$02, d0		; AND.b #$02
	beq	CODE_C3E06F		; BEQ.b CODE_C3E06F
	; INC.b $01
	addq.b	#1, $01(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
	jsr	CODE_C30F12		; JSL.l CODE_C30F12
	; INC.w $0BBF
	addq.b	#1, (W+$0BBF).w
	; INC.w $0BC0
	addq.b	#1, (W+$0BC0).w
	; INC.w $0BC1
	addq.b	#1, (W+$0BC1).w
	; INC.w $0BC2
	addq.b	#1, (W+$0BC2).w
	; INC.w $0BC3
	addq.b	#1, (W+$0BC3).w
	jsr	CODE_C109CF		; JSL.l CODE_C109CF
	jsr	CODE_C10A0A		; JSL.l CODE_C10A0A
	jsr	CODE_C109AE		; JSL.l CODE_C109AE
	move.b	#$01, d0		; LDA.b #$01
	; STA.b $0E
	move.b	d0, $0E(a5)
	move.b	#$04, d0		; LDA.b #$04
	; STA.b $0F
	move.b	d0, $0F(a5)
	; LDA.b $0B
	move.b	$0B(a5), d0
	beq	CODE_C3E120		; BEQ.b CODE_C3E120
	; LDA.b $01
	move.b	$01(a5), d0
	cmpi.b	#$0C, d0		; CMP.b #$0C
	beq	CODE_C3E120		; BEQ.b CODE_C3E120
	; LDA.b $08
	LDW	$08(a5), d0
	subi.w	#$0400, d0		; SBC.w #$0400
	; STA.b $08
	STW	d0, $08(a5)
	; LDA.w $1DC8
	LDW	(W+$1DC8).w, d0
	subi.w	#$0400, d0		; SBC.w #$0400
	; STA.w $1DC8
	STW	d0, (W+$1DC8).w
	; STA.w $1DE1
	move.b	d0, (W+$1DE1).w
	ror.w	#8, d0
	move.b	d0, (W+$1DE2).w
	ror.w	#8, d0
	; LDA.w $0C08
	LDW	(W+$0C08).w, d0
	subi.w	#$0400, d0		; SBC.w #$0400
	; STA.w $0C08
	STW	d0, (W+$0C08).w
	; STA.w $0C21
	move.b	d0, (W+$0C21).w
	ror.w	#8, d0
	move.b	d0, (W+$0C22).w
	ror.w	#8, d0
	; LDA.w $0C88
	LDW	(W+$0C88).w, d0
	subi.w	#$0400, d0		; SBC.w #$0400
	; STA.w $0C88
	STW	d0, (W+$0C88).w
	; STA.w $0CA1
	move.b	d0, (W+$0CA1).w
	ror.w	#8, d0
	move.b	d0, (W+$0CA2).w
	ror.w	#8, d0
	; LDA.w $1DFE
	LDW	(W+$1DFE).w, d0
	subi.w	#$0400, d0		; SBC.w #$0400
	; STA.w $1DFE
	STW	d0, (W+$1DFE).w
	; STA.w $1DF6
	STW	d0, (W+$1DF6).w
	; LDA.w $1E00
	LDW	(W+$1E00).w, d0
	subi.w	#$0400, d0		; SBC.w #$0400
	; STA.w $1E00
	STW	d0, (W+$1E00).w
	; STA.w $1DF8
	STW	d0, (W+$1DF8).w
	; LDA.w $1E39
	move.b	(W+$1E3A).w, d0
	lsl.w	#8, d0
	move.b	(W+$1E39).w, d0
	tst.w	d0
	addi.w	#$0400, d0		; ADC.w #$0400
	; STA.w $1E39
	move.b	d0, (W+$1E39).w
	ror.w	#8, d0
	move.b	d0, (W+$1E3A).w
	ror.w	#8, d0
CODE_C3E120:
	rts		; RTS

CODE_C3E121:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3E126,x)
	add.w	d3, d3
	lea	DATA_C3E126_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3E1D4:
	move.b	#$06, d0		; LDA.b #$06
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$06, d0		; LDA.b #$06
	; STA.w $1E11
	move.b	d0, (W+$1E11).w
	move.b	#$41, d0		; LDA.b #$41
	jsr	CODE_C03205		; JSL.l CODE_C03205
	rts		; RTS

CODE_C3E1E4:
	jsr	CODE_C3E2C6		; JSR.w CODE_C3E2C6
	; LDX.b $0B
	move.b	$0B(a5), d1
	bne	CODE_C3E216		; BNE.b CODE_C3E216
	move.w	#$0B00, d0		; LDA.w #$0B00
	; CMP.w $1E18
	LDW	(W+$1E18).w, d3
	cmp.w	d3, d0
	bhs	CODE_C3E20F		; BCS.b CODE_C3E20F
	move.w	#$0400, d0		; LDA.w #$0400
	; STA.w $1E39
	move.b	d0, (W+$1E39).w
	ror.w	#8, d0
	move.b	d0, (W+$1E3A).w
	ror.w	#8, d0
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	addi.w	#$0100, d0		; ADC.w #$0100
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	move.b	#$04, d0		; LDA.b #$04
	; STA.w $1E11
	move.b	d0, (W+$1E11).w
	move.b	#$08, d0		; LDA.b #$08
	; STA.b $01
	move.b	d0, $01(a5)
	rts		; RTS
CODE_C3E20F:
	move.w	#$0002, d0		; LDA.w #$0002
	; STA.w $1E41
	move.b	d0, (W+$1E41).w
	ror.w	#8, d0
	move.b	d0, (W+$1E42).w
	ror.w	#8, d0
	rts		; RTS
CODE_C3E216:
	move.w	#$0700, d0		; LDA.w #$0700
	; CMP.w $1E18
	LDW	(W+$1E18).w, d3
	cmp.w	d3, d0
	blo	CODE_C3E238		; BCC.b CODE_C3E238
	move.w	#$0400, d0		; LDA.w #$0400
	; STA.w $1E39
	move.b	d0, (W+$1E39).w
	ror.w	#8, d0
	move.b	d0, (W+$1E3A).w
	ror.w	#8, d0
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	addi.w	#$0100, d0		; ADC.w #$0100
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	move.b	#$04, d0		; LDA.b #$04
	; STA.w $1E11
	move.b	d0, (W+$1E11).w
	move.b	#$08, d0		; LDA.b #$08
	; STA.b $01
	move.b	d0, $01(a5)
	rts		; RTS
CODE_C3E238:
	move.w	#$FFFE, d0		; LDA.w #$FFFE
	; STA.w $1E41
	move.b	d0, (W+$1E41).w
	ror.w	#8, d0
	move.b	d0, (W+$1E42).w
	ror.w	#8, d0
	rts		; RTS

CODE_C3E23F:
	move.b	#$0A, d0		; LDA.b #$0A
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$5E, d0		; LDA.b #$5E
	jsr	CODE_C03205		; JSL.l CODE_C03205
	rts		; RTS

CODE_C3E24A:
	move.w	#$0800, d0		; LDA.w #$0800
	; LDX.b $0B
	move.b	$0B(a5), d1
	beq	CODE_C3E256		; BEQ.b CODE_C3E256
	move.w	#$0D00, d0		; LDA.w #$0D00
CODE_C3E256:
	; STA.w $1DFA
	STW	d0, (W+$1DFA).w
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS

CODE_C3E355:
	; LDA.w $0C05
	move.b	(W+$0C06).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	tst.w	d0
	cmpi.w	#$0DE8, d0		; CMP.w #$0DE8
	bne	CODE_C3E396		; BNE.b CODE_C3E396
	; LDA.w $0C25
	move.b	(W+$0C25).w, d0
	andi.b	#$02, d0		; AND.b #$02
	beq	CODE_C3E396		; BEQ.b CODE_C3E396
	jsr	CODE_C30F12		; JSL.l CODE_C30F12
	; INC.w $0BBF
	addq.b	#1, (W+$0BBF).w
	; INC.w $0BC0
	addq.b	#1, (W+$0BC0).w
	; INC.w $0BC1
	addq.b	#1, (W+$0BC1).w
	; INC.w $0BC3
	addq.b	#1, (W+$0BC3).w
	jsr	CODE_C109CF		; JSL.l CODE_C109CF
	jsr	CODE_C10A0A		; JSL.l CODE_C10A0A
	jsr	CODE_C109AE		; JSL.l CODE_C109AE
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	; STZ.b $02
	clr.b	$02(a5)
	; STZ.b $03
	clr.b	$03(a5)
	jsr	CODE_C100F0		; JSL.l CODE_C100F0
	bcc	CODE_C3E396		; BCC.b CODE_C3E396
	jsr	CODE_C108DE		; JSL.l CODE_C108DE
CODE_C3E396:
	rts		; RTS

CODE_C3E397:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3E39C,x)
	add.w	d3, d3
	lea	DATA_C3E39C_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3E49A:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3E49F,x)
	add.w	d3, d3
	lea	DATA_C3E49F_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3E679:
	jsr	CODE_C1000F		; JSL.l CODE_C1000F
	move.b	d1, d0		; TXA
	beq	CODE_C3E685		; BEQ.b CODE_C3E685
	jsr	CODE_C108DE		; JSL.l CODE_C108DE
	rts		; RTS
CODE_C3E685:
	; LDA.b $0B
	move.b	$0B(a5), d0
	lsl.b	#1, d0		; ASL
	move.b	d0, d1		; TAX
	move.w	d1, d3		; JMP.w (DATA_C3E68C,x)
	add.w	d3, d3
	lea	DATA_C3E68C_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3E6DE:
	; DEC.b $03
	subq.b	#1, $03(a5)
	bne	CODE_C3E6E5		; BNE.b CODE_C3E6E5
	jsr	CODE_C3E6FE		; JSR.w CODE_C3E6FE
CODE_C3E6E5:
	; LDA.w $0B7E
	move.b	(W+$0B7E).w, d0
	bne	CODE_C3E6EB		; BNE.b CODE_C3E6EB
	rts		; RTS
CODE_C3E6EB:
	move.b	#$17, d0		; LDA.b #$17
	; STA.w $00BA
	move.b	d0, (W+$00BA).w
	; STZ.w $00BB
	clr.b	(W+$00BB).w
	; STZ.w $00BC
	clr.b	(W+$00BC).w
	; STZ.w $00BD
	clr.b	(W+$00BD).w
	jsr	CODE_C108DE		; JSL.l CODE_C108DE
	rts		; RTS

CODE_C3E82B:
	move.b	#$36, d0		; LDA.b #$36
	jsr	CODE_C10050		; JSL.l CODE_C10050
	move.b	d1, d0		; TXA
	lsr.b	#1, d0		; LSR
	; STA.w $000E
	move.b	d0, (W+$000E).w
	; LDA.b $0F
	move.b	$0F(a5), d0
	cmpi.b	#$FE, d0		; CMP.b #$FE
	bne	CODE_C3E842		; BNE.b CODE_C3E842
	; LDA.w $000E
	move.b	(W+$000E).w, d0
	beq	CODE_C3E847		; BEQ.b CODE_C3E847
	rts		; RTS
CODE_C3E842:
	; DEC.b $0F
	subq.b	#1, $0F(a5)
	beq	CODE_C3E847		; BEQ.b CODE_C3E847
	rts		; RTS
CODE_C3E847:
	; LDA.w $000E
	move.b	(W+$000E).w, d0
	cmpi.b	#$02, d0		; CMP.b #$02
	bhs	CODE_C3E85B		; BCS.b CODE_C3E85B
	; INC.b $0E
	addq.b	#1, $0E(a5)
	; INC.b $0E
	addq.b	#1, $0E(a5)
	; LDX.b $0E
	move.b	$0E(a5), d1
	; LDA.w DATA_80DD09+$01,x
	lea	(DATA_80DD09+$01).l, a0
	move.b	(a0,d1.w), d0
	; STA.b $0F
	move.b	d0, $0F(a5)
	bra	CODE_C3E860		; BRA.b CODE_C3E860
CODE_C3E85B:
	move.b	#$01, d0		; LDA.b #$01
	; STA.b $0F
	move.b	d0, $0F(a5)
	rts		; RTS
CODE_C3E860:
	; LDX.b $0E
	move.b	$0E(a5), d1
	; LDA.w DATA_80DD09,x
	lea	(DATA_80DD09).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.w $0004
	STW	d0, (W+$0004).w
	andi.w	#$007F, d0		; AND.w #$007F
	move.b	d0, d1		; TAX
	; LDA.w DATA_80DD2F,x
	lea	(DATA_80DD2F).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.w $0000
	STW	d0, (W+$0000).w
	; LDA.w DATA_80DD2F+$02,x
	lea	(DATA_80DD2F+$02).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.w $0002
	STW	d0, (W+$0002).w
	jsr	CODE_C10893		; JSL.l CODE_C10893
	bne	CODE_C3E8AE		; BNE.b CODE_C3E8AE
	; INC.w $0000,x
	lea	(W+$0000).w, a0
	addq.b	#1, (a0,d1.w)
	; STZ.w $0001,x
	lea	(W+$0001).w, a0
	clr.b	(a0,d1.w)
	; STZ.w $0002,x
	lea	(W+$0002).w, a0
	clr.b	(a0,d1.w)
	move.b	#$36, d0		; LDA.b #$36
	; STA.w $000A,x
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	; LDA.w $0004
	move.b	(W+$0004).w, d0
	bmi	CODE_C3E89B		; BMI.b CODE_C3E89B
	move.b	#$87, d0		; LDA.b #$87
	bra	CODE_C3E89D		; BRA.b CODE_C3E89D
CODE_C3E89B:
	move.b	#$84, d0		; LDA.b #$84
CODE_C3E89D:
	; STA.w $000B,x
	lea	(W+$000B).w, a0
	move.b	d0, (a0,d1.w)
	; LDA.w $0000
	LDW	(W+$0000).w, d0
	; STA.w $0005,x
	lea	(W+$0005).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	; LDA.w $0002
	LDW	(W+$0002).w, d0
	; STA.w $0008,x
	lea	(W+$0008).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
CODE_C3E8AE:
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	; INC.w $000E
	addq.b	#1, (W+$000E).w
	; LDA.b $0F
	move.b	$0F(a5), d0
	beq	CODE_C3E8C0		; BEQ.b CODE_C3E8C0
	cmpi.b	#$FF, d0		; CMP.b #$FF
	bne	CODE_C3E8BF		; BNE.b CODE_C3E8BF
	move.b	#$06, d0		; LDA.b #$06
	; STA.b $01
	move.b	d0, $01(a5)
CODE_C3E8BF:
	rts		; RTS
CODE_C3E8C0:
	bra	CODE_C3E847		; BRL.w CODE_C3E847

CODE_C3E8C3:
	move.b	#$36, d0		; LDA.b #$36
	jsr	CODE_C10050		; JSL.l CODE_C10050
	move.b	d1, d0		; TXA
	lsr.b	#1, d0		; LSR
	bne	CODE_C3E8D4		; BNE.b CODE_C3E8D4
	; STZ.w $0BEE
	clr.b	(W+$0BEE).w
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
CODE_C3E8D4:
	rts		; RTS

CODE_C3E8FA:
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$46, d2		; LDY.b #$46
	jsr	CODE_C0076F		; JSL.l CODE_C0076F
	move.b	#$0F, d0		; LDA.b #$0F
	; STA.w $098A
	move.b	d0, (W+$098A).w
	addq.b	#1, d0		; INC
	; STA.w $098D
	move.b	d0, (W+$098D).w
	move.b	#$10, d0		; LDA.b #$10
	; STA.w $0990
	move.b	d0, (W+$0990).w
	; STA.w $0993
	move.b	d0, (W+$0993).w
	move.b	#$30, d0		; LDA.b #$30
	; STA.w $0996
	move.b	d0, (W+$0996).w
	move.b	#$40, d0		; LDA.b #$40
	; STA.w $0999
	move.b	d0, (W+$0999).w
	move.b	#$01, d0		; LDA.b #$01
	; STA.w $099C
	move.b	d0, (W+$099C).w
	; STZ.w $099F
	clr.b	(W+$099F).w
	move.b	#$01, d0		; LDA.b #$01
	; STA.w $0BE8
	move.b	d0, (W+$0BE8).w
	; STZ.w $0BE9
	clr.b	(W+$0BE9).w
	rts		; RTS

CODE_C3E930:
	; LDA.b $04
	LDW	$04(a5), d0
	addi.w	#$0002, d0		; ADC.w #$0002
	andi.w	#$1FFF, d0		; AND.w #$1FFF
	; STA.b $04
	STW	d0, $04(a5)
	; ADC.w $1DC5
	move.b	(W+$1DC6).w, d3
	lsl.w	#8, d3
	move.b	(W+$1DC5).w, d3
	add.w	d3, d0
	; STA.b $06
	STW	d0, $06(a5)
	; LDA.w $0BE9
	move.b	(W+$0BE9).w, d0
	beq	CODE_C3E951		; BEQ.b CODE_C3E951
	move.b	#$04, d0		; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	; STZ.w $0BE8
	clr.b	(W+$0BE8).w
CODE_C3E951:
	rts		; RTS

CODE_C3E954:
	; LDA.b $04
	LDW	$04(a5), d0
	; ADC.w $1DC5
	move.b	(W+$1DC6).w, d3
	lsl.w	#8, d3
	move.b	(W+$1DC5).w, d3
	add.w	d3, d0
	; STA.b $06
	STW	d0, $06(a5)
	rts		; RTS

DATA_C3E126_68k:
	dc.l	CODE_C3E12C
	dc.l	CODE_C3E168
	dc.l	CODE_C3E199

DATA_C3E39C_68k:
	dc.l	CODE_C3E3A4
	dc.l	CODE_C3E3D0
	dc.l	CODE_C3E3FA
	dc.l	CODE_C3E443

DATA_C3E49F_68k:
	dc.l	CODE_C3E4A7
	dc.l	CODE_C3E4ED
	dc.l	CODE_C3E540
	dc.l	CODE_C3E54D

DATA_C3E68C_68k:
	dc.l	CODE_C3E692
	dc.l	CODE_C3E6C0
	dc.l	CODE_C3E6C8
