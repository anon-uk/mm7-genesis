; ---------------------------------------------------------------------------
; unit214: Effect/visual objects (CODE_C391E6..CODE_C396D5).
; DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C391E6:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C391F0_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E
	rts

DATA_C391F0_68k:
	dc.l	CODE_C391F4
	dc.l	CODE_C39206

CODE_C391F4:
	jsr	CODE_C3916E
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	#$06, d0
	jsr	CODE_C03C3C
	move.b	#$10, d0
	move.b	d0, $0C(a5)
	rts

CODE_C39206:
	subq.b	#1, $0C(a5)
	bne.s	CODE_C3920E
	jsr	CODE_C108EF
CODE_C3920E:
	jsr	CODE_C03C17
	rts

CODE_C39213:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3922A_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$01(a5), d0
	bpl.s	CODE_C39221
	jsr	CODE_C108EF
	rts

CODE_C39221:
	jsr	CODE_C03C17
	jsr	CODE_C03CC4
	rts

DATA_C3922A_68k:
	dc.l	CODE_C39230
	dc.l	CODE_C39251
	dc.l	CODE_C39282

CODE_C39230:
	move.b	(WRAM7E+$7E0F).l, d0		; LDA.l $7EFE0F
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	(WRAM7E+$7D0F).l, d0		; LDA.l $7EFD0F
	move.b	d0, $15(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	#$0B, d0
	move.b	d0, $12(a5)
	move.b	#$10, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $01(a5)
	rts

CODE_C39251:
	LDW	$0C(a5), d1			; REP #$31 : LDX $0C
	lea	(W).w, a1
	LDWB	$08(a1,d1.w), $09(a1,d1.w), d0
	addq.w	#8, d0
	STW	d0, $08(a5)
	LDWB	$05(a1,d1.w), $06(a1,d1.w), d0
	subq.w	#4, d0
	STWB	d0, $05(a5), $06(a5)
	move.b	$03(a1,d1.w), d0		; SEP #$20 : LDA $0003,x
	andi.w	#$00FF, d1			; SEP #$10 (before CMP so Z survives)
	andi.w	#$00FF, d2
	cmpi.b	#$02, d0
	bne.s	CODE_C39281
	move.b	#$0F, d0
	jsr	CODE_C03C3C
	move.b	#$61, d0
	jsr	CODE_C031DA
	move.b	#$04, d0
	move.b	d0, $01(a5)
CODE_C39281:
	rts

CODE_C39282:
	move.b	$17(a5), d0
	bpl.s	CODE_C3928F
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C3928F
	move.b	#$FF, d0
	move.b	d0, $01(a5)
CODE_C3928F:
	rts

CODE_C39450:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3945E_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

DATA_C3945E_68k:
	dc.l	CODE_C39462
	dc.l	CODE_C394BD

CODE_C39462:
	move.b	$0A(a5), d0
	cmpi.b	#$07, d0
	beq.s	CODE_C3946B
	addq.b	#1, (W+$0BFA).w
CODE_C3946B:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	(WRAM7E+$7D0D).l, d0		; LDA.l $7EFD0D
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E0D).l, d0		; LDA.l $7EFE0D
	andi.b	#$01, d0
	ori.b	#$26, d0
	move.b	d0, $14(a5)
	move.b	#$02, d0
	move.b	d0, $0F(a5)
	move.b	#$09, d0
	move.b	d0, $12(a5)
	move.b	#$14, d0
	jsr	CODE_C03C3C
	clr.w	(W+$0000).w			; REP #$31 : STZ $0000
	LDW	$0A(a5), d0
	andi.w	#$00FF, d0
	cmpi.w	#$0009, d0
	beq.s	CODE_C394A6
	move.w	#$0080, d0			; #DATA_80E893 - #DATA_80E813
	STW	d0, (W+$0000).w
CODE_C394A6:
	LDWB	$0B(a5), $0C(a5), d0		; LDA $0B (odd)
	andi.w	#$001F, d0
	lsl.w	#2, d0
	LDW	(W+$0000).w, d3
	add.w	d3, d0
	move.w	d0, d1				; TAX (X16)
	lea	(DATA_80E813).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0
	STW	d0, $18(a5)
	LDWB	2(a0,d1.w), 3(a0,d1.w), d0
	STW	d0, $1A(a5)
	rts

CODE_C394BD:
	jsr	CODE_C102CD
	move.b	$17(a5), d0
	bpl.s	CODE_C394D9
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C394D9
	addq.l	#4, sp				; PLA : PLA (drop JSR return addr)
	move.b	$0A(a5), d0
	cmpi.b	#$07, d0
	beq.s	CODE_C394D5
	subq.b	#1, (W+$0BFA).w
CODE_C394D5:
	jsr	CODE_C108EF
CODE_C394D9:
	rts

CODE_C394DA:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C394E0_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

DATA_C394E0_68k:
	dc.l	CODE_C394E8
	dc.l	CODE_C3950D
	dc.l	CODE_C39544
	dc.l	CODE_C3954B

CODE_C394E8:
	addq.b	#1, $01(a5)			; PHP : INC $01 : INC $01
	addq.b	#1, $01(a5)
	clr.b	$02(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D22).l, d0		; LDA.l $7EFD22
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E22).l, d0		; LDA.l $7EFE22
	ori.b	#$20, d0
CODE_C394FE:
	move.b	d0, $14(a5)
	move.b	#$14, d0
	move.b	d0, $12(a5)
	move.b	$1E(a5), d0
	jsr	CODE_C03C3C
	rts					; PLP : RTS

CODE_C3950D:
	LDW	$1C(a5), d2			; PHP : REP #$30 : LDY $1C
	lea	(W).w, a1
	LDWB	$05(a1,d2.w), $06(a1,d2.w), d0
	STWB	d0, $05(a5), $06(a5)
	LDWB	$08(a1,d2.w), $09(a1,d2.w), d0
	STW	d0, $08(a5)
	move.b	$14(a1,d2.w), d0		; SEP #$20
	move.b	d0, $14(a5)
	move.b	$32(a1,d2.w), d0
	bmi.s	CODE_C3953E
	bne.s	CODE_C39534
	move.b	$1E(a5), d0
	cmpi.b	#$02, d0
	bne.s	CODE_C39534
	jsr	CODE_C03C3C
CODE_C39534:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	bra.s	CODE_C39542

CODE_C3953E:
	move.b	#$04, d0
	move.b	d0, $01(a5)
CODE_C39542:
	andi.w	#$00FF, d1			; PLP (restores X8)
	andi.w	#$00FF, d2
	rts

CODE_C39544:
	addq.b	#1, $01(a5)
	addq.b	#1, $01(a5)
	clr.b	$02(a5)
	rts

CODE_C3954B:
	jsr	CODE_C108EF
	rts

CODE_C3961B:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3964B_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$0B(a5), d0
	beq.s	CODE_C39637
	cmpi.b	#$02, d0			; CMP #$02 : BCC
	blo.s	CODE_C39642
	LDW	$02(a5), d1			; REP #$10 : LDX $02
	lea	(W).w, a1
	move.b	$25(a1,d1.w), d0
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_C3964A
	bra.s	CODE_C39642

CODE_C39637:
	LDW	$02(a5), d1			; REP #$10 : LDX $02
	lea	(W).w, a1
	move.b	$3B(a1,d1.w), d0
	andi.w	#$00FF, d1			; SEP #$10 (before tst so Z survives)
	andi.w	#$00FF, d2
	tst.b	d0
	bne.s	CODE_C3964A
CODE_C39642:
	move.b	$00(a5), d0
	beq.s	CODE_C3964A
	jsr	CODE_C03C9E
CODE_C3964A:
	rts

DATA_C3964B_68k:
	dc.l	CODE_C39653
	dc.l	CODE_C39690
	dc.l	CODE_C39685
	dc.l	CODE_C396D6

CODE_C39653:
	move.b	#$19, d0
	jsr	CODE_C302A5
	moveq	#0, d1
	move.b	$0B(a5), d1
	lea	(DATA_80CCFB).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	moveq	#0, d1
	move.b	$0B(a5), d1
	lea	(DATA_80CCFF).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $01(a5)
	cmpi.b	#$02, d1			; CPX #$02 : BCC
	blo.s	CODE_C39676
	move.b	d1, d0				; TXA : AND #$01 : BEQ
	andi.b	#$01, d0
	beq.s	CODE_C39676
	move.b	#$40, d0
	or.b	d0, $14(a5)			; TSB $14
CODE_C39676:
	move.b	$0B(a5), d0
	lsl.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3967D_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3967D_68k:
	dc.l	CODE_C396AE
	dc.l	CODE_C396D5
	dc.l	CODE_C396DF
	dc.l	CODE_C396DF

CODE_C39685:
	move.b	$17(a5), d0
	bmi.s	CODE_C39685_1
	jmp	CODE_C396D9
CODE_C39685_1:
	move.b	$16(a5), d0
	subq.b	#1, d0
	beq.s	CODE_C396A7
	jmp	CODE_C396D9

CODE_C39690:
	bsr.s	CODE_C396AE
CODE_C39693:
	LDW	$02(a5), d1			; SEP #$20 : REP #$10 : LDX $02
	lea	(W).w, a1
	move.b	$33(a1,d1.w), d0
	beq.s	CODE_C396AB
	move.b	$0B(a5), d0
	bne.s	CODE_C396A7
	move.b	$33(a1,d1.w), d0
	bpl.s	CODE_C396AB
CODE_C396A7:
	jsr	CODE_C108EF
CODE_C396AB:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

CODE_C396AE:
	LDW	$02(a5), d1			; REP #$10 : LDX $02
	lea	(W).w, a1
	move.b	$14(a1,d1.w), d0
	move.b	d0, $14(a5)
	moveq	#0, d0				; REP #$20 : LDA #$0000 (both BVS paths)
CODE_C396C4:
	LDWB	$05(a1,d1.w), $06(a1,d1.w), d3
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
	LDWB	$08(a1,d1.w), $09(a1,d1.w), d0
	addq.w	#1, d0
	STW	d0, $08(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
CODE_C396D5:
	rts
