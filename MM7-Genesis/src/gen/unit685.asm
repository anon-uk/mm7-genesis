; ---------------------------------------------------------------------------
; unit685: Bank $C3 routines CODE_C352C4 .. CODE_C35571 (shard c3a). D = current object (a5), DB = $80.
; ---------------------------------------------------------------------------

CODE_C352C4:
	; REP.b #$30
	; LDX.b $3E
	move.w	$3E(a5), d1
	ror.w	#8, d1
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.w $0005,x
	lea	(W).w, a0
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; STA.w $0008,x
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C352D5:
	; STA.w $0000
	move.b	d0, (W+$0000).w
	jsr	CODE_C1083B			; JSL.l CODE_C1083B
	bne	CODE_C352FD
	lea	(W).w, a0
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	move.b	#$06, d0			; LDA.b #$06
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	; LDA.w $0000
	move.b	(W+$0000).w, d0
	; STA.w $000B,x
	move.b	d0, $0B(a0,d1.w)
	move.b	#$11, d0			; LDA.b #$11
	; STA.w $001C,x
	move.b	d0, $1C(a0,d1.w)
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.w $0005,x
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; STA.w $0008,x
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
CODE_C352FD:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C35300:
	; REP.b #$20
	; LDA.b $33
	move.b	$34(a5), d0
	lsl.w	#8, d0
	move.b	$33(a5), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	; CLC
	addi.w	#$0034, d0			; ADC.w #$0034
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
	clr.w	(W+$0002).w			; STZ.w $0002
	move.w	#$2000, d0			; LDA.w #$2000
	; STA.w $0008
	ror.w	#8, d0
	move.w	d0, (W+$0008).w
	ror.w	#8, d0
	; STA.w $000A
	ror.w	#8, d0
	move.w	d0, (W+$000A).w
	ror.w	#8, d0
	; SEP.b #$20
	jsr	CODE_C16384			; JSL.l CODE_C16384
	rts			; RTS
CODE_C353A5:
	jsr	CODE_C30450			; JSL.l CODE_C30450
	beq	CODE_C353BA
	bpl	CODE_C353B6
	jsr	CODE_C10165			; JSL.l CODE_C10165
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	rts			; RTS
CODE_C353B6:
	move.b	#$0E, d0			; LDA.b #$0E
	; TRB.b $14
	move.b	d0, d5
	not.b	d5
	and.b	d5, $14(a5)
CODE_C353BA:
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	jsr	CODE_C100F0			; JSL.l CODE_C100F0
	bcc	CODE_C353C9
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	rts			; RTS
CODE_C353C9:
	jsr	CODE_C10A4A			; JSL.l CODE_C10A4A
	rts			; RTS
CODE_C353F6:
	jsr	CODE_C22BDD			; JSL.l CODE_C22BDD
	; LDA.b $0B
	move.b	$0B(a5), d0
	bne	CODE_C35434
	; REP.b #$30
	; LDX.b $32
	move.w	$32(a5), d1
	ror.w	#8, d1
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; SEC
	subi.w	#$FFE3, d0			; SBC.w #$FFE3
	; CMP.w $0008,x
	lea	(W).w, a0
	move.b	$09(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	$08(a0,d1.w), d3
	cmp.w	d3, d0
	blo	CODE_C35434
	; LDA.w $0008,x
	move.b	$09(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$08(a0,d1.w), d0
	; CLC
	addi.w	#$FFE3, d0			; ADC.w #$FFE3
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; LDA.w $0005,x
	move.b	$06(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$05(a0,d1.w), d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	clr.w	$18(a5)			; STZ.b $18
	clr.w	$1A(a5)			; STZ.b $1A
	; SEP.b #$20
	move.b	#$78, d0			; LDA.b #$78
	; STA.b $35
	move.b	d0, $35(a5)
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$80, d0			; LDA.b #$80
	; STA.w $001C,x
	move.b	d0, $1C(a0,d1.w)
	move.b	#$5B, d0			; LDA.b #$5B
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
CODE_C35434:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	bra	CODE_C353A5
CODE_C35439:
	subq.b	#1, $35(a5)			; DEC.b $35
	bne	CODE_C35458
	move.b	#$78, d0			; LDA.b #$78
	; STA.b $35
	move.b	d0, $35(a5)
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $36
	move.b	d0, $36(a5)
CODE_C35445:
	move.b	#$08, d1			; LDX.b #$08
	; LDA.b $36
	move.b	$36(a5), d0
	jsr	CODE_C1077E			; JSL.l CODE_C1077E
	; LDA.b $36
	move.b	$36(a5), d0
	; CLC
	addi.b	#$10, d0			; ADC.b #$10
	; STA.b $36
	move.b	d0, $36(a5)
	cmpi.b	#$20, d0			; CMP.b #$20
	blo	CODE_C35445
CODE_C35458:
	; REP.b #$30
	; LDX.b $32
	move.w	$32(a5), d1
	ror.w	#8, d1
	; LDA.w $0008,x
	lea	(W).w, a0
	move.b	$09(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$08(a0,d1.w), d0
	; CLC
	addi.w	#$FFE3, d0			; ADC.w #$FFE3
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; LDA.w $0005,x
	move.b	$06(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$05(a0,d1.w), d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.w $0013,x
	move.b	$14(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$13(a0,d1.w), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	cmpi.w	#$000C, d0			; CMP.w #$000C
	bne	CODE_C35477
	; INC.b $08
	move.w	$08(a5), d3
	ror.w	#8, d3
	addq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, $08(a5)
	ror.w	#8, d3
CODE_C35477:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	bra	CODE_C353A5
CODE_C3547C:
	move.b	#$10, d0			; LDA.b #$10
	; STA.b $28
	move.b	d0, $28(a5)
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C106AD			; JSL.l CODE_C106AD
	cmpi.b	#$3D, d0			; CMP.b #$3D
	beq	CODE_C354A4
	cmpi.b	#$3F, d0			; CMP.b #$3F
	beq	CODE_C35495
	jsr	CODE_C22BDD			; JSL.l CODE_C22BDD
	bra	CODE_C353A5
CODE_C35495:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $38
	move.b	d0, $38(a5)
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$0C, d0			; LDA.b #$0C
	; STA.b $37
	move.b	d0, $37(a5)
	bra	CODE_C353A5
CODE_C354A4:
	move.b	#$38, d0			; LDA.b #$38
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	move.b	#$08, d0			; LDA.b #$08
	; STA.w $0000
	move.b	d0, (W+$0000).w
CODE_C354AF:
	jsr	CODE_C35536			; JSR.w CODE_C35536
	subq.b	#1, (W+$0000).w			; DEC.w $0000
	bne	CODE_C354AF
	move.b	#$0A, d0			; LDA.b #$0A
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$1E, d0			; LDA.b #$1E
	; STA.b $37
	move.b	d0, $37(a5)
	rts			; RTS
CODE_C354C0:
	jsr	CODE_C35508			; JSR.w CODE_C35508
	beq	CODE_C354A4
	; LDA.b $38
	move.b	$38(a5), d0
	beq	CODE_C354CF
	subq.b	#1, $38(a5)			; DEC.b $38
	jsr	CODE_C22BDD			; JSL.l CODE_C22BDD
CODE_C354CF:
	; REP.b #$20
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; CLC
	addi.w	#$FFFF, d0			; ADC.w #$FFFF
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$20
	subq.b	#1, $37(a5)			; DEC.b $37
	beq	CODE_C354E2
	bra	CODE_C353A5
CODE_C354E2:
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $02
	move.b	d0, $02(a5)
	bra	CODE_C353A5
CODE_C354E9:
	jsr	CODE_C35508			; JSR.w CODE_C35508
	beq	CODE_C354A4
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	andi.b	#$03, d0			; AND.b #$03
	bne	CODE_C354FB
	; REP.b #$20
	; INC.b $08
	move.w	$08(a5), d3
	ror.w	#8, d3
	addq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, $08(a5)
	ror.w	#8, d3
	; SEP.b #$20
CODE_C354FB:
	bra	CODE_C353A5
CODE_C354FE:
	subq.b	#1, $37(a5)			; DEC.b $37
	beq	CODE_C35503
	rts			; RTS
CODE_C35503:
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	rts			; RTS
CODE_C35508:
	; REP.b #$20
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	cmpi.w	#$08D8, d0			; CMP.w #$08D8
	; SEP.b #$20
	blo	CODE_C35518
	jsr	CODE_C35503			; JSR.w CODE_C35503
	bra	CODE_C35533
CODE_C35518:
	; REP.b #$20
	cmpi.w	#$08D0, d0			; CMP.w #$08D0
	; SEP.b #$20
	bhs	CODE_C35525
	move.b	#$10, d0			; LDA.b #$10
	bra	CODE_C35527
CODE_C35525:
	move.b	#$00, d0			; LDA.b #$00
CODE_C35527:
	; STA.b $28
	move.b	d0, $28(a5)
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C106AD			; JSL.l CODE_C106AD
	cmpi.b	#$3D, d0			; CMP.b #$3D
	bra	CODE_C35535
CODE_C35533:
	move.b	#$01, d0			; LDA.b #$01
CODE_C35535:
	rts			; RTS
CODE_C35536:
	; REP.b #$10
	jsr	CODE_C1083B			; JSL.l CODE_C1083B
	bne	CODE_C35571
	move.b	#$06, d0			; LDA.b #$06
	; STA.w $000A,x
	lea	(W).w, a0
	move.b	d0, $0A(a0,d1.w)
	move.w	d1, -(sp)			; PHX
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$0F, d0			; AND.b #$0F
	move.b	d0, d1			; TAX
	; LDA.w DATA_80BF41,x
	lea	DATA_80BF41, a1
	move.b	(a1,d1.w), d0
	; REP.b #$10
	move.w	(sp)+, d1			; PLX
	; STA.w $000B,x
	lea	(W).w, a0
	move.b	d0, $0B(a0,d1.w)
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$87, d0			; AND.b #$87
	; STA.w $001C,x
	lea	(W).w, a0
	move.b	d0, $1C(a0,d1.w)
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	clr.b	$01(a0,d1.w)			; STZ.w $0001,x
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.w $0005,x
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; STA.w $0008,x
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
CODE_C35571:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
