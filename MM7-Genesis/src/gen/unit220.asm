; ---------------------------------------------------------------------------
; unit220: Bank $C3 camera/scroll/event/HDMA routines (CODE_C3DBC3..CODE_C3ED92).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C3DBC3:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C100F0
	bcc.s	CODE_C3DBCF
	jsr	CODE_C108DE
CODE_C3DBCF:
	rts

CODE_C3DBD0:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3DBD5_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3DBD5_68k:
	dc.l	CODE_C3DBDB
	dc.l	CODE_C3DBF9
	dc.l	CODE_C3DC11

CODE_C3DBDB:
	move.b	$0B(a5), d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lsl.b	#1, d0				; ASL
	move.b	d0, $03(a5)
	lea	(DATA_80DB06).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $0B(a5)
	move.b	d0, d1				; TAX
	move.b	1(a5,d1.w), d0			; REP #$20 : LDA $00,x
	lsl.w	#8, d0
	move.b	(a5,d1.w), d0
	lea	(W+$0C00).w, a0
	move.b	1(a0,d1.w), d3			; CMP $0C00,x : SEP #$20
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	cmp.w	d3, d0				; LDA #$02 : BCS CODE_C3DBF6 : LDA #$04
	bhs.s	CODE_C3DBDB_ge
	move.b	#$04, d0
	bra.s	CODE_C3DBF6
CODE_C3DBDB_ge:
	move.b	#$02, d0
CODE_C3DBF6:
	move.b	d0, $01(a5)
	rts

CODE_C3DBF9:
	moveq	#0, d1
	move.b	$0B(a5), d1			; REP #$20 : LDX $0B
	move.b	1(a5,d1.w), d0			; LDA $00,x
	lsl.w	#8, d0
	move.b	(a5,d1.w), d0
	lea	(W+$0C00).w, a0
	move.b	1(a0,d1.w), d3			; CMP $0C00,x : SEP #$20 : BCS
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	cmp.w	d3, d0
	bhs.s	CODE_C3DC27
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3DC32_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	#$04, d0
	move.b	d0, $01(a5)
	bra.s	CODE_C3DC27

CODE_C3DC11:
	moveq	#0, d1
	move.b	$0B(a5), d1			; REP #$20 : LDX $0B
	move.b	1(a5,d1.w), d0			; LDA $00,x
	lsl.w	#8, d0
	move.b	(a5,d1.w), d0
	lea	(W+$0C00).w, a0
	move.b	1(a0,d1.w), d3			; CMP $0C00,x : SEP #$20 : BCC
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	cmp.w	d3, d0
	blo.s	CODE_C3DC27
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3DC4C_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	#$02, d0
	move.b	d0, $01(a5)
CODE_C3DC27:
	jsr	CODE_C100F0
	bcc.s	CODE_C3DC31
	jsr	CODE_C108DE
CODE_C3DC31:
	rts

DATA_C3DC32_68k:
	dc.l	CODE_C3DC66
	dc.l	CODE_C3DC84
	dc.l	CODE_C3DCA1
	dc.l	CODE_C3DCA2
	dc.l	CODE_C3DCA3
	dc.l	CODE_C3DCA8
	dc.l	CODE_C3DCB7
	dc.l	CODE_C3DCBF
	dc.l	CODE_C3DCE7
	dc.l	CODE_C3DCEF
	dc.l	CODE_C3DCA1
	dc.l	CODE_C3DCA2
	dc.l	CODE_C3DD0D

DATA_C3DC4C_68k:
	dc.l	CODE_C3DC84
	dc.l	CODE_C3DC6A
	dc.l	CODE_C3DCA2
	dc.l	CODE_C3DCA1
	dc.l	CODE_C3DCA8
	dc.l	CODE_C3DCA3
	dc.l	CODE_C3DCBF
	dc.l	CODE_C3DCB7
	dc.l	CODE_C3DCEF
	dc.l	CODE_C3DCE7
	dc.l	CODE_C3DCA2
	dc.l	CODE_C3DCA1
	dc.l	CODE_C3DD22

CODE_C3DCA3:
	move.b	#$03, d0
	bra.s	CODE_C3DD23

CODE_C3DCA8:
	moveq	#$0C, d2
	bsr	CODE_C3DD56
	move.b	#$12, d0
	move.b	d0, (W+$0004).w
	moveq	#$00, d2
	bra	CODE_C3DD59

CODE_C3DD23:
	lsl.b	#1, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80DB2B).l, a0		; REP #$30 : LDY DATA_80DB2B,x
	moveq	#0, d2
	move.b	1(a0,d1.w), d2
	lsl.w	#8, d2
	move.b	(a0,d1.w), d2
CODE_C3DD2A:
	moveq	#0, d3
	move.w	d2, d3
	lea	(SNESROM).l, a1			; Y is bank $80 ROM pointer
	adda.l	d3, a1
	moveq	#0, d0
	move.b	(a1), d0			; LDA $0000,y : AND #$00FF
	move.w	d0, d1				; TAX
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3DDB3_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; returns Z flag
	bne.s	CODE_C3DD55
	lea	(W).w, a0			; REP #$30 : INC $0000,x (16-bit LE)
	move.b	1(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	addq.w	#1, d3
	move.b	d3, (a0,d1.w)
	ror.w	#8, d3
	move.b	d3, 1(a0,d1.w)
	moveq	#0, d3
	move.w	d2, d3
	lea	(SNESROM).l, a1
	adda.l	d3, a1
	move.b	1(a1), $0A(a0,d1.w)		; LDA $0001,y : STA $000A,x
	move.b	2(a1), $0B(a0,d1.w)
	move.b	3(a1), 5(a0,d1.w)		; LDA $0003,y : STA $0005,x
	move.b	4(a1), 6(a0,d1.w)
	move.b	5(a1), 8(a0,d1.w)		; LDA $0005,y : STA $0008,x
	move.b	6(a1), 9(a0,d1.w)
	addq.w	#7, d2				; TYA : CLC : ADC #$0007 : TAY
	bra.s	CODE_C3DD2A

CODE_C3DD55:
	rts

DATA_C3DDB3_68k:
	dc.l	CODE_C3DD9A
	dc.l	CODE_C3DD9F
	dc.l	CODE_C3DDA4
	dc.l	CODE_C3DDA9
	dc.l	CODE_C3DDAE

CODE_C3DD56:
	clr.b	(W+$0004).w
CODE_C3DD59:
	clr.b	(W+$0005).w
	lea	(DATA_80DB13).l, a0		; REP #$30
	move.b	3(a0,d2.w), d0			; LDA DATA_80DB13+2,y
	lsl.w	#8, d0
	move.b	2(a0,d2.w), d0
	STW	d0, (W+$0000).w			; STA $0000
	move.b	5(a0,d2.w), d0			; LDA DATA_80DB13+4,y
	lsl.w	#8, d0
	move.b	4(a0,d2.w), d0
	STW	d0, (W+$0002).w			; STA $0002
	move.b	1(a0,d2.w), d1			; LDX DATA_80DB13,y
	lsl.w	#8, d1
	move.b	(a0,d2.w), d1
	lea	(W).w, a0
CODE_C3DD6D:
	LDW	(W+$0004).w, d0			; LDA $0004 : BEQ
	beq.s	CODE_C3DD7D
	moveq	#0, d0
	move.b	$0A(a0,d1.w), d0		; LDA $000A,x : AND #$00FF
	LDW	(W+$0004).w, d3
	cmp.w	d3, d0				; CMP $0004 : BNE
	bne.s	CODE_C3DD8C
CODE_C3DD7D:
	clr.b	(a0,d1.w)			; STZ $0000,x (16-bit)
	clr.b	1(a0,d1.w)
	clr.b	2(a0,d1.w)			; STZ $0002,x
	clr.b	3(a0,d1.w)
	clr.b	$0A(a0,d1.w)			; STZ $000A,x
	clr.b	$0B(a0,d1.w)
	clr.b	$0E(a0,d1.w)			; STZ $000E,x
	clr.b	$0F(a0,d1.w)
	clr.b	$0C(a0,d1.w)			; STZ $000C,x
	clr.b	$0D(a0,d1.w)
CODE_C3DD8C:
	LDW	(W+$0002).w, d3			; TXA : CLC : ADC $0002 : TAX
	add.w	d3, d1
	LDW	(W+$0000).w, d3			; CPX $0000 : BCC
	cmp.w	d3, d1
	blo.s	CODE_C3DD6D
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C3DD9A:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	andi	#$FB, ccr			; REP #$02 (clear Z -> BNE taken)
	rts

CODE_C3DDA9:
	jsr	CODE_C10818
	rts

CODE_C3DDBD:
	moveq	#0, d1
	lea	(W+$0BE8).w, a0
CODE_C3DDBF:
	clr.b	(a0,d1.w)
	addq.b	#1, d1
	cmpi.b	#$08, d1
	blo.s	CODE_C3DDBF
	rts

CODE_C3DEAF:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3DEB4_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3DEB4_68k:
	dc.l	CODE_C3DEBA
	dc.l	CODE_C3DECE
	dc.l	CODE_C3DEF3

CODE_C3DEBA:
	move.b	#$80, d0
	move.b	d0, $00(a5)
	move.b	#$02, d0
	move.b	d0, $01(a5)
	jsr	CODE_C1000F
	move.b	d1, d0				; TXA : BEQ
	beq.s	CODE_C3DECD
	jsr	CODE_C108EF
CODE_C3DECD:
	rts

CODE_C3DECE:
	move.w	#$0020, d1			; REP #$10 : LDX #$0020
	lea	(DATA_80DC31).l, a0
	lea	(SRAM7F+$C000).l, a1
CODE_C3DED3:
	move.b	(a0,d1.w), d0
	move.b	d0, (a1,d1.w)			; STA.l $7FC000,x
	move.b	d0, $20(a1,d1.w)		; STA.l $7FC020,x
	subq.w	#1, d1				; DEX : BPL
	bpl.s	CODE_C3DED3
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d1	; LDX $1DC5 (odd)
	STWB	d1, $02(a5), $03(a5)		; STX $02
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	moveq	#$0E, d2			; LDY #$0E
	jsr	CODE_C0076F
	move.b	#$04, d0
	move.b	d0, $01(a5)
	rts

CODE_C3DEF3:
	move.b	#$06, d0			; REP #$10 : LDA #$06 : STA $04
	move.b	d0, $04(a5)
	moveq	#0, d1				; LDX #$0000
	LDWB	$02(a5), $03(a5), d0		; REP #$20 : LDA $02
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d3	; SEC : SBC $1DC5
	sub.w	d3, d0
	neg.w	d0				; EOR #$FFFF : INC
	STW	d0, (W+$0002).w			; STA $0002
	asr.w	#5, d0				; sign-preserving >> 5 (AND #$8000 / 5x LSR+ORA)
	STW	d0, (W+$0000).w			; STA $0000
	lea	(SRAM7F+$C040).l, a1
	lea	(DATA_80DC4F).l, a2
CODE_C3DF2B:
	move.b	2(a1,d1.w), d0			; REP #$21 : LDA.l $7FC041,x
	lsl.w	#8, d0
	move.b	1(a1,d1.w), d0
	LDW	(W+$0000).w, d3			; ADC $0000 (C=0)
	add.w	d3, d0
	move.b	d0, 1(a1,d1.w)			; STA.l $7FC041,x
	ror.w	#8, d0
	move.b	d0, 2(a1,d1.w)
	move.b	1(a1,d1.w), d0			; LDA.l $7FC040,x
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	move.b	1(a2,d1.w), d3			; CLC : ADC DATA_80DC4F,x
	lsl.w	#8, d3
	move.b	(a2,d1.w), d3
	add.w	d3, d0				; sets X = carry out
	move.b	d0, (a1,d1.w)			; STA.l $7FC040,x (move.b/ror.w keep X)
	ror.w	#8, d0
	move.b	d0, 1(a1,d1.w)
	moveq	#0, d3				; SEP #$20 : LDA.l $7FC042,x : ADC #$00
	move.b	2(a1,d1.w), d0
	addx.b	d3, d0
	move.b	d0, 2(a1,d1.w)			; STA.l $7FC042,x
	addq.w	#3, d1				; INX x3
	subq.b	#1, $04(a5)			; DEC $04 : BNE
	bne.s	CODE_C3DF2B
	move.w	#$0020, d1			; LDX #$0020
	tst.b	(W+$0923).w			; LDA $0923 : BEQ
	beq.s	CODE_C3DF62
	moveq	#0, d1				; LDX #$0000
CODE_C3DF62:
	lea	(SRAM7F+$C000).l, a0
	move.b	(SRAM7F+$C041).l, $19(a0,d1.w)	; LDA.l $7FC041 : STA.l $7FC019,x
	move.b	(SRAM7F+$C042).l, $1A(a0,d1.w)
	move.b	(SRAM7F+$C044).l, $01(a0,d1.w)	; LDA.l $7FC044 : STA.l $7FC001,x
	move.b	(SRAM7F+$C045).l, $02(a0,d1.w)
	move.b	(SRAM7F+$C047).l, d0		; LDA.l $7FC047
	move.b	(SRAM7F+$C048).l, d3
	move.b	d0, $16(a0,d1.w)		; STA.l $7FC016,x
	move.b	d3, $17(a0,d1.w)
	move.b	d0, $10(a0,d1.w)		; STA.l $7FC010,x
	move.b	d3, $11(a0,d1.w)
	move.b	(SRAM7F+$C04A).l, d0		; LDA.l $7FC04A
	move.b	(SRAM7F+$C04B).l, d3
	move.b	d0, $13(a0,d1.w)		; STA.l $7FC013,x
	move.b	d3, $14(a0,d1.w)
	move.b	d0, $0D(a0,d1.w)		; STA.l $7FC00D,x
	move.b	d3, $0E(a0,d1.w)
	move.b	(SRAM7F+$C04D).l, d0		; LDA.l $7FC04D
	move.b	(SRAM7F+$C04E).l, d3
	move.b	d0, $0A(a0,d1.w)		; STA.l $7FC00A,x
	move.b	d3, $0B(a0,d1.w)
	move.b	d0, $04(a0,d1.w)		; STA.l $7FC004,x
	move.b	d3, $05(a0,d1.w)
	move.b	(SRAM7F+$C050).l, $07(a0,d1.w)	; LDA.l $7FC050 : STA.l $7FC007,x
	move.b	(SRAM7F+$C051).l, $08(a0,d1.w)
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; LDA $1DC5 : STA $02 : SEP #$20
	STWB	d0, $02(a5), $03(a5)
	move.b	(W+$0923).w, d0
	eori.b	#$20, d0
	move.b	d0, (W+$0923).w
	move.b	#$01, d0
	move.b	d0, (W+$0920).w
	rts

CODE_C3ED47:
	move.b	(W+$0BE2).w, d0
	move.b	d0, (W+$0BE4).w
	move.b	(W+$0BE3).w, d0
	move.b	d0, (W+$0BE5).w
	move.b	(W+$0BC4).w, d0
	bne.s	CODE_C3ED5D
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3ED66_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
CODE_C3ED5D:
	jsr	CODE_C3EF7F
	jsr	CODE_C3EFFF
	jmp	CODE_C3EFD6

DATA_C3ED66_68k:
	dc.l	CODE_C3ED6A
	dc.l	CODE_C3EEA0

CODE_C3ED6A:
	clr.b	$02(a5)
	clr.b	$03(a5)
	clr.b	$04(a5)
	clr.b	$05(a5)
	clr.b	$06(a5)
	clr.b	$07(a5)
	clr.b	$08(a5)
	clr.b	$09(a5)
	clr.b	$0E(a5)
	clr.b	$0F(a5)
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	move.b	$0B(a5), d0			; ASL $0B : ASL $0B
	lsl.b	#2, d0
	move.b	d0, $0B(a5)
	lea	(DATA_80DD67).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $03(a5)
	move.l	a5, d0				; REP #$30 : TDC
	subi.w	#$8000, d0
	STW	d0, (W+$0000).w			; STA $0000
	move.w	#$1E60, d1			; LDX #$1E60
CODE_C3ED92:
	lea	(W).w, a0
	moveq	#0, d0
	move.b	$0A(a0,d1.w), d0		; LDA $000A,x : AND #$00FF
	cmpi.w	#$001B, d0			; CMP #$001B : BNE CODE_C3EDAF
	beq.s	CODE_C3ED92_eq
	jmp	CODE_C3EDAF
CODE_C3ED92_eq:
	moveq	#0, d0
	move.b	(a0,d1.w), d0			; LDA $0000,x : AND #$00FF : BEQ CODE_C3EDAF
	bne.s	CODE_C3ED92_nz
	jmp	CODE_C3EDAF
CODE_C3ED92_nz:
	LDW	(W+$0000).w, d3			; CPX $0000 : BEQ CODE_C3EDAF
	cmp.w	d3, d1
	bne.s	CODE_C3ED92_ne
	jmp	CODE_C3EDAF
CODE_C3ED92_ne:
	jsr	CODE_C108DE
	rts
