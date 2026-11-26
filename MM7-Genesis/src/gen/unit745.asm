; ---------------------------------------------------------------------------
; unit745: Bank $C3 object routines (CODE_C387B0..CODE_C389F8).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C387B0:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C387E4_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	andi.w	#$00FF, d1			; ensure X8 invariant after sub-handlers
	andi.w	#$00FF, d2
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	move.b	$03(a5), $1C(a5)
	clr.b	$03(a5)
	tst.b	$0E(a5)
	beq.s	CODE_C387DB
	jsr	CODE_C10A4A
	bcc.s	CODE_C387DB
	btst	#7, (W+$0C1B).w
	beq.s	CODE_C387DB
	move.b	(W+$0016).w, d0
	andi.b	#$02, d0
	beq.s	CODE_C387DB
	addq.b	#1, $03(a5)
CODE_C387DB:
	move.b	$03(a5), d0
	move.b	$1C(a5), d3
	eor.b	d3, d0
	and.b	d3, d0
	move.b	d0, $1A(a5)
	rts

DATA_C387E4_68k:
	dc.l	CODE_C387EC
	dc.l	CODE_C3882D
	dc.l	CODE_C388B2
	dc.l	CODE_C388CA

CODE_C387EC:
	move.b	(W+$0B7D).w, $19(a5)
	clr.b	$03(a5)
	clr.b	$1C(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	clr.b	$18(a5)
	addq.b	#2, $01(a5)
	move.b	#$19, $12(a5)
	move.b	(WRAM7E+$7D27).l, $15(a5)	; $7EFD27
	move.b	(WRAM7E+$7E27).l, d0		; $7EFE27
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$04, $0F(a5)
	move.b	$0B(a5), d0
	andi.b	#$03, d0
	moveq	#0, d1
	move.b	d0, d1
	move.b	d0, $02(a5)
	lea	(DATA_80C930).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	; REP #$30
	move.b	#$28, $23(a5)			; #DATA_80C928
	move.b	#$C9, $24(a5)
	rts

CODE_C3882D:
	tst.b	$1A(a5)
	beq.s	CODE_C38876
	; REP #$10
	move.b	$02(a5), (W+$0000).w
	moveq	#0, d2
	move.b	#$01, d0
	btst	#7, (W+$0C1B).w
	bne.s	CODE_C38849
	btst	#6, (W+$0C14).w			; BIT $0C14 : BVC
	beq.s	CODE_C38855
	bra.s	CODE_C38850

CODE_C38849:
	moveq	#0, d1
	move.b	(W+$0C06).w, d1			; LDX.w $0C05 (odd)
	lsl.w	#8, d1
	move.b	(W+$0C05).w, d1
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	cmp.w	d3, d1
	bhs.s	CODE_C38855
CODE_C38850:
	moveq	#$04, d2
	move.b	#$FF, d0
CODE_C38855:
	add.b	$02(a5), d0
	andi.b	#$03, d0
	move.b	d0, $02(a5)
	addq.b	#2, $01(a5)
	move.b	#$4E, d0
	jsr	CODE_C031DA
	; SEP #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.b	d2, d0
	add.b	(W+$0000).w, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80C934).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	rts

CODE_C38876:
	move.b	$0B(a5), d0
	andi.b	#$30, d0
	lsr.b	#3, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(W+$0BE8).w, a0
	move.b	(a0,d1.w), d0
	or.b	1(a0,d1.w), d0
	bne.s	CODE_C388A0
	move.b	#$06, $01(a5)
	andi.b	#$3F, $14(a5)
	clr.b	$18(a5)
	moveq	#0, d1
	move.b	$02(a5), d0
	add.b	d0, d0
	move.b	d0, d1
	lea	(DATA_80C93C).l, a0
	move.b	1(a0,d1.w), d0
	or.b	d0, $14(a5)
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
CODE_C388A0:
	jsr	CODE_C100F0
	bcs.s	CODE_C388AD
CODE_C388A6:
	move.b	(W+$0B7D).w, d0
	cmp.b	$19(a5), d0
	beq.s	CODE_C388B1
CODE_C388AD:
	jsr	CODE_C108DE
CODE_C388B1:
	rts

CODE_C388B2:
	tst.b	$17(a5)
	bpl.s	CODE_C388C8
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C388C8
	subq.b	#2, $01(a5)
	moveq	#0, d1
	move.b	$02(a5), d1
	lea	(DATA_80C930).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
CODE_C388C8:
	bra.s	CODE_C388A0

CODE_C388CA:
	tst.b	$18(a5)
	bne.s	CODE_C3890E
	tst.b	$17(a5)
	bpl.s	CODE_C3890B
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C3890B
	andi.b	#$3F, $14(a5)
	addq.b	#1, $18(a5)
	clr.b	$1B(a5)
	moveq	#0, d1
	move.b	$02(a5), d1
	lea	(DATA_80C930).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	jsr	CODE_C108C5			; returns A8 X16
	bne.s	CODE_C3890C
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)
	move.b	#$11, $0A(a0,d1.w)
	move.b	$02(a5), $0B(a0,d1.w)
	; REP #$20
	move.b	$05(a5), 5(a0,d1.w)
	move.b	$06(a5), 6(a0,d1.w)
	move.b	$08(a5), 8(a0,d1.w)
	move.b	$09(a5), 9(a0,d1.w)
	move.w	a5, d0
	subi.w	#$8000, d0			; TDC
	move.b	d0, $38(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $39(a0,d1.w)
CODE_C3890B:
	rts

CODE_C3890C:
	andi.w	#$00FF, d1
	bra.s	CODE_C38912

CODE_C3890E:
	tst.b	$1B(a5)
	beq.s	CODE_C38916
CODE_C38912:
	move.b	#$02, $01(a5)
CODE_C38916:
	bra.w	CODE_C388A6

CODE_C38919:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3892E_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C100F0
	bcc.s	CODE_C38929
	jsr	CODE_C108DE
	rts

CODE_C38929:
	jsr	CODE_C03C9E
	rts

DATA_C3892E_68k:
	dc.l	CODE_C38934
	dc.l	CODE_C38962
	dc.l	CODE_C3896C

CODE_C38934:
	move.b	#$02, $01(a5)
	tst.b	$0B(a5)
	beq.s	CODE_C38942
	move.b	#$71, d0
	jsr	CODE_C03205
CODE_C38942:
	move.b	(WRAM7E+$7D65).l, $15(a5)	; $7EFD65
	move.b	(WRAM7E+$7E65).l, d0		; $7EFE65
	ori.b	#$20, d0
	addq.b	#$04, d0
	move.b	d0, $14(a5)
	move.b	#$06, $0F(a5)
	move.b	#$65, $12(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
	rts

CODE_C38962:
	tst.b	(W+$0BE8).w
	beq.s	CODE_C3896B
	move.b	#$04, $01(a5)
CODE_C3896B:
	rts

CODE_C3896C:
	jsr	CODE_C03C17
	tst.b	(W+$0BE8).w
	bne.s	CODE_C38979
	move.b	#$02, $01(a5)
CODE_C38979:
	rts

CODE_C3897A:
	; SEP #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C38992_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$01(a5), d0
	cmpi.b	#$04, d0
	beq.s	CODE_C3898D
	jsr	CODE_C100F0
	bcc.s	CODE_C38991
CODE_C3898D:
	jsr	CODE_C108EF
CODE_C38991:
	rts

DATA_C38992_68k:
	dc.l	CODE_C38996
	dc.l	CODE_C389D5

CODE_C38996:
	move.b	#$02, $01(a5)
	move.b	(WRAM7E+$7D60).l, $15(a5)	; $7EFD60
	move.b	(WRAM7E+$7E60).l, d0		; $7EFE60
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$08, $0F(a5)
	clr.b	$1C(a5)
	move.b	#$5F, $12(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	; REP #$20
	move.b	#$78, $18(a5)
	clr.b	$19(a5)
	move.b	#$44, $23(a5)			; #DATA_80C944
	move.b	#$C9, $24(a5)
	; SEP #$20
	jsr	CODE_C03C9E
	tst.b	$0E(a5)
	beq.s	CODE_C389D4
	move.b	#$4C, d0
	jsr	CODE_C03205
CODE_C389D4:
	rts

CODE_C389D5:
	tst.b	$17(a5)
	bmi.s	CODE_C389DD
	jsr	CODE_C03C17
CODE_C389DD:
	; REP #$20 : DEC $18 : BPL
	move.b	$19(a5), d0
	lsl.w	#8, d0
	move.b	$18(a5), d0
	subq.w	#1, d0
	move.b	d0, $18(a5)
	ror.w	#8, d0
	move.b	d0, $19(a5)
	ror.w	#8, d0
	tst.w	d0
	bpl.s	CODE_C389E9
	; SEP #$20
	move.b	#$04, $01(a5)
CODE_C389E9:
	; SEP #$20
	moveq	#$10, d1
	moveq	#$10, d2
	jsr	CODE_C30189
	bcs.s	CODE_C389F8
	jsr	CODE_C10A4A
CODE_C389F8:
	jsr	CODE_C03C9E
	rts
