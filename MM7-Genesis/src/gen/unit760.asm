; ---------------------------------------------------------------------------
; unit760: Bank $C3 upper (shard c3b) object/stage routines. D = a5, DB = $80.
; ---------------------------------------------------------------------------

CODE_C3F5B5:
	; LDA.b $02
	move.b	$02(a5), d0
	bne	CODE_C3F5E4		; BNE.b CODE_C3F5E4
	; LDA.w $1DC8
	LDW	(W+$1DC8).w, d0
	cmpi.w	#$02E0, d0		; CMP.w #$02E0
	bhs	CODE_C3F5E1		; BCS.b CODE_C3F5E1
	; LDA.w $1DC5
	move.b	(W+$1DC6).w, d0
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	tst.w	d0
	cmpi.w	#$0C80, d0		; CMP.w #$0C80
	bhs	CODE_C3F5E1		; BCS.b CODE_C3F5E1
	move.b	#$17, d1		; LDX.b #$17
	; STX.w $00BA
	move.b	d1, (W+$00BA).w
	move.b	#$15, d1		; LDX.b #$15
	; STX.w $00BB
	move.b	d1, (W+$00BB).w
	move.b	#$02, d1		; LDX.b #$02
	; STX.w $00BC
	move.b	d1, (W+$00BC).w
	move.b	#$7F, d1		; LDX.b #$7F
	; STX.w $00BD
	move.b	d1, (W+$00BD).w
	; INC.b $02
	LDW	$02(a5), d3
	addq.w	#1, d3
	STW	d3, $02(a5)
CODE_C3F5E1:
	rts		; RTS
CODE_C3F5E4:
	move.b	#$02, d0		; LDA.b #$02
	; TSB.w $00BA
	or.b	d0, (W+$00BA).w		; TSB (Z flag not preserved)
	; LDX.b $04
	move.b	$04(a5), d1
	beq	CODE_C3F5F0		; BEQ.b CODE_C3F5F0
	; TRB.w $00BA with A=$02 (clear bit 1)
	andi.b	#$FD, (W+$00BA).w
CODE_C3F5F0:
	; LDA.w $1DC8
	LDW	(W+$1DC8).w, d0
	cmpi.w	#$02F0, d0		; CMP.w #$02F0
	blo	CODE_C3F60C		; BCC.b CODE_C3F60C
	; STZ.b $02
	clr.b	$02(a5)
	; STZ.w $00BB
	clr.b	(W+$00BB).w
	; STZ.w $00BC
	clr.b	(W+$00BC).w
	; STZ.w $00BD
	clr.b	(W+$00BD).w
	move.b	#$17, d0		; LDA.b #$17
	; STA.w $00BA
	move.b	d0, (W+$00BA).w
CODE_C3F60C:
	rts		; RTS

CODE_C3F778:
	move.b	#$66, d0		; LDA.b #$66
	; STA.b $05
	move.b	d0, $05(a5)
	move.b	#$60, d2		; LDY.b #$60
	; LDA.w DATA_80DD69
	move.b	(DATA_80DD69).l, d0
CODE_C3F781:
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$04, d0		; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	; INC.b $04
	addq.b	#1, $04(a5)
	; INC.b $04
	addq.b	#1, $04(a5)
	jsr	CODE_C03A3A		; JSL.l CODE_C03A3A
	move.b	#$1F, d0		; LDA.b #$1F
	jmp	CODE_C3F88C		; JMP.w CODE_C3F88C
CODE_C3F794:
	move.b	#$05, d0		; LDA.b #$05
	jsr	CODE_C02D96		; JSL.l CODE_C02D96
	move.b	#$72, d0		; LDA.b #$72
	; STA.b $05
	move.b	d0, $05(a5)
	move.b	#$6A, d2		; LDY.b #$6A
	; LDA.w DATA_80DD69+$01
	move.b	(DATA_80DD69+$01).l, d0
	bra	CODE_C3F781		; BRA.b CODE_C3F781

CODE_C3F7A5:
	; LDY.b $05
	move.b	$05(a5), d2
	; INC.b $05
	addq.b	#1, $05(a5)
	; INC.b $05
	addq.b	#1, $05(a5)
	; INC.b $04
	addq.b	#1, $04(a5)
	; INC.b $04
	addq.b	#1, $04(a5)
	jsr	CODE_C03A3A		; JSL.l CODE_C03A3A
	rts		; RTS

CODE_C3F7B4:
	; STZ.w $0BE8
	clr.b	(W+$0BE8).w
	move.b	#$02, d2		; LDY.b #$02
	move.b	#$0A, d1		; LDX.b #$0A
	; LDA.b $04
	move.b	$04(a5), d0
	cmpi.b	#$06, d0		; CMP.b #$06
	bne	CODE_C3F7C5		; BNE.b CODE_C3F7C5
	move.b	#$01, d2		; LDY.b #$01
	move.b	#$08, d1		; LDX.b #$08
CODE_C3F7C5:
	; STX.b $01
	move.b	d1, $01(a5)
	; STY.w $0BE9
	move.b	d2, (W+$0BE9).w
	move.b	#$1F, d0		; LDA.b #$1F
	; STA.b $06
	move.b	d0, $06(a5)
	rts		; RTS

CODE_C3FA02:
	; LDA.b $0B
	move.b	$0B(a5), d0
	bmi	CODE_C3FA2C		; BMI.b CODE_C3FA2C
	jsr	CODE_C1000F		; JSL.l CODE_C1000F
	move.b	d1, d0		; TXA
	beq	CODE_C3FA14		; BEQ.b CODE_C3FA14
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	jsr	CODE_C108DE		; JSL.l CODE_C108DE
	rts		; RTS
CODE_C3FA14:
	; STZ.w $0BE8
	clr.b	(W+$0BE8).w
	; STZ.w $0BE9
	clr.b	(W+$0BE9).w
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	; STZ.b $02
	clr.b	$02(a5)
	move.b	#$01, d0		; LDA.b #$01
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$80, d0		; LDA.b #$80
	; STA.b $00
	move.b	d0, $00(a5)
	jsr	CODE_C3FAAE		; JSR.w CODE_C3FAAE
	rts		; RTS
CODE_C3FA2C:
	jsr	CODE_C1023D		; JSL.l CODE_C1023D
	andi.b	#$03, d0		; AND.b #$03
	move.b	d0, d1		; TAX
	; LDA.w DATA_80DF37,x
	lea	(DATA_80DF37).l, a0
	move.b	(a0,d1.w), d0
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$08, d0		; LDA.b #$08
	; STA.b $01
	move.b	d0, $01(a5)
	; STZ.b $02
	clr.b	$02(a5)
	move.b	#$01, d0		; LDA.b #$01
	; STA.b $00
	move.b	d0, $00(a5)
	rts		; RTS

CODE_C3FA43:
	; LDA.w $1DC5
	move.b	(W+$1DC6).w, d0
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	tst.w	d0
	cmpi.w	#$0BB8, d0		; CMP.w #$0BB8
	blo	CODE_C3FA5F		; BCC.b CODE_C3FA5F
	cmpi.w	#$1148, d0		; CMP.w #$1148
	bhs	CODE_C3FA5F		; BCS.b CODE_C3FA5F
	; LDA.w $1DC8
	LDW	(W+$1DC8).w, d0
	cmpi.w	#$0100, d0		; CMP.w #$0100
	blo	CODE_C3FA5F		; BCC.b CODE_C3FA5F
	cmpi.w	#$0200, d0		; CMP.w #$0200
	blo	CODE_C3FA68		; BCC.b CODE_C3FA68
CODE_C3FA5F:
	jsr	CODE_C3FB57		; JSR.w CODE_C3FB57
	; INC.b $01
	addq.b	#1, $01(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
CODE_C3FA68:
	; LDA.w $0BE9
	move.b	(W+$0BE9).w, d0
	beq	CODE_C3FA75		; BEQ.b CODE_C3FA75
	jsr	CODE_C3FAD7		; JSR.w CODE_C3FAD7
	; STZ.w $0BE9
	clr.b	(W+$0BE9).w
CODE_C3FA75:
	rts		; RTS

CODE_C3FA78:
	jsr	CODE_C108DE		; JSL.l CODE_C108DE
	rts		; RTS

CODE_C3FA7D:
	; DEC.b $03
	subq.b	#1, $03(a5)
	bne	CODE_C3FA94		; BNE.b CODE_C3FA94
	jsr	CODE_C3FB2C		; JSR.w CODE_C3FB2C
	jsr	CODE_C1023D		; JSL.l CODE_C1023D
	andi.b	#$07, d0		; AND.b #$07
	move.b	d0, d1		; TAX
	; LDA.w DATA_80DF37,x
	lea	(DATA_80DF37).l, a0
	move.b	(a0,d1.w), d0
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$06, d0		; LDA.b #$06
	; STA.b $01
	move.b	d0, $01(a5)
CODE_C3FA94:
	bra	CODE_C3FA96		; BRA.b CODE_C3FA96
CODE_C3FA96:
	; LDA.w $1DC8
	LDW	(W+$1DC8).w, d0
	cmpi.w	#$0730, d0		; CMP.w #$0730
	blo	CODE_C3FAA8		; BCC.b CODE_C3FAA8
	; LDA.w $1DC5
	move.b	(W+$1DC6).w, d0
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	tst.w	d0
	cmpi.w	#$0B00, d0		; CMP.w #$0B00
	blo	CODE_C3FAAD		; BCC.b CODE_C3FAAD
CODE_C3FAA8:
	move.w	#$0004, d0		; LDA.w #$0004
	; STA.b $01
	move.b	d0, $01(a5)
	ror.w	#8, d0
	move.b	d0, $02(a5)
	ror.w	#8, d0
CODE_C3FAAD:
	rts		; RTS

CODE_C3FB94:
	; LDA.w $0C05
	move.b	(W+$0C06).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	tst.w	d0
	cmpi.w	#$10E7, d0		; CMP.w #$10E7
	blo	CODE_C3FBC8		; BCC.b CODE_C3FBC8
	; STZ.b $04
	clr.w	$04(a5)
	; STZ.b $06
	clr.w	$06(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
	move.b	#$80, d0		; LDA.b #$80
	; STA.b $00
	move.b	d0, $00(a5)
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
	; INC.w $0BC4
	addq.b	#1, (W+$0BC4).w
	; INC.w $0BC5
	addq.b	#1, (W+$0BC5).w
	; INC.w $0BC6
	addq.b	#1, (W+$0BC6).w
CODE_C3FBC8:
	rts		; RTS

CODE_C3FBC9:
	move.b	#$5B, d0		; LDA.b #$5B
	jsr	CODE_C031DA		; JSL.l CODE_C031DA
	; LDX.b $04
	move.b	$04(a5), d1
	; LDA.w DATA_80DF3B,x
	lea	(DATA_80DF3B).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.w $0004
	STW	d0, (W+$0004).w
	; LDA.w DATA_80DF3B+$02,x
	lea	(DATA_80DF3B+$02).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.w $0000
	STW	d0, (W+$0000).w
	; LDA.w DATA_80DF3B+$04,x
	lea	(DATA_80DF3B+$04).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.w $0002
	STW	d0, (W+$0002).w
	move.w	d1, -(sp)		; PHX (X8: pushed as word to keep high byte zero)
	jsr	CODE_C02CB5		; JSL.l CODE_C02CB5
	move.w	(sp)+, d1		; PLX
	; LDA.w DATA_80DF3B+$06,x
	lea	(DATA_80DF3B+$06).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.w $0004
	STW	d0, (W+$0004).w
	; LDA.w DATA_80DF3B+$08,x
	lea	(DATA_80DF3B+$08).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.w $0000
	STW	d0, (W+$0000).w
	; LDA.w DATA_80DF3B+$0A,x
	lea	(DATA_80DF3B+$0A).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.w $0002
	STW	d0, (W+$0002).w
	jsr	CODE_C02CB5		; JSL.l CODE_C02CB5
	; LDA.b $04
	move.b	$04(a5), d0
	addi.b	#$0C, d0		; ADC.b #$0C
	; STA.b $04
	move.b	d0, $04(a5)
	cmpi.b	#$30, d0		; CMP.b #$30
	blo	CODE_C3FC37		; BCC.b CODE_C3FC37
	; LDA.w $1DFA
	LDW	(W+$1DFA).w, d0
	addi.w	#$0100, d0		; ADC.w #$0100
	; STA.w $1DFA
	STW	d0, (W+$1DFA).w
	; STA.w $1DFC
	STW	d0, (W+$1DFC).w
	move.w	#$0008, d0		; LDA.w #$0008
	; STA.w $1E02
	STW	d0, (W+$1E02).w
	move.w	#$1138, d0		; LDA.w #$1138
	; STA.w $0C50
	STW	d0, (W+$0C50).w
	move.w	#$0070, d0		; LDA.w #$0070
	jsr	CODE_C30E73		; JSL.l CODE_C30E73
	move.b	#$06, d0		; LDA.b #$06
	; STA.b $01
	move.b	d0, $01(a5)
	rts		; RTS
CODE_C3FC37:
	move.b	#$08, d0		; LDA.b #$08
	; STA.b $05
	move.b	d0, $05(a5)
	move.b	#$04, d0		; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$F6, d0		; LDA.b #$F6
	move.b	#$03, d2		; LDY.b #$03
	jsr	CODE_C031B7		; JSL.l CODE_C031B7
	rts		; RTS

CODE_C3FC48:
	; DEC.b $05
	subq.b	#1, $05(a5)
	bne	CODE_C3FC50		; BNE.b CODE_C3FC50
	; DEC.b $01
	subq.b	#1, $01(a5)
	; DEC.b $01
	subq.b	#1, $01(a5)
CODE_C3FC50:
	rts		; RTS

CODE_C3FC51:
	; LDA.w $1DC5
	move.b	(W+$1DC6).w, d0
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	tst.w	d0
	; CMP.w $1DFA
	LDW	(W+$1DFA).w, d3
	cmp.w	d3, d0
	bne	CODE_C3FC6B		; BNE.b CODE_C3FC6B
	move.w	#$0003, d0		; LDA.w #$0003
	; STA.w $1E02
	STW	d0, (W+$1E02).w
	; INC.b $01
	addq.b	#1, $01(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
	move.b	#$24, d0		; LDA.b #$24
	; STA.b $04
	move.b	d0, $04(a5)
CODE_C3FC6B:
	rts		; RTS

CODE_C3FC6C:
	move.b	#$5B, d0		; LDA.b #$5B
	jsr	CODE_C031DA		; JSL.l CODE_C031DA
	; LDX.b $04
	move.b	$04(a5), d1
	; LDA.w DATA_80DF3B+$08,x
	lea	(DATA_80DF3B+$08).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.w $0000
	STW	d0, (W+$0000).w
	; LDA.w DATA_80DF3B+$0A,x
	lea	(DATA_80DF3B+$0A).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.w $0002
	STW	d0, (W+$0002).w
	move.w	#$0044, d0		; LDA.w #$0044
	; STA.w $0004
	STW	d0, (W+$0004).w
	jsr	CODE_C02CB5		; JSL.l CODE_C02CB5
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	move.b	#$08, d0		; LDA.b #$08
	; STA.b $05
	move.b	d0, $05(a5)
	move.b	#$0A, d1		; LDX.b #$0A
	; LDA.b $04
	move.b	$04(a5), d0
	subi.b	#$0C, d0		; SBC.b #$0C (carry set by SEP #$31 above)
	; STA.b $04
	move.b	d0, $04(a5)
	bpl	CODE_C3FCD7		; BPL.b CODE_C3FCD7
	; STZ.w $0BBF
	clr.b	(W+$0BBF).w
	; STZ.w $0BC0
	clr.b	(W+$0BC0).w
	; STZ.w $0BC1
	clr.b	(W+$0BC1).w
	; STZ.w $0BC2
	clr.b	(W+$0BC2).w
	; STZ.w $0BC3
	clr.b	(W+$0BC3).w
	; STZ.w $0BC4
	clr.b	(W+$0BC4).w
	; STZ.w $0BC5
	clr.b	(W+$0BC5).w
	; STZ.w $0BC6
	clr.b	(W+$0BC6).w
	move.w	#$19C0, d1		; LDX.w #$19C0
CODE_C3FCB9:
	; LDA.w $000A,x
	lea	(W+$000A).w, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	andi.w	#$00FF, d0		; AND.w #$00FF
	cmpi.w	#$004E, d0		; CMP.w #$004E
	beq	CODE_C3FCD1		; BEQ.b CODE_C3FCD1
	move.w	d1, d0		; TXA
	addi.w	#$0040, d0		; ADC.w #$0040
	move.w	d0, d1		; TAX
	cmpi.w	#$1DC0, d1		; CPX.w #$1DC0
	blo	CODE_C3FCB9		; BCC.b CODE_C3FCB9
CODE_C3FCCF:
	bra	CODE_C3FCCF		; BRA.b CODE_C3FCCF
CODE_C3FCD1:
	; STX.b $0E
	STW	d1, $0E(a5)
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	move.b	#$0C, d1		; LDX.b #$0C
CODE_C3FCD7:
	; STX.b $01
	move.b	d1, $01(a5)
	rts		; RTS

CODE_C3FCDA:
	; LDX.b $0E
	LDW	$0E(a5), d1
	; LDA.w $0000,x
	lea	(W+$0000).w, a0
	move.b	(a0,d1.w), d0
	bne	CODE_C3FCE7		; BNE.b CODE_C3FCE7
	; INC.b $01
	addq.b	#1, $01(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
CODE_C3FCE7:
	rts		; RTS

CODE_C3FCE8:
	; LDA.w $0C05
	move.b	(W+$0C06).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	tst.w	d0
	cmpi.w	#$11E7, d0		; CMP.w #$11E7
	blo	CODE_C3FD04		; BCC.b CODE_C3FD04
	; LDA.w $0C02
	LDW	(W+$0C02).w, d0
	cmpi.w	#$0000, d0		; CMP.w #$0000
	bne	CODE_C3FD04		; BNE.b CODE_C3FD04
	; STZ.b $04
	clr.w	$04(a5)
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
	jsr	CODE_C30F12		; JSL.l CODE_C30F12
CODE_C3FD04:
	rts		; RTS
