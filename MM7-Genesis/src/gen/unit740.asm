; ---------------------------------------------------------------------------
; unit740: Bank $C3 object routines (CODE_C378D7..CODE_C37B0D).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C378D7:
	jsr	CODE_C10257
	jsr	CODE_C03C17
	subq.b	#1, $32(a5)
	bne.s	CODE_C378E7
	move.b	#$06, $01(a5)
CODE_C378E7:
	rts

CODE_C378E8:
	tst.b	$03(a5)
	bne.s	CODE_C37905
	; REP #$20
	clr.b	$1A(a5)
	move.b	#$05, $1B(a5)
	clr.b	$18(a5)
	clr.b	$19(a5)
	; SEP #$20
	move.b	#$40, $1C(a5)
	move.b	#$43, d0
	jsr	CODE_C031DA
	addq.b	#1, $29(a5)
	addq.b	#1, $03(a5)
CODE_C37905:
	jsr	CODE_C102A9
	jsr	CODE_C10301
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq.s	CODE_C3791B
	clr.b	$29(a5)
	move.b	#$02, $02(a5)
	clr.b	$03(a5)
CODE_C3791B:
	rts

CODE_C3791C:
	tst.b	$03(a5)
	bne.s	CODE_C3792F
	move.b	#$09, d0
	jsr	CODE_C37B86
	jsr	CODE_C03C17
	btst	#7, $17(a5)
	beq.s	CODE_C3794C
	addq.b	#1, $03(a5)
CODE_C3792F:
	move.b	#$08, d0
	jsr	CODE_C37B86
	jsr	CODE_C03C17
	btst	#7, $17(a5)
	beq.s	CODE_C3794C
	clr.b	$03(a5)
	move.b	#$0A, $02(a5)
	move.b	$0B(a5), d0
	cmpi.b	#$01, d0
	beq.s	CODE_C3794C
	move.b	#$14, $02(a5)
CODE_C3794C:
	rts

CODE_C3794D:
	tst.b	$03(a5)
	bne.s	CODE_C37971
	; REP #$20
	clr.b	$1A(a5)
	move.b	#$01, $1B(a5)
	clr.b	$18(a5)
	move.b	#$01, $19(a5)
	; SEP #$20
	move.b	#$2E, d0
	jsr	CODE_C031DA
	jsr	CODE_C1023D
	andi.b	#$1F, d0
	addi.b	#$60, d0
	move.b	d0, $32(a5)
	addq.b	#1, $29(a5)
	addq.b	#1, $03(a5)
CODE_C37971:
	jsr	CODE_C03C17
	jsr	CODE_C10270
	subq.b	#1, $32(a5)
	bne.s	CODE_C37983
	move.b	#$0C, $02(a5)
	clr.b	$03(a5)
CODE_C37983:
	rts

CODE_C37984:
	tst.b	$03(a5)
	bne.s	CODE_C379A3
	jsr	CODE_C30000
	lsl.b	#2, d0
	moveq	#0, d1
	move.b	d0, d1
	; REP #$20
	lea	(DATA_80E913).l, a0
	move.b	(a0,d1.w), $18(a5)
	move.b	1(a0,d1.w), $19(a5)
	move.b	2(a0,d1.w), $1A(a5)
	move.b	3(a0,d1.w), $1B(a5)
	; SEP #$20
	move.b	#$08, $34(a5)
	addq.b	#1, $03(a5)
CODE_C379A3:
	jsr	CODE_C03C17
	jsr	CODE_C102CD
	jsr	CODE_C10301
	move.b	$25(a5), d0
	btst	#1, d0
	bne.s	CODE_C379CD
	; REP #$21
	LDW	(W+$1DC8).w, d0
	move.b	$09(a5), d3
	lsl.w	#8, d3
	move.b	$08(a5), d3
	cmp.w	d3, d0
	blo.s	CODE_C379DD
	move.b	$1B(a5), d0
	lsl.w	#8, d0
	move.b	$1A(a5), d0
	tst.w	d0
	bmi.s	CODE_C379DD
	neg.w	d0
	move.b	d0, $1A(a5)
	ror.w	#8, d0
	move.b	d0, $1B(a5)
	bra.s	CODE_C379D9

CODE_C379CD:
	; REP #$20
	move.b	$1B(a5), d0
	lsl.w	#8, d0
	move.b	$1A(a5), d0
	tst.w	d0
	bpl.s	CODE_C379DD
	neg.w	d0
	move.b	d0, $1A(a5)
	ror.w	#8, d0
	move.b	d0, $1B(a5)
CODE_C379D9:
	; SEP #$20
	subq.b	#1, $34(a5)
CODE_C379DD:
	; SEP #$20
	jsr	CODE_C37C22
	beq.s	CODE_C379E6
	subq.b	#1, $34(a5)
CODE_C379E6:
	tst.b	$34(a5)
	bpl.s	CODE_C379F0
	move.b	#$0E, $02(a5)
	clr.b	$03(a5)
CODE_C379F0:
	rts

CODE_C379F1:
	tst.b	$03(a5)
	bne.s	CODE_C37A07
	; REP #$20 : BIT $19 (N = bit 7 of $1A)
	btst	#7, $1A(a5)
	bne.s	CODE_C379FD
	clr.b	$1A(a5)
	clr.b	$1B(a5)
CODE_C379FD:
	; SEP #$20
	move.b	#$20, $1C(a5)
	addq.b	#1, $29(a5)
	addq.b	#1, $03(a5)
CODE_C37A07:
	jsr	CODE_C03C17
	jsr	CODE_C102A9
	move.b	$1B(a5), d0
	cmpi.b	#$04, d0
	bne.s	CODE_C37A17
	clr.b	$1C(a5)
CODE_C37A17:
	jsr	CODE_C10301
	jsr	CODE_C37C22
	; REP #$20
	move.b	$09(a5), d0
	lsl.w	#8, d0
	move.b	$08(a5), d0
	cmpi.w	#$01B8, d0
	blo.s	CODE_C37A34
	move.b	#$B8, $08(a5)
	move.b	#$01, $09(a5)
	; SEP #$20
	move.b	#$10, $02(a5)
	clr.b	$03(a5)
CODE_C37A34:
	; SEP #$20
	rts

CODE_C37A37:
	tst.b	$03(a5)
	bne.s	CODE_C37A76
	move.b	#$0A, d0
	jsr	CODE_C37B86
	jsr	CODE_C03C17
	btst	#7, $17(a5)
	beq.s	CODE_C37A9F
	; REP #$30
	move.b	#$80, $18(a5)
	clr.b	$19(a5)
	ori.b	#$40, $14(a5)
	moveq	#0, d1
	move.b	$2D(a5), d1
	lsl.w	#8, d1
	move.b	$2C(a5), d1
	lea	(W).w, a0
	move.b	6(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	5(a0,d1.w), d0
	subi.w	#$0030, d0
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	cmp.w	d3, d0
	bhs.s	CODE_C37A6B
	move.b	#$80, $18(a5)
	move.b	#$FF, $19(a5)
	andi.b	#$BF, $14(a5)
CODE_C37A6B:
	; SEP #$30
	andi.w	#$00FF, d1
	move.b	#$06, d0
	jsr	CODE_C37B86
	addq.b	#1, $03(a5)
	clr.b	$29(a5)
CODE_C37A76:
	jsr	CODE_C03C17
	jsr	CODE_C10257
	; REP #$30
	moveq	#0, d1
	move.b	$2D(a5), d1
	lsl.w	#8, d1
	move.b	$2C(a5), d1
	lea	(W).w, a0
	move.b	6(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	5(a0,d1.w), d0
	andi.w	#$00FF, d1			; pre-clear X high byte for SEP #$30
	subi.w	#$0030, d0
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	sub.w	d3, d0
	bpl.s	CODE_C37A92
	neg.w	d0
CODE_C37A92:
	cmpi.w	#$0003, d0
	; SEP #$30 (d1 already masked)
	bhs.s	CODE_C37A9F
	move.b	#$04, $02(a5)
	clr.b	$03(a5)
CODE_C37A9F:
	rts

CODE_C37AA0:
	tst.b	$03(a5)
	bne.s	CODE_C37AAF
	; REP #$20 : LDA #DATA_80C897 : STA $23
	move.b	#$97, $23(a5)
	move.b	#$C8, $24(a5)
	; SEP #$20
	addq.b	#1, $03(a5)
CODE_C37AAF:
	jsr	CODE_C10165
	jsr	CODE_C1023D
	andi.b	#$03, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80C8A8).l, a0
	move.b	(a0,d1.w), d0
	bmi.s	CODE_C37AC4
	moveq	#0, d2
	move.b	d0, d2
	jsr	CODE_C107DC
CODE_C37AC4:
	move.b	#$06, $01(a5)
	rts

CODE_C37AC9:
	tst.b	$03(a5)
	bne.s	CODE_C37AE8
	; REP #$20
	move.b	#$80, $1A(a5)
	move.b	#$FF, $1B(a5)
	clr.b	$18(a5)
	clr.b	$19(a5)
	; SEP #$20
	move.b	#$20, $32(a5)
	move.b	#$40, $34(a5)
	move.b	#$4F, d0
	jsr	CODE_C031DA
	addq.b	#1, $03(a5)
CODE_C37AE8:
	jsr	CODE_C03C17
	tst.b	$32(a5)
	bne.s	CODE_C37B0B
	jsr	CODE_C102CD
	subq.b	#1, $34(a5)
	move.b	$34(a5), d0
	andi.b	#$07, d0
	bne.s	CODE_C37AFF
	jsr	CODE_C37BF6
CODE_C37AFF:
	tst.b	$34(a5)
	bne.s	CODE_C37B0D
	move.b	#$16, $02(a5)
	clr.b	$03(a5)
	bra.s	CODE_C37B0D

CODE_C37B0B:
	subq.b	#1, $32(a5)
CODE_C37B0D:
	rts
