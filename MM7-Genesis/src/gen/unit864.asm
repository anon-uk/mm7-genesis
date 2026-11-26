; ---------------------------------------------------------------------------
; unit864: Bank $D8 boss/sub-object routines (CODE_D8C59E..CODE_D8C854).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_D8C59E:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8C5A8_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E
	rts

DATA_D8C5A8_68k:
	dc.l	CODE_D8C5AC
	dc.l	CODE_D8C5DF

CODE_D8C5AC:
	move.b	(W+$0C02).w, d0
	cmpi.b	#$32, d0
	bne.s	CODE_D8C5B7
	jsr	CODE_C30A89
CODE_D8C5B7:
	jsr	CODE_C1083B			; returns X16 in d1, Z=1 if slot found
	bne.s	CODE_D8C5D1
	lea	(W).w, a0
	move.b	#$33, d0
	move.b	d0, $0A(a0,d1.w)
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.l	a5, d0				; REP #$20 : TDC : STA $000C,x
	subi.w	#$8000, d0
	STWB	d0, $0C(a0,d1.w), $0D(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$02, d0
	move.b	d0, $02(a5)
CODE_D8C5D1:
	LDWB	$2C(a5), $2D(a5), d1		; REP #$10 : LDX $2C : BEQ
	tst.w	d1
	beq.s	CODE_D8C5DC
	lea	(W).w, a0
	move.b	#$04, d0
	move.b	d0, $01(a0,d1.w)
CODE_D8C5DC:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

CODE_D8C5DF:
	rts

CODE_D8C5E0:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8C5F5_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	LDWB	$3E(a5), $3F(a5), d1		; REP #$10 : LDX $3E : LDA $0000,x : SEP #$10 : BNE
	lea	(W).w, a0
	move.b	(a0,d1.w), d0
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	tst.b	d0
	bne.s	CODE_D8C5F4
	jsr	CODE_C108EF
CODE_D8C5F4:
	rts

DATA_D8C5F5_68k:
	dc.l	CODE_D8C5FD
	dc.l	CODE_D8C638
	dc.l	CODE_D8C8D2
	dc.l	CODE_D8C91E

CODE_D8C5FD:
	move.b	#$40, d0
	move.b	d0, $15(a5)
	move.b	#$08, d0
	move.b	d0, $32(a5)
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$6C, d0
	move.b	d0, $12(a5)
	move.b	#$01, d0
	move.b	d0, $2E(a5)
	move.b	#$04, d0
	move.b	d0, $31(a5)
	clr.b	$30(a5)
	clr.b	$2F(a5)
	clr.b	$0C(a5)
	move.w	#$CE0C, d0			; REP #$20 : LDA #DATA_81CE0C : STA $2C
	STWB	d0, $2C(a5), $2D(a5)
	move.w	#$BEBB, d0			; LDA #DATA_80BEBB : STA $23 : SEP #$20
	STWB	d0, $23(a5), $24(a5)
	move.b	#$07, d0
	jsr	CODE_C03C3C
	jsr	CODE_C03A99
	move.b	#$02, d0
	move.b	d0, $01(a5)
	rts

CODE_D8C638:
	move.b	$0C(a5), d0
	bne.s	CODE_D8C641
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8C693_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
CODE_D8C641:
	move.b	$14(a5), d0
	andi.b	#$F1, d0
	move.b	d0, $14(a5)
	LDWB	$3E(a5), $3F(a5), d1		; REP #$10 : LDX $3E
	lea	(W).w, a0
	move.b	$14(a0,d1.w), d0
	andi.b	#$0E, d0
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	or.b	$14(a5), d0
	move.b	d0, $14(a5)
	move.b	$17(a5), d0
	andi.b	#$07, d0
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	move.w	d1, -(sp)			; PHX
	lea	(DATA_80BEDF).l, a0		; REP #$20 : LDA DATA_80BEDF,x : STA $23 : SEP #$20
	LDWB	(a0,d1.w), 1(a0,d1.w), d0
	STWB	d0, $23(a5), $24(a5)
	jsr	CODE_C30450
	move.w	(sp)+, d1			; PLX
	lea	(DATA_80BEDF).l, a0		; REP #$21 : LDA DATA_80BEDF,x : ADC #$0004 : STA $23 : SEP #$20
	LDWB	(a0,d1.w), 1(a0,d1.w), d0
	addq.w	#4, d0
	STWB	d0, $23(a5), $24(a5)
	jsr	CODE_C30450
	LDWB	$3E(a5), $3F(a5), d1		; REP #$10 : LDX $3E : LDA $0001,x : CMP #$04 : SEP #$10 : BNE
	lea	(W).w, a0
	move.b	$01(a0,d1.w), d0
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	cmpi.b	#$04, d0
	bne.s	CODE_D8C68E
	move.b	#$06, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
CODE_D8C68E:
	jsr	CODE_C03C9E
	rts

DATA_D8C693_68k:
	dc.l	CODE_D8C69B
	dc.l	CODE_D8C6FF
	dc.l	CODE_D8C754
	dc.l	CODE_D8C7F3

CODE_D8C69B:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8C6A9_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	rts

DATA_D8C6A9_68k:
	dc.l	CODE_D8C6AD
	dc.l	CODE_D8C6D7

CODE_D8C6AD:
	clr.b	$34(a5)
	moveq	#$07, d1			; LDX #$07
	LDWB	$3E(a5), $3F(a5), d2		; REP #$10 : LDY $3E
	lea	(W).w, a0
	move.b	$02(a0,d2.w), d0
	cmpi.b	#$04, d0
	bne.s	CODE_D8C6CB
	move.b	$03(a0,d2.w), d0
	cmpi.b	#$08, d0
	bmi.s	CODE_D8C6CB
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	#$30, d0
	move.b	d0, $34(a5)
	moveq	#$01, d1			; LDX #$01
CODE_D8C6CB:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	d1, d0				; TXA
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $03(a5)
	rts

CODE_D8C6D7:
	LDWB	$3E(a5), $3F(a5), d2		; REP #$10 : LDY $3E
	lea	(W).w, a0
	move.b	$02(a0,d2.w), d0
	cmpi.b	#$04, d0
	bne.s	CODE_D8C6E9
	move.b	$03(a0,d2.w), d0
	cmpi.b	#$08, d0
	bpl.s	CODE_D8C6F6
CODE_D8C6E9:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	#$07, d0
	jsr	CODE_C03C3C
	clr.b	$34(a5)
	clr.b	$03(a5)
	rts

CODE_D8C6F6:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	$34(a5), d0
	bne.s	CODE_D8C6FE
	clr.b	$03(a5)
CODE_D8C6FE:
	rts

CODE_D8C6FF:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8C70D_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	rts

DATA_D8C70D_68k:
	dc.l	CODE_D8C715
	dc.l	CODE_D8C720
	dc.l	CODE_D8C72A
	dc.l	CODE_D8C744

CODE_D8C715:
	move.b	#$06, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $03(a5)
	rts

CODE_D8C720:
	jsr	CODE_D8CC64
	bcs.s	CODE_D8C729
	move.b	#$04, d0
	move.b	d0, $03(a5)
CODE_D8C729:
	rts

CODE_D8C72A:
	move.l	a5, -(sp)			; REP #$20 : PHD : LDA $3E : TCD : SEP #$20
	LDWB	$3E(a5), $3F(a5), d0
	moveq	#0, d3
	move.w	d0, d3
	lea	(W).w, a5
	adda.l	d3, a5
	jsr	CODE_C302D0
	movea.l	(sp)+, a5			; PLD (preserves CCR)
	bcc.s	CODE_D8C743
	move.b	#$08, d0
	jsr	CODE_C03C3C
	move.b	#$06, d0
	move.b	d0, $03(a5)
CODE_D8C743:
	rts

CODE_D8C744:
	jsr	CODE_D8CC64
	bcs.s	CODE_D8C753
	clr.b	$02(a5)
	clr.b	$03(a5)
	move.b	#$07, d0
	jsr	CODE_C03C3C
CODE_D8C753:
	rts

CODE_D8C754:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8C762_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	rts

DATA_D8C762_68k:
	dc.l	CODE_D8C770
	dc.l	CODE_D8C779
	dc.l	CODE_D8C779
	dc.l	CODE_D8C77A
	dc.l	CODE_D8C77A
	dc.l	CODE_D8C7D4
	dc.l	CODE_D8C7D4

CODE_D8C770:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$04, d0
	move.b	d0, $34(a5)
	rts

CODE_D8C779:
	rts

CODE_D8C77A:
	subq.b	#1, $34(a5)
	bne.w	CODE_D8C7D3
	moveq	#0, d1
	move.b	$03(a5), d1
	move.b	#$05, d0
	moveq	#$08, d2
	cmpi.b	#$06, d1
	beq.s	CODE_D8C7BF
	LDWB	$3E(a5), $3F(a5), d1		; REP #$10 : LDX $3E
	lea	(W).w, a0
	move.b	$37(a0,d1.w), d0
	btst	#2, d0				; BIT #$04 : BNE
	bne.s	CODE_D8C7BF
	ori.b	#$08, $37(a0,d1.w)		; LDA #$08 : ORA $0037,x : STA $0037,x
	LDWB	$3C(a5), $3D(a5), d1		; LDX $3C
	move.b	#$08, d0
	move.b	d0, $02(a0,d1.w)
	clr.b	$03(a0,d1.w)
	LDWB	$18(a5), $19(a5), d0		; REP #$20 : LDA $18 : STA $0018,x
	STWB	d0, $18(a0,d1.w), $19(a0,d1.w)
	LDWB	$1D(a5), $1E(a5), d0		; LDA $1D : STA $001D,x
	STWB	d0, $1D(a0,d1.w), $1E(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$20, d0
	moveq	#$02, d1			; LDX #$02
	jsr	CODE_C0266F
	move.b	#$04, d0
	moveq	#$0A, d2			; LDY #$0A
CODE_D8C7BF:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	d2, $03(a5)
	jsr	CODE_C03C3C
	move.b	#$04, d0
	moveq	#0, d1
	move.b	$03(a5), d1
	cmpi.b	#$0A, d1
	bne.s	CODE_D8C7D1
	move.b	#$10, d0
CODE_D8C7D1:
	move.b	d0, $34(a5)
CODE_D8C7D3:
	rts

CODE_D8C7D4:
	subq.b	#1, $34(a5)
	bne.s	CODE_D8C7F2
	moveq	#0, d1
	move.b	$03(a5), d1
	move.b	#$05, d0
	moveq	#$0C, d2
	cmpi.b	#$0A, d1
	beq.s	CODE_D8C7E8
	move.b	#$07, d0
	clr.b	$02(a5)
	moveq	#$00, d2
CODE_D8C7E8:
	move.b	d2, $03(a5)
	jsr	CODE_C03C3C
	move.b	#$04, d0
	move.b	d0, $34(a5)
CODE_D8C7F2:
	rts

CODE_D8C7F3:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8C855_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	move.b	$03(a5), d0
	cmpi.b	#$0A, d0
	beq.s	CODE_D8C80A
	cmpi.b	#$0C, d0
	bne.w	CODE_D8C854
CODE_D8C80A:
	move.b	(W+$0C02).w, d0
	cmpi.b	#$40, d0
	beq.w	CODE_D8C854
	jsr	CODE_C30BBE
	move.b	$17(a5), d0
	andi.b	#$07, d0
	beq.s	CODE_D8C854
	cmpi.b	#$03, d0
	bne.s	CODE_D8C836
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : CLC : ADC #$FFDA : STA $0C05
	addi.w	#$FFDA, d0
	STWB	d0, (W+$0C05).w, (W+$0C06).w
	LDWB	$08(a5), $09(a5), d0		; LDA $08 : CLC : ADC #$FFDC : STA $0C08 : SEP #$20
	addi.w	#$FFDC, d0
	STW	d0, (W+$0C08).w
	rts

CODE_D8C836:
	cmpi.b	#$04, d0
	bne.s	CODE_D8C854
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : CLC : ADC #$FFDA : STA $0C05
	addi.w	#$FFDA, d0
	STWB	d0, (W+$0C05).w, (W+$0C06).w
	LDWB	$08(a5), $09(a5), d0		; LDA $08 : CLC : ADC #$FFBD : STA $0C08 : SEP #$20
	addi.w	#$FFBD, d0
	STW	d0, (W+$0C08).w
	jsr	CODE_C30953
CODE_D8C854:
	rts

DATA_D8C855_68k:
	dc.l	CODE_D8C865
	dc.l	CODE_D8C870
	dc.l	CODE_D8C871
	dc.l	CODE_D8C87C
	dc.l	CODE_D8C899
	dc.l	CODE_D8C89A
	dc.l	CODE_D8C8B8
	dc.l	CODE_D8C8C8
