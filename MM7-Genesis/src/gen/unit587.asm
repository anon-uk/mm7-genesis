; ---------------------------------------------------------------------------
; unit587: Bank $C2 routines CODE_C2B09E .. CODE_C2B495 (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit587.notes.md.
; ---------------------------------------------------------------------------

CODE_C2B09E:
	; REP.b #$20
	; LDA.w $000E
	move.w	(W+$000E).w, d0
	ror.w	#8, d0
	; CLC
	; ADC.b $08
	move.w	$08(a5), d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$20
	rts			; RTS
CODE_C2B0D6:
	jsr	CODE_C2B285			; JSR.w CODE_C2B285
	beq	CODE_C2B0DE
	jmp	CODE_C2B213
CODE_C2B0DE:
	; LDA.b $17
	move.b	$17(a5), d0
	bmi	CODE_C2B0E7
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	rts			; RTS
CODE_C2B0E7:
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$FC, d0			; AND.b #$FC
	; STA.w $0000
	move.b	d0, (W+$0000).w
	; LDA.b $14
	move.b	$14(a5), d0
	; REP.b #$20
	lsl.w	#1, d0			; ASL
	lsl.w	#1, d0			; ASL
	ror.w	#8, d0			; XBA
	; SEP.b #$20
	andi.b	#$03, d0			; AND.b #$03
	move.b	d0, d1			; TAX
	; LDA.w DATA_80B57E,x
	lea	DATA_80B57E, a1
	move.b	(a1,d1.w), d0
	; ORA.w $0000
	or.b	(W+$0000).w, d0
	; STA.b $0B
	move.b	d0, $0B(a5)
	move.b	d1, d0			; TXA
	lsl.b	#1, d0			; ASL
	lsl.b	#1, d0			; ASL
	move.b	d0, d1			; TAX
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; CLC
	; ADC.w DATA_80B586,x
	lea	DATA_80B586, a1
	move.b	1(a1,d1.w), d3
	lsl.w	#8, d3
	move.b	(a1,d1.w), d3
	add.w	d3, d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; CLC
	; ADC.w DATA_80B586+$02,x
	lea	DATA_80B586+2, a1
	move.b	1(a1,d1.w), d3
	lsl.w	#8, d3
	move.b	(a1,d1.w), d3
	add.w	d3, d0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$20
	jmp	CODE_C2B174
CODE_C2B209:
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$02, d0			; AND.b #$02
	move.b	d0, d1			; TAX
	move.w	d1, d3			; JMP.w (DATA_C2B201,x)
	add.w	d3, d3
	lea	DATA_C2B201_68k_c2b, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2B31A:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C2B320,x)
	add.w	d3, d3
	lea	DATA_C2B320_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	rts			; RTS
CODE_C2B328:
	move	sr, -(sp)			; PHP
	jsr	CODE_C3024A			; JSL.l CODE_C3024A
	clr.b	$02(a5)			; STZ.b $02
	; LDA.b $14
	move.b	$14(a5), d0
	; STA.b $33
	move.b	d0, $33(a5)
	clr.b	$38(a5)			; STZ.b $38
	clr.b	$39(a5)			; STZ.b $39
	jsr	CODE_C30163			; JSL.l CODE_C30163
	; LDA.b $0B
	move.b	$0B(a5), d0
	lsl.b	#1, d0			; ASL
	move.b	d0, d1			; TAX
	move.w	d1, d3			; JMP.w (DATA_C2B342,x)
	add.w	d3, d3
	lea	DATA_C2B342_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2B34A:
	move.b	#$80, d0			; LDA.b #$80
	; TSB.b $14
	or.b	d0, $14(a5)
	; TSB.b $33
	or.b	d0, $33(a5)
CODE_C2B350:
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$02, d0			; LDA.b #$02
	jsr	CODE_C2B77F			; JSR.w CODE_C2B77F
	jsr	CODE_C2B371			; JSR.w CODE_C2B371
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2B35E:
	move.b	#$80, d0			; LDA.b #$80
	; TSB.b $14
	or.b	d0, $14(a5)
	; TSB.b $33
	or.b	d0, $33(a5)
CODE_C2B364:
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C2B77F			; JSR.w CODE_C2B77F
	jsr	CODE_C2B371			; JSR.w CODE_C2B371
	jsr	CODE_C2B3D3			; JSR.w CODE_C2B3D3
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2B371:
	move	sr, -(sp)			; PHP
	; REP.b #$20
	; LDA.b $14
	move.w	$14(a5), d0
	ror.w	#8, d0
	btst	#7, d0			; BIT.w #$0080
	bne	CODE_C2B387
	move.w	#$FE00, d0			; LDA.w #$FE00
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	move.w	#$B62C, d0			; LDA.w #DATA_80B62C
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	bra	CODE_C2B391
CODE_C2B387:
	move.w	#$0200, d0			; LDA.w #$0200
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	move.w	#$B623, d0			; LDA.w #DATA_80B623
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
CODE_C2B391:
	move.w	#$0008, d0			; LDA.w #$0008
	; STA.b $34
	ror.w	#8, d0
	move.w	d0, $34(a5)
	ror.w	#8, d0
CODE_C2B396:
	jsr	CODE_C10270			; JSL.l CODE_C10270
	jsr	CODE_C10301			; JSL.l CODE_C10301
	move.w	#$0025, d0			; LDA.w #$0025
	move.w	d0, d3			; BIT.w #$0003
	andi.w	#$0003, d3
	bne	CODE_C2B3AA
	; DEC.b $34
	move.w	$34(a5), d3
	ror.w	#8, d3
	subq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, $34(a5)
	ror.w	#8, d3
	bne	CODE_C2B396
CODE_C2B3AA:
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2B3AC:
	move	sr, -(sp)			; PHP
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C2B3B4,x)
	add.w	d3, d3
	lea	DATA_C2B3B4_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2B3C6:
	jsr	CODE_C2B78C			; JSR.w CODE_C2B78C
	; LDA.b $39
	move.b	$39(a5), d0
	btst	#0, d0			; BIT.b #$01
	beq	CODE_C2B403
	btst	#7, d0			; BIT.b #$80
	beq	CODE_C2B3ED
CODE_C2B3D3:
	jsr	CODE_C2B495			; JSR.w CODE_C2B495
	bcc	CODE_C2B3DB
	jmp	CODE_C2B4DA
CODE_C2B3DB:
	jsr	CODE_C2B5F7			; JSR.w CODE_C2B5F7
	bcc	CODE_C2B3ED
	; LDA.b $34
	move.b	$34(a5), d0
	beq	CODE_C2B3ED
	subq.b	#1, d0			; DEC
	beq	CODE_C2B41E
	subq.b	#1, d0			; DEC
	beq	CODE_C2B449
	bra	CODE_C2B47C
CODE_C2B3ED:
	; REP.b #$20
	; LDA.b $38
	move.w	$38(a5), d0
	ror.w	#8, d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	move.b	d0, d1			; TAX
	; LDA.l DATA_C2B7D7-$01,x
	lea	DATA_C2B7D7-1, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	andi.w	#$FF00, d0			; AND.w #$FF00
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	clr.w	$1A(a5)			; STZ.b $1A
	jsr	CODE_C2B5D4			; JSR.w CODE_C2B5D4
CODE_C2B403:
	jmp	CODE_C2B69D
CODE_C2B406:
	; SEP.b #$20
	move.b	#$00, d0			; LDA.b #$00
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C2B77F			; JSR.w CODE_C2B77F
	bra	CODE_C2B3D3
CODE_C2B413:
	jsr	CODE_C2B78C			; JSR.w CODE_C2B78C
	; LDA.b $39
	move.b	$39(a5), d0
	beq	CODE_C2B43B
	btst	#7, d0			; BIT.b #$80
	bne	CODE_C2B406
CODE_C2B41E:
	; REP.b #$20
	; LDA.b $38
	move.w	$38(a5), d0
	ror.w	#8, d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	move.b	d0, d1			; TAX
	; LDA.l DATA_C2B801-$01,x
	lea	DATA_C2B801-1, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	andi.w	#$FF00, d0			; AND.w #$FF00
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; LDA.l DATA_C2B83B-$01,x
	lea	DATA_C2B83B-1, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	andi.w	#$FF00, d0			; AND.w #$FF00
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	jsr	CODE_C2B5D4			; JSR.w CODE_C2B5D4
CODE_C2B43B:
	jmp	CODE_C2B69D
CODE_C2B43E:
	jsr	CODE_C2B78C			; JSR.w CODE_C2B78C
	; LDA.b $39
	move.b	$39(a5), d0
	beq	CODE_C2B466
	btst	#7, d0			; BIT.b #$80
	bne	CODE_C2B406
CODE_C2B449:
	; REP.b #$20
	; LDA.b $38
	move.w	$38(a5), d0
	ror.w	#8, d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	move.b	d0, d1			; TAX
	; LDA.l DATA_C2B801-$01,x
	lea	DATA_C2B801-1, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	andi.w	#$FF00, d0			; AND.w #$FF00
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; LDA.l DATA_C2B81E-$01,x
	lea	DATA_C2B81E-1, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	andi.w	#$FF00, d0			; AND.w #$FF00
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	jsr	CODE_C2B5D4			; JSR.w CODE_C2B5D4
CODE_C2B466:
	jmp	CODE_C2B69D
CODE_C2B469:
	jsr	CODE_C2B78C			; JSR.w CODE_C2B78C
	; LDA.b $39
	move.b	$39(a5), d0
	beq	CODE_C2B492
	btst	#7, d0			; BIT.b #$80
	beq	CODE_C2B47C
	; LDA.b $14
	move.b	$14(a5), d0
	eori.b	#$40, d0			; EOR.b #$40
	; STA.b $14
	move.b	d0, $14(a5)
	bra	CODE_C2B406
CODE_C2B47C:
	; REP.b #$20
	; LDA.b $38
	move.w	$38(a5), d0
	ror.w	#8, d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	move.b	d0, d1			; TAX
	; LDA.l DATA_C2B7E9-$01,x
	lea	DATA_C2B7E9-1, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	andi.w	#$FF00, d0			; AND.w #$FF00
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	clr.w	$1A(a5)			; STZ.b $1A
	jsr	CODE_C2B5D4			; JSR.w CODE_C2B5D4
CODE_C2B492:
	jmp	CODE_C2B69D
CODE_C2B495:
	move	sr, -(sp)			; PHP
	; SEP.b #$20
	; LDA.b $0B
	move.b	$0B(a5), d0
	cmpi.b	#$03, d0			; CMP.b #$03
	beq.s	CODE_C2B49C_sk
	jmp	CODE_C2B4D2
CODE_C2B49C_sk:
	; LDA.b $14
	move.b	$14(a5), d0
	btst	#7, d0			; BIT.b #$80
	bne.s	CODE_C2B4A2_sk
	jmp	CODE_C2B4D2
CODE_C2B4A2_sk:
	jsr	CODE_C2B759			; JSR.w CODE_C2B759
	bcs.s	CODE_C2B4A7_sk
	jmp	CODE_C2B4D2
CODE_C2B4A7_sk:
	move.b	#$53, d0			; LDA.b #$53
	; STA.b $28
	move.b	d0, $28(a5)
	move.b	#$F7, d0			; LDA.b #$F7
	jsr	CODE_C106AD			; JSL.l CODE_C106AD
	andi.b	#$FF, d0			; AND.b #$FF
	beq.s	CODE_C2B4B5_sk
	jmp	CODE_C2B4D2
CODE_C2B4B5_sk:
	move.b	#$09, d0			; LDA.b #$09
	jsr	CODE_C106AD			; JSL.l CODE_C106AD
	andi.b	#$FF, d0			; AND.b #$FF
	beq.s	CODE_C2B4BF_sk
	jmp	CODE_C2B4D2
CODE_C2B4BF_sk:
	clr.b	$18(a5)			; STZ.b $18
	clr.b	$19(a5)			; STZ.b $19
	clr.b	$1A(a5)			; STZ.b $1A
	clr.b	$1B(a5)			; STZ.b $1B
	move.b	#$80, d0			; LDA.b #$80
	; TRB.b $14
	move.b	d0, d5
	not.b	d5
	and.b	d5, $14(a5)
	; TRB.b $33
	move.b	d0, d5
	not.b	d5
	and.b	d5, $33(a5)
	move	(sp)+, ccr			; PLP
	ori	#$11, ccr			; SEC
	rts			; RTS
	even
DATA_C2B201_68k_c2b:
	dc.l	CODE_C2B213
	dc.l	CODE_C2B22D
	dc.l	CODE_C2B209
	dc.l	CODE_C2B209
	even
DATA_C2B320_68k:
	dc.l	CODE_C2B328
	dc.l	CODE_C2B3AC
	dc.l	CODE_C2B7CB
	dc.l	CODE_C2B7D2
	even
DATA_C2B342_68k:
	dc.l	CODE_C2B350
	dc.l	CODE_C2B34A
	dc.l	CODE_C2B364
	dc.l	CODE_C2B35E
	even
DATA_C2B3B4_68k:
	dc.l	CODE_C2B3C6
	dc.l	CODE_C2B413
	dc.l	CODE_C2B43E
	dc.l	CODE_C2B469
	dc.l	CODE_C2B4D5
	dc.l	CODE_C2B4E8
	dc.l	CODE_C2B500
	dc.l	CODE_C2B533
	dc.l	CODE_C2B5A0
