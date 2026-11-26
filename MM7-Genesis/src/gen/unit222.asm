; ---------------------------------------------------------------------------
; unit222: Bank $C3 BG3/palette/weather routines (CODE_C3F041..CODE_C3F9CF).
; DB = $80, D = $1E70 (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C3F041:
	lea	(DATA_80DE04).l, a0		; REP #$30
	move.b	(a0), (W+$0322).w
	move.b	1(a0), (W+$0323).w
	move.b	2(a0), (W+$0324).w
	move.b	3(a0), (W+$0325).w
	move.b	4(a0), (W+$0326).w
	move.b	5(a0), (W+$0327).w
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	addq.b	#1, (W+$00C9).w
	rts

CODE_C3F60D:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3F633_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
CODE_C3F612:
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; REP #$30 : LDA $1DC5 (odd)
	STW	d0, (W+$00B6).w
	LDW	(W+$1DC8).w, d0			; LDA $1DC8
	STW	d0, (W+$00B8).w			; SEP #$20
	move.b	(W+$0BBF).w, d0
	move.b	d0, $09(a5)
	move.b	(W+$0C2E).w, d0
	bne.s	CODE_C3F632
	move.b	#$5E, d0
	jsr	CODE_C03205
CODE_C3F632:
	rts

DATA_C3F633_68k:
	dc.l	CODE_C3F647
	dc.l	CODE_C3F69B
	dc.l	CODE_C3F73B
	dc.l	CODE_C3F763
	dc.l	CODE_C3F7EE
	dc.l	CODE_C3F7CF
	dc.l	CODE_C3F73B
	dc.l	CODE_C3F827
	dc.l	CODE_C3F83E
	dc.l	CODE_C3F84D

CODE_C3F647:
	move.l	a5, d0				; REP #$30 : TDC
	subi.w	#$8000, d0
	STW	d0, (W+$0000).w			; STA $0000
	move.w	#$1E60, d1			; LDX #$1E60
	lea	(W).w, a0
CODE_C3F650:
	moveq	#0, d0
	move.b	$0A(a0,d1.w), d0		; LDA $000A,x : AND #$00FF
	cmpi.w	#$0020, d0			; CMP #$0020 : BNE
	bne.s	CODE_C3F66E
	moveq	#0, d0
	move.b	(a0,d1.w), d0			; LDA $0000,x : AND #$00FF : BEQ
	beq.s	CODE_C3F66E
	LDW	(W+$0000).w, d3			; CPX $0000 : BEQ
	cmp.w	d3, d1
	beq.s	CODE_C3F66E
	jsr	CODE_C108DE
	addq.l	#4, sp				; PLA (A16: drop JSR return addr to CODE_C3F60D)
	rts

CODE_C3F66E:
	addi.w	#$0010, d1			; TXA : CLC : ADC #$0010 : TAX
	cmpi.w	#$1F60, d1			; CPX #$1F60 : BCC
	blo.s	CODE_C3F650
	clr.b	$02(a5)				; STZ $02 (A16)
	clr.b	$03(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$80, d0
	move.b	d0, $00(a5)
	move.b	#$04, d0
	andi.b	#$FB, (W+$00BA).w		; TRB $00BA
	andi.b	#$FB, (W+$00C1).w		; TRB $00C1
	andi.b	#$FB, (W+$00BB).w		; TRB $00BB
	andi.b	#$FB, (W+$00C2).w		; TRB $00C2
	addq.b	#2, $01(a5)			; INC $01 : INC $01
	move.b	#$08, d0
	; STA $2109 (!REGISTER_BG3AddressAndSize): skipped on Genesis (see unit222.notes.md)
	jmp	CODE_C3DDBD

CODE_C3F69B:
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; REP #$20 : LDA $1DC5 (odd)
	cmpi.w	#$1200, d0			; CMP #$1200 : BNE
	bne.s	CODE_C3F6C7
	LDW	(W+$1DC8).w, d0			; LDA $1DC8
	cmpi.w	#$0400, d0			; CMP #$0400 : SEP #$20 : BCS
	bhs.s	CODE_C3F6C7
	clr.b	$06(a5)
	move.b	(W+$0BE9).w, d0
	bne.s	CODE_C3F6B9
	jmp	CODE_C3F74E

CODE_C3F6B9:
	cmpi.b	#$02, d0
	bne.s	CODE_C3F6C1
CODE_C3F6BD:
	move.b	#$0C, d0
	bra.s	CODE_C3F706

CODE_C3F6C1:
	move.b	#$10, d0
	move.b	d0, $01(a5)
	bra.s	CODE_C3F71C

CODE_C3F6C7:
	moveq	#0, d1				; SEP #$20 : LDX #$00
	move.b	(W+$0BE8).w, d0
	beq.s	CODE_C3F71C
	clr.b	(W+$00BE).w			; STZ $00BE (x3 in original)
	cmpi.b	#$03, d0			; CMP #$03 : BCS
	bhs.s	CODE_C3F71C
	subq.b	#1, d0				; DEC : BEQ
	beq.s	CODE_C3F6FB
	move.b	#$66, d0
	jsr	CODE_C03205
	move.b	#$5E, d0
	jsr	CODE_C03205
	move.b	#$1F, d0
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
	move.b	d0, $06(a5)
	moveq	#$08, d1			; LDX #$08
CODE_C3F6FB:
	move.b	d1, $04(a5)
	move.b	#$04, d0
	moveq	#0, d1
	move.b	(W+$0BE9).w, d1			; LDX $0BE9 : BNE
	bne.s	CODE_C3F706
	addq.b	#2, d0				; INC : INC
CODE_C3F706:
	move.b	d0, $01(a5)
	move.b	#$13, d0
	move.b	d0, (W+$00BA).w
	move.b	#$04, d0
	move.b	d0, (W+$00BB).w
	move.b	#$02, d0
	move.b	d0, (W+$00BC).w
	move.b	#$33, d0
	move.b	d0, (W+$00BD).w
CODE_C3F71C:
	move.b	$03(a5), d0
	beq.s	CODE_C3F73A
	move.b	$05(a5), d0
	cmpi.b	#$6A, d0
	bne.s	CODE_C3F737
	move.b	(W+$0BBF).w, d0
	move.b	$09(a5), d3
	eor.b	d3, d0
	beq.s	CODE_C3F737
	and.b	d3, d0
	beq.s	CODE_C3F737
	move.b	#$67, d0
	jsr	CODE_C03205
CODE_C3F737:
	jmp	CODE_C3EFD6

CODE_C3F73A:
	rts

CODE_C3F88C:
	andi.w	#$001F, d0			; REP #$30 : AND #$001F
	STW	d0, (W+$0000).w			; STA $0000
	moveq	#0, d1				; LDX #$0000
	moveq	#0, d2				; TXY
	lea	(DATA_80DF1C).l, a0
	lea	(W+$0322).w, a1
CODE_C3F898:
	moveq	#0, d0
	move.b	(a0,d1.w), d0			; LDA DATA_80DF1C,x : AND #$001F
	andi.w	#$001F, d0
	LDW	(W+$0000).w, d3			; SEC : SBC $0000 : BPL
	sub.w	d3, d0
	bpl.s	CODE_C3F8A7
	moveq	#0, d0
CODE_C3F8A7:
	STW	d0, (W+$0002).w			; STA $0002
	moveq	#0, d0
	move.b	1(a0,d1.w), d0			; LDA DATA_80DF1C+1,x : AND #$001F
	andi.w	#$001F, d0
	LDW	(W+$0000).w, d3			; SEC : SBC $0000 : BPL
	sub.w	d3, d0
	bpl.s	CODE_C3F8B9
	moveq	#0, d0
CODE_C3F8B9:
	lsl.w	#5, d0				; XBA : LSR x3
	LDW	(W+$0002).w, d3			; TSB $0002
	or.w	d0, d3
	STW	d3, (W+$0002).w
	moveq	#0, d0
	move.b	2(a0,d1.w), d0			; LDA DATA_80DF1C+2,x : AND #$001F
	andi.w	#$001F, d0
	LDW	(W+$0000).w, d3			; SEC : SBC $0000 : BPL
	sub.w	d3, d0
	bpl.s	CODE_C3F8CF
	moveq	#0, d0
CODE_C3F8CF:
	lsl.w	#8, d0				; XBA : ASL x2
	lsl.w	#2, d0
	LDW	(W+$0002).w, d3			; TSB $0002
	or.w	d0, d3
	STW	d3, (W+$0002).w
	move.w	d3, d0				; LDA $0002 : STA $0322,y
	move.b	d0, (a1,d2.w)
	ror.w	#8, d0
	move.b	d0, 1(a1,d2.w)
	ror.w	#8, d0
	addq.w	#3, d1				; INX x3
	addq.w	#2, d2				; INY x2
	cmpi.w	#$0006, d2			; CPY #$0006 : BCC
	blo	CODE_C3F898
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	addq.b	#1, (W+$00C9).w
	rts

CODE_C3F8EB:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3F903_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C3EFD6
	LDWB	$07(a5), $08(a5), d1		; REP #$30 : LDX $07 (odd)
	lea	(W).w, a0
	move.b	1(a0,d1.w), d0			; LDA $0000,x : BNE
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	tst.w	d0
	bne.s	CODE_C3F900
	jsr	CODE_C108EF
CODE_C3F900:
	bra	CODE_C3F612

DATA_C3F903_68k:
	dc.l	CODE_C3F90F
	dc.l	CODE_C3F93C
	dc.l	CODE_C3F960
	dc.l	CODE_C3F987
	dc.l	CODE_C3F9A9
	dc.l	CODE_C3F9D0

CODE_C3F90F:
	addq.b	#2, $01(a5)			; INC $01 : INC $01
	move.b	#$13, d0
	move.b	d0, (W+$00BA).w
	clr.b	(W+$00BB).w
	clr.b	(W+$00BC).w
	clr.b	(W+$00BD).w
	move.b	#$08, d0
	; STA $2109 (!REGISTER_BG3AddressAndSize): skipped on Genesis (see unit222.notes.md)
	clr.b	(W+$0BE8).w
	clr.b	(W+$0BE9).w
	move.b	(DATA_80DD69).l, d0
	move.b	d0, $03(a5)
	move.b	#$04, d0
	move.b	d0, $02(a5)
	moveq	#$60, d2
	jsr	CODE_C03A3A
	rts

CODE_C3F93C:
	move.b	(W+$0BE8).w, d0
	beq.s	CODE_C3F95F
	addq.b	#2, $01(a5)			; INC $01 : INC $01
	addq.b	#1, (W+$0BE9).w
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80DF24).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $05(a5)
	move.b	#$02, d0
	move.b	d0, $04(a5)
	move.b	#$67, d0
	jsr	CODE_C03205
	move.b	#$05, d0
	move.b	d0, $06(a5)
	bra	CODE_C3F88C

CODE_C3F95F:
	rts

CODE_C3F960:
	moveq	#0, d2
	move.b	$05(a5), d2			; LDY $05
	addq.b	#2, $05(a5)			; INC $05 : INC $05
	jsr	CODE_C03A3A
	subq.b	#1, $04(a5)
	bne.s	CODE_C3F986
	addq.b	#2, $01(a5)			; INC $01 : INC $01
	move.b	#$13, d0
	move.b	d0, (W+$00BA).w
	move.b	#$04, d0
	move.b	d0, (W+$00BB).w
	move.b	#$02, d0
	move.b	d0, (W+$00BC).w
	move.b	#$73, d0
	move.b	d0, (W+$00BD).w
CODE_C3F986:
	rts

CODE_C3F987:
	subq.b	#1, $06(a5)
	move.b	$06(a5), d0
	bne.s	CODE_C3F9A6
	addq.b	#2, $01(a5)			; INC $01 : INC $01
	clr.b	(W+$0BE9).w
	move.b	#$17, d0
	move.b	d0, (W+$00BA).w
	clr.b	(W+$00BB).w
	clr.b	(W+$00BC).w
	move.b	#$A3, d0
	move.b	d0, (W+$00BD).w
	move.b	#$00, d0
CODE_C3F9A6:
	bra	CODE_C3F88C

CODE_C3F9A9:
	move.b	(W+$0BE8).w, d0
	bne.s	CODE_C3F9CF
	addq.b	#2, $01(a5)			; INC $01 : INC $01
	move.b	#$5E, d0
	jsr	CODE_C03205
	addq.b	#1, (W+$0BE9).w
	move.b	#$13, d0
	move.b	d0, (W+$00BA).w
	move.b	#$04, d0
	move.b	d0, (W+$00BB).w
	move.b	#$02, d0
	move.b	d0, (W+$00BC).w
	move.b	#$73, d0
	move.b	d0, (W+$00BD).w
CODE_C3F9CF:
	rts
