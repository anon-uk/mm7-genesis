; ---------------------------------------------------------------------------
; unit741: Bank $C3 object routines (CODE_C37B0E..CODE_C37D57).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C37B0E:
	tst.b	$03(a5)
	bne.s	CODE_C37B3A
	; REP #$20
	move.b	#$80, $1A(a5)
	clr.b	$1B(a5)
	move.b	(W+$0C06).w, d0			; LDA.w $0C05 (odd, 16-bit LE)
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	cmpi.w	#$0C20, d0
	bhs.s	CODE_C37B24
	move.w	#$0C20, d0
CODE_C37B24:
	cmpi.w	#$0CE0, d0
	blo.s	CODE_C37B2C
	move.w	#$0CE0, d0
CODE_C37B2C:
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	; SEP #$20
	move.b	#$80, $32(a5)
	move.b	#$40, $34(a5)
	addq.b	#1, $03(a5)
CODE_C37B3A:
	jsr	CODE_C03C17
	tst.b	$32(a5)
	bne.s	CODE_C37B7E
	jsr	CODE_C102CD
	subq.b	#1, $34(a5)
	move.b	$34(a5), d0
	andi.b	#$03, d0
	bne.s	CODE_C37B51
	bsr.w	CODE_C37BF6
CODE_C37B51:
	tst.b	$34(a5)
	bne.s	CODE_C37B80
	move.b	#$0E, $02(a5)
	move.b	#$20, $1C(a5)
	addq.b	#1, $29(a5)
	jsr	CODE_C30163
	; REP #$20
	move.b	#$F0, $1A(a5)
	move.b	#$03, $1B(a5)
	move.w	#$0180, d0
	btst	#6, $14(a5)			; BIT $13 (A16) : BVS (bit 14 = $14 bit 6)
	bne.s	CODE_C37B74
	move.w	#$FE80, d0
CODE_C37B74:
	move.b	d0, $18(a5)
	ror.w	#8, d0
	move.b	d0, $19(a5)
	; SEP #$20
	move.b	#$20, $1C(a5)
	bra.s	CODE_C37B80

CODE_C37B7E:
	subq.b	#1, $32(a5)
CODE_C37B80:
	rts

CODE_C37B81:
	jsr	CODE_C108EF
	rts

CODE_C37B86:
	cmp.b	$33(a5), d0
	beq.s	CODE_C37B90
	move.b	d0, $33(a5)
	jsr	CODE_C03C3C
CODE_C37B90:
	rts

CODE_C37B91:
	sub.b	$36(a5), d0
	beq.s	CODE_C37BA0
	andi.b	#$10, d0
	beq.s	CODE_C37B9E
	subq.b	#1, $36(a5)
	bra.s	CODE_C37BA0

CODE_C37B9E:
	addq.b	#1, $36(a5)
CODE_C37BA0:
	move.b	$36(a5), d0
	andi.b	#$1F, d0
	move.b	d0, $36(a5)
	lsl.b	#2, d0
	moveq	#0, d1
	move.b	d0, d1
	; REP #$20
	lea	(DATA_80E893).l, a0
	move.b	(a0,d1.w), $18(a5)
	move.b	1(a0,d1.w), $19(a5)
	move.b	2(a0,d1.w), $1A(a5)
	move.b	3(a0,d1.w), $1B(a5)
	; SEP #$20
	rts

CODE_C37BB8:
	; REP #$10
	moveq	#0, d1
	move.b	$2D(a5), d1
	lsl.w	#8, d1
	move.b	$2C(a5), d1
	lea	(W).w, a0
	move.b	$3E(a0,d1.w), d0
	andi.w	#$00FF, d1			; SEP #$10 (before move so N flag preserved)
	move.b	d0, $3E(a5)
	bpl.s	CODE_C37BC9
	jsr	CODE_C108EF
CODE_C37BC9:
	rts

CODE_C37BCA:
	; REP #$10
	jsr	CODE_C108C5
	bne.s	CODE_C37BF3
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)
	move.b	#$15, $0A(a0,d1.w)
	move.b	$0B(a5), d0
	addq.b	#1, d0
	move.b	d0, $0B(a0,d1.w)
	; REP #$20 : TDC : STA $002C,x
	move.w	a5, d0
	subi.w	#$8000, d0			; D = a5 - W
	move.b	d0, $2C(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $2D(a0,d1.w)
	move.b	$05(a5), $05(a0,d1.w)
	move.b	$06(a5), $06(a0,d1.w)
	move.b	$08(a5), $08(a0,d1.w)
	move.b	$09(a5), $09(a0,d1.w)
	moveq	#0, d0
CODE_C37BF3:
	; SEP #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts

CODE_C37BF6:
	; REP #$10
	jsr	CODE_C1083B
	bne.s	CODE_C37C1F
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)
	move.b	#$06, $0A(a0,d1.w)
	clr.b	$14(a0,d1.w)
	move.b	#$39, $0B(a0,d1.w)
	move.b	#$03, $1C(a0,d1.w)
	; REP #$20
	move.b	$05(a5), $05(a0,d1.w)
	move.b	$06(a5), $06(a0,d1.w)
	move.b	$08(a5), $08(a0,d1.w)
	move.b	$09(a5), $09(a0,d1.w)
CODE_C37C1F:
	; SEP #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts

CODE_C37C22:
	andi.b	#$BF, $14(a5)
	move.b	#$04, d0
	tst.b	$19(a5)
	bmi.s	CODE_C37C32
	ori.b	#$40, $14(a5)
	move.b	#$08, d0
CODE_C37C32:
	and.b	$25(a5), d0
	beq.s	CODE_C37C44
	; REP #$20
	move.b	$19(a5), d0
	lsl.w	#8, d0
	move.b	$18(a5), d0
	neg.w	d0
	move.b	d0, $18(a5)
	ror.w	#8, d0
	move.b	d0, $19(a5)
	; SEP #$20
	move.b	#$01, d0			; Z=0
CODE_C37C44:
	rts

CODE_C37C45:
	moveq	#0, d1
	move.b	$0B(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C37C4A_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C37C4A_68k:
	dc.l	CODE_C37C4E
	dc.l	CODE_C37CC3

CODE_C37C4E:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C37C53_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C37C53_68k:
	dc.l	CODE_C37C57
	dc.l	CODE_C37CA9

CODE_C37C57:
	move.b	#$02, $01(a5)
	move.b	#$02, $29(a5)
	move.b	#$04, $0F(a5)
	move.b	(WRAM7E+$7D0D).l, $15(a5)	; $7EFD0D
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, (W+$0000).w
	move.b	(WRAM7E+$7E0D).l, d0		; $7EFE0D
	andi.b	#$B1, d0
	ori.b	#$2C, d0
	or.b	(W+$0000).w, d0
	move.b	d0, $14(a5)
	move.b	#$09, $12(a5)
	move.b	#$12, d0
	jsr	CODE_C03C3C
	clr.b	$2E(a5)
	move.b	#$01, $31(a5)
	move.b	#$01, $2F(a5)
	clr.b	$30(a5)
	move.w	#$0300, d0
	btst	#6, $14(a5)			; BIT $14 : BVS
	bne.s	CODE_C37C9D
	move.w	#$FD00, d0
CODE_C37C9D:
	; REP #$20
	move.b	d0, $18(a5)
	ror.w	#8, d0
	move.b	d0, $19(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	move.b	#$AC, $23(a5)			; #DATA_80C8AC
	move.b	#$C8, $24(a5)
	; SEP #$20
	rts

CODE_C37CA9:
	jsr	CODE_C10257
	jsr	CODE_C3054F
	bne.s	CODE_C37CB9
	jsr	CODE_C100F0
	bcc.s	CODE_C37CBE
CODE_C37CB9:
	jsr	CODE_C108EF
	rts

CODE_C37CBE:
	jsr	CODE_C03C9E
	rts

CODE_C37CC3:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C37CC8_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C37CC8_68k:
	dc.l	CODE_C37CCC
	dc.l	CODE_C37D20

CODE_C37CCC:
	move.b	#$02, $01(a5)
	move.b	#$02, $29(a5)
	move.b	#$04, $0F(a5)
	move.b	(WRAM7E+$7D61).l, $15(a5)	; $7EFD61
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, (W+$0000).w
	move.b	(WRAM7E+$7E61).l, d0		; $7EFE61
	andi.b	#$BF, d0
	ori.b	#$20, d0
	or.b	(W+$0000).w, d0
	move.b	d0, $14(a5)
	move.b	#$61, $12(a5)
	move.b	#$0D, d0
	jsr	CODE_C03C3C
	clr.b	$2E(a5)
	move.b	#$02, $31(a5)
	move.b	#$01, $2F(a5)
	clr.b	$30(a5)
	move.w	#$0300, d0
	btst	#6, $14(a5)			; BIT $14 : BVS
	bne.s	CODE_C37D12
	move.w	#$FD00, d0
CODE_C37D12:
	; REP #$20
	move.b	d0, $18(a5)
	ror.w	#8, d0
	move.b	d0, $19(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	move.b	#$B5, $23(a5)			; #DATA_80C8B5
	move.b	#$C8, $24(a5)
	; SEP #$20
	clr.b	$32(a5)
	rts

CODE_C37D20:
	jsr	CODE_C10257
	jsr	CODE_C10301
	move.b	$25(a5), d0
	andi.b	#$0C, d0
	beq.s	CODE_C37D40
	tst.b	$32(a5)
	bne.s	CODE_C37D46
	addq.b	#1, $32(a5)
	; REP #$20
	move.b	$19(a5), d0
	lsl.w	#8, d0
	move.b	$18(a5), d0
	neg.w	d0
	move.b	d0, $18(a5)
	ror.w	#8, d0
	move.b	d0, $19(a5)
	; SEP #$20
CODE_C37D40:
	jsr	CODE_C3054F
	beq.s	CODE_C37D4C
CODE_C37D46:
	jsr	CODE_C10165
	bra.s	CODE_C37D52

CODE_C37D4C:
	jsr	CODE_C100F0
	bcc.s	CODE_C37D57
CODE_C37D52:
	jsr	CODE_C108EF
	rts

CODE_C37D57:
	jsr	CODE_C03C9E
	rts
