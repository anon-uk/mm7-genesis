; ---------------------------------------------------------------------------
; unit754: Bank $C3 upper (shard c3b) object/stage routines. D = a5, DB = $80.
; ---------------------------------------------------------------------------

CODE_C3A590:
	move.b	#$80, d0		; LDA.b #$80
	; STA.b $00
	move.b	d0, $00(a5)
	; LDA.w $0B75
	move.b	(W+$0B75).w, d0
	bne	CODE_C3A5AB		; BNE.b CODE_C3A5AB
	move.b	#$04, d0		; LDA.b #$04
	jsr	CODE_C02D96		; JSL.l CODE_C02D96
	; INC.w $0B7D
	addq.b	#1, (W+$0B7D).w
	jsr	CODE_C01739		; JSL.l CODE_C01739
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS
CODE_C3A5AB:
	jsr	CODE_C10831		; JSL.l CODE_C10831
	bne	CODE_C3A5FC		; BNE.b CODE_C3A5FC
	move.b	#$80, d0		; LDA.b #$80
	; STA.w $0000,x
	lea	(W+$0000).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$16, d0		; LDA.b #$16
	; STA.w $000A,x
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$06, d0		; LDA.b #$06
	; STA.w $000B,x
	lea	(W+$000B).w, a0
	move.b	d0, (a0,d1.w)
	move.w	a5, d0		; TDC
	subi.w	#$8000, d0
	; STA.w $000C,x
	lea	(W+$000C).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	jsr	CODE_C10831		; JSL.l CODE_C10831
	bne	CODE_C3A5FC		; BNE.b CODE_C3A5FC
	move.b	#$80, d0		; LDA.b #$80
	; STA.w $0000,x
	lea	(W+$0000).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$16, d0		; LDA.b #$16
	; STA.w $000A,x
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$08, d0		; LDA.b #$08
	; STA.w $000B,x
	lea	(W+$000B).w, a0
	move.b	d0, (a0,d1.w)
	move.w	a5, d0		; TDC
	subi.w	#$8000, d0
	; STA.w $000C,x
	lea	(W+$000C).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	jsr	CODE_C10831		; JSL.l CODE_C10831
	bne	CODE_C3A5FC		; BNE.b CODE_C3A5FC
	move.b	#$80, d0		; LDA.b #$80
	; STA.w $0000,x
	lea	(W+$0000).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$16, d0		; LDA.b #$16
	; STA.w $000A,x
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$09, d0		; LDA.b #$09
	; STA.w $000B,x
	lea	(W+$000B).w, a0
	move.b	d0, (a0,d1.w)
	move.w	a5, d0		; TDC
	subi.w	#$8000, d0
	; STA.w $000C,x
	lea	(W+$000C).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
CODE_C3A5FC:
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	; INC.b $06
	addq.b	#1, $06(a5)
	move.b	#$01, d0		; LDA.b #$01
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	; LDA.b $14
	move.b	$14(a5), d0
	addi.b	#$02, d0		; ADC.b #$02
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$04, d0		; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	rts		; RTS

CODE_C3A612:
	rts		; RTS

CODE_C3A613:
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	; LDA.b $0E
	move.b	$0E(a5), d0
	beq	CODE_C3A639		; BEQ.b CODE_C3A639
	; LDA.w $0BBF
	move.b	(W+$0BBF).w, d0
	bne	CODE_C3A639		; BNE.b CODE_C3A639
	; INC.w $0BBF
	addq.b	#1, (W+$0BBF).w
	move.b	#$06, d0		; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$F6, d0		; LDA.b #$F6
	move.b	#$03, d2		; LDY.b #$03
	jsr	CODE_C031B7		; JSL.l CODE_C031B7
	move.b	#$3C, d0		; LDA.b #$3C
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$33, d0		; LDA.b #$33
	jsr	CODE_C03205		; JSL.l CODE_C03205
CODE_C3A639:
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	rts		; RTS

CODE_C3A63E:
	; DEC.b $03
	subq.b	#1, $03(a5)
	bne	CODE_C3A650		; BNE.b CODE_C3A650
	move.b	#$08, d0		; LDA.b #$08
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$F0, d0		; LDA.b #$F0
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$02, d0		; LDA.b #$02
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
CODE_C3A650:
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS

CODE_C3A659:
	; DEC.b $03
	subq.b	#1, $03(a5)
	bne	CODE_C3A667		; BNE.b CODE_C3A667
	move.b	#$0A, d0		; LDA.b #$0A
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$03, d0		; LDA.b #$03
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
CODE_C3A667:
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS

CODE_C3A670:
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	; LDA.b $17
	move.b	$17(a5), d0
	bpl	CODE_C3A68D		; BPL.b CODE_C3A68D
	move.b	#$0C, d0		; LDA.b #$0C
	; STA.b $02
	move.b	d0, $02(a5)
	; STZ.b $18
	clr.w	$18(a5)
	move.w	#$0100, d0		; LDA.w #$0100
	; STA.b $1A
	STW	d0, $1A(a5)
	move.b	#$10, d0		; LDA.b #$10
	; STA.b $1C
	move.b	d0, $1C(a5)
	bra	CODE_C3A695		; BRA.b CODE_C3A695
CODE_C3A68D:
	beq	CODE_C3A695		; BEQ.b CODE_C3A695
	move.b	#$5C, d0		; LDA.b #$5C
	jsr	CODE_C03205		; JSL.l CODE_C03205
CODE_C3A695:
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS

CODE_C3A69A:
	jsr	CODE_C102BD		; JSL.l CODE_C102BD
	; LDA.b $08
	LDW	$08(a5), d0
	cmpi.w	#$0150, d0		; CMP.w #$0150
	bhs	CODE_C3A6C5		; BCS.b CODE_C3A6C5
	move.b	#$0E, d1		; LDX.b #$0E
	; STX.b $02
	move.b	d1, $02(a5)
	move.w	#$0150, d0		; LDA.w #$0150
	; STA.b $08
	STW	d0, $08(a5)
	move.w	#$FE00, d0		; LDA.w #$FE00
	; STA.b $1A
	STW	d0, $1A(a5)
	move.b	#$18, d1		; LDX.b #$18
	; STX.b $1C
	move.b	d1, $1C(a5)
	jsr	CODE_C02655		; JSL.l CODE_C02655
	move.b	#$31, d0		; LDA.b #$31
	jsr	CODE_C03205		; JSL.l CODE_C03205
CODE_C3A6C5:
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS

CODE_C3A6CC:
	jsr	CODE_C102BD		; JSL.l CODE_C102BD
	; LDA.b $08
	LDW	$08(a5), d0
	cmpi.w	#$0150, d0		; CMP.w #$0150
	bhs	CODE_C3A6F9		; BCS.b CODE_C3A6F9
	move.b	#$10, d1		; LDX.b #$10
	; STX.b $02
	move.b	d1, $02(a5)
	move.w	#$0150, d0		; LDA.w #$0150
	; STA.b $08
	STW	d0, $08(a5)
	move.w	#$0100, d0		; LDA.w #$0100
	; STA.b $1A
	STW	d0, $1A(a5)
	jsr	CODE_C02655		; JSL.l CODE_C02655
	move.b	#$04, d0		; LDA.b #$04
	jsr	CODE_C02D96		; JSL.l CODE_C02D96
	move.b	#$76, d0		; LDA.b #$76
	jsr	CODE_C03205		; JSL.l CODE_C03205
CODE_C3A6F9:
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS

CODE_C3A700:
	jsr	CODE_C10270		; JSL.l CODE_C10270
	; LDA.b $08
	LDW	$08(a5), d0
	cmpi.w	#$0080, d0		; CMP.w #$0080
	bhs	CODE_C3A71E		; BCS.b CODE_C3A71E
	; INC.w $0B7D
	addq.b	#1, (W+$0B7D).w
	jsr	CODE_C01739		; JSL.l CODE_C01739
	; STZ.w $0BBF
	clr.b	(W+$0BBF).w
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS
CODE_C3A71E:
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS

CODE_C3A80C:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JSR.w (DATA_C3A816,x)
	add.w	d3, d3
	lea	DATA_C3A816_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS

CODE_C3A84E:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JSR.w (DATA_C3A86A,x)
	add.w	d3, d3
	lea	DATA_C3A86A_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C100F0		; JSL.l CODE_C100F0
	bcc	CODE_C3A85E		; BCC.b CODE_C3A85E
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS
CODE_C3A85E:
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	andi.b	#$01, d0		; AND.b #$01
	beq	CODE_C3A869		; BEQ.b CODE_C3A869
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
CODE_C3A869:
	rts		; RTS

CODE_C3A8EB:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3		; JSR.w (DATA_C3A905,x)
	add.w	d3, d3
	lea	DATA_C3A905_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	; DEC.b $0C
	subq.b	#1, $0C(a5)
	beq	CODE_C3A900		; BEQ.b CODE_C3A900
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	andi.b	#$01, d0		; AND.b #$01
	beq	CODE_C3A8FF		; BEQ.b CODE_C3A8FF
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
CODE_C3A8FF:
	rts		; RTS
CODE_C3A900:
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS

CODE_C3A95B:
	; LDA.b $1D
	move.b	$1E(a5), d0
	lsl.w	#8, d0
	move.b	$1D(a5), d0
	tst.w	d0
	move.w	d0, -(sp)		; PHA
	move.w	#$0036, d0		; LDA.w #$0036
	jsr	CODE_C302A5		; JSL.l CODE_C302A5
	move.w	(sp)+, d0		; PLA
	; STA.b $1D
	move.b	d0, $1D(a5)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0
	; LDA.b $14
	move.b	$14(a5), d0
	; STA.b $1F
	move.b	d0, $1F(a5)
	; LDX.b $1D
	move.b	$1E(a5), d1
	lsl.w	#8, d1
	move.b	$1D(a5), d1
	tst.w	d1
	; LDA.w $0034,x
	lea	(W+$0034).w, a0
	move.b	(a0,d1.w), d0
	move	sr, d7		; SEP #$10 before branch: keep flags
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	move	d7, ccr
	beq	CODE_C3A980		; BEQ.b CODE_C3A980
	move.b	#$08, d0		; LDA.b #$08
	; STA.b $01
	move.b	d0, $01(a5)
	rts		; RTS
CODE_C3A980:
	; STZ.b $1C
	clr.b	$1C(a5)
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$07, d0		; AND.b #$07
	lsl.b	#1, d0		; ASL
	move.b	d0, d1		; TAX
	move.w	d1, d3		; JMP.w (DATA_C3A98B,x)
	add.w	d3, d3
	lea	DATA_C3A98B_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3AA45:
	; LDA.b $1F
	move.b	$1F(a5), d0
	; TSB.b $14
	or.b	d0, $14(a5)		; TSB (Z flag not preserved)
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3AA4E,x)
	add.w	d3, d3
	lea	DATA_C3AA4E_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3AA8A:
	; LDA.b $1F
	move.b	$1F(a5), d0
	; TSB.b $14
	or.b	d0, $14(a5)		; TSB (Z flag not preserved)
	; LDX.b $1D
	move.b	$1E(a5), d1
	lsl.w	#8, d1
	move.b	$1D(a5), d1
	tst.w	d1
	; LDA.w $0001,x
	lea	(W+$0001).w, a0
	move.b	(a0,d1.w), d0
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	cmpi.b	#$04, d0		; CMP.b #$04
	beq	CODE_C3AAA2		; BEQ.b CODE_C3AAA2
	blo	CODE_C3AAA2		; BCC.b CODE_C3AAA2
	move.b	#$08, d0		; LDA.b #$08
	; STA.b $01
	move.b	d0, $01(a5)
	rts		; RTS
CODE_C3AAA2:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3AAA7,x)
	add.w	d3, d3
	lea	DATA_C3AAA7_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3AAF0:
	; LDA.b $1F
	move.b	$1F(a5), d0
	; TSB.b $14
	or.b	d0, $14(a5)		; TSB (Z flag not preserved)
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3		; JMP.w (DATA_C3AAFD,x)
	add.w	d3, d3
	lea	DATA_C3AAFD_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C3ABAC:
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS

CODE_C3AF8A:
	; INC.b $01
	addq.b	#1, $01(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
	; STZ.b $02
	clr.b	$02(a5)
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	andi.w	#$FFF0, d0		; AND.w #$FFF0
	addi.w	#$0008, d0		; ADC.w #$0008
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	rts		; RTS

CODE_C3AFA0:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3		; JSR.w (DATA_C3AFA8,x)
	add.w	d3, d3
	lea	DATA_C3AFA8_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	andi.w	#$00FF, d1		; PLP restores X8 (callee may have left X16)
	andi.w	#$00FF, d2
	rts		; RTS

CODE_C3B0AA:
	; INC.b $01
	addq.b	#1, $01(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
	; STZ.b $02
	clr.b	$02(a5)
	rts		; RTS

CODE_C3B0B1:
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS

CODE_C3B0F8:
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $0F
	move.b	d0, $0F(a5)
	move.b	#$5A, d0		; LDA.b #$5A
	; STA.b $12
	move.b	d0, $12(a5)
	move.b	#$02, d0		; LDA.b #$02
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS

CODE_C3B10F:
	; LDX.b $0C
	LDW	$0C(a5), d1
	; LDA.w $0014,x
	lea	(W+$0014).w, a0
	move.b	(a0,d1.w), d0
	; STA.b $14
	move.b	d0, $14(a5)
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	rts		; RTS

CODE_C3B11F:
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS

CODE_C3B12D:
	; LDA.l $7EFD5D
	move.b	(WRAM7E+$7D5D).l, d0
	; STA.b $15
	move.b	d0, $15(a5)
	; LDA.l $7EFE5D
	move.b	(WRAM7E+$7E5D).l, d0
	ori.b	#$20, d0		; ORA.b #$20
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$5A, d0		; LDA.b #$5A
	; STA.b $12
	move.b	d0, $12(a5)
	move.b	#$07, d0		; LDA.b #$07
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	; STZ.b $0F
	clr.b	$0F(a5)
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	jsr	CODE_C3B15F		; JSR.w CODE_C3B15F
	rts		; RTS

CODE_C3B153:
	jsr	CODE_C03C17		; JSL.l CODE_C03C17
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	jsr	CODE_C3B15F		; JSR.w CODE_C3B15F
	rts		; RTS

CODE_C3B196:
	; INC.w $0BC6
	addq.b	#1, (W+$0BC6).w
	move.l	a5, -(sp)		; PHD
	; LDA.b $0C
	LDW	$0C(a5), d0
	move.w	d0, d3		; TCD: D = A (a5 = W + D)
	andi.l	#$0000FFFF, d3
	lea	(W).w, a5
	adda.l	d3, a5
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	movea.l	(sp)+, a5		; PLD
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$40, d0		; LDA.b #$40
	; STA.b $1A
	move.b	d0, $1A(a5)
	move.b	#$00, d0		; LDA.b #$00
	; STA.b $1B
	move.b	d0, $1B(a5)
	move.b	#$01, d0		; LDA.b #$01
	; STA.b $02
	move.b	d0, $02(a5)
	; STA.w $0BEF
	move.b	d0, (W+$0BEF).w
	move.b	#$0E, d0		; LDA.b #$0E
	; TRB.b $14 : $14 &= ~A  (Z unused)
	move.b	d0, d3
	not.b	d3
	and.b	d3, $14(a5)
	move.b	#$F2, d0		; LDA.b #$F2
	jsr	CODE_C031B7		; JSL.l CODE_C031B7
	rts		; RTS

DATA_C3A816_68k:
	dc.l	CODE_C3A81A
	dc.l	CODE_C3A83F

DATA_C3A86A_68k:
	dc.l	CODE_C3A86E
	dc.l	CODE_C3A8AF

DATA_C3A905_68k:
	dc.l	CODE_C3A909
	dc.l	CODE_C3A942

DATA_C3A98B_68k:
	dc.l	CODE_C3A99B
	dc.l	CODE_C3A99B
	dc.l	CODE_C3A99B
	dc.l	CODE_C3A99B
	dc.l	CODE_C3AA09
	dc.l	CODE_C3AA09
	dc.l	CODE_C3A99B
	dc.l	CODE_C3A99B

DATA_C3AA4E_68k:
	dc.l	CODE_C3ABB1
	dc.l	CODE_C3ABF8
	dc.l	CODE_C3AC0F
	dc.l	CODE_C3AC45
	dc.l	CODE_C3AC52
	dc.l	CODE_C3AC7C
	dc.l	CODE_C3AC88
	dc.l	CODE_C3AC88
	dc.l	CODE_C3ACEE
	dc.l	CODE_C3AD0B
	dc.l	CODE_C3AC33
	dc.l	CODE_C3AC70

DATA_C3AAA7_68k:
	dc.l	CODE_C3AAAD
	dc.l	CODE_C3AACB
	dc.l	CODE_C3AAE5

DATA_C3AAFD_68k:
	dc.l	CODE_C3AB01
	dc.l	CODE_C3AB4F

DATA_C3AFA8_68k:
	dc.l	CODE_C3AFAC
	dc.l	CODE_C3AFF9
