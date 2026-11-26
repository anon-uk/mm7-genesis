; ---------------------------------------------------------------------------
; unit744: Bank $C3 object routines (CODE_C38522..CODE_C387AF).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C38522:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3852C_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	andi.w	#$00FF, d1			; ensure X8 invariant after CODE_C38530
	andi.w	#$00FF, d2
	jsr	CODE_C03C72
	rts

DATA_C3852C_68k:
	dc.l	CODE_C38530
	dc.l	CODE_C38575

CODE_C38530:
	move.b	#$02, $01(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
	move.b	(WRAM7E+$7D40).l, $15(a5)	; $7EFD40
	move.b	(WRAM7E+$7E40).l, d0		; $7EFE40
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$32, $12(a5)
	move.b	#$02, $0F(a5)
	move.b	$0B(a5), d0
	add.b	d0, d0
	jsr	CODE_C03C3C
	; REP #$30
	moveq	#0, d0
	move.b	$0B(a5), d0
	STW	d0, (W+$0000).w
	move.w	d0, d3
	lsl.w	#2, d0
	add.w	d3, d0
	addi.w	#$C905, d0			; #DATA_80C905
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	cmpi.w	#$0964, d0
	beq.s	CODE_C38574
	move.b	$03(a5), d0			; INC $02 (A16, 16-bit LE)
	lsl.w	#8, d0
	move.b	$02(a5), d0
	addq.w	#1, d0
	move.b	d0, $02(a5)
	ror.w	#8, d0
	move.b	d0, $03(a5)
CODE_C38574:
	rts

CODE_C38575:
	moveq	#0, d1
	move.b	(W+$0BE8).w, d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C385C2_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	; SEP #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	tst.b	$0E(a5)
	beq.s	CODE_C38595
	tst.b	(W+$0C2E).w
	beq.s	CODE_C38595
	jsr	CODE_C10A4A
	bcc.s	CODE_C38595
	move.b	(W+$0C26).w, d0
	moveq	#0, d1
	move.b	(W+$0BE8).w, d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C38596_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C38595:
	rts

DATA_C38596_68k:
	dc.l	CODE_C38574
	dc.l	CODE_C3859C
	dc.l	CODE_C385AC

CODE_C3859C:
	moveq	#0, d1
	move.b	$02(a5), d1
	bne.s	CODE_C385B0
CODE_C385A0:
	andi.b	#$02, d0
	beq.s	CODE_C385AB
	move.b	(W+$0C25).w, d0
	andi.b	#$01, d0
	bne.s	CODE_C385BB
CODE_C385AB:
	rts

CODE_C385AC:
	moveq	#0, d1
	move.b	$02(a5), d1
	bne.s	CODE_C385A0
CODE_C385B0:
	andi.b	#$01, d0
	beq.s	CODE_C385AB
	move.b	(W+$0C25).w, d0
	andi.b	#$02, d0
	beq.s	CODE_C385AB
CODE_C385BB:
	move.b	#$20, d0
	jsr	CODE_C30AD3
	rts

DATA_C385C2_68k:
	dc.l	CODE_C38574
	dc.l	CODE_C385C8
	dc.l	CODE_C385EB

CODE_C385C8:
	tst.b	$02(a5)
	bne.s	CODE_C385EF
CODE_C385CC:
	clr.b	$1A(a5)
	move.b	#$01, $1B(a5)
	jsr	CODE_C10270
	; REP #$20
	move.b	$09(a5), d0
	lsl.w	#8, d0
	move.b	$08(a5), d0
	cmpi.w	#$0180, d0
	bhs.s	CODE_C385E6
	move.b	#$80, $08(a5)
	move.b	#$07, $09(a5)
CODE_C385E6:
	jsr	CODE_C03C17
	rts

CODE_C385EB:
	tst.b	$02(a5)
	bne.s	CODE_C385CC
CODE_C385EF:
	clr.b	$1A(a5)
	move.b	#$FF, $1B(a5)
	jsr	CODE_C10270
	; REP #$20
	move.b	$09(a5), d0
	lsl.w	#8, d0
	move.b	$08(a5), d0
	cmpi.w	#$0780, d0
	blo.s	CODE_C38609
	move.b	#$80, $08(a5)
	move.b	#$01, $09(a5)
CODE_C38609:
	jsr	CODE_C03C17
	rts

CODE_C3860E:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C38681_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	andi.w	#$00FF, d1			; ensure X8 invariant after sub-handlers
	andi.w	#$00FF, d2
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc.s	CODE_C38621
	jsr	CODE_C108DE
CODE_C38621:
	clr.b	$26(a5)
	; REP #$30
	move.w	#$C91E, d1			; #DATA_80C91E
	move.b	$09(a5), d0
	lsl.w	#8, d0
	move.b	$08(a5), d0
	addi.w	#$0035, d0
	LDW	(W+$0C08).w, d3
	cmp.w	d3, d0
	bhs.s	CODE_C38636
	move.w	#$C923, d1			; #DATA_80C923
CODE_C38636:
	move.b	d1, $23(a5)
	ror.w	#8, d1
	move.b	d1, $24(a5)
	ror.w	#8, d1
	jsr	CODE_C10A4A
	bcc.s	CODE_C38680
	btst	#7, $1B(a5)			; BIT $1A (A16) : BPL
	beq.s	CODE_C38680
	btst	#0, (W+$0C26).w
	beq.s	CODE_C38680
	btst	#1, (W+$0C25).w
	beq.s	CODE_C38680
	move.w	#$0004, d0
	move.b	(W+$0C24).w, d1			; LDX.w $0C23 (odd)
	lsl.w	#8, d1
	move.b	(W+$0C23).w, d1
	cmpi.w	#$9F02, d1
	beq.s	CODE_C38660
	move.w	#$0008, d0
CODE_C38660:
	LDW	(W+$0004).w, d1
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	cmp.w	d3, d1
	bhs.s	CODE_C3866B
	neg.w	d0
CODE_C3866B:
	LDW	(W+$0004).w, d3
	add.w	d3, d0
	move.b	d0, (W+$0C05).w			; STA.w $0C05 (odd)
	ror.w	#8, d0
	move.b	d0, (W+$0C06).w
	move.b	(W+$0C21).w, (W+$0C08).w	; LDA.w $0C21 : STA.w $0C08
	move.b	(W+$0C22).w, (W+$0C09).w
	; SEP #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.b	#$04, d0
	jsr	CODE_C30B1E
CODE_C38680:
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts

DATA_C38681_68k:
	dc.l	CODE_C3868D
	dc.l	CODE_C386C4
	dc.l	CODE_C386EC
	dc.l	CODE_C38710
	dc.l	CODE_C38778
	dc.l	CODE_C38787

CODE_C3868D:
	move.b	(WRAM7E+$7D6E).l, $15(a5)	; $7EFD6E
	move.b	(WRAM7E+$7E6E).l, d0		; $7EFE6E
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$71, $12(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	clr.b	$26(a5)
	addq.b	#2, $01(a5)
	move.b	#$40, $1C(a5)
	move.b	$02(a5), $0F(a5)
	; REP #$31
	move.b	$09(a5), d0
	lsl.w	#8, d0
	move.b	$08(a5), d0
	addi.w	#$0014, d0
	move.b	d0, $1D(a5)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	clr.b	$18(a5)
	clr.b	$19(a5)
	move.b	#$19, $23(a5)			; #DATA_80C919
	move.b	#$C9, $24(a5)
	rts

CODE_C386C4:
	; REP #$20
	move.b	(W+$0C06).w, d0			; LDA.w $0C05 (odd)
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	sub.w	d3, d0
	bpl.s	CODE_C386D2
	neg.w	d0
CODE_C386D2:
	cmpi.w	#$0034, d0
	bhs.s	CODE_C386EB
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	d0, $18(a5)
	ror.w	#8, d0
	move.b	d0, $19(a5)
	ror.w	#8, d0
	subq.w	#1, d0				; DEC $05 (A16)
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	; SEP #$20
	addq.b	#2, $01(a5)
	move.b	#$10, $02(a5)			; LDA #$10 : AND #$FE : STA $02
CODE_C386EB:
	rts

CODE_C386EC:
	subq.b	#1, $02(a5)
	bne.s	CODE_C386FD
	addq.b	#2, $01(a5)
	move.b	$18(a5), $05(a5)
	move.b	$19(a5), $06(a5)
	rts

CODE_C386FD:
	; REP #$20
	btst	#0, $02(a5)
	beq.s	CODE_C3870B
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	addq.w	#2, d0				; INC $05 : INC $05 (A16)
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	rts

CODE_C3870B:
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	subq.w	#2, d0				; DEC $05 : DEC $05 (A16)
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	rts

CODE_C38710:
	; REP #$20
	move.b	#$19, $23(a5)			; #DATA_80C919
	move.b	#$C9, $24(a5)
	btst	#7, $1B(a5)			; BIT $1A (A16) : BPL
	beq.s	CODE_C38724
	move.w	#$FA00, d0
	move.b	$1B(a5), d3
	lsl.w	#8, d3
	move.b	$1A(a5), d3
	cmp.w	d3, d0
	blo.s	CODE_C38724
	move.b	#$00, $1A(a5)
	move.b	#$FA, $1B(a5)
CODE_C38724:
	moveq	#0, d0
	move.b	$1C(a5), d0
	neg.w	d0
	move.b	$1B(a5), d3
	lsl.w	#8, d3
	move.b	$1A(a5), d3
	add.w	d3, d0
	move.b	d0, $1A(a5)
	ror.w	#8, d0
	move.b	d0, $1B(a5)
	; SEP #$20
	jsr	CODE_C10270
	jsr	CODE_C10301
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq.s	CODE_C38754
	addq.b	#2, $01(a5)
	move.b	#$3C, $02(a5)
	jsr	CODE_C02655
	move.b	#$31, d0
	jsr	CODE_C031DA
CODE_C38754:
	; SEP #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.b	(W+$00D2).w, d0
	andi.b	#$03, d0
	bne.s	CODE_C38777
	jsr	CODE_C1083B			; returns A8 X16
	bne.s	CODE_C38777
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)
	move.b	#$2A, $0A(a0,d1.w)
	; REP #$20
	move.b	$05(a5), 5(a0,d1.w)
	move.b	$06(a5), 6(a0,d1.w)
	move.b	$1D(a5), 8(a0,d1.w)
	move.b	$1E(a5), 9(a0,d1.w)
CODE_C38777:
	rts

CODE_C38778:
	subq.b	#1, $02(a5)
	bne.s	CODE_C38786
	addq.b	#2, $01(a5)
	clr.b	$1A(a5)
	move.b	#$01, $1B(a5)
CODE_C38786:
	rts

CODE_C38787:
	; REP #$30
	move.b	#$19, $23(a5)			; #DATA_80C919
	move.b	#$C9, $24(a5)
	; SEP #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.b	(W+$00D2).w, d0
	andi.b	#$1F, d0
	bne.s	CODE_C3879D
	move.b	#$62, d0
	jsr	CODE_C031DA
CODE_C3879D:
	jsr	CODE_C10270
	jsr	CODE_C10301
	move.b	$25(a5), d0
	andi.b	#$01, d0
	beq.s	CODE_C387AF
	move.b	#$02, $01(a5)
CODE_C387AF:
	rts
