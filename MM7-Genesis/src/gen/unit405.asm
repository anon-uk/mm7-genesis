; ---------------------------------------------------------------------------
; unit405: bank $C0 -- BG column streaming (CODE_C0297E), music-slot helpers
; (CODE_C03103), menu state machines (CODE_C03403, C034CC, C034F6, C0374B),
; SRAM7F tilemap fill (CODE_C03902).
; D = current object (a5) unless noted, DB=$80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C0297E: scroll-edge tile column/row requests (A16) ----------------
CODE_C0297E:
	LDWB	$1F(a5), $20(a5), d0
	lsr.w	#1, d0
	andi.w	#$FFF0, d0
	STW	d0, (W+$0000).w
	LDWB	$05(a5), $06(a5), d0
	lsr.w	#1, d0
	andi.w	#$FFF0, d0
	LDW	(W+$0000).w, d3
	cmp.w	d3, d0
	beq	CODE_C029DB
	LDWB	$05(a5), $06(a5), d0
	lsr.w	#1, d0
	andi.w	#$FFF0, d0
	STW	d0, (W+$0000).w
	LDW	$08(a5), d0
	andi.w	#$FFF0, d0
	STW	d0, (W+$0002).w
	move.w	#$000A, d0
	STW	d0, (W+$0004).w
	jsr	CODE_C02A38
	LDWB	$1F(a5), $20(a5), d0
	andi.w	#$FFF0, d0
	STW	d0, (W+$0000).w
	LDWB	$05(a5), $06(a5), d0
	andi.w	#$FFF0, d0
	LDW	(W+$0000).w, d3
	cmp.w	d3, d0
	beq	CODE_C029DB
	LDWB	$05(a5), $06(a5), d0
	andi.w	#$FFF0, d0
	STW	d0, (W+$0000).w
	LDW	$08(a5), d0
	andi.w	#$FFF0, d0
	addi.w	#$00A0, d0			; CLC : ADC
	STW	d0, (W+$0002).w
	move.w	#$0005, d0
	STW	d0, (W+$0004).w
	jsr	CODE_C02A38
CODE_C029DB:
	rts

; -- CODE_C03103: run music/sfx list from DATA_8092EF -----------------------
CODE_C03103:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	moveq	#0, d2
	move.b	(W+$0B73).w, d2			; LDY $0B73
	lea	(DATA_8092EF).l, a0
	move.b	(a0,d2.w), d0
	moveq	#0, d2
	move.b	d0, d2				; TAY
CODE_C0310D:
	lea	(DATA_8092EF).l, a0
	move.b	(a0,d2.w), d0
	cmpi.b	#$FF, d0
	beq	CODE_C0311E
	move.w	d2, -(sp)			; PHY
	move.w	#$00F9, d2			; LDY #$F9
	jsr	CODE_C03015
	move.w	(sp)+, d2			; PLY
	addq.b	#1, d2				; INY
	bra	CODE_C0310D
CODE_C0311E:
	rts

; -- CODE_C03120: (A16 entry) D=0, Y -> $04, then CODE_C03130 ---------------
CODE_C03120:
	move.l	a5, -(sp)			; PHD
	lea	(W).w, a5			; PEA $0000 : PLD
	move.b	d2, (W+$0004).w			; STY.b $04
	jsr	CODE_C03130
	movea.l	(sp)+, a5			; PLD
	rts

CODE_C03130:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	moveq	#0, d2
	move.b	d0, d2				; TAY
	lea	(DATA_809221-$10).l, a0
	move.b	(a0,d2.w), d0
	moveq	#0, d2
	move.b	d0, d2				; TAY
	lea	(DATA_809231-$10).l, a0
	move.b	(a0,d2.w), d0
	beq	CODE_C0314C
	move.b	d0, -(sp)			; PHA
	jsr	CODE_C030F1
	move.b	(sp)+, d0			; PLA
CODE_C03141:
	move.b	d0, (WRAM7E+$7FFD).l		; STA.l $7EFFFD
	moveq	#0, d2
	move.b	(W+$0004).w, d2			; LDY $04
	move.b	#$F5, d0
	jmp	CODE_C031C7

CODE_C0314C:
	move.b	d1, d0				; TXA
	cmp.b	(WRAM7E+$7FFD).l, d0
	bne	CODE_C03141
	moveq	#0, d2
	move.b	(W+$0004).w, d2			; LDY $04
	move.b	#$F5, d0
	jmp	CODE_C031C7

CODE_C0319F:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$FF, d0
	jmp	CODE_C031C7

CODE_C031A5:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$FE, d0
	jmp	CODE_C031C7

; -- CODE_C03403: state dispatch (D = object) -------------------------------
CODE_C03403:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C03408_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C03408_68k:
	dc.l	CODE_C03410
	dc.l	CODE_C0342D
	dc.l	CODE_C03461
	dc.l	CODE_C03478

CODE_C03410:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$49, d0
	move.b	d0, $33(a5)
	move.w	#$0023, d2			; LDY #$23
	jsr	CODE_C0076F
	jsr	CODE_C034A5
	lea	(W).w, a5			; PEA $0000 : PLD
	jsr	CODE_C0397E
	lea	(W+$1DC0).w, a5			; PEA $1DC0 : PLD
	rts

CODE_C0342D:
	subq.b	#1, $33(a5)
	bne	CODE_C0345E
	move.w	#$0023, d2			; LDY #$23
	jsr	CODE_C00791
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	(W+$00BE).w
	clr.b	(W+$00BF).w
	clr.b	(W+$00C0).w
	clr.b	(W+$00BC).w
	move.b	#$03, d0
	move.b	d0, (W+$00BD).w
	move.b	#$13, d0
	move.b	d0, (W+$00BA).w
	clr.b	(W+$00BB).w
	move.b	#$0F, d0
	move.b	d0, $33(a5)
	move.b	#$40, d0
	jsr	CODE_C03205
CODE_C0345E:
	jmp	CODE_C034A5

CODE_C03461:
	moveq	#0, d1
	move.b	$33(a5), d1			; LDX $33
	lea	(DATA_80930E).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
	subq.b	#1, $33(a5)
	bpl	CODE_C03477
	move.b	#$06, d0
	move.b	d0, $02(a5)
CODE_C03477:
	rts

CODE_C03478:
	move.b	(W+$00BE).w, d0
	subq.b	#1, d0
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
	bne	CODE_C034A4
	move.b	#$06, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	addq.b	#1, (W+$0B7B).w
	move.b	#$02, d0
	move.b	d0, (W+$00BC).w
	move.b	#$7F, d0
	move.b	d0, (W+$00BD).w
	move.b	#$17, d0
	move.b	d0, (W+$00BA).w
	move.b	#$13, d0
	move.b	d0, (W+$00BB).w
CODE_C034A4:
	rts

CODE_C034A5:
	move.b	#$48, d0
	move.b	d0, (W+$098A).w
	move.b	d0, (W+$0990).w
	clr.b	(W+$0993).w
	move.b	#$4F, d0
	move.b	d0, (W+$098D).w
	moveq	#0, d0
	move.b	$33(a5), d0			; REP #$20 : LDA $33 : AND #$00FF
	STWB	d0, (W+$098B).w, (W+$098C).w	; odd address
	neg.w	d0				; EOR #$FFFF : INC
	STWB	d0, (W+$0991).w, (W+$0992).w	; odd address
	clr.w	(W+$098E).w			; STZ.w $098E (16-bit)
	rts

; -- CODE_C034CC ------------------------------------------------------------
CODE_C034CC:
	jsr	CODE_C03C17
	jsr	CODE_C0381C
	move.b	(W+$00A6).w, d0
	andi.b	#$50, d0
	beq	CODE_C034F1
	jsr	CODE_C0380E
	beq	CODE_C034F1
	move.b	d0, (W+$0B73).w
	move.b	#$0A, d0
	move.b	d0, $01(a5)
	move.w	#$0008, d2			; LDY #$08
	jsr	CODE_C031AB
	move.b	#$15, d0
	jsr	CODE_C03205
CODE_C034F1:
	jsr	CODE_C03C9E
	rts

; -- CODE_C034F6 ------------------------------------------------------------
CODE_C034F6:
	jsr	CODE_C03C17
	jsr	CODE_C0381C
	move.b	(W+$00A6).w, d0
	andi.b	#$50, d0
	beq	CODE_C03521
	jsr	CODE_C0380E
	bne	CODE_C0350F
	move.b	(W+$0B7C).w, d0
	addi.b	#$09, d0			; CLC : ADC #$09
CODE_C0350F:
	move.b	d0, (W+$0B73).w
	move.b	#$0A, d0
	move.b	d0, $01(a5)
	move.w	#$0008, d2			; LDY #$08
	jsr	CODE_C031AB
	move.b	#$15, d0
	jsr	CODE_C03205
CODE_C03521:
	jsr	CODE_C03C9E
	rts

; -- CODE_C0374B: state dispatch + object update ----------------------------
CODE_C0374B:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C03759_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.l	a5, -(sp)			; PHD
	jsr	CODE_C30740
	movea.l	(sp)+, a5			; PLD
	rts

DATA_C03759_68k:
	dc.l	CODE_C03761
	dc.l	CODE_C037C5
	dc.l	CODE_C037D6
	dc.l	CODE_C037F8

CODE_C03761:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$17, d0
	move.b	d0, (W+$00BA).w
	move.b	#$97, d0
	move.b	d0, $12(a5)
	move.b	#$02, d0
	move.b	d0, $0F(a5)
	clr.b	$15(a5)
	move.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	(W+$0B7C).w, d0
	subq.b	#1, d0				; DEC
	jsr	CODE_C03C3C
	jsr	CODE_C1083B
	bne	CODE_C03791
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$0E, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	clr.b	$0B(a0,d1.w)			; STZ $000B,x
CODE_C03791:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.w	#$0080, d0			; REP #$20
	STWB	d0, $05(a5), $06(a5)
	move.w	#$0070, d0
	STW	d0, $08(a5)
	move.w	#$0258, d0
	STW	d0, $34(a5)
	move.l	a5, -(sp)			; PHD
	jsr	CODE_C30740
	movea.l	(sp)+, a5			; PLD
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C03C9E
	jsr	CODE_C03D7B
	lea	(W).w, a5			; PEA $0000 : PLD
	move.b	#$31, d0
	jsr	CODE_C030B7
	jsr	CODE_C0397E
	lea	(W+$1DC0).w, a5			; PEA $1DC0 : PLD
	rts

CODE_C037C5:
	LDW	$34(a5), d3			; REP #$20 : DEC.b $34 (16-bit)
	subq.w	#1, d3
	STW	d3, $34(a5)
	tst.w	d3
	bne	CODE_C037D1
	move.b	#$04, d0
	move.b	d0, $02(a5)
CODE_C037D1:
	jsr	CODE_C03C9E
	rts

CODE_C037D6:
	move.b	(W+$00D1).w, d0
	andi.b	#$03, d0
	bne	CODE_C037E3
	move.b	#$10, d0
	jsr	CODE_C03205
CODE_C037E3:
	jsr	CODE_C03C17
	tst.b	$17(a5)
	bpl	CODE_C037F3
	move.b	#$06, d0
	move.b	d0, $02(a5)
	move.b	#$3C, d0
	move.b	d0, $34(a5)
CODE_C037F3:
	jsr	CODE_C03C9E
	rts

CODE_C037F8:
	subq.b	#1, $34(a5)
	bne	CODE_C03809
	lea	(W).w, a5			; PEA $0000 : PLD
	jsr	CODE_C039A0
	lea	(W+$1DC0).w, a5			; PEA $1DC0 : PLD
	addq.b	#1, $32(a5)
CODE_C03809:
	jsr	CODE_C03C9E
	rts

; -- CODE_C0380E: A = DATA_809324[$07*3+$04] ---------------------------------
CODE_C0380E:
	move.b	$07(a5), d0
	add.b	d0, d0				; ASL
	add.b	$07(a5), d0
	add.b	$04(a5), d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_809324).l, a0
	move.b	(a0,d1.w), d0
	rts

; -- CODE_C0381C: menu cursor movement (D-pad $A6) --------------------------
CODE_C0381C:
	move.b	$04(a5), d0
	move.b	d0, $1F(a5)
	move.b	$07(a5), d0
	move.b	d0, $21(a5)
	move.b	(W+$00A6).w, d0
	btst	#3, d0
	beq	CODE_C0382D
	subq.b	#1, $07(a5)
CODE_C0382D:
	btst	#2, d0
	beq	CODE_C03833
	addq.b	#1, $07(a5)
CODE_C03833:
	btst	#1, d0
	beq	CODE_C03839
	subq.b	#1, $04(a5)
CODE_C03839:
	btst	#0, d0
	beq	CODE_C0383F
	addq.b	#1, $04(a5)
CODE_C0383F:
	move.b	$04(a5), d0
	bpl	CODE_C03847
	move.b	#$00, d0
	bra	CODE_C0384D
CODE_C03847:
	cmpi.b	#$03, d0
	blo	CODE_C0384F			; BCC
	move.b	#$02, d0
CODE_C0384D:
	move.b	d0, $04(a5)
CODE_C0384F:
	move.b	$07(a5), d0
	bpl	CODE_C03857
	move.b	#$00, d0
	bra	CODE_C0385D
CODE_C03857:
	cmpi.b	#$03, d0
	blo	CODE_C0385F			; BCC
	move.b	#$02, d0
CODE_C0385D:
	move.b	d0, $07(a5)
CODE_C0385F:
	move.b	$04(a5), d0
	cmp.b	$1F(a5), d0
	bne	CODE_C0386B
	move.b	$07(a5), d0
	cmp.b	$21(a5), d0
	beq	CODE_C03871
CODE_C0386B:
	move.b	#$14, d0
	jsr	CODE_C03205
CODE_C03871:
	moveq	#0, d1
	move.b	$04(a5), d1			; LDX $04
	lea	(DATA_80931E).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $05(a5)
	moveq	#0, d1
	move.b	$07(a5), d1			; LDX $07
	lea	(DATA_809321).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $08(a5)
	rts

; -- CODE_C03902: fill SRAM7F tilemap rows with $200E (A16 X16) --------------
CODE_C03902:
	lea	(DATA_8093FF-$02).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0			; LDA DATA_8093FF-2,x
	STW	d0, $10(a5)
	clr.w	$14(a5)
	lea	(SRAM7F+$C000).l, a0		; PLB -> DB=$7F
CODE_C0390F:
	LDW	$10(a5), d0
	LDW	$14(a5), d3
	add.w	d3, d0
	move.w	d0, d1				; TAX
	move.w	#$0006, d2			; LDY
	move.w	#$200E, d0
CODE_C0391B:
	move.b	d0, (a0,d1.w)			; STA.w $7FC000,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	addq.w	#2, d1				; INX : INX
	subq.w	#1, d2				; DEY
	bne	CODE_C0391B
	LDW	$14(a5), d0
	addi.w	#$0040, d0
	STW	d0, $14(a5)
	cmpi.w	#$0180, d0
	blo	CODE_C0390F			; BCC
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts
