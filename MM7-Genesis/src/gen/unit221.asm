; ---------------------------------------------------------------------------
; unit221: Bank $C3 BG3/water/effect routines (CODE_C3EDAF..CODE_C3F040).
; DB = $80, D = $1E60 (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C3EDAF:
	addi.w	#$0010, d1			; TXA : CLC : ADC #$0010 : TAX (A16 X16)
	cmpi.w	#$1F60, d1			; CPX #$1F60 : BCC CODE_C3ED92
	bhs.s	CODE_C3EDAF_done
	jmp	CODE_C3ED92
CODE_C3EDAF_done:
	lea	(DATA_80DE0A).l, a0
	move.b	(a0), (W+$0322).w		; LDA DATA_80DE0A : STA $0322
	move.b	1(a0), (W+$0323).w
	move.b	2(a0), (W+$0324).w		; LDA DATA_80DE0A+2 : STA $0324
	move.b	3(a0), (W+$0325).w
	move.b	4(a0), (W+$0326).w		; LDA DATA_80DE0A+4 : STA $0326
	move.b	5(a0), (W+$0327).w
	LDWB	(W+$00C9).w, (W+$00CA).w, d3	; INC $00C9 (A16, odd)
	addq.w	#1, d3
	STWB	d3, (W+$00C9).w, (W+$00CA).w
	clr.w	(W+$0BE8).w			; STZ $0BE8
	clr.w	(W+$0BEA).w			; STZ $0BEA
	clr.w	(W+$0BEC).w			; STZ $0BEC
	clr.w	(W+$00B6).w			; STZ $00B6
	clr.w	(W+$00B8).w			; STZ $00B8
	move.w	#$4000, d0
	STW	d0, (W+$0BE2).w			; STA $0BE2
	move.w	#$0800, d1			; LDX #$0800
	move.w	#$300C, d0			; LDA #$300C
	lea	(SRAM7F+$BFFE).l, a0
CODE_C3EDEA:
	move.w	#$0C30, (a0,d1.w)		; STA.l $7FBFFE,x (LE $300C)
	subq.w	#2, d1				; DEX : DEX : BNE
	bne.s	CODE_C3EDEA
	moveq	#0, d2				; LDY #$0000
	moveq	#0, d0
	move.b	$0B(a5), d0			; LDA $0B : AND #$00FF : BEQ
	beq.s	CODE_C3EE1D
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; LDA $1DC5 (odd)
	cmpi.w	#$0800, d0			; CMP #$0800 : BCC
	blo.s	CODE_C3EE1D
	addq.b	#1, $05(a5)			; SEP #$20 : INC $05
	move.b	#$08, d0
	move.b	d0, $04(a5)
	move.b	d0, $03(a5)
	move.b	#$01, d0
	move.b	d0, (W+$0BE6).w
	jsr	CODE_C3F041
	move.w	#$0018, d2			; REP #$30 : LDY #$0018
CODE_C3EE1D:
	clr.w	(W+$0000).w			; STZ $0000
	move.w	#$0004, d0
	STW	d0, (W+$0002).w			; STA $0002
	move.w	#$000C, d0
	STW	d0, (W+$0006).w			; STA $0006
	lea	(DATA_80DDAA).l, a0
	lea	(SRAM7F+$C000).l, a1
CODE_C3EE2C:
	move.w	#$0008, d0
	STW	d0, (W+$0004).w			; STA $0004
	LDW	(W+$0000).w, d1			; LDX $0000
CODE_C3EE35:
	move.b	(a0,d2.w), (a1,d1.w)		; LDA DATA_80DDAA,y : STA.l $7FC000,x
	move.b	1(a0,d2.w), 1(a1,d1.w)
	addq.w	#8, d1				; TXA : CLC : ADC #$0008 : TAX
	LDW	(W+$0004).w, d3			; DEC $0004 : BNE
	subq.w	#1, d3
	STW	d3, (W+$0004).w
	tst.w	d3
	bne.s	CODE_C3EE35
	LDW	(W+$0000).w, d3			; INC $0000 : INC $0000
	addq.w	#2, d3
	STW	d3, (W+$0000).w
	LDW	(W+$0002).w, d3			; DEC $0002 : BNE
	subq.w	#1, d3
	STW	d3, (W+$0002).w
	tst.w	d3
	bne.s	CODE_C3EE62
	move.w	#$0004, d0
	STW	d0, (W+$0002).w
	LDW	(W+$0000).w, d0			; LDA $0000 : CLC : ADC #$0038 : STA $0000
	addi.w	#$0038, d0
	STW	d0, (W+$0000).w
CODE_C3EE62:
	addq.w	#2, d2				; INY : INY
	LDW	(W+$0006).w, d3			; DEC $0006 : BNE
	subq.w	#1, d3
	STW	d3, (W+$0006).w
	tst.w	d3
	bne	CODE_C3EE2C
	move.w	#$0050, d2			; LDY #$0050
	jsr	CODE_C03A3A
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(DATA_80DD6E).l, d0
	move.b	d0, $02(a5)
	moveq	#0, d2
	move.b	(DATA_80DD6E+1).l, d2
	jsr	CODE_C03A3A
	move.b	#$80, d0
	move.b	d0, $00(a5)
	move.b	#$17, d0
	move.b	d0, (W+$00BA).w
	move.b	#$13, d0
	move.b	d0, (W+$00BB).w
	move.b	#$02, d0
	move.b	d0, (W+$00BC).w
	move.b	#$74, d0
	move.b	d0, (W+$00BD).w
	addq.b	#2, $01(a5)			; INC $01 : INC $01
	move.b	#$0A, d0
	; STA $2109 (!REGISTER_BG3AddressAndSize): skipped on Genesis (see unit221.notes.md)
	rts

CODE_C3EEA0:
	moveq	#0, d0				; REP #$30 : LDA $0B : AND #$00FF
	move.b	$0B(a5), d0
	move.w	d0, d1				; TAX : BEQ
	beq	CODE_C3EF23
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; LDA $1DC5 (odd)
	cmpi.w	#$0800, d0			; CMP #$0800 : BCC
	blo	CODE_C3EF23
	moveq	#0, d0
	move.b	(W+$0BEC).w, d0			; LDA $0BEC : AND #$00FF : BNE
	bne.s	CODE_C3EEE9
	move.w	#$0001, d0
	LDW	(W+$0BE8).w, d2			; LDY $0BE8
	cmpi.w	#$4000, d2			; CPY #$4000 : BCC
	blo.s	CODE_C3EEC8
	move.w	#$FFFF, d0
CODE_C3EEC8:
	LDW	(W+$0BEA).w, d3			; CLC : ADC $0BEA : STA $0BEA
	add.w	d3, d0
	STW	d0, (W+$0BEA).w
	LDW	(W+$0BE8).w, d3			; CLC : ADC $0BE8 : STA $0BE8
	add.w	d3, d0
	STW	d0, (W+$0BE8).w
	cmpi.w	#$8000, d0			; CMP #$8000 : BCC
	blo.s	CODE_C3EF17
	LDW	(W+$0BEC).w, d3			; INC $0BEC
	addq.w	#1, d3
	STW	d3, (W+$0BEC).w
	move.w	#$8000, d0
	STW	d0, (W+$0BE8).w
	clr.w	(W+$0BEA).w
	bra.s	CODE_C3EF17

CODE_C3EEE9:
	move.w	#$0001, d0
	LDW	(W+$0BE8).w, d2			; LDY $0BE8
	cmpi.w	#$4000, d2			; CPY #$4000 : BCS
	bhs.s	CODE_C3EEF7
	move.w	#$FFFF, d0
CODE_C3EEF7:
	LDW	(W+$0BEA).w, d3			; CLC : ADC $0BEA : STA $0BEA
	add.w	d3, d0
	STW	d0, (W+$0BEA).w
	neg.w	d0				; EOR #$FFFF : INC
	LDW	(W+$0BE8).w, d3			; CLC : ADC $0BE8 : STA $0BE8
	add.w	d3, d0
	STW	d0, (W+$0BE8).w
	tst.w	d0				; BPL
	bpl.s	CODE_C3EF17
	clr.b	(W+$0BEC).w			; LDA #$00FF : TRB $0BEC
	clr.w	(W+$0BE8).w
	clr.w	(W+$0BEA).w
CODE_C3EF17:
	moveq	#0, d0
	move.b	(W+$0BE9).w, d0			; LDA $0BE9 : AND #$00FF
	lea	(DATA_80DD5F).l, a0
	move.b	1(a0,d1.w), d3			; CLC : ADC DATA_80DD5F,x
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	add.w	d3, d0
	bra.s	CODE_C3EF26

CODE_C3EF23:
	lea	(DATA_80DD5F).l, a0
	move.b	1(a0,d1.w), d0			; LDA DATA_80DD5F,x
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
CODE_C3EF26:
	STW	d0, (W+$0002).w
	STW	d0, (W+$0BE2).w
	subi.w	#$0100, d0			; SEC : SBC #$0100
	STW	d0, (W+$0004).w
	moveq	#0, d0
	move.b	$04(a5), d0			; LDA $04 : AND #$00FF
	STW	d0, (W+$0000).w
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; LDA $1DC5 (odd)
	lea	(DATA_80DD57).l, a0
	move.b	1(a0,d1.w), d3			; CMP DATA_80DD57,x : BCC
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	cmp.w	d3, d0
	blo.s	CODE_C3EF75
	move.b	3(a0,d1.w), d3			; CMP DATA_80DD57+2,x : BCS
	lsl.w	#8, d3
	move.b	2(a0,d1.w), d3
	cmp.w	d3, d0
	bhs.s	CODE_C3EF75
	STW	d0, (W+$00B6).w
	LDW	(W+$1DC8).w, d0			; LDA $1DC8 : PHA
	move.w	d0, -(sp)
	subi.w	#$0018, d0			; SEC : SBC #$0018
	LDW	(W+$0002).w, d3			; CMP $0002 : BCS
	cmp.w	d3, d0
	bhs.s	CODE_C3EF6D
	move.w	(sp)+, d0			; PLA
	LDW	(W+$0004).w, d3			; CMP $0004 : BCC
	cmp.w	d3, d0
	blo.s	CODE_C3EF68
	sub.w	d3, d0				; SEC : SBC $0004
	LDW	(W+$0000).w, d3			; CLC : ADC $0000
	add.w	d3, d0
	bra.s	CODE_C3EF71

CODE_C3EF68:
	moveq	#0, d0				; LDA #$0000
	bra.s	CODE_C3EF71

CODE_C3EF6D:
	move.w	(sp)+, d0			; PLA
	move.w	#$011F, d0
CODE_C3EF71:
	STW	d0, (W+$00B8).w
	rts

CODE_C3EF75:
	move.w	#$4000, d0
	STW	d0, (W+$0BE2).w
	clr.w	(W+$00B8).w
	rts

CODE_C3EF7F:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$0BE6).w, d0
	beq	CODE_C3EFD1
	move.b	$05(a5), d0
	bne	CODE_C3EFD1
	addq.b	#1, $05(a5)
	addq.b	#1, $06(a5)
	move.b	#$0C, d0
	move.b	d0, $07(a5)
	move.b	#$08, d0
	move.b	d0, $04(a5)
	move.b	d0, $03(a5)
	move.b	#$0C, d0
	move.b	d0, $02(a5)
	moveq	#0, d1				; REP #$20 : LDX #$00
	lea	(DATA_80DDD2).l, a0
	lea	(SRAM7F+$C000).l, a1
CODE_C3EFA2:
	move.b	(a0,d1.w), d0			; LDA DATA_80DDD2,x (16-bit LE)
	move.b	1(a0,d1.w), d3
	move.b	d0, (a1,d1.w)			; STA.l $7FC000,x
	move.b	d3, 1(a1,d1.w)
	move.b	d0, $08(a1,d1.w)		; STA.l $7FC008,x
	move.b	d3, $09(a1,d1.w)
	move.b	d0, $10(a1,d1.w)		; STA.l $7FC010,x
	move.b	d3, $11(a1,d1.w)
	move.b	d0, $18(a1,d1.w)		; STA.l $7FC018,x
	move.b	d3, $19(a1,d1.w)
	move.b	d0, $20(a1,d1.w)		; STA.l $7FC020,x
	move.b	d3, $21(a1,d1.w)
	move.b	d0, $28(a1,d1.w)		; STA.l $7FC028,x
	move.b	d3, $29(a1,d1.w)
	move.b	d0, $30(a1,d1.w)		; STA.l $7FC030,x
	move.b	d3, $31(a1,d1.w)
	move.b	d0, $38(a1,d1.w)		; STA.l $7FC038,x
	move.b	d3, $39(a1,d1.w)
	addq.b	#2, d1				; INX : INX
	cmpi.b	#$08, d1			; CPX #$08 : BCC
	blo.s	CODE_C3EFA2
	moveq	#$5E, d2			; LDY #$5E
	jsr	CODE_C03A3A
CODE_C3EFD1:
	rts

CODE_C3EFD6:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	subq.b	#1, $02(a5)
	bne.s	CODE_C3EFFE
	addq.b	#2, $03(a5)			; INC $03 : INC $03
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	lea	(DATA_80DD6E).l, a0
	move.b	(a0,d1.w), d0
	cmpi.b	#$FF, d0
	bne.s	CODE_C3EFF5
	addq.b	#1, d1				; INX
	move.b	d1, d0				; TXA
	sub.b	(a0,d1.w), d0			; SEC : SBC DATA_80DD6E,x
	move.b	d0, $03(a5)
	move.b	d0, d1				; TAX
	move.b	(a0,d1.w), d0
CODE_C3EFF5:
	move.b	d0, $02(a5)
	moveq	#0, d2
	move.b	1(a0,d1.w), d2			; LDY DATA_80DD6E+1,x
	jsr	CODE_C03A3A
CODE_C3EFFE:
	rts

CODE_C3EFFF:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$06(a5), d0
	beq.s	CODE_C3F040
	subq.b	#1, $07(a5)
	bne.s	CODE_C3F040
	move.b	#$0C, d0
	move.b	d0, $07(a5)
	moveq	#0, d0				; REP #$30 : LDA $06 : AND #$00FF
	move.b	$06(a5), d0
	subq.w	#1, d0				; DEC
	lsl.w	#1, d0				; ASL
	STW	d0, (W+$0000).w			; STA $0000
	move.w	d0, d3
	lsl.w	#1, d0				; ASL
	add.w	d3, d0				; CLC : ADC $0000
	move.w	d0, d1				; TAX
	lea	(DATA_80DDDA).l, a0
	move.b	(a0,d1.w), (W+$0322).w
	move.b	1(a0,d1.w), (W+$0323).w
	move.b	2(a0,d1.w), (W+$0324).w
	move.b	3(a0,d1.w), (W+$0325).w
	move.b	4(a0,d1.w), (W+$0326).w
	move.b	5(a0,d1.w), (W+$0327).w
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	addq.b	#1, (W+$00C9).w
	addq.b	#1, $06(a5)
	move.b	$06(a5), d0
	cmpi.b	#$09, d0
	bne.s	CODE_C3F040
	clr.b	$06(a5)
CODE_C3F040:
	rts
