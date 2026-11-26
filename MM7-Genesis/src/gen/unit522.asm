; ---------------------------------------------------------------------------
; unit522: bank $C2 boss/enemy routines CODE_C264E7 .. CODE_C26732
; D = current object (a5), DB = $80. Widths from shard annotations.
; ---------------------------------------------------------------------------

CODE_C264E7:
	subi.w	#$0022, d0
	bmi	CODE_C264F2
	cmpi.w	#$0010, d0
	bcc	CODE_C264F5

CODE_C264F2:
	move.w	#$0010, d0

CODE_C264F5:
	STW	d0, $18(a5)

CODE_C264F7:
	rts

CODE_C264FA:
	jsr	CODE_C03C17
	bsr	CODE_C26690
	jsr	CODE_C10257
	jsr	CODE_C10270
	jsr	CODE_C264C7
	LDW	$1A(a5), d0
	subi.w	#$0028, d0	; CLC : SBC #imm = subtract imm+1 (flags C/V not SNES-exact)
	cmpi.w	#$0030, d0
	move	sr, d7
	bcc	CODE_C2651B
	move.w	#$0030, d0

CODE_C2651B:
	STW	d0, $1A(a5)
	move	d7, ccr
	bcc	CODE_C26529
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$20, d0
	move.b	d0, $32(a5)

CODE_C26529:
	rts

CODE_C2652A:
	jsr	CODE_C03C17
	bsr	CODE_C26690
	jsr	CODE_C10257
	jsr	CODE_C10270
	subq.b	#1, $32(a5)
	bne	CODE_C26543
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)

CODE_C26543:
	rts

CODE_C26544:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C26549_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C2654D:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	move.b	#$03, d0
	move.b	d0, $32(a5)
	jsr	CODE_C30000
	move.b	d0, $34(a5)
	move.b	#$40, d0
	or.b	d0, $14(a5)
	move.b	$34(a5), d0
	cmpi.b	#$10, d0
	bcs	CODE_C2656F
	move.b	#$40, d0
	move.b	d0, d3
	not.b	d3
	and.b	d3, $14(a5)

CODE_C2656F:
	bra	CODE_C26594

CODE_C26571:
	subq.b	#1, $32(a5)
	bne	CODE_C265AF
	move.b	#$08, d0
	move.b	d0, $32(a5)
	jsr	CODE_C30000
	andi.b	#$1F, d0
	sub.b	$34(a5), d0
	andi.b	#$1F, d0
	beq	CODE_C265AF
	cmpi.b	#$10, d0
	move	sr, d7
	moveq	#0, d1
	move.b	$34(a5), d1
	addq.b	#1, d1
	move	d7, ccr
	bcs	CODE_C2658F
	subq.b	#1, d1
	subq.b	#1, d1

CODE_C2658F:
	move.b	d1, d0
	andi.b	#$1F, d0
	move.b	d0, $34(a5)

CODE_C26594:
	move.b	$34(a5), d0
	lsl.b	#1, d0
	lsl.b	#1, d0
	move.b	d0, d1
	lea	(DATA_80E913).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	lea	(DATA_80E893).l, a0
	move.b	1(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	add.w	d3, d0
	STW	d0, $18(a5)
	lea	(DATA_80E913+$02).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	lea	(DATA_80E893+$02).l, a0
	move.b	1(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	add.w	d3, d0
	STW	d0, $1A(a5)

CODE_C265AF:
	jsr	CODE_C102CD
	LDW	(W+$0C08).w, d0
	LDW	$08(a5), d3
	cmp.w	d3, d0
	bcc	CODE_C265C4
	move.b	#$06, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)

CODE_C265C4:
	rts

CODE_C265C5:
	bsr	CODE_C2669D
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C265F6_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	#$40, d0
	move.b	d0, d3
	not.b	d3
	and.b	d3, $14(a5)
	move.b	(W+$0C14).w, d0
	andi.b	#$40, d0
	or.b	d0, $14(a5)
	move.b	$14(a5), d6
	move.w	#$FFFC, d0
	btst	#6, d6
	beq	CODE_C265E4
	move.w	#$0004, d0

CODE_C265E4:
	move.b	(W+$0C06).w, d3
	lsl.w	#8, d3
	move.b	(W+$0C05).w, d3
	add.w	d3, d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	LDW	(W+$0C08).w, d0
	subi.w	#$001E, d0
	STW	d0, $08(a5)
	rts

CODE_C265FA:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
	move.b	#$04, d0
	move.b	d0, (W+$0C03).w
	move.b	#$2C, d0
	move.b	d0, $35(a5)
	move.b	#$01, d0
	move.b	d0, $36(a5)
	rts

CODE_C26612:
	move.b	$36(a5), d0
	lsl.w	#8, d0
	move.b	$35(a5), d0
	tst.w	d0
	cmpi.w	#$0078, d0
	bne	CODE_C26628
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$08, d0
	move.b	d0, (W+$0C03).w

CODE_C26628:
	move.b	$36(a5), d3
	lsl.w	#8, d3
	move.b	$35(a5), d3
	subq.w	#1, d3
	move.b	d3, $35(a5)
	ror.w	#8, d3
	move.b	d3, $36(a5)
	ror.w	#8, d3
	bne	CODE_C2663B
	jsr	CODE_C30A89
	move.b	#$08, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	rts

CODE_C2663B:
	move.b	(W+$0C41).w, d0
	move.b	d0, d3
	andi.b	#$08, d3
	beq	CODE_C2664C
	move.b	$16(a5), d0
	cmpi.b	#$03, d0
	bcs	CODE_C2664C
	move.b	#$03, d0
	move.b	d0, $16(a5)

CODE_C2664C:
	jsr	CODE_C03C17
	bsr	CODE_C26690
	rts

CODE_C26654:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C26659_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C2665D:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)

CODE_C26665:
	LDW	$1A(a5), d0
	addi.w	#$0020, d0
	STW	d0, $1A(a5)
	jsr	CODE_C10270
	jsr	CODE_C03C17
	bsr	CODE_C26690
	move.b	$0E(a5), d0
	bne	CODE_C2668F
	move.b	(W+$0C54).w, d0
	cmpi.b	#$08, d0
	bne	CODE_C26689
	clr.b	(W+$0C53).w

CODE_C26689:
	jsr	CODE_C108EF
	move.b	(sp)+, d0
	move.b	(sp)+, d0

CODE_C2668F:
	rts

CODE_C26690:
	move.b	$17(a5), d0
	andi.b	#$7F, d0
	beq	CODE_C2669C
	move.b	#$48, d0
	jsr	CODE_C03205

CODE_C2669C:
	rts

CODE_C2669D:
	move.b	(W+$0C02).w, d0
	cmpi.b	#$30, d0
	beq	CODE_C266AC
	move.b	#$08, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	move.b	(sp)+, d0
	move.b	(sp)+, d0

CODE_C266AC:
	rts

CODE_C266AD:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C266B3_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

CODE_C266BB:
	jsr	CODE_C3024A
	clr.b	$02(a5)
	move.b	$0B(a5), d0
	bne	CODE_C266DE
	move.b	$14(a5), d0
	move.b	d0, $33(a5)
	clr.b	$32(a5)
	clr.b	$3B(a5)
	clr.b	$36(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	jsr	CODE_C30163
	rts

CODE_C266DE:
	move.b	$33(a5), d0
	andi.b	#$40, d0
	or.b	$14(a5), d0
	move.b	d0, $14(a5)
	move.b	#$01, d0
	move.b	d0, $2E(a5)
	move.b	#$02, d0
	move.b	d0, $31(a5)
	move.b	#$02, d0
	move.b	d0, $3B(a5)
	move.b	#$0C, d0
	move.b	d0, $02(a5)
	move.b	#$08, d0
	jsr	CODE_C03C3C
	move.b	$39(a5), d0
	lsl.b	#1, d0
	lsl.b	#1, d0
	move.b	d0, (W+$0002).w
	move.b	$32(a5), d0
	lsl.b	#1, d0
	lsl.b	#1, d0
	lsl.b	#1, d0
	lsl.b	#1, d0
	add.b	(W+$0002).w, d0
	move.b	d0, d1
	move.w	#$FFB8, d0
	STW	d0, $1C(a5)
	lea	(DATA_C26952).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	STW	d0, $18(a5)
	lea	(DATA_C26952+$02).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	STW	d0, $1A(a5)
	LDW	$14(a5), d0
	move.w	d0, d3
	andi.w	#$0040, d3
	beq	CODE_C26732
	move.w	#$0000, d0
	LDW	$18(a5), d3
	sub.w	d3, d0
	STW	d0, $18(a5)

CODE_C26732:
	rts

DATA_C26549_68k:
	dc.l	CODE_C2654D
	dc.l	CODE_C26571

DATA_C265F6_68k:
	dc.l	CODE_C265FA
	dc.l	CODE_C26612

DATA_C26659_68k:
	dc.l	CODE_C2665D
	dc.l	CODE_C26665

DATA_C266B3_68k:
	dc.l	CODE_C266BB
	dc.l	CODE_C26734
	dc.l	CODE_C26946
	dc.l	CODE_C2694D
