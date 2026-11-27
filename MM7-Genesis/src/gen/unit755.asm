; ---------------------------------------------------------------------------
; unit755: Bank $C3 upper (shard c3b) object/stage routines. D = a5, DB = $80.
; ---------------------------------------------------------------------------

CODE_C3B1C4:
	jsr	CODE_C3B2EC		; JSR.w CODE_C3B2EC
	; DEC.b $1A
	LDW	$1A(a5), d3
	subq.w	#1, d3
	STW	d3, $1A(a5)
	bne	CODE_C3B241		; BNE.b CODE_C3B241
	move.b	#$07, d0		; LDA.b #$07
	; LDX.b $02
	move.b	$02(a5), d1
	bne	CODE_C3B1D7		; BNE.b CODE_C3B1D7
	move.b	#$87, d0		; LDA.b #$87
CODE_C3B1D7:
	; STA.w $0000
	move.b	d0, (W+$0000).w
	jsr	CODE_C3B2B7		; JSR.w CODE_C3B2B7
	move.b	#$0A, d0		; LDA.b #$0A
	; STA.b $1A
	move.b	d0, $1A(a5)
	move.b	#$00, d0		; LDA.b #$00
	; STA.b $1B
	move.b	d0, $1B(a5)
	; DEC.b $02
	subq.b	#1, $02(a5)
	bpl	CODE_C3B241		; BPL.b CODE_C3B241
	move.b	#$56, d0		; LDA.b #$56
	jsr	CODE_C031DA		; JSL.l CODE_C031DA
	; LDA.w $0B73
	move.b	(W+$0B73).w, d0
	cmpi.b	#$0D, d0		; CMP.b #$0D
	bne	CODE_C3B1FD		; BNE.b CODE_C3B1FD
	; LDA.w $0B7D
	move.b	(W+$0B7D).w, d0
	cmpi.b	#$0B, d0		; CMP.b #$0B
	beq	CODE_C3B233		; BEQ.b CODE_C3B233
CODE_C3B1FD:
	move.b	#$09, d0		; LDA.b #$09
	; CMP.w $0B73
	cmp.b	(W+$0B73).w, d0
	bhs	CODE_C3B233		; BCS.b CODE_C3B233
	jsr	CODE_C10893		; JSL.l CODE_C10893
	bne	CODE_C3B233		; BNE.b CODE_C3B233
	move.b	#$1F, d0		; LDA.b #$1F
	; STA.w $000A,x
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$01, d0		; LDA.b #$01
	; STA.w $000B,x
	lea	(W+$000B).w, a0
	move.b	d0, (a0,d1.w)
	; INC.w $0000,x
	lea	(W+$0000).w, a0
	addq.b	#1, (a0,d1.w)
	move.l	a5, -(sp)		; PHD
	; LDA.b $0C
	LDW	$0C(a5), d0
	move.w	d0, d3		; TCD: D = A (a5 = W + D)
	andi.l	#$0000FFFF, d3
	lea	(W).w, a5
	adda.l	d3, a5
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	; STA.w $0005,x
	lea	(W+$0005).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	; LDA.b $08
	LDW	$08(a5), d0
	; STA.w $0008,x
	lea	(W+$0008).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	movea.l	(sp)+, a5		; PLD
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS
CODE_C3B233:
	andi.w	#$00FF, d1		; SEP #$10: clear high bytes
	andi.w	#$00FF, d2
	move.b	#$04, d0		; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$C9, d0		; LDA.b #$C9
	; STA.b $1A
	move.b	d0, $1A(a5)
	move.b	#$01, d0		; LDA.b #$01
	; STA.b $1B
	move.b	d0, $1B(a5)
CODE_C3B241:
	move.l	a5, -(sp)		; PHD
	; LDA.b $0C
	LDW	$0C(a5), d0
	move.w	d0, d3		; TCD: D = A (a5 = W + D)
	andi.l	#$0000FFFF, d3
	lea	(W).w, a5
	adda.l	d3, a5
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	movea.l	(sp)+, a5		; PLD
	rts		; RTS

CODE_C3B24F:
	; LDA.b $1A
	LDW	$1A(a5), d0
	cmpi.w	#$01C2, d0		; CMP.w #$01C2
	move	sr, d7		; keep carry across stores
	move	d7, ccr
	blo	CODE_C3B26A		; BCC.b CODE_C3B26A
	jsr	CODE_C3B2EC		; JSR.w CODE_C3B2EC
	move.l	a5, -(sp)		; PHD
	; LDA.b $0C
	LDW	$0C(a5), d0
	move.w	d0, d3		; TCD: D = A (a5 = W + D)
	andi.l	#$0000FFFF, d3
	lea	(W).w, a5
	adda.l	d3, a5
	jsr	CODE_C03C9E		; JSL.l CODE_C03C9E
	movea.l	(sp)+, a5		; PLD
CODE_C3B26A:
	move.l	a5, -(sp)		; PHD
	; LDA.b $0C
	LDW	$0C(a5), d0
	move.w	d0, d3		; TCD: D = A (a5 = W + D)
	andi.l	#$0000FFFF, d3
	lea	(W).w, a5
	adda.l	d3, a5
	; STZ.b $0E
	clr.b	$0E(a5)
	movea.l	(sp)+, a5		; PLD
	; DEC.b $1A
	LDW	$1A(a5), d3
	subq.w	#1, d3
	STW	d3, $1A(a5)
	; LDA.b $1A
	LDW	$1A(a5), d0
	beq	CODE_C3B29F		; BEQ.b CODE_C3B29F
	cmpi.w	#$00CA, d0		; CMP.w #$00CA
	bne	CODE_C3B2B6		; BNE.b CODE_C3B2B6
	move.l	a5, -(sp)		; PHD
	; LDA.b $0C
	LDW	$0C(a5), d0
	move.w	d0, d3		; TCD: D = A (a5 = W + D)
	andi.l	#$0000FFFF, d3
	lea	(W).w, a5
	adda.l	d3, a5
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	movea.l	(sp)+, a5		; PLD
	move.b	#$09, d0		; LDA.b #$09
	; CMP.w $0B73
	cmp.b	(W+$0B73).w, d0
	blo	CODE_C3B2B2		; BCC.b CODE_C3B2B2
	move.b	#$2D, d0		; LDA.b #$2D
	jsr	CODE_C030B7		; JSL.l CODE_C030B7
	rts		; RTS
CODE_C3B29F:
	bne	CODE_C3B2B6		; BNE.b CODE_C3B2B6
	move.b	#$18, d0		; LDA.b #$18
	; LDX.w $0B73
	move.b	(W+$0B73).w, d1
	cmpi.b	#$09, d1		; CPX.b #$09
	bne	CODE_C3B2AE		; BNE.b CODE_C3B2AE
	move.b	#$10, d0		; LDA.b #$10
CODE_C3B2AE:
	jsr	CODE_C30E4E		; JSL.l CODE_C30E4E
CODE_C3B2B2:
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
CODE_C3B2B6:
	rts		; RTS

CODE_C3B3B4:
	move.b	#$40, d0		; LDA.b #$40
	; STA.b $03
	move.b	d0, $03(a5)
	; LDA.l $7EFD6F
	move.b	(WRAM7E+$7D6F).l, d0
	; STA.b $15
	move.b	d0, $15(a5)
	; LDA.l $7EFE6F
	move.b	(WRAM7E+$7E6F).l, d0
	ori.b	#$00, d0		; ORA.b #$00
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$06, d0		; LDA.b #$06
	; STA.b $0F
	move.b	d0, $0F(a5)
	move.b	#$72, d0		; LDA.b #$72
	; STA.b $12
	move.b	d0, $12(a5)
	move.b	#$00, d0		; LDA.b #$00
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	; LDA.b $0B
	move.b	$0B(a5), d0
	cmpi.b	#$02, d0		; CMP.b #$02
	bne	CODE_C3B3F6		; BNE.b CODE_C3B3F6
	move.b	#$01, d0		; LDA.b #$01
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	move.b	#$06, d0		; LDA.b #$06
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$08, d0		; LDA.b #$08
	; STA.b $0F
	move.b	d0, $0F(a5)
	move.b	#$80, d0		; LDA.b #$80
	; STA.b $00
	move.b	d0, $00(a5)
	; LDA.w $0B7D
	move.b	(W+$0B7D).w, d0
	beq	CODE_C3B3F5		; BEQ.b CODE_C3B3F5
	; INC.b $01
	addq.b	#1, $01(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
CODE_C3B3F5:
	rts		; RTS
CODE_C3B3F6:
	; INC.b $01
	addq.b	#1, $01(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
	; LDA.b $0B
	move.b	$0B(a5), d0
	bne	CODE_C3B41E		; BNE.b CODE_C3B41E
	move.b	#$B3, d0		; LDA.b #$B3
	; STA.w $00BD
	move.b	d0, (W+$00BD).w
	; STA $2131 (colour math select/enable): no Genesis equivalent, skipped (shadow $BD already stored)
	move.b	#$1C, d0		; LDA.b #$1C
	; STA.w $00BE
	move.b	d0, (W+$00BE).w
	move.b	#$16, d0		; LDA.b #$16
	; STA.w $00BF
	move.b	d0, (W+$00BF).w
	move.b	#$08, d0		; LDA.b #$08
	; STA.w $00C0
	move.b	d0, (W+$00C0).w
	move.b	#$FF, d0		; LDA.b #$FF
	; STA $2132 (fixed colour data): no Genesis equivalent, skipped (shadow $BE-$C0 already stored)
	move.b	#$3C, d0		; LDA.b #$3C
	; STA.b $02
	move.b	d0, $02(a5)
CODE_C3B41E:
	move.w	#$0040, d0		; LDA.w #$0040
	; LDX.b $0B
	move.b	$0B(a5), d1
	bne	CODE_C3B42A		; BNE.b CODE_C3B42A
	move.w	#$FFC0, d0		; LDA.w #$FFC0
CODE_C3B42A:
	; STA.b $18
	STW	d0, $18(a5)
	rts		; RTS

CODE_C3B42D:
	; LDA.w $0C25
	move.b	(W+$0C25).w, d0
	andi.b	#$02, d0		; AND.b #$02
	beq	CODE_C3B442		; BEQ.b CODE_C3B442
	; LDA.b $0B
	move.b	$0B(a5), d0
	bne	CODE_C3B43E		; BNE.b CODE_C3B43E
	move.b	#$70, d0		; LDA.b #$70
	jsr	CODE_C30EA6		; JSL.l CODE_C30EA6
CODE_C3B43E:
	; INC.b $01
	addq.b	#1, $01(a5)
	; INC.b $01
	addq.b	#1, $01(a5)
CODE_C3B442:
	; LDA.w $0B7D
	move.b	(W+$0B7D).w, d0
	beq	CODE_C3B44F		; BEQ.b CODE_C3B44F
	move.b	#$0A, d0		; LDA.b #$0A
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$80, d0		; LDA.b #$80
	; STA.b $00
	move.b	d0, $00(a5)
CODE_C3B44F:
	rts		; RTS

CODE_C3B450:
	; LDA.b $0B
	move.b	$0B(a5), d0
	beq	CODE_C3B45B		; BEQ.b CODE_C3B45B
	; LDA.w $00BE
	move.b	(W+$00BE).w, d0
	bne	CODE_C3B48E		; BNE.b CODE_C3B48E
	bra	CODE_C3B489		; BRA.b CODE_C3B489
CODE_C3B45B:
	; LDA.b $02
	move.b	$02(a5), d0
	beq	CODE_C3B463		; BEQ.b CODE_C3B463
	; DEC.b $02
	subq.b	#1, $02(a5)
	bra	CODE_C3B48E		; BRA.b CODE_C3B48E
CODE_C3B463:
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	andi.b	#$07, d0		; AND #$07
	bne	CODE_C3B48E		; BNE.b CODE_C3B48E
	; DEC.w $00BF
	subq.b	#1, (W+$00BF).w
	bpl	CODE_C3B472		; BPL.b CODE_C3B472
	; STZ.w $00BF
	clr.b	(W+$00BF).w
CODE_C3B472:
	; DEC.w $00C0
	subq.b	#1, (W+$00C0).w
	bpl	CODE_C3B47A		; BPL.b CODE_C3B47A
	; STZ.w $00C0
	clr.b	(W+$00C0).w
CODE_C3B47A:
	; DEC.w $00BE
	subq.b	#1, (W+$00BE).w
	bpl	CODE_C3B48E		; BPL.b CODE_C3B48E
	; STZ.w $00BE
	clr.b	(W+$00BE).w
	; STZ.w $00BD
	clr.b	(W+$00BD).w
	jsr	CODE_C30EE7		; JSL.l CODE_C30EE7
CODE_C3B489:
	jsr	CODE_C108EF		; JSL.l CODE_C108EF
	rts		; RTS
CODE_C3B48E:
	jsr	CODE_C10257		; JSL.l CODE_C10257
	rts		; RTS

CODE_C3B493:
	; LDA.w $1DC5
	move.b	(W+$1DC6).w, d0
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	tst.w	d0
	lsr.w	#1, d0		; LSR
	; MANUAL: ADC.w #$0110
	move.w	#$0110, d3
	addx.w	d3, d0		; ADC.w #$0110
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.w $1DC8
	LDW	(W+$1DC8).w, d0
	lsr.w	#1, d0		; LSR
	; MANUAL: ADC.w #$029F
	move.w	#$029F, d3
	addx.w	d3, d0		; ADC.w #$029F
	; STA.b $08
	STW	d0, $08(a5)
	rts		; RTS

CODE_C3B4A8:
	; LDA.w $0B7D
	move.b	(W+$0B7D).w, d0
	cmpi.b	#$0A, d0		; CMP.b #$0A
	beq	CODE_C3B4E6		; BEQ.b CODE_C3B4E6
	move.w	#$00C0, d0		; LDA.w #$00C0
	; STA.w $0000
	STW	d0, (W+$0000).w
CODE_C3B4B7:
	; LDA.w $1DC5
	move.b	(W+$1DC6).w, d0
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	tst.w	d0
	lsr.w	#1, d0		; LSR
	lsr.w	#1, d0		; LSR
	subi.w	#$0300, d0		; SBC.w #$0300
	eori.w	#$FFFF, d0		; EOR.w #$FFFF
	addq.w	#1, d0		; INC
	; ADC.w $1DC5
	move.b	(W+$1DC6).w, d3
	lsl.w	#8, d3
	move.b	(W+$1DC5).w, d3
	add.w	d3, d0
	; ADC.w $0000
	LDW	(W+$0000).w, d3
	add.w	d3, d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.w $1DC8
	LDW	(W+$1DC8).w, d0
	lsr.w	#1, d0		; LSR
	lsr.w	#1, d0		; LSR
	subi.w	#$003F, d0		; SBC.w #$003F
	eori.w	#$FFFF, d0		; EOR.w #$FFFF
	addq.w	#1, d0		; INC
	; ADC.w $1DC8
	LDW	(W+$1DC8).w, d3
	add.w	d3, d0
	addi.w	#$0030, d0		; ADC.w #$0030
	; STA.b $08
	STW	d0, $08(a5)
	rts		; RTS
CODE_C3B4E6:
	jsr	CODE_C108DE		; JSL.l CODE_C108DE
	rts		; RTS
CODE_C3B4EB:
	; LDA.w $0B7D
	move.b	(W+$0B7D).w, d0
	cmpi.b	#$0A, d0		; CMP.b #$0A
	beq	CODE_C3B4E6		; BEQ.b CODE_C3B4E6
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	andi.b	#$07, d0		; AND.b #$07
	bne	CODE_C3B50B		; BNE.b CODE_C3B50B
	; STZ.w $0BEF
	clr.b	(W+$0BEF).w
	; INC.b $03
	addq.b	#1, $03(a5)
	; LDA.b $03
	move.b	$03(a5), d0
	cmpi.b	#$80, d0		; CMP.b #$80
	blo	CODE_C3B50B		; BCC.b CODE_C3B50B
	cmpi.b	#$D8, d0		; CMP.b #$D8
	bhs	CODE_C3B50B		; BCS.b CODE_C3B50B
	; INC.w $0BEF
	addq.b	#1, (W+$0BEF).w
CODE_C3B50B:
	; LDA.w $1DC8
	LDW	(W+$1DC8).w, d0
	cmpi.w	#$0100, d0		; CMP.w #$0100
	beq	CODE_C3B51A		; BEQ.b CODE_C3B51A
	move.b	#$00, d1		; LDX.b #$00
	; STX.w $0BEF
	move.b	d1, (W+$0BEF).w
CODE_C3B51A:
	; LDA.b $03
	move.b	$04(a5), d0
	lsl.w	#8, d0
	move.b	$03(a5), d0
	tst.w	d0
	andi.w	#$00FF, d0		; AND.w #$00FF
	addi.w	#$0010, d0		; ADC.w #$0010
	; STA.w $0000
	STW	d0, (W+$0000).w
	bra	CODE_C3B4B7		; BRA.b CODE_C3B4B7

CODE_C3B7DD:
	move.b	#$02, d0		; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$04, d0		; LDA.b #$04
	; STA.b $0F
	move.b	d0, $0F(a5)
	; LDA.l $7EFD5B
	move.b	(WRAM7E+$7D5B).l, d0
	; STA.b $15
	move.b	d0, $15(a5)
	; LDA.l $7EFE5B
	move.b	(WRAM7E+$7E5B).l, d0
	andi.b	#$F1, d0		; AND.b #$F1
	ori.b	#$2C, d0		; ORA.b #$2C
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$56, d0		; LDA.b #$56
	; STA.b $12
	move.b	d0, $12(a5)
	; LDX.b $1F
	move.b	$1F(a5), d1
	; LDA.w DATA_80D050,x
	lea	(DATA_80D050).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C		; JSL.l CODE_C03C3C
	; LDA.b $1F
	move.b	$1F(a5), d0
	lsl.b	#1, d0		; ASL
	move.b	d0, d1		; TAX
	; LDA.w DATA_80D056,x
	lea	(DATA_80D056).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	; STA.b $0C
	STW	d0, $0C(a5)
	rts		; RTS
