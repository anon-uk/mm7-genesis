; ---------------------------------------------------------------------------
; unit517: bank $C2 boss/enemy routines CODE_C25871 .. CODE_C25AD1
; D = current object (a5), DB = $80. Widths from shard annotations.
; ---------------------------------------------------------------------------

CODE_C25871:
	move.b	(W+$0BDE).w, d0
	cmpi.b	#$08, d0
	beq	CODE_C2587C
	cmpi.b	#$0F, d0
	bne	CODE_C25888

CODE_C2587C:
	move.b	#$80, d0
	or.b	d0, $37(a5)
	move.b	#$0E, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	bra	CODE_C258C4

CODE_C25888:
	move.b	$02(a5), d0
	cmpi.b	#$08, d0
	bne	CODE_C258C4
	move.b	(W+$0BDE).w, d0
	cmpi.b	#$02, d0
	bne	CODE_C258C4
	move.b	#$0C, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	bra	CODE_C258C4

CODE_C2589D:
	move.b	$3C(a5), d0
	lsl.w	#8, d0
	move.b	$3B(a5), d0
	tst.w	d0
	beq	CODE_C258AE
	move.b	$3C(a5), d3
	lsl.w	#8, d3
	move.b	$3B(a5), d3
	subq.w	#1, d3
	move.b	d3, $3B(a5)
	ror.w	#8, d3
	move.b	d3, $3C(a5)
	ror.w	#8, d3
	jsr	CODE_C26117
	move.b	#$03, d0
	move.b	d0, $38(a5)

CODE_C258AE:
	move.b	$38(a5), d0
	beq	CODE_C258C4

CODE_C258B4:
	move.b	$39(a5), d0
	move.b	d0, $2E(a5)
	subq.b	#1, $38(a5)
	move.b	$38(a5), d0
	andi.b	#$01, d0
	beq	CODE_C258C4
	move.b	#$0E, d0
	move.b	d0, d3
	not.b	d3
	and.b	d3, $14(a5)

CODE_C258C4:
	jsr	CODE_C3054F
	beq	CODE_C258D9
	move.b	(W+$0BE1).w, d0
	bne	CODE_C258D9
	move.b	$3A(a5), d0
	beq	CODE_C258D9
	moveq	#0, d1
	move.b	$14(a5), d1
	jsr	CODE_C30CE9

CODE_C258D9:
	rts

CODE_C258E2:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$2D, d0
	move.b	d0, $12(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	#$40, d0
	move.b	d0, $15(a5)
	move.w	#$C3B5, d0
	STW	d0, $2C(a5)
	move.w	#$ADD4, d0
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	LDW	(W+$1DFA).w, d0
	addi.w	#$00C0, d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	LDW	(W+$1DC8).w, d0
	subi.w	#$0020, d0
	STW	d0, $08(a5)
	clr.b	$3B(a5)
	clr.b	$3C(a5)
	move.b	#$45, d0
	moveq	#$50, d1
	jsr	CODE_C008F4
	move.b	#$2A, d0
	move.b	d0, $14(a5)
	move.b	#$0A, d0
	move.b	d0, $34(a5)
	move.b	#$1C, d0
	move.b	d0, $2E(a5)
	move.b	#$04, d0
	move.b	d0, $31(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	jsr	CODE_C03A99
	clr.b	$35(a5)
	clr.b	$2F(a5)
	clr.b	$38(a5)
	clr.b	$3A(a5)
	clr.b	$37(a5)

CODE_C25940:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2594E_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	rts

CODE_C2595E:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C25963_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C25969:
	move.b	#$F6, d0
	moveq	#$03, d2
	jsr	CODE_C031B7
	jsr	CODE_C30353
	bcs	CODE_C2598D
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$40, d0
	move.b	d0, $32(a5)
	move.b	#$F0, d0
	jsr	CODE_C30EB0

CODE_C25985:
	subq.b	#1, $32(a5)
	bne	CODE_C2598D
	move.b	#$04, d0
	move.b	d0, $03(a5)

CODE_C2598D:
	rts

CODE_C2598E:
	jsr	CODE_C302EB
	bcs	CODE_C2599A
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)

CODE_C2599A:
	rts

CODE_C2599B:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C259A0_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C259AC:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.w	#$F800, d0
	STW	d0, $1A(a5)

CODE_C259BF:
	jsr	CODE_C10270
	LDW	$08(a5), d0
	subi.w	#$009D, d0	; CLC : SBC #imm = subtract imm+1 (flags C/V not SNES-exact)
	LDW	(W+$1DC8).w, d3
	cmp.w	d3, d0
	bcs	CODE_C259EA
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	move.b	#$30, d0
	move.b	d0, $32(a5)
	jsr	CODE_C302C0
	move.b	#$4E, d0
	jsr	CODE_C031DA

CODE_C259EA:
	rts

CODE_C259EB:
	subq.b	#1, $32(a5)
	bne	CODE_C25A1E
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$0E, d0
	jsr	CODE_C03C3C
	move.b	#$20, d0
	move.b	d0, $32(a5)
	jsr	CODE_C1083B
	bne	CODE_C25A1E
	move.b	#$01, d0
	lea	(W+$0000).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$12, d0
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	lea	(W+$000B).w, a0
	clr.b	(a0,d1.w)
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

CODE_C25A1E:
	rts

CODE_C25A1F:
	subq.b	#1, $32(a5)
	bne	CODE_C25A52
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	#$0E, d0
	jsr	CODE_C03C3C
	move.b	#$20, d0
	move.b	d0, $32(a5)
	jsr	CODE_C1083B
	bne	CODE_C25A52
	move.b	#$01, d0
	lea	(W+$0000).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$12, d0
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	lea	(W+$000B).w, a0
	clr.b	(a0,d1.w)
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

CODE_C25A52:
	rts

CODE_C25A53:
	subq.b	#1, $32(a5)
	bne	CODE_C25A5B
	move.b	#$0A, d0
	move.b	d0, $03(a5)

CODE_C25A5B:
	rts

CODE_C25A5C:
	jsr	CODE_C302D0
	bcc	CODE_C25A68
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)

CODE_C25A68:
	rts

CODE_C25A69:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C25A6E_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C25A74:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$09, d0
	jsr	CODE_C03C3C
	move.b	#$20, d0
	move.b	d0, $32(a5)

CODE_C25A82:
	subq.b	#1, $32(a5)
	bne	CODE_C25AC5
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$20, d0
	move.b	d0, $32(a5)
	clr.b	$37(a5)
	jsr	CODE_C10893
	bne	CODE_C25ABD
	move.b	#$01, d0
	lea	(W+$0000).w, a0
	move.b	d0, (a0,d1.w)
	move.b	#$28, d0
	lea	(W+$000A).w, a0
	move.b	d0, (a0,d1.w)
	lea	(W+$000B).w, a0
	clr.b	(a0,d1.w)
	move.b	$14(a5), d0
	andi.b	#$40, d0
	lea	(W+$0014).w, a0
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
	lea	(W+$0034).w, a0
	move.b	d0, (a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	rts

CODE_C25ABD:
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)

CODE_C25AC5:
	rts

CODE_C25AC6:
	subq.b	#1, $32(a5)
	bne	CODE_C25AD0
	move.b	#$06, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)

CODE_C25AD0:
	rts

CODE_C25AD1:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C25ADB_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	rts

DATA_C2594E_68k:
	dc.l	CODE_C2595E
	dc.l	CODE_C2599B
	dc.l	CODE_C25A69
	dc.l	CODE_C25AD1
	dc.l	CODE_C25BA1
	dc.l	CODE_C25CBF
	dc.l	CODE_C25E87
	dc.l	CODE_C25F51

DATA_C25963_68k:
	dc.l	CODE_C25969
	dc.l	CODE_C25985
	dc.l	CODE_C2598E

DATA_C259A0_68k:
	dc.l	CODE_C259AC
	dc.l	CODE_C259BF
	dc.l	CODE_C259EB
	dc.l	CODE_C25A1F
	dc.l	CODE_C25A53
	dc.l	CODE_C25A5C

DATA_C25A6E_68k:
	dc.l	CODE_C25A74
	dc.l	CODE_C25A82
	dc.l	CODE_C25AC6

DATA_C25ADB_68k:
	dc.l	CODE_C25AEB
	dc.l	CODE_C25B02
	dc.l	CODE_C25B24
	dc.l	CODE_C25B3B
	dc.l	CODE_C25B52
	dc.l	CODE_C25B61
	dc.l	CODE_C25B83
	dc.l	CODE_C25B96
