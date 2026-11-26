; ---------------------------------------------------------------------------
; unit520: bank $C2 boss/enemy routines CODE_C26020 .. CODE_C26257
; D = current object (a5), DB = $80. Widths from shard annotations.
; ---------------------------------------------------------------------------

CODE_C26020:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C26028
	clr.b	$29(a5)

CODE_C26028:
	subq.b	#1, $32(a5)
	bne	CODE_C26030
	move.b	#$06, d0
	move.b	d0, $03(a5)

CODE_C26030:
	jsr	CODE_C102A9
	rts

CODE_C26035:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C26046
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	move.b	#$01, d0
	move.b	d0, $36(a5)
	jmp	CODE_C25D07

CODE_C26046:
	jsr	CODE_C102A9
	rts

CODE_C2604B:
	rts

CODE_C2604C:
	move.b	(W+$0C02).w, d0
	cmpi.b	#$28, d0
	beq	CODE_C26057
	jsr	CODE_C30F12

CODE_C26057:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2606D_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

CODE_C26075:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	#$40, d0
	move.b	d0, d3
	not.b	d3
	and.b	d3, $14(a5)
	LDW	(W+$1DFC).w, d0
	addi.w	#$0080, d0
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	cmp.w	d3, d0
	bcs	CODE_C26093
	move.b	#$40, d0
	or.b	d0, $14(a5)

CODE_C26093:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C260A9
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$29(a5)
	move.b	#$20, d0
	move.b	d0, $32(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C

CODE_C260A9:
	jsr	CODE_C102A9
	move.b	#$03, d0
	move.b	d0, $38(a5)
	rts

CODE_C260B2:
	subq.b	#1, $32(a5)
	bne	CODE_C260C4
	move.b	#$06, d0
	move.b	d0, $02(a5)
	move.b	#$09, d0
	jsr	CODE_C03C3C
	move.b	#$40, d0
	move.b	d0, $32(a5)

CODE_C260C4:
	move.b	#$03, d0
	move.b	d0, $38(a5)
	rts

CODE_C260C9:
	subq.b	#1, $32(a5)
	bne	CODE_C260F5
	subq.b	#1, (W+$0BC1).w
	subq.b	#1, (W+$0BBF).w
	subq.b	#1, (W+$0BC3).w
	jsr	CODE_C30EE7
	move.b	#$80, d0
	move.b	d0, d3
	not.b	d3
	and.b	d3, $00(a5)
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$01, d0
	move.b	d0, $3D(a5)
	move.w	#$0200, d0
	move.b	d0, $3B(a5)
	ror.w	#8, d0
	move.b	d0, $3C(a5)
	ror.w	#8, d0

CODE_C260F5:
	move.b	#$03, d0
	move.b	d0, $38(a5)
	rts

CODE_C260FA:
	LDW	$18(a5), d0
	bmi	CODE_C2610A
	cmpi.w	#$0800, d0
	bmi	CODE_C26114
	move.w	#$0800, d0
	bra	CODE_C26112

CODE_C2610A:
	cmpi.w	#$F800, d0
	bpl	CODE_C26114
	move.w	#$F800, d0

CODE_C26112:
	STW	d0, $18(a5)

CODE_C26114:
	rts

CODE_C26117:
	subq.b	#1, $3D(a5)
	bne	CODE_C2613B
	move.b	$3E(a5), d0
	addq.b	#1, d0
	cmpi.b	#$03, d0
	bcs	CODE_C26124
	move.b	#$00, d0

CODE_C26124:
	move.b	d0, $3E(a5)
	move.b	d0, d1
	lea	(DATA_80AE3E).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $3D(a5)
	lea	(DATA_80AE41).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$0000).w
	move.b	$14(a5), d0
	andi.b	#$F1, d0
	or.b	(W+$0000).w, d0
	move.b	d0, $14(a5)

CODE_C2613B:
	rts

CODE_C2613C:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C26141_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C26147:
	jsr	CODE_C3024A
	move.b	(WRAM7E+$7E3C).l, d0
	move.b	d0, $32(a5)
	move.b	$0B(a5), d0
	andi.b	#$03, d0
	move.b	d0, d1
	lea	(DATA_80AE50).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $34(a5)
	move.b	d0, $35(a5)
	jsr	CODE_C30163
	move.w	#$FFF0, d0
	move.b	d0, $1D(a5)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0
	move.w	#$FD80, d0
	STW	d0, $18(a5)
	LDW	$14(a5), d0
	move.w	d0, d3
	andi.w	#$0040, d3
	beq	CODE_C2617E
	move.w	#$0280, d0
	STW	d0, $18(a5)
	move.w	#$0010, d0
	move.b	d0, $1D(a5)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0

CODE_C2617E:
	move.b	$0B(a5), d0
	bpl	CODE_C26188
	move.b	#$02, d0
	move.b	d0, $02(a5)

CODE_C26188:
	move.b	#$00, d0
	jsr	CODE_C03C3C
	jsr	CODE_C26342
	jsr	CODE_C26354
	rts

CODE_C26195:
	move.b	$02(a5), d0
	cmpi.b	#$08, d0
	beq	CODE_C261A2
	cmpi.b	#$0A, d0
	bne	CODE_C261A5
	jmp	CODE_C262F2

CODE_C261A2:
	jmp	CODE_C262A5

CODE_C261A5:
	move.w	#$AE4C, d0
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.b	$32(a5), d0
	or.b	d0, $14(a5)
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C261E7_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C3054F
	jsr	CODE_C30450
	beq	CODE_C261D5
	bcs	CODE_C261D5
	bpl	CODE_C261D1
	jsr	CODE_C10165
	move.b	#$04, d0
	jsr	CODE_C107BF
	bra	CODE_C261DD

CODE_C261D1:
	move.b	#$0E, d0
	move.b	d0, d3
	not.b	d3
	and.b	d3, $14(a5)

CODE_C261D5:
	jsr	CODE_C03C72
	move.b	$0E(a5), d0
	bne	CODE_C261E1

CODE_C261DD:
	move.b	#$04, d0
	move.b	d0, $01(a5)

CODE_C261E1:
	rts

CODE_C261E2:
	jsr	CODE_C108DE
	rts

CODE_C261EF:
	LDW	$18(a5), d0
	bpl	CODE_C261F9
	eori.w	#$FFFF, d0
	addq.w	#1, d0

CODE_C261F9:
	cmpi.w	#$0280, d0
	beq	CODE_C2620C
	move.b	$1E(a5), d0
	lsl.w	#8, d0
	move.b	$1D(a5), d0
	tst.w	d0
	LDW	$18(a5), d3
	add.w	d3, d0
	STW	d0, $18(a5)
	jsr	CODE_C10257
	rts

CODE_C2620C:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	$34(a5), d0
	lsl.b	#1, d0
	sub.b	$35(a5), d0
	move.b	d0, $35(a5)
	jsr	CODE_C10257
	rts

CODE_C2621F:
	subq.b	#1, $35(a5)
	bpl	CODE_C26238

CODE_C26223:
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	$1E(a5), d0
	lsl.w	#8, d0
	move.b	$1D(a5), d0
	tst.w	d0
	eori.w	#$FFFF, d0
	addq.w	#1, d0
	move.b	d0, $1D(a5)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0
	jsr	CODE_C10257
	rts

CODE_C26238:
	move.b	#$10, d0
	move.b	d0, $28(a5)
	move.b	#$BE, d0
	move.b	d0, $27(a5)
	jsr	CODE_C106AD
	andi.b	#$0C, d0
	bne	CODE_C26223
	jsr	CODE_C10257
	rts

CODE_C2624D:
	LDW	$18(a5), d0
	bpl	CODE_C26257
	eori.w	#$FFFF, d0
	addq.w	#1, d0

CODE_C26257:
	cmpi.w	#$0100, d0
	bpl.s	U520_s1
	jmp	CODE_C2626C
U520_s1:
	bne.s	U520_s2
	jmp	CODE_C2626C
U520_s2:
	move.b	$1E(a5), d0
	lsl.w	#8, d0
	move.b	$1D(a5), d0
	tst.w	d0
	LDW	$18(a5), d3
	add.w	d3, d0
	STW	d0, $18(a5)
	jsr	CODE_C10257
	rts

DATA_C2606D_68k:
	dc.l	CODE_C26075
	dc.l	CODE_C26093
	dc.l	CODE_C260B2
	dc.l	CODE_C260C9

DATA_C26141_68k:
	dc.l	CODE_C26147
	dc.l	CODE_C26195
	dc.l	CODE_C261E2

DATA_C261E7_68k:
	dc.l	CODE_C261EF
	dc.l	CODE_C2621F
	dc.l	CODE_C2624D
	dc.l	CODE_C26283
