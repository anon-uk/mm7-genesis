; ---------------------------------------------------------------------------
; unit588: Bank $C2 routines CODE_C2B4D2 .. CODE_C2B69D (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit588.notes.md.
; ---------------------------------------------------------------------------

CODE_C2B4D2:
	move	(sp)+, ccr			; PLP
	andi	#$EE, ccr			; CLC
	rts			; RTS
CODE_C2B4D5:
	jsr	CODE_C2B759			; JSR.w CODE_C2B759
	bcc	CODE_C2B4E5
CODE_C2B4DA:
	; SEP.b #$20
	move.b	#$0A, d0			; LDA.b #$0A
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$02, d0			; LDA.b #$02
	jsr	CODE_C2B77F			; JSR.w CODE_C2B77F
CODE_C2B4E5:
	bra	CODE_C2B69D
CODE_C2B4E8:
	jsr	CODE_C2B78C			; JSR.w CODE_C2B78C
	; LDA.b $39
	move.b	$39(a5), d0
	btst	#7, d0			; BIT.b #$80
	beq	CODE_C2B4FD
	move.b	#$0C, d0			; LDA.b #$0C
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$03, d0			; LDA.b #$03
	jsr	CODE_C2B77F			; JSR.w CODE_C2B77F
	bra	CODE_C2B51A
CODE_C2B4FD:
	bra	CODE_C2B69D
CODE_C2B500:
	jsr	CODE_C2B78C			; JSR.w CODE_C2B78C
	; LDA.b $39
	move.b	$39(a5), d0
	beq	CODE_C2B530
	btst	#7, d0			; BIT.b #$80
	beq	CODE_C2B51A
	clr.b	$1A(a5)			; STZ.b $1A
	clr.b	$1B(a5)			; STZ.b $1B
	move.b	#$0E, d0			; LDA.b #$0E
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$04, d0			; LDA.b #$04
	jsr	CODE_C2B77F			; JSR.w CODE_C2B77F
	bra	CODE_C2B530
CODE_C2B51A:
	; REP.b #$20
	; LDA.b $38
	move.w	$38(a5), d0
	ror.w	#8, d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	move.b	d0, d1			; TAX
	; LDA.l DATA_C2B854-$01,x
	lea	DATA_C2B854-1, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	andi.w	#$FF00, d0			; AND.w #$FF00
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	clr.w	$18(a5)			; STZ.b $18
	jsr	CODE_C2B5D4			; JSR.w CODE_C2B5D4
CODE_C2B530:
	bra	CODE_C2B69D
CODE_C2B533:
	; REP.b #$30
	move.w	#$0000, d1			; LDX.w #$0000
	; LDA.b $14
	move.w	$14(a5), d0
	ror.w	#8, d0
	btst	#7, d0			; BIT.w #$0080
	beq	CODE_C2B542
	move.w	#$0002, d1			; LDX.w #$0002
CODE_C2B542:
	; LDA.b $1A
	move.w	$1A(a5), d0
	ror.w	#8, d0
	; CLC
	; ADC.l DATA_C2B59C,x
	lea	DATA_C2B59C, a1
	move.b	1(a1,d1.w), d3
	lsl.w	#8, d3
	move.b	(a1,d1.w), d3
	add.w	d3, d0
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	cmpi.w	#$0320, d0			; CMP.w #$0320
	bmi	CODE_C2B555
	move.w	#$0800, d0			; LDA.w #$0800
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
CODE_C2B555:
	jsr	CODE_C10270			; JSL.l CODE_C10270
	; REP.b #$20
	; LDA.b $14
	move.w	$14(a5), d0
	ror.w	#8, d0
	btst	#7, d0			; BIT.w #$0080
	bne	CODE_C2B569
	move.w	#$B67D, d0			; LDA.w #DATA_80B67D
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	bra	CODE_C2B56E
CODE_C2B569:
	move.w	#$B686, d0			; LDA.w #DATA_80B686
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
CODE_C2B56E:
	jsr	CODE_C10301			; JSL.l CODE_C10301
	; SEP.b #$20
	; LDA.b $14
	move.b	$14(a5), d0
	btst	#7, d0			; BIT.b #$80
	bne	CODE_C2B582
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	beq	CODE_C2B599
	bra	CODE_C2B588
CODE_C2B582:
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#0, d0			; BIT.b #$01
	beq	CODE_C2B599
CODE_C2B588:
	move.b	#$4E, d0			; LDA.b #$4E
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	move.b	#$10, d0			; LDA.b #$10
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$05, d0			; LDA.b #$05
	jsr	CODE_C2B77F			; JSR.w CODE_C2B77F
	bra	CODE_C2B5BB
CODE_C2B599:
	bra	CODE_C2B69D
CODE_C2B5A0:
	jsr	CODE_C2B78C			; JSR.w CODE_C2B78C
	; LDA.b $39
	move.b	$39(a5), d0
	beq	CODE_C2B5D1
	btst	#7, d0			; BIT.b #$80
	beq	CODE_C2B5BB
	move.b	#$00, d0			; LDA.b #$00
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C2B77F			; JSR.w CODE_C2B77F
	jsr	CODE_C30163			; JSL.l CODE_C30163
	jmp	CODE_C2B3D3
CODE_C2B5BB:
	; REP.b #$20
	; LDA.b $38
	move.w	$38(a5), d0
	ror.w	#8, d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	move.w	d0, d1			; TAX
	; LDA.l DATA_C2B85D-$01,x
	lea	DATA_C2B85D-1, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	andi.w	#$FF00, d0			; AND.w #$FF00
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	clr.w	$18(a5)			; STZ.b $18
	jsr	CODE_C2B5D4			; JSR.w CODE_C2B5D4
CODE_C2B5D1:
	bra	CODE_C2B69D
CODE_C2B5D4:
	; LDA.b $14
	move.w	$14(a5), d0
	ror.w	#8, d0
	btst	#6, d0			; BIT.w #$0040
	beq	CODE_C2B5E3
	move.w	#$0000, d0			; LDA.w #$0000
	; SEC
	; SBC.b $18
	move.w	$18(a5), d3
	ror.w	#8, d3
	sub.w	d3, d0
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
CODE_C2B5E3:
	; LDA.b $14
	move.w	$14(a5), d0
	ror.w	#8, d0
	btst	#7, d0			; BIT.w #$0080
	beq	CODE_C2B5F2
	move.w	#$0000, d0			; LDA.w #$0000
	; SEC
	; SBC.b $1A
	move.w	$1A(a5), d3
	ror.w	#8, d3
	sub.w	d3, d0
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
CODE_C2B5F2:
	jsr	CODE_C102CD			; JSL.l CODE_C102CD
	rts			; RTS
CODE_C2B5F7:
	move	sr, -(sp)			; PHP
	; SEP.b #$30
	move.b	#$03, d0			; LDA.b #$03
	; STA.b $34
	move.b	d0, $34(a5)
	move.b	#$13, d0			; LDA.b #$13
	; STA.b $28
	move.b	d0, $28(a5)
	move.b	#$DC, d0			; LDA.b #$DC
	jsr	CODE_C2B683			; JSR.w CODE_C2B683
	andi.b	#$FF, d0			; AND.b #$FF
	bne	CODE_C2B66C
	clr.b	$34(a5)			; STZ.b $34
	move.b	#$15, d0			; LDA.b #$15
	; STA.b $28
	move.b	d0, $28(a5)
	move.b	#$E7, d0			; LDA.b #$E7
	jsr	CODE_C2B683			; JSR.w CODE_C2B683
	andi.b	#$FF, d0			; AND.b #$FF
	bne	CODE_C2B67C
	move.b	#$DC, d0			; LDA.b #$DC
	jsr	CODE_C2B683			; JSR.w CODE_C2B683
	andi.b	#$FF, d0			; AND.b #$FF
	bne	CODE_C2B67C
	addq.b	#1, $34(a5)			; INC.b $34
	move.b	#$35, d0			; LDA.b #$35
	; STA.b $28
	move.b	d0, $28(a5)
	move.b	#$E7, d0			; LDA.b #$E7
	; STA.b $36
	move.b	d0, $36(a5)
	jsr	CODE_C2B683			; JSR.w CODE_C2B683
	andi.b	#$FF, d0			; AND.b #$FF
	bne	CODE_C2B63F
	move.b	#$DC, d0			; LDA.b #$DC
	; STA.b $36
	move.b	d0, $36(a5)
	jsr	CODE_C2B683			; JSR.w CODE_C2B683
	andi.b	#$FF, d0			; AND.b #$FF
	beq	CODE_C2B652
CODE_C2B63F:
	move.b	#$25, d0			; LDA.b #$25
	; STA.b $28
	move.b	d0, $28(a5)
	; LDA.b $36
	move.b	$36(a5), d0
	jsr	CODE_C2B683			; JSR.w CODE_C2B683
	andi.b	#$FF, d0			; AND.b #$FF
	beq	CODE_C2B66C
	move.b	#$03, d0			; LDA.b #$03
	; STA.b $34
	move.b	d0, $34(a5)
	bra	CODE_C2B66C
CODE_C2B652:
	addq.b	#1, $34(a5)			; INC.b $34
	move.b	#$45, d0			; LDA.b #$45
	; STA.b $28
	move.b	d0, $28(a5)
	move.b	#$E7, d0			; LDA.b #$E7
	jsr	CODE_C2B683			; JSR.w CODE_C2B683
	andi.b	#$FF, d0			; AND.b #$FF
	bne	CODE_C2B66C
	move.b	#$DC, d0			; LDA.b #$DC
	jsr	CODE_C2B683			; JSR.w CODE_C2B683
	andi.b	#$FF, d0			; AND.b #$FF
	bne	CODE_C2B66C
	addq.b	#1, $34(a5)			; INC.b $34
CODE_C2B66C:
	; LDA.b $34
	move.b	$34(a5), d0
	move.b	d0, d1			; TAX
	lsl.b	#1, d0			; ASL
	; STA.b $02
	move.b	d0, $02(a5)
	; LDA.l DATA_C2B67F,x
	lea	DATA_C2B67F, a1
	move.b	(a1,d1.w), d0
	jsr	CODE_C2B77F			; JSR.w CODE_C2B77F
	move	(sp)+, ccr			; PLP
	ori	#$11, ccr			; SEC
	rts			; RTS
CODE_C2B67C:
	move	(sp)+, ccr			; PLP
	andi	#$EE, ccr			; CLC
	rts			; RTS
CODE_C2B683:
	move	sr, -(sp)			; PHP
	; STA.b $27
	move.b	d0, $27(a5)
	; LDA.b $14
	move.b	$14(a5), d0
	btst	#7, d0			; BIT.b #$80
	beq	CODE_C2B695
	; LDA.b $28
	move.b	$28(a5), d0
	bmi	CODE_C2B695
	eori.b	#$FF, d0			; EOR.b #$FF
	addq.b	#1, d0			; INC
	; STA.b $28
	move.b	d0, $28(a5)
CODE_C2B695:
	; LDA.b $27
	move.b	$27(a5), d0
	jsr	CODE_C106AD			; JSL.l CODE_C106AD
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2B69D:
	move	sr, -(sp)			; PHP
	; SEP.b #$30
	; LDA.b $33
	move.b	$33(a5), d0
	; TSB.b $14
	or.b	d0, $14(a5)
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $30
	move.b	d0, $30(a5)
	jsr	CODE_C2B6DA			; JSR.w CODE_C2B6DA
	bne.s	CODE_C2B6AB_sk
	jmp	CODE_C2B6C5
CODE_C2B6AB_sk:
	bcc.s	CODE_C2B6AD_sk
	jmp	CODE_C2B6C5
CODE_C2B6AD_sk:
	bmi.s	CODE_C2B6AF_sk
	jmp	CODE_C2B6C1
CODE_C2B6AF_sk:
	jsr	CODE_C10165			; JSL.l CODE_C10165
	move.b	#$04, d0			; LDA.b #$04
	jsr	CODE_C107BF			; JSL.l CODE_C107BF
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	jmp	CODE_C2B6D8
