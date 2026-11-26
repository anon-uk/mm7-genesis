; ---------------------------------------------------------------------------
; unit826: Bank $D8 object helpers (CODE_D8CACC..CODE_D8CE2D).
; D = current object (a5), DB = $80, A8 X8 unless noted.
; Spawn routines (CODE_C1083B/C10889/C10893) return d1 = slot (X16), Z = found.
; ---------------------------------------------------------------------------

CODE_D8CACC:
	andi.w	#$00FF, d1			; SEP #$10 (before LDA so N survives)
	andi.w	#$00FF, d2
	move.b	$1B(a5), d0			; LDA $1B : BPL
	bpl	CODE_D8CAE0
	LDW	$1A(a5), d0
	cmpi.w	#$FA00, d0
	bhs	CODE_D8CAE0			; BCS
	move.w	#$FA00, d0
	STW	d0, $1A(a5)
CODE_D8CAE0:
	LDW	(W+$1DC8).w, d0
	addi.w	#$0080, d0			; CLC : ADC
	LDW	$08(a5), d3
	cmp.w	d3, d0				; CMP $08
	bhs	CODE_D8CB23			; BCS
	jsr	CODE_C10301
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02
	beq	CODE_D8CB23
	move.b	$02(a5), d0
	cmpi.b	#$04, d0
	bne	CODE_D8CB0A
	clr.w	$1A(a5)				; STZ $1A (16)
	clr.b	$1C(a5)
	move.b	#$06, d0
	move.b	d0, $02(a5)
	rts
CODE_D8CB0A:
	LDW	$1A(a5), d0
	neg.w	d0				; EOR #$FFFF : INC
	lsr.w	#1, d0
	STW	d0, $1A(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	#$31, d0
	jsr	CODE_C031DA
CODE_D8CB23:
	rts

CODE_D8CB24:
	rts

CODE_D8CB25:
	move.b	$34(a5), d0
	beq	CODE_D8CB2C
	subq.b	#1, $34(a5)
	rts
CODE_D8CB2C:
	jsr	CODE_C1028F
	jsr	CODE_C10301
	move.b	$25(a5), d0
	andi.b	#$0C, d0			; BIT #$0C
	beq	CODE_D8CB4E
	LDW	$3E(a5), d1			; REP #$10 : LDX $3E
	move.b	#$10, d0
	lea	(W).w, a0
	or.b	$37(a0,d1.w), d0
	move.b	d0, $37(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	#$02, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
CODE_D8CB4E:
	moveq	#0, d1				; LDX #$00
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02
	bne	CODE_D8CB5C
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	moveq	#$28, d1			; LDX #$28
CODE_D8CB5C:
	move.b	d1, $1C(a5)
	rts

CODE_D8CB5F:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8CB9B_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8CB9B,x)
	LDW	$3E(a5), d1			; REP #$10 : LDX $3E
	jsr	CODE_C30371			; returns C
	bcs	CODE_D8CB82
	move.b	$25(a5), d0
	btst	#1, d0
	beq	CODE_D8CB7A
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	clr.b	$1C(a5)
CODE_D8CB7A:
	move.b	$25(a5), d0
	andi.b	#$0C, d0			; BIT #$0C
	bne	CODE_D8CB8C
	bra	CODE_D8CB98
CODE_D8CB82:
	move.b	#$02, d0
	lea	(W).w, a0
	or.b	$37(a0,d1.w), d0
	move.b	d0, $37(a0,d1.w)
	bra	CODE_D8CB94
CODE_D8CB8C:
	move.b	#$10, d0
	lea	(W).w, a0
	or.b	$37(a0,d1.w), d0
	move.b	d0, $37(a0,d1.w)
CODE_D8CB94:
	move.b	#$02, d0
	move.b	d0, $01(a5)
CODE_D8CB98:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

DATA_D8CB9B_68k:
	dc.l	CODE_D8CB9F
	dc.l	CODE_D8CBCE

CODE_D8CBDE:
	move.b	#$38, d0
	jsr	CODE_C031DA
	move.b	#$07, d0
	move.b	d0, (W+$0000).w
	clr.b	(W+$0001).w
CODE_D8CBEC:
	jsr	CODE_C1083B
	bne	CODE_D8CC28
	lea	(W).w, a0
	move.b	#$06, d0
	move.b	d0, $0A(a0,d1.w)
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	LDW	(W+$0000).w, d0			; REP #$20
	andi.w	#$00FF, d0
	move.w	d0, d2				; TAY
	lea	DATA_80BE4A, a1
	move.b	(a1,d2.w), d0
	move.b	d0, $0B(a0,d1.w)
	lea	DATA_80BE5A, a1
	move.b	(a1,d2.w), d0
	move.b	d0, $1C(a0,d1.w)
	clr.b	$14(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; LDA $05 (odd)
	lea	DATA_80BE6A, a1
	move.b	1(a1,d2.w), d3
	lsl.w	#8, d3
	move.b	(a1,d2.w), d3
	add.w	d3, d0				; CLC : ADC DATA_80BE6A,y
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	LDW	$08(a5), d0
	move.b	3(a1,d2.w), d3
	lsl.w	#8, d3
	move.b	2(a1,d2.w), d3
	add.w	d3, d0				; CLC : ADC DATA_80BE6A+2,y
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
CODE_D8CC28:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	subq.b	#1, (W+$0000).w			; DEC.w $0000 : BPL
	bpl	CODE_D8CBEC
	jsr	CODE_C108EF
	rts

CODE_D8CC34:
	jsr	CODE_C10889
	bne	CODE_D8CC61
	lea	(W).w, a0
	move.b	$0A(a5), d0
	move.b	d0, $0A(a0,d1.w)
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	#$04, d0
	move.b	d0, $0F(a0,d1.w)
	move.b	#$02, d0
	move.b	d0, $0B(a0,d1.w)
	clr.b	$0D(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	LDW	$08(a5), d0
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	STW	d1, $3E(a5)			; STX $3E (X16)
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $3E(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $3F(a0,d1.w)
CODE_D8CC61:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; Returns carry (C and X): clear if $17 bit7 set and $16 = 1, else set.
CODE_D8CC64:
	move.b	$17(a5), d0
	bpl	CODE_D8CC6F
	move.b	$16(a5), d0
	subq.b	#1, d0				; DEC
	bne	CODE_D8CC6F
	andi	#$EE, ccr			; CLC
	rts
CODE_D8CC6F:
	ori	#$11, ccr			; SEC
	rts

CODE_D8CC71:
	move.b	#$20, d0
	move.b	d0, $34(a5)
CODE_D8CC75:
	move.b	#$08, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts

CODE_D8CC82:
	move.b	$17(a5), d0
	andi.b	#$03, d0
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX (X8)
	lea	DATA_80BE3C, a1			; REP #$21 : LDA DATA_80BE3C,x
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	STW	d0, (W+$0000).w
	LDW	$3E(a5), d1			; REP #$10 : LDX $3E
	LDW	$08(a5), d0
	LDW	(W+$0000).w, d3
	add.w	d3, d0				; ADC.w $0000 (C = 0 from REP #$21)
	lea	(W).w, a0
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	move.b	(W+$0C02).w, d0
	cmpi.b	#$32, d0
	bne	CODE_D8CCC0
	move.b	$09(a0,d1.w), d0		; LDA.w $0008,x
	lsl.w	#8, d0
	move.b	$08(a0,d1.w), d0
	move.b	$22(a0,d1.w), d3		; SBC.w $0021,x
	lsl.w	#8, d3
	move.b	$21(a0,d1.w), d3
	sub.w	d3, d0
	STW	d0, (W+$0000).w
	move.w	d0, d4
	LDW	(W+$0C08).w, d0
	add.w	d4, d0				; CLC : ADC.w $0000
	STW	d0, (W+$0C08).w
CODE_D8CCC0:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_D8CCC3:
	jsr	CODE_C1023D
	andi.b	#$03, d0
	add.b	d0, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	DATA_80BEAA, a1			; REP #$20 : LDA DATA_80BEAA,x
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	STW	d0, (W+$0000).w
	jsr	CODE_C10893
	bne	CODE_D8CD28
	lea	(W).w, a0
	move.b	$0A(a5), d0
	move.b	d0, $0A(a0,d1.w)
	addq.b	#1, (a0,d1.w)
	move.b	$15(a5), d0
	move.b	d0, $15(a0,d1.w)
	move.b	$14(a5), d0
	andi.b	#$F1, d0
	or.b	$32(a5), d0
	ori.b	#$02, d0
	move.b	d0, $14(a0,d1.w)
	move.b	$12(a5), d0
	move.b	d0, $12(a0,d1.w)
	move.b	#$7F, d0
	move.b	d0, $2E(a0,d1.w)
	move.b	#$03, d0
	move.b	d0, $30(a0,d1.w)
	clr.b	$2F(a0,d1.w)
	move.b	#$04, d0
	move.b	d0, $0F(a0,d1.w)
	move.b	d0, $0B(a0,d1.w)
	LDW	(W+$1DC8).w, d0			; REP #$21 (C = 0)
	addi.w	#$FFD0, d0
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0
	LDW	(W+$0000).w, d3
	add.w	d3, d0				; CLC : ADC.w $0000
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	STW	d1, $3C(a5)			; STX $3C (X16)
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $3E(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $3F(a0,d1.w)
CODE_D8CD28:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_D8CD2B:
	LDWB	$35(a5), $36(a5), d3		; REP #$20 : CMP $35 (odd)
	move.w	#$0020, d0
	cmp.w	d3, d0
	blo	CODE_D8CD4B			; BCC
	move.w	d3, d0
	STW	d0, (W+$000A).w
	clr.w	(W+$0008).w
	move.b	#$04, d0			; SEP #$20
	jsr	CODE_C02DA6
	move.b	$35(a5), d0
	addi.b	#$10, d0			; CLC : ADC
	move.b	d0, $35(a5)
CODE_D8CD4B:
	rts

CODE_D8CD4E:
	jsr	CODE_C1083B
	bne	CODE_D8CD88
	lea	(W).w, a0
	move.b	#$30, d0
	move.b	d0, $0A(a0,d1.w)
	addq.b	#1, (a0,d1.w)
	move.b	$15(a5), d0
	move.b	d0, $15(a0,d1.w)
	move.b	$12(a5), d0
	move.b	d0, $12(a0,d1.w)
	move.b	#$08, d0
	move.b	d0, $0F(a0,d1.w)
	move.b	$14(a5), d0
	andi.b	#$F1, d0
	or.b	$32(a5), d0
	ori.b	#$02, d0
	move.b	d0, $14(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	LDW	$08(a5), d0
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $0C(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $0D(a0,d1.w)
	STW	d1, $2C(a5)			; STX $2C (X16)
CODE_D8CD88:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_D8CDDD:
	LDW	$2C(a5), d1			; REP #$10 : LDX $2C
	tst.w	d1
	beq	CODE_D8CDEC
	move.b	#$04, d0
	lea	(W).w, a0
	move.b	d0, $01(a0,d1.w)
	clr.b	$2C(a5)
	clr.b	$2D(a5)
CODE_D8CDEC:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

CODE_D8CDEF:
	LDW	$2C(a5), d1			; REP #$10 : LDX $2C
	tst.w	d1
	beq	CODE_D8CDFE
	move.b	#$04, d0
	lea	(W).w, a0
	move.b	d0, $01(a0,d1.w)
	clr.b	$2C(a5)
	clr.b	$2D(a5)
CODE_D8CDFE:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

CODE_D8CE01:
	jsr	CODE_C1083B
	bne	CODE_D8CE2A
	lea	(W).w, a0
	move.b	#$10, d0
	move.b	d0, $0A(a0,d1.w)
	addq.b	#1, (a0,d1.w)
	move.b	#$E1, d0
	move.b	d0, $0B(a0,d1.w)
	clr.b	$14(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$21 (C = 0)
	addi.w	#$001A, d0
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	LDW	$08(a5), d0
	addi.w	#$0027, d0			; CLC : ADC
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
CODE_D8CE2A:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_D8CE2D:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8CE47_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8CE47,x)
	move.b	$17(a5), d0
	andi.b	#$7F, d0
	beq	CODE_D8CE3E
	move.b	#$48, d0
	jsr	CODE_C03205
CODE_D8CE3E:
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

DATA_D8CE47_68k:
	dc.l	CODE_D8CE4F
	dc.l	CODE_D8CE7C
	dc.l	CODE_D8CECA
	dc.l	CODE_D8CEF4
