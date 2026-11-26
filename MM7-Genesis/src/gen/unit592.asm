; ---------------------------------------------------------------------------
; unit592: Bank $C2 routines CODE_C2BDBE .. CODE_C2C03E (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit592.notes.md.
; ---------------------------------------------------------------------------

CODE_C2BDBE:
	move.b	#$0A, d0			; LDA.b #$0A
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $30
	move.b	d0, $30(a5)
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $29
	move.b	d0, $29(a5)
	; REP.b #$20
	move.w	#$B7B8, d0			; LDA.w #DATA_80B7B8
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.w	#$02C0, d0			; LDA.w #$02C0
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	clr.w	$18(a5)			; STZ.b $18
	; SEP.b #$20
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $1C
	move.b	d0, $1C(a5)
	jmp	CODE_C2BA4F
CODE_C2BDE3:
	jsr	CODE_C30163			; JSL.l CODE_C30163
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$02, d0			; AND.b #$02
	; STA.b $38
	move.b	d0, $38(a5)
	move.b	#$05, d0			; LDA.b #$05
	; STA.b $3A
	move.b	d0, $3A(a5)
	move.b	#$3C, d0			; LDA.b #$3C
	; STA.b $39
	move.b	d0, $39(a5)
	jsr	CODE_C2BE0A			; JSR.w CODE_C2BE0A
	move.b	#$0E, d0			; LDA.b #$0E
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	jsr	CODE_C2BEE7			; JSR.w CODE_C2BEE7
	jmp	CODE_C2BA4F
CODE_C2BE0A:
	; REP.b #$20
	move.w	#$B7B8, d0			; LDA.w #DATA_80B7B8
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; LDA.b $38
	move.w	$38(a5), d0
	ror.w	#8, d0
	move.b	d0, d1			; TAX
	; LDA.w DATA_80B7DA,x
	lea	DATA_80B7DA, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	btst	#6, $14(a5)			; BIT.b $13
	bne	CODE_C2BE1F
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
CODE_C2BE1F:
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	clr.w	$1A(a5)			; STZ.b $1A
	; SEP.b #$20
	clr.b	$1C(a5)			; STZ.b $1C
	clr.b	$07(a5)			; STZ.b $07
	clr.b	$29(a5)			; STZ.b $29
	rts			; RTS
CODE_C2BE2C:
	; LDA.b $32
	move.b	$32(a5), d0
	andi.b	#$01, d0			; AND.b #$01
	bne	CODE_C2BE50
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$1F, d0			; AND.b #$1F
	; CLC
	addi.b	#$F4, d0			; ADC.b #$F4
	; STA.w $0004
	move.b	d0, (W+$0004).w
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$07, d0			; AND.b #$07
	; CLC
	addi.b	#$14, d0			; ADC.b #$14
	; STA.w $0006
	move.b	d0, (W+$0006).w
	move.b	#$30, d0			; LDA.b #$30
	jsr	CODE_C101BC			; JSL.l CODE_C101BC
CODE_C2BE50:
	rts			; RTS
CODE_C2BE51:
	; REP.b #$10
	move.b	#$0A, d0			; LDA.b #$0A
	; STA.w $0000
	move.b	d0, (W+$0000).w
CODE_C2BE58:
	jsr	CODE_C1083B			; JSL.l CODE_C1083B
	bne	CODE_C2BE91
	lea	(W).w, a0
	clr.b	$01(a0,d1.w)			; STZ.w $0001,x
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	move.b	#$06, d0			; LDA.b #$06
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$01, d0			; AND.b #$01
	; CLC
	addi.b	#$23, d0			; ADC.b #$23
	; STA.w $000B,x
	lea	(W).w, a0
	move.b	d0, $0B(a0,d1.w)
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$87, d0			; AND.b #$87
	; STA.w $001C,x
	lea	(W).w, a0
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
	; SEP.b #$20
	subq.b	#1, (W+$0000).w			; DEC.w $0000
	bne	CODE_C2BE58
CODE_C2BE91:
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C2BE94:
	; REP.b #$10
	move.b	#$00, d0			; LDA.b #$00
	; STA.w $0000
	move.b	d0, (W+$0000).w
CODE_C2BE9B:
	jsr	CODE_C1083B			; JSL.l CODE_C1083B
	bne	CODE_C2BEE4
	lea	(W).w, a0
	clr.b	$01(a0,d1.w)			; STZ.w $0001,x
	move.b	#$01, d0			; LDA.b #$01
	; STA.w $0000,x
	move.b	d0, $00(a0,d1.w)
	move.b	#$19, d0			; LDA.b #$19
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	; LDA.w $0000
	move.b	(W+$0000).w, d0
	; ORA.b $35
	or.b	$35(a5), d0
	; STA.w $000B,x
	move.b	d0, $0B(a0,d1.w)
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
	move.w	#$0000, d2			; LDY.w #$0000
	; LDA.b $35
	move.b	$36(a5), d0
	lsl.w	#8, d0
	move.b	$35(a5), d0
	andi.w	#$0007, d0			; AND.w #$0007
	cmpi.w	#$0004, d0			; CMP.w #$0004
	bhs	CODE_C2BECD
	move.w	#$0040, d2			; LDY.w #$0040
CODE_C2BECD:
	move.w	d2, d0			; TYA
	; CLC
	; ADC.b $08
	move.w	$08(a5), d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.w $0008,x
	lea	(W).w, a0
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	move.w	a5, d0			; TDC
	subi.w	#$8000, d0
	; STA.w $001D,x
	move.b	d0, $1D(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $1E(a0,d1.w)
	ror.w	#8, d0
	; SEP.b #$20
	; LDA.w $0000
	move.b	(W+$0000).w, d0
	bne	CODE_C2BEE4
	addq.b	#1, (W+$0000).w			; INC.w $0000
	bra	CODE_C2BE9B
CODE_C2BEE4:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C2BEE7:
	; REP.b #$10
	move.b	#$00, d0			; LDA.b #$00
	; STA.w $0000
	move.b	d0, (W+$0000).w
CODE_C2BEEE:
	jsr	CODE_C1083B			; JSL.l CODE_C1083B
	bne	CODE_C2BF25
	lea	(W).w, a0
	clr.b	$01(a0,d1.w)			; STZ.w $0001,x
	move.b	#$01, d0			; LDA.b #$01
	; STA.w $0000,x
	move.b	d0, $00(a0,d1.w)
	move.b	#$19, d0			; LDA.b #$19
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	; LDA.w $0000
	move.b	(W+$0000).w, d0
	ori.b	#$04, d0			; ORA.b #$04
	; STA.w $000B,x
	move.b	d0, $0B(a0,d1.w)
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
	move.w	a5, d0			; TDC
	subi.w	#$8000, d0
	; STA.w $001D,x
	move.b	d0, $1D(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $1E(a0,d1.w)
	ror.w	#8, d0
	; SEP.b #$20
	; LDA.w $0000
	move.b	(W+$0000).w, d0
	bne	CODE_C2BF25
	addq.b	#1, (W+$0000).w			; INC.w $0000
	bra	CODE_C2BEEE
CODE_C2BF25:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C2BF28:
	; LDA.b $33
	move.b	$33(a5), d0
	andi.b	#$CF, d0			; AND.b #$CF
	ori.b	#$20, d0			; ORA.b #$20
	; STA.b $33
	move.b	d0, $33(a5)
	; LDA.b $14
	move.b	$14(a5), d0
	andi.b	#$CF, d0			; AND.b #$CF
	ori.b	#$20, d0			; ORA.b #$20
	; STA.b $14
	move.b	d0, $14(a5)
	rts			; RTS
CODE_C2BF39:
	; LDA.b $33
	move.b	$33(a5), d0
	andi.b	#$CF, d0			; AND.b #$CF
	ori.b	#$10, d0			; ORA.b #$10
	; STA.b $33
	move.b	d0, $33(a5)
	; LDA.b $14
	move.b	$14(a5), d0
	andi.b	#$CF, d0			; AND.b #$CF
	ori.b	#$10, d0			; ORA.b #$10
	; STA.b $14
	move.b	d0, $14(a5)
	rts			; RTS
CODE_C2BF4A:
	; REP.b #$30
	; LDA.b $0B
	move.b	$0C(a5), d0
	lsl.w	#8, d0
	move.b	$0B(a5), d0
	andi.w	#$0007, d0			; AND.w #$0007
	cmpi.w	#$0007, d0			; CMP.w #$0007
	beq	CODE_C2BF60
	cmpi.w	#$0003, d0			; CMP.w #$0003
	blo	CODE_C2BF7E
	cmpi.w	#$0005, d0			; CMP.w #$0005
	bhs	CODE_C2BF7E
CODE_C2BF60:
	; LDA.w $00D2
	move.w	(W+$00D2).w, d0
	ror.w	#8, d0
	andi.w	#$0001, d0			; AND.w #$0001
	bne	CODE_C2BF7E
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; SEC
	; SBC.w $1DC5
	move.b	(W+$1DC6).w, d3
	lsl.w	#8, d3
	move.b	(W+$1DC5).w, d3
	sub.w	d3, d0
	cmpi.w	#$00A0, d0			; CMP.w #$00A0
	bhs	CODE_C2BF7C
	cmpi.w	#$0060, d0			; CMP.w #$0060
	bhs	CODE_C2BF7E
	; INC.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	addq.w	#1, d3
	move.b	d3, $05(a5)
	ror.w	#8, d3
	move.b	d3, $06(a5)
	ror.w	#8, d3
	bra	CODE_C2BF7E
CODE_C2BF7C:
	; DEC.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	subq.w	#1, d3
	move.b	d3, $05(a5)
	ror.w	#8, d3
	move.b	d3, $06(a5)
	ror.w	#8, d3
CODE_C2BF7E:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C2BFFF:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne.s	CODE_C2C001_sk
	jmp	CODE_C2C03F
CODE_C2C001_sk:
	jsr	CODE_C1083B			; JSL.l CODE_C1083B
	bne	CODE_C2C03E
	lea	(W).w, a0
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	; REP.b #$30
	move.w	#$001D, d0			; LDA.w #$001D
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $0B(a0,d1.w)
	ror.w	#8, d0
	clr.b	$01(a0,d1.w)			; STZ.w $0001,x
	clr.b	$02(a0,d1.w)
	; LDA.b $0B
	move.b	$0C(a5), d0
	lsl.w	#8, d0
	move.b	$0B(a5), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	lsl.w	#1, d0			; ASL
	move.w	d0, d2			; TAY
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	; AND.w DATA_80B87C,y
	lea	DATA_80B87C, a1
	move.b	1(a1,d2.w), d3
	lsl.w	#8, d3
	move.b	(a1,d2.w), d3
	and.w	d3, d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	; CLC
	; ADC.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	; STA.w $0005,x
	lea	(W).w, a0
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	; AND.w DATA_80B87C+$01,y
	lea	DATA_80B87C+1, a1
	move.b	1(a1,d2.w), d3
	lsl.w	#8, d3
	move.b	(a1,d2.w), d3
	and.w	d3, d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	; CLC
	; ADC.b $08
	move.w	$08(a5), d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.w $0008,x
	lea	(W).w, a0
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
CODE_C2C03E:
	rts			; RTS
