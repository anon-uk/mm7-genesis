; ---------------------------------------------------------------------------
; unit509: bank $C2 boss/enemy routines CODE_C22F55 .. CODE_C23195
; D = current object (a5), DB = $80. Widths from shard annotations.
; ---------------------------------------------------------------------------

CODE_C22F55:
	move.b	d0, d1
	lea	(DATA_80AAC9).l, a0
	move.b	(a0,d1.w), d0
	move.b	$36(a5), d6
	btst	#6, d6
	beq	CODE_C22F5F
	move.b	d0, $36(a5)

CODE_C22F5F:
	cmp.b	$36(a5), d0
	bne	CODE_C22F71
	addq.b	#1, $35(a5)
	move.b	$35(a5), d0
	cmpi.b	#$03, d0
	bne	CODE_C22F86
	clr.b	$35(a5)
	move.b	$36(a5), d0
	eori.b	#$01, d0

CODE_C22F71:
	move.b	d0, $36(a5)
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$58, d0
	move.b	d0, $32(a5)
	rts

CODE_C22F82:
	subq.b	#1, $32(a5)
	bne	CODE_C22FC6

CODE_C22F86:
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$80, d0
	move.b	d0, $32(a5)
	jsr	CODE_C1083B
	bne	CODE_C22FBE
	move.b	#$01, d0
	lea	(W+$0000).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$2E, d0
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$14(a5), d0
	lea	(W+$0014).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$36(a5), d0
	lea	(W+$001F).w, a0
	move.b	d0, (a0,d1.w)
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	lea	(W+$0005).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	lea	(W+$0008).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	a5, d0
	subi.w	#$8000, d0
	lea	(W+$000C).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0

CODE_C22FBE:
	move.b	#$69, d0
	jsr	CODE_C031DA

CODE_C22FC6:
	rts

CODE_C22FC7:
	moveq	#$00, d1
	jsr	CODE_C23033
	bcs	CODE_C23026
	move.b	$14(a5), d0
	lsl.b	#1, d0
	andi.b	#$80, d0
	move.b	d0, (W+$0000).w
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	tst.w	d0
	move.b	(W+$0C06).w, d3
	lsl.w	#8, d3
	move.b	(W+$0C05).w, d3
	sub.w	d3, d0
	STW	d0, (W+$0002).w
	move.b	(W+$0003).w, d0
	andi.b	#$80, d0
	cmp.b	(W+$0000).w, d0
	bne	CODE_C23026
	LDW	$08(a5), d0
	addi.w	#$0040, d0
	LDW	(W+$0C08).w, d3
	sub.w	d3, d0
	cmpi.w	#$0080, d0
	bcc	CODE_C23026
	move.b	$36(a5), d0
	lsl.b	#1, d0
	move.b	d0, (W+$0000).w
	move.b	$14(a5), d0
	andi.b	#$40, d0
	lsl.b	#1, d0
	lsl.b	#1, d0
	roxl.b	#1, d0
	or.b	(W+$0000).w, d0
	lsl.b	#1, d0
	move.b	d0, d1
	lea	(DATA_80AAF9).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	STW	d0, (W+$0000).w
	jsr	CODE_C30DB7
	bcs	CODE_C23026
	move.b	#$80, d0
	or.b	d0, (W+$0C4F).w

CODE_C23026:
	subq.b	#1, $32(a5)
	bne	CODE_C23032
	clr.b	$02(a5)
	move.b	#$5E, d0
	jsr	CODE_C031DA

CODE_C23032:
	rts

CODE_C23052:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C23057_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C2305B:
	move.b	(WRAM7E+$7E2E).l, d0
	move.b	d0, $32(a5)
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	(WRAM7E+$7D2E).l, d0
	move.b	d0, $15(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	#$20, d0
	move.b	d0, $12(a5)
	move.b	#$11, d0
	move.b	d0, $23(a5)
	move.b	#$AB, d0
	move.b	d0, $24(a5)
	move.b	#$04, d0
	move.b	d0, $2E(a5)
	move.b	#$03, d0
	move.b	d0, $31(a5)
	move.b	#$02, d0
	move.b	d0, $30(a5)
	move.b	#$02, d0
	move.b	d0, $01(a5)
	clr.b	$33(a5)
	clr.b	$34(a5)
	clr.b	$35(a5)
	clr.b	$36(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	jsr	CODE_C232A6
	rts

CODE_C2309D:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C230F6_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$32(a5), d0
	or.b	d0, $14(a5)
	jsr	CODE_C30450
	beq	CODE_C230D0
	bpl	CODE_C230CC
	move.b	$36(a5), d0
	beq	CODE_C230C0
	move.b	$38(a5), d1
	lsl.w	#8, d1
	move.b	$37(a5), d1
	tst.w	d1
	move.b	#$02, d0
	lea	(W+$0002).w, a0
	move.b	d0, (a0,d1.w)
	lea	(W+$0036).w, a0
	move.b	d0, (a0,d1.w)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2

CODE_C230C0:
	jsr	CODE_C10165
	move.b	#$01, d0
	jsr	CODE_C107BF
	bra	CODE_C230F1

CODE_C230CC:
	move.b	#$0E, d0
	move.b	d0, d3
	not.b	d3
	and.b	d3, $14(a5)

CODE_C230D0:
	jsr	CODE_C3054F
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc	CODE_C230F5
	move.b	$36(a5), d0
	beq	CODE_C230F1
	move.b	$38(a5), d1
	lsl.w	#8, d1
	move.b	$37(a5), d1
	tst.w	d1
	move.b	#$01, d0
	lea	(W+$0037).w, a0
	move.b	d0, (a0,d1.w)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2

CODE_C230F1:
	jsr	CODE_C108DE

CODE_C230F5:
	rts

CODE_C230FC:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C23101_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C23105:
	move.b	$17(a5), d6
	btst	#6, d6
	bne	CODE_C2310C
	jmp	CODE_C2320B

CODE_C2310C:
	clr.b	$0B(a5)
	clr.b	$34(a5)
	move.b	$36(a5), d0
	bne	CODE_C2311F
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	rts

CODE_C2311F:
	LDW	(W+$0C08).w, d0
	subi.w	#$0030, d0
	LDW	$08(a5), d3
	sub.w	d3, d0
	bcs	CODE_C23151
	moveq	#$40, d1
	jsr	CODE_C301B4
	bcc	CODE_C23151
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	$36(a5), d0
	beq	CODE_C23150
	move.b	$38(a5), d1
	lsl.w	#8, d1
	move.b	$37(a5), d1
	tst.w	d1
	move.b	#$00, d0
	lea	(W+$000B).w, a0
	move.b	d0, (a0,d1.w)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2

CODE_C23150:
	rts

CODE_C23151:
	LDW	$08(a5), d0
	subi.w	#$0030, d0
	LDW	(W+$0C08).w, d3
	sub.w	d3, d0
	bcc	CODE_C23169
	moveq	#$60, d1
	jsr	CODE_C301B4
	bcs	CODE_C23175

CODE_C23169:
	move.b	$33(a5), d0
	beq	CODE_C23195
	move.b	#$01, d0
	jsr	CODE_C03C3C
	bra	CODE_C23195

CODE_C23175:
	move.b	#$01, d0
	move.b	d0, $0B(a5)
	move.b	$14(a5), d0
	move.b	d0, $35(a5)
	jsr	CODE_C30163
	move.b	$14(a5), d0
	move.b	$35(a5), d3
	eor.b	d3, d0
	beq	CODE_C23195
	move.b	#$01, d0
	move.b	d0, $34(a5)
	move.b	$33(a5), d0
	beq	CODE_C23195
	move.b	#$01, d0
	jsr	CODE_C03C3C

CODE_C23195:
	move.b	#$F0, d0
	move.b	d0, $28(a5)
	move.b	#$E8, d0
	jsr	CODE_C106AD
	cmpi.b	#$00, d0
	beq.s	U509_s1
	jmp	CODE_C231B9
U509_s1:
	move.b	#$E0, d0
	move.b	d0, $28(a5)
	move.b	#$E8, d0
	jsr	CODE_C106AD
	cmpi.b	#$00, d0
	bne.s	U509_s2
	jmp	CODE_C231B9
U509_s2:
	clr.b	$33(a5)
	move.b	$34(a5), d0
	beq.s	U509_s3
	jmp	CODE_C231F8
U509_s3:
	jmp	CODE_C2320B

DATA_C23057_68k:
	dc.l	CODE_C2305B
	dc.l	CODE_C2309D

DATA_C230F6_68k:
	dc.l	CODE_C230FC
	dc.l	CODE_C23246
	dc.l	CODE_C23246

DATA_C23101_68k:
	dc.l	CODE_C23105
	dc.l	CODE_C2321C
