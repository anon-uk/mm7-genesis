; ---------------------------------------------------------------------------
; unit686: Bank $C3 routines CODE_C35609 .. CODE_C35828 (shard c3a). D = current object (a5), DB = $80.
; ---------------------------------------------------------------------------

CODE_C35609:
	; LDA.b $14
	move.b	$14(a5), d0
	btst	#6, d0			; BIT.b #$40
	; REP.b #$20
	bne	CODE_C35653
	; LDA.b $34
	move.w	$34(a5), d0
	ror.w	#8, d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	cmpi.w	#$0001, d0			; CMP.w #$0001
	beq	CODE_C35637
	jsr	CODE_C35696			; JSR.w CODE_C35696
	move.w	#$03C6, d0			; LDA.w #$03C6
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	jsr	CODE_C02CB5			; JSL.l CODE_C02CB5
	jsr	CODE_C356A3			; JSR.w CODE_C356A3
	move.w	#$03C7, d0			; LDA.w #$03C7
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	jsr	CODE_C02CB5			; JSL.l CODE_C02CB5
	bra	CODE_C35693
CODE_C35637:
	jsr	CODE_C35696			; JSR.w CODE_C35696
	move.w	#$03C2, d0			; LDA.w #$03C2
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	jsr	CODE_C02CB5			; JSL.l CODE_C02CB5
	jsr	CODE_C356A3			; JSR.w CODE_C356A3
	move.w	#$03C3, d0			; LDA.w #$03C3
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	jsr	CODE_C02CB5			; JSL.l CODE_C02CB5
	bra	CODE_C35693
CODE_C35653:
	; LDA.b $34
	move.w	$34(a5), d0
	ror.w	#8, d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	cmpi.w	#$0001, d0			; CMP.w #$0001
	beq	CODE_C35679
	jsr	CODE_C35696			; JSR.w CODE_C35696
	move.w	#$03C8, d0			; LDA.w #$03C8
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	jsr	CODE_C02CB5			; JSL.l CODE_C02CB5
	jsr	CODE_C356A3			; JSR.w CODE_C356A3
	move.w	#$03C9, d0			; LDA.w #$03C9
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	jsr	CODE_C02CB5			; JSL.l CODE_C02CB5
	bra	CODE_C35693
CODE_C35679:
	jsr	CODE_C35696			; JSR.w CODE_C35696
	move.w	#$03C4, d0			; LDA.w #$03C4
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	jsr	CODE_C02CB5			; JSL.l CODE_C02CB5
	jsr	CODE_C356A3			; JSR.w CODE_C356A3
	move.w	#$03C5, d0			; LDA.w #$03C5
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	jsr	CODE_C02CB5			; JSL.l CODE_C02CB5
CODE_C35693:
	; SEP.b #$20
	rts			; RTS
CODE_C35696:
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; STA.w $0002
	ror.w	#8, d0
	move.w	d0, (W+$0002).w
	ror.w	#8, d0
	rts			; RTS
CODE_C356A3:
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; CLC
	addi.w	#$0010, d0			; ADC.w #$0010
	; STA.w $0002
	ror.w	#8, d0
	move.w	d0, (W+$0002).w
	ror.w	#8, d0
	rts			; RTS
CODE_C3571B:
	; REP.b #$10
	; LDY.b $18
	move.w	$18(a5), d2
	ror.w	#8, d2
	; LDA.w $001C,y
	lea	(W).w, a0
	move.b	$1C(a0,d2.w), d0
	bne	CODE_C35725
	rts			; RTS
CODE_C35725:
	move.b	#$74, d0			; LDA.b #$74
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $1C
	move.b	d0, $1C(a5)
	jsr	CODE_C357CE			; JSR.w CODE_C357CE
	bra	CODE_C357C7
CODE_C35735:
	; REP.b #$10
	; LDA.b $17
	move.b	$17(a5), d0
	cmpi.b	#$80, d0			; CMP.b #$80
	bne	CODE_C35748
	; LDA.b $16
	move.b	$16(a5), d0
	cmpi.b	#$01, d0			; CMP.b #$01
	bne	CODE_C35748
	jsr	CODE_C357CE			; JSR.w CODE_C357CE
	bra	CODE_C35757
CODE_C35748:
	; LDY.b $18
	move.w	$18(a5), d2
	ror.w	#8, d2
	; LDA.w $001C,y
	lea	(W).w, a0
	move.b	$1C(a0,d2.w), d0
	cmpi.b	#$01, d0			; CMP.b #$01
	beq	CODE_C35757
	jsr	CODE_C357CE			; JSR.w CODE_C357CE
	jsr	CODE_C357CE			; JSR.w CODE_C357CE
CODE_C35757:
	bra	CODE_C3577E
CODE_C35759:
	; REP.b #$10
	; LDY.b $18
	move.w	$18(a5), d2
	ror.w	#8, d2
	; LDA.w $001C,y
	lea	(W).w, a0
	move.b	$1C(a0,d2.w), d0
	cmpi.b	#$01, d0			; CMP.b #$01
	beq	CODE_C35767
	jsr	CODE_C357CE			; JSR.w CODE_C357CE
CODE_C35767:
	bra	CODE_C3577E
CODE_C35769:
	; LDA.b $17
	move.b	$17(a5), d0
	cmpi.b	#$80, d0			; CMP.b #$80
	bne	CODE_C35775
	; LDA.b $16
	move.b	$16(a5), d0
	cmpi.b	#$01, d0			; CMP.b #$01
	beq	CODE_C35777
CODE_C35775:
	bra	CODE_C3577E
CODE_C35777:
	clr.b	$02(a5)			; STZ.b $02
	clr.b	$1D(a5)			; STZ.b $1D
	clr.b	$1C(a5)			; STZ.b $1C
	rts			; RTS
CODE_C3577E:
	jsr	CODE_C3580C			; JSR.w CODE_C3580C
	bcs	CODE_C35790
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C357E2			; JSR.w CODE_C357E2
	bcs	CODE_C35790
	jsr	CODE_C3054F			; JSL.l CODE_C3054F
CODE_C35790:
	bra	CODE_C357C7
CODE_C35792:
	subq.b	#1, $36(a5)			; DEC.b $36
	beq	CODE_C357B6
	; REP.b #$20
	jsr	CODE_C357E2			; JSR.w CODE_C357E2
	bcs	CODE_C357A9
	; LDA.b $23
	move.b	$24(a5), d0
	lsl.w	#8, d0
	move.b	$23(a5), d0
	; SEC
	subi.w	#$0004, d0			; SBC.w #$0004
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	jsr	CODE_C10A4A			; JSL.l CODE_C10A4A
CODE_C357A9:
	; SEP.b #$20
	; LDA.b $36
	move.b	$36(a5), d0
	cmpi.b	#$20, d0			; CMP.b #$20
	bhs	CODE_C357C7
	andi.b	#$01, d0			; AND.b #$01
	bne	CODE_C357C7
	rts			; RTS
CODE_C357B6:
	; LDA.b $03
	move.b	$03(a5), d0
	; STA.b $02
	move.b	d0, $02(a5)
	; LDA.b $37
	move.b	$37(a5), d0
	; STA.b $1C
	move.b	d0, $1C(a5)
	; LDA.b $32
	move.b	$32(a5), d0
	; STA.b $14
	move.b	d0, $14(a5)
	; LDA.b $34
	move.b	$34(a5), d0
	; STA.b $13
	move.b	d0, $13(a5)
	rts			; RTS
CODE_C357C7:
	move	sr, -(sp)			; PHP
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C357CE:
	move	sr, -(sp)			; PHP
	; SEP.b #$20
	addq.b	#1, $02(a5)			; INC.b $02
	addq.b	#1, $02(a5)			; INC.b $02
	; LDA.b $33
	move.b	$33(a5), d0
	; CLC
	; ADC.b $1D
	add.b	$1D(a5), d0
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	addq.b	#1, $1D(a5)			; INC.b $1D
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C357E2:
	move	sr, -(sp)			; PHP
	; REP.b #$30
	; LDA.b $13
	move.b	$14(a5), d0
	lsl.w	#8, d0
	move.b	$13(a5), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	move.w	d0, d1			; TAX
	; LDA.l DATA_C35862,x
	lea	DATA_C35862, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	cmpi.w	#$00FF, d0			; CMP.w #$00FF
	beq	CODE_C35809
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	lsl.w	#1, d0			; ASL
	lsl.w	#1, d0			; ASL
	; CLC
	; ADC.w $0004
	move.w	(W+$0004).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	; CLC
	addi.w	#$C116, d0			; ADC.w #DATA_80C116
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move	(sp)+, ccr			; PLP
	andi	#$EE, ccr			; CLC
	rts			; RTS
CODE_C35809:
	move	(sp)+, ccr			; PLP
	ori	#$11, ccr			; SEC
	rts			; RTS
CODE_C3580C:
	move	sr, -(sp)			; PHP
	; SEP.b #$20
	; LDA.w $0BC7
	move.b	(W+$0BC7).w, d0
	cmpi.b	#$01, d0			; CMP.b #$01
	bne	CODE_C35825
	move.b	#$7F, d0			; LDA.b #$7F
	; STA.b $2E
	move.b	d0, $2E(a5)
	jsr	CODE_C357E2			; JSR.w CODE_C357E2
	bcs	CODE_C35825
	jsr	CODE_C30450			; JSL.l CODE_C30450
	bne	CODE_C35828
CODE_C35825:
	move	(sp)+, ccr			; PLP
	andi	#$EE, ccr			; CLC
	rts			; RTS
CODE_C35828:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	; LDA.b $13
	move.b	$13(a5), d0
	; STA.b $34
	move.b	d0, $34(a5)
	move.b	d0, d1			; TAX
	; LDA.l DATA_C3587C,x
	lea	DATA_C3587C, a1
	move.b	(a1,d1.w), d0
	; STA.b $13
	move.b	d0, $13(a5)
	; LDA.b $35
	move.b	$35(a5), d0
	; STA.b $14
	move.b	d0, $14(a5)
	; LDA.b $1C
	move.b	$1C(a5), d0
	; STA.b $37
	move.b	d0, $37(a5)
	move.b	#$80, d0			; LDA.b #$80
	; STA.b $1C
	move.b	d0, $1C(a5)
	move.b	#$D2, d0			; LDA.b #$D2
	; STA.b $36
	move.b	d0, $36(a5)
	; LDA.b $02
	move.b	$02(a5), d0
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$6A, d0			; LDA.b #$6A
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	move	(sp)+, ccr			; PLP
	ori	#$11, ccr			; SEC
	rts			; RTS
