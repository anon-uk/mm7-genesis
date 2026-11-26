; ---------------------------------------------------------------------------
; unit406: bank $C0 -- weapon/item menu state machine (CODE_C046CA ..
; CODE_C04947), $0600 queue writer (CODE_C04EC6/C04ECD), RTL wrappers.
; D = current object (a5), DB=$80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C046CA: find next usable slot ($2A up, $2B down) -------------------
CODE_C046CA:
	moveq	#0, d1
	move.b	d0, d1				; TAX
	cmpi.b	#$0F, d1
	beq	CODE_C04700
	addq.b	#1, d0				; INC
	move.b	d0, $2A(a5)
	subq.b	#2, d0				; DEC : DEC
	move.b	d0, $2B(a5)
	lea	(DATA_80966C).l, a0
	moveq	#0, d2
	move.b	(a0,d1.w), d2			; LDY DATA_80966C,x
	lea	(W+$0B83).w, a0
	move.b	(a0,d2.w), d0
	bmi	CODE_C04700
CODE_C046DE:
	moveq	#0, d1
	move.b	$2A(a5), d1			; LDX $2A
	cmpi.b	#$0F, d1
	bhs	CODE_C04700			; BCS
	lea	(DATA_80966C).l, a0
	moveq	#0, d2
	move.b	(a0,d1.w), d2
	lea	(W+$0B83).w, a0
	move.b	(a0,d2.w), d0
	bmi	CODE_C04700
	moveq	#0, d1
	move.b	$2B(a5), d1			; LDX $2B
	cmpi.b	#$08, d1
	blo	CODE_C046FA			; BCC
	lea	(DATA_80966C).l, a0
	moveq	#0, d2
	move.b	(a0,d1.w), d2
	lea	(W+$0B83).w, a0
	move.b	(a0,d2.w), d0
	bmi	CODE_C04700
CODE_C046FA:
	addq.b	#1, $2A(a5)
	subq.b	#1, $2B(a5)
	bra	CODE_C046DE
CODE_C04700:
	move.b	d1, $30(a5)			; STX $30
	rts

; -- CODE_C04703 ------------------------------------------------------------
CODE_C04703:
	jsr	CODE_C0470F
	bcs	CODE_C0470E			; carry-return convention
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C0470E:
	rts

; -- CODE_C0470F: scroll $AE/$B2 +8 up to $100; C=1 while moving ------------
CODE_C0470F:
	LDW	(W+$00AE).w, d0
	cmpi.w	#$0100, d0
	bhs	CODE_C04725			; BCS
	addi.w	#$0008, d0			; carry clear here
	STW	d0, (W+$00AE).w
	STW	d0, (W+$00B2).w
	ori	#$11, ccr			; SEC
	rts
CODE_C04725:
	move.w	#$0100, d0
	STW	d0, (W+$00AE).w
	STW	d0, (W+$00B2).w
	andi	#$EE, ccr			; CLC
	rts

; -- CODE_C04732: state dispatch on $03 -------------------------------------
CODE_C04732:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C04737_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C04737_68k:
	dc.l	CODE_C04749
	dc.l	CODE_C04756
	dc.l	CODE_C04842
	dc.l	CODE_C0487F
	dc.l	CODE_C048DD
	dc.l	CODE_C048F9
	dc.l	CODE_C0492C
	dc.l	CODE_C0493E
	dc.l	CODE_C04947

CODE_C04749:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$04, d0
	move.b	d0, $31(a5)
	move.b	#$01, d0
	move.b	d0, $34(a5)
	rts

CODE_C04756:
	move.b	(W+$0C40).w, d0
	btst	#5, d0
	bne	CODE_C04764
	move.b	(W+$0C45).w, d0
	btst	#7, d0
	beq	CODE_C04769
CODE_C04764:
	moveq	#0, d1				; LDX #$00
	bra	CODE_C047FC
CODE_C04769:
	move.b	d0, d3
	andi.b	#$50, d3			; BIT #$50
	bne	CODE_C04770
	bra	CODE_C0480E
CODE_C04770:
	moveq	#0, d1				; LDX #$00
	move.b	$31(a5), d0
	bne	CODE_C04793
	move.b	(W+$0BA0).w, d0
	beq	CODE_C0478C
	moveq	#0, d2				; LDY #$00
	jsr	CODE_C04875
	cmpi.b	#$01, d2
	bne	CODE_C0478C
	move.b	#$80, d0
	move.b	d0, $35(a5)
	moveq	#4, d1				; LDX #$04
	bra	CODE_C047FC
CODE_C0478C:
	move.b	#$16, d0
	jsr	CODE_C03205
	rts
CODE_C04793:
	subq.b	#1, d0				; DEC
	bne	CODE_C047B3
	move.b	(W+$0BA1).w, d0
	beq	CODE_C047AC
	moveq	#0, d2				; LDY #$00
	jsr	CODE_C048C7
	cmpi.b	#$01, d2
	bne	CODE_C047AC
	move.b	#$81, d0
	move.b	d0, $35(a5)
	moveq	#6, d1				; LDX #$06
	bra	CODE_C047FC
CODE_C047AC:
	move.b	#$16, d0
	jsr	CODE_C03205
	rts
CODE_C047B3:
	subq.b	#1, d0				; DEC
	bne	CODE_C047D6
	move.b	(W+$0BA2).w, d0
	beq	CODE_C047CF
	moveq	#0, d2				; LDY #$00
	jsr	CODE_C04875
	jsr	CODE_C048C7
	cmpi.b	#$01, d2
	bne	CODE_C047CF
	move.b	#$82, d0
	move.b	d0, $35(a5)
	moveq	#8, d1				; LDX #$08
	bra	CODE_C047FC
CODE_C047CF:
	move.b	#$16, d0
	jsr	CODE_C03205
	rts
CODE_C047D6:
	subq.b	#1, d0				; DEC
	bne	CODE_C047FC
	move.b	(W+$0BA4).w, d0
	btst	#5, d0
	beq	CODE_C04807
	move.b	(W+$0B73).w, d0
	beq	CODE_C04807
	cmpi.b	#$09, d0
	bhs	CODE_C04807			; BCS
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(W+$0B83).w, a0
	move.b	(a0,d1.w), d0
	bpl	CODE_C04807
	move.b	#$3C, d0
	jsr	CODE_C03205
	move.b	#$FF, d0
	move.b	d0, (W+$0BDB).w
	rts
CODE_C047FC:
	move.b	d1, $36(a5)			; STX $36
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	move.b	#$83, d0
	move.b	d0, $34(a5)
	rts
CODE_C04807:
	move.b	#$16, d0
	jsr	CODE_C03205
	rts
CODE_C0480E:
	move.b	(W+$0C45).w, d0
	move.b	d0, d3
	andi.b	#$0F, d3			; BIT #$0F
	beq	CODE_C0481B
	move.b	#$14, d0
	jsr	CODE_C03205
CODE_C0481B:
	move.b	(W+$0C45).w, d0
	btst	#3, d0
	beq	CODE_C0482A
	moveq	#0, d1
	move.b	$31(a5), d1			; LDX $31
	lea	(DATA_80968B).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $31(a5)
	rts
CODE_C0482A:
	btst	#2, d0
	beq	CODE_C04836
	moveq	#0, d1
	move.b	$31(a5), d1			; LDX $31
	lea	(DATA_809690).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $31(a5)
	rts
CODE_C04836:
	move.b	d0, d3
	andi.b	#$03, d3			; BIT #$03
	beq	CODE_C04841
	moveq	#0, d1
	move.b	$31(a5), d1			; LDX $31
	lea	(DATA_809695).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $31(a5)
CODE_C04841:
	rts

CODE_C04842:
	moveq	#0, d2				; LDY #$00
	jsr	CODE_C0485B
	cmpi.b	#$01, d2
	beq	CODE_C0485A
	move.b	#$0C, d0
	move.b	d0, $36(a5)
	move.b	#$10, d0
	move.b	d0, $03(a5)
	subq.b	#1, (W+$0BA0).w
	move.b	#$10, d0
	move.b	d0, $37(a5)
CODE_C0485A:
	rts

CODE_C0485B:
	move.b	$33(a5), d0
	lsr.b	#1, d0
	bcs	CODE_C04872
	move.b	(W+$0C2E).w, d0
	cmpi.b	#$1C, d0
	bhs	CODE_C04874			; BCS
	addq.b	#1, (W+$0C2E).w
	move.w	d2, -(sp)			; PHY
	move.b	#$11, d0
	jsr	CODE_C03205
	move.w	(sp)+, d2			; PLY
CODE_C04872:
	moveq	#1, d2				; LDY #$01
CODE_C04874:
	rts

CODE_C04875:
	move.b	(W+$0C2E).w, d0
	cmpi.b	#$1C, d0
	bhs	CODE_C0487E			; BCS
	moveq	#1, d2				; LDY #$01
CODE_C0487E:
	rts

CODE_C0487F:
	moveq	#0, d2				; LDY #$00
	jsr	CODE_C04898
	cmpi.b	#$01, d2
	beq	CODE_C04897
	move.b	#$0C, d0
	move.b	d0, $36(a5)
	move.b	#$10, d0
	move.b	d0, $03(a5)
	subq.b	#1, (W+$0BA1).w
	move.b	#$10, d0
	move.b	d0, $37(a5)
CODE_C04897:
	rts

CODE_C04898:
	move.b	$33(a5), d0
	lsr.b	#1, d0
	bcs	CODE_C048C4
	moveq	#0, d1				; LDX #$00
CODE_C0489F:
	lea	(W+$0B82).w, a0
	move.b	1(a0,d1.w), d0			; LDA $0B83,x
	bpl	CODE_C048BD
	move.b	#$FF, (a0,d1.w)			; STZ $0B82,x : DEC $0B82,x
	andi.b	#$7F, d0
	cmpi.b	#$1C, d0
	bhs	CODE_C048BD			; BCS
	addq.b	#1, 1(a0,d1.w)			; INC $0B83,x
	move.w	d2, -(sp)			; PHY
	move.b	#$11, d0
	jsr	CODE_C03205
	move.w	(sp)+, d2			; PLY
	moveq	#1, d2				; LDY #$01
CODE_C048BD:
	addq.b	#2, d1				; INX : INX
	cmpi.b	#$1E, d1
	blo	CODE_C0489F			; BCC
	rts
CODE_C048C4:
	moveq	#1, d2				; LDY #$01
	rts

CODE_C048C7:
	moveq	#2, d1				; LDX #$02
CODE_C048C9:
	lea	(W+$0B83).w, a0
	move.b	(a0,d1.w), d0
	bpl	CODE_C048D6
	andi.b	#$7F, d0
	cmpi.b	#$1C, d0
	bhs	CODE_C048D6			; BCS
	moveq	#1, d2				; LDY #$01
CODE_C048D6:
	addq.b	#2, d1				; INX : INX
	cmpi.b	#$1E, d1
	blo	CODE_C048C9			; BCC
	rts

CODE_C048DD:
	moveq	#0, d2				; LDY #$00
	jsr	CODE_C0485B
	jsr	CODE_C04898
	cmpi.b	#$01, d2
	beq	CODE_C048F8
	move.b	#$0C, d0
	move.b	d0, $36(a5)
	move.b	#$10, d0
	move.b	d0, $03(a5)
	subq.b	#1, (W+$0BA2).w
	move.b	#$10, d0
	move.b	d0, $37(a5)
CODE_C048F8:
	rts

CODE_C048F9:
	LDW	(W+$00AE).w, d0			; REP #$21 (carry clear)
	beq	CODE_C0490E
	bmi	CODE_C0490E
	subi.w	#$0008, d0			; SBC #$0007 with C=0
	STW	d0, (W+$00AE).w
	STW	d0, (W+$00B2).w
	rts
CODE_C0490E:
	clr.w	(W+$00AE).w
	clr.w	(W+$00B2).w
	move.b	$36(a5), d0
	bne	CODE_C0491F
	clr.b	$02(a5)
	clr.b	$03(a5)
	rts
CODE_C0491F:
	move.b	#$0E, d0
	move.b	d0, $03(a5)
	move.b	#$0A, d0
	move.b	d0, $37(a5)
	move.b	$35(a5), d0
	move.b	d0, $34(a5)
	rts

CODE_C0492C:
	move.b	#$83, d0
	move.b	d0, $34(a5)
	jsr	CODE_C0470F
	bcs	CODE_C0493D
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$01, d0
	move.b	d0, $34(a5)
CODE_C0493D:
	rts

CODE_C0493E:
	subq.b	#1, $37(a5)
	bne	CODE_C04946
	move.b	$36(a5), d0
	move.b	d0, $03(a5)
CODE_C04946:
	rts

CODE_C04947:
	subq.b	#1, $37(a5)
	bne	CODE_C0494F
	clr.b	$02(a5)
	clr.b	$03(a5)
CODE_C0494F:
	rts

; -- CODE_C04EC6 / C04ECD: build $0600 queue records from DATA_809B28 --------
; C04EC6: Y = tilemap word offset added to every address. C04ECD: offset 0.
; Y is a bank-$80 pointer (a4 = ROM base, d2.l index).
CODE_C04EC6:
	STW	d2, (W+$0002).w			; REP #$10 : STY.w $0002
	bra	CODE_C04ED5
CODE_C04ECD:
	clr.w	(W+$0002).w			; STZ $0002 : STZ $0003
CODE_C04ED5:
	lea	(SNESROM).l, a4
	lea	(DATA_809B28).l, a0
	moveq	#0, d2
	move.b	1(a0,d1.w), d2
	lsl.w	#8, d2
	move.b	(a0,d1.w), d2			; LDY DATA_809B28,x
CODE_C04ED8:
	LDW	(W+$00CC).w, d1			; LDX.w $00CC
	move.b	(a4,d2.l), d0
	lea	(W+$0603).w, a0
	move.b	d0, (a0,d1.w)			; STA $0603,x
	lsr.b	#1, d0
	move.b	d0, (W+$0000).w
	clr.b	(W+$0001).w
	move.b	(a4,d2.l), d0
	addi.b	#$04, d0
	add.b	(W+$00CC).w, d0
	move.b	d0, (W+$00CC).w
	move.b	#$80, d0
	lea	(W+$0600).w, a0
	move.b	d0, (a0,d1.w)			; STA $0600,x
	addq.w	#1, d2				; INY
	move.b	1(a4,d2.l), d0			; REP #$21 : LDA.w $0000,y
	lsl.w	#8, d0
	move.b	(a4,d2.l), d0
	LDW	(W+$0002).w, d3
	add.w	d3, d0				; ADC (carry clear)
	lea	(W+$0601).w, a0
	move.b	d0, (a0,d1.w)			; STA $0601,x (LE, odd/unknown)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	addq.w	#2, d2				; INY : INY
CODE_C04F08:
	move.b	1(a4,d2.l), d0
	lsl.w	#8, d0
	move.b	(a4,d2.l), d0			; LDA.w $0000,y
	lea	(W+$0604).w, a0
	move.b	d0, (a0,d1.w)			; STA $0604,x
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	addq.w	#2, d1				; INX : INX
	addq.w	#2, d2				; INY : INY
	LDW	(W+$0000).w, d3			; DEC.w $0000
	subq.w	#1, d3
	STW	d3, (W+$0000).w
	tst.w	d3
	bne	CODE_C04F08
	move.b	(a4,d2.l), d0			; SEP #$20 : LDA.w $0000,y
	beq	CODE_C04F21
	addq.w	#1, d2				; INY
	bra	CODE_C04ED8
CODE_C04F21:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

; -- RTL wrappers -----------------------------------------------------------
CODE_C050B9:
	jsr	CODE_C050BD
	rts

CODE_C050DE:
	jsr	CODE_C050E2
	rts
