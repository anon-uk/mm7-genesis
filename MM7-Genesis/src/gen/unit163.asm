; ---------------------------------------------------------------------------
; unit163: Bass boss AI — cutscene/retreat states, helpers, and Treble/partner
; object main loop (CODE_C32D92..CODE_C330CD). DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C32D92:
	subq.b	#1, (W+$0BE8).w
	bne.s	CODE_C32DA2
	move.b	#$3C, (W+$0BE8).w
	move.b	#$10, $02(a5)
	clr.b	$32(a5)
CODE_C32DA2:
	bra.s	CODE_C32DB2

CODE_C32DA4:
	clr.b	(W+$000A).w
	clr.b	(W+$000B).w
	move.b	(W+$00F2).w, d0			; LDA $00F2 : ASL : TAX
	add.b	d0, d0
	moveq	#0, d1
	move.b	d0, d1
	move.w	d1, d3				; JSR (DATA_C32DCE,x)
	add.w	d3, d3
	lea	DATA_C32DCE_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
CODE_C32DB2:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$09, d0
	moveq	#0, d1
	move.b	(W+$0BEE).w, d1
	cmpi.b	#$01, d1
	bne.s	CODE_C32DBF
	move.b	#$06, d0
CODE_C32DBF:
	moveq	#0, d1
	move.b	(W+$00F2).w, d1
	cmpi.b	#$01, d1
	beq.s	CODE_C32DCA
	cmpi.b	#$05, d1
	bne.s	CODE_C32DCB
CODE_C32DCA:
	subq.b	#1, d0				; DEC
CODE_C32DCB:
	bra.w	CODE_C32F21

DATA_C32DCE_68k:
	dc.l	CODE_C32DE6
	dc.l	CODE_C32E15
	dc.l	CODE_C32DE2
	dc.l	CODE_C32E15
	dc.l	CODE_C32DDC
	dc.l	CODE_C32E15
	dc.l	CODE_C32E16

CODE_C32DDC:
	jsr	CODE_C3096A
	bra.s	CODE_C32DE6

CODE_C32DE2:
	jsr	CODE_C30971
CODE_C32DE6:
	jsr	CODE_C1083B			; returns X16 in d1, Z=1 if slot found
	bne.s	CODE_C32E15
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$1A, $0A(a0,d1.w)
	clr.b	$01(a0,d1.w)
	move.b	#$48, d0
	LDWB	(W+$0C05).w, (W+$0C06).w, d2	; LDY $0C05 (odd 16-bit LE)
	cmpi.w	#$1280, d2			; CPY #$1280 / BCC
	blo.s	CODE_C32E03
	move.b	#$CC, d0
CODE_C32E03:
	move.b	d0, $0B(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	moveq	#0, d1
	move.b	$33(a5), d1
	lea	(DATA_80B2F8).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$00F1).w
	addq.b	#1, $33(a5)
	addq.b	#1, (W+$00F2).w
CODE_C32E15:
	rts

CODE_C32E16:
	subq.b	#1, (W+$0BE8).w
	bne.s	CODE_C32E25
	move.b	#$12, $02(a5)
	move.b	#$3F, d0
	jsr	CODE_C031DA
CODE_C32E25:
	rts

CODE_C32E26:
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C32E44
	tst.b	$17(a5)				; BIT $17 / BPL
	bpl.s	CODE_C32E44
	clr.b	$1A(a5)
	move.b	#$08, $1B(a5)
	addq.b	#2, $02(a5)			; INC $02 : INC $02
	move.b	$0B(a5), d0
	bne.s	CODE_C32E44
	move.b	#$02, (W+$0BEF).w
CODE_C32E44:
	move.b	#$0F, d0
	bra.w	CODE_C32F21

CODE_C32E49:
	jsr	CODE_C10270
	move.b	$0E(a5), d0
	bne.s	CODE_C32E65
	move.b	$0B(a5), d0
	cmpi.b	#$01, d0
	bne.s	CODE_C32E5A
	addq.b	#1, (W+$00F2).w
CODE_C32E5A:
	jsr	CODE_C108EF
	jsr	CODE_C01739
	addq.l	#4, sp				; PLA : PLA (drop JSR return addr)
	rts					; RTL

CODE_C32E65:
	move.b	#$0D, d0
	bra.w	CODE_C32F21

CODE_C32F21:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	cmp.b	$34(a5), d0
	beq.s	CODE_C32F2D
	move.b	d0, $34(a5)
	jsr	CODE_C03C3C
CODE_C32F2D:
	rts

CODE_C32F2E:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	moveq	#0, d1
	move.b	$34(a5), d1
	cmpi.b	#$03, d1
	bne.s	CODE_C32F21
	move.b	#$03, d0
	move.b	$16(a5), d1
	subq.b	#1, d1				; DEX
	bne.s	CODE_C32F21
	tst.b	$17(a5)				; BIT $17 / BPL
	bpl.s	CODE_C32F21
	move.b	#$2A, d0
	bra.s	CODE_C32F21

CODE_C32F45:
	LDW	(W+$1DC8).w, d0			; REP #$31 (C=0) : LDA $1DC8
	subi.w	#$0042, d0			; SBC #$0041 with C=0 => -$0042
	STW	d0, $08(a5)
	rts

CODE_C32F7B:
	tst.b	$1B(a5)				; PHP : REP #$20 : BIT $1A / BPL
	bpl.s	CODE_C32F8B
	move.w	#$FA00, d0
	LDW	$1A(a5), d3
	cmp.w	d3, d0				; CMP $1A / BCC
	blo.s	CODE_C32F8B
	STW	d0, $1A(a5)
CODE_C32F8B:
	rts

CODE_C32F8D:
	move.w	#$0CC0, d1			; PHP : REP #$30 : LDX #$0CC0
CODE_C32F93:
	lea	(W).w, a0
	move.b	(a0,d1.w), d0			; LDA $0000,x : AND #$00FF
	andi.w	#$00FF, d0
	beq.s	CODE_C32FC8
	move.b	$2F(a0,d1.w), d0		; LDA $002F,x : AND #$00FF
	andi.w	#$00FF, d0
	bne.s	CODE_C32FC8
	LDWB	$05(a5), $06(a5), d0		; LDA $05 : SEC : SBC $0005,x
	LDWB	$05(a0,d1.w), $06(a0,d1.w), d3
	sub.w	d3, d0
	bpl.s	CODE_C32FAF
	neg.w	d0				; EOR #$FFFF : INC
CODE_C32FAF:
	cmpi.w	#$0040, d0			; CMP #$0040 / BCS
	bhs.s	CODE_C32FC8
	LDW	$08(a5), d0			; LDA $08 : SEC : SBC $0008,x
	LDW	$08(a0,d1.w), d3
	sub.w	d3, d0
	bpl.s	CODE_C32FC0
	neg.w	d0
CODE_C32FC0:
	cmpi.w	#$001C, d0			; CMP #$001C / BCS
	bhs.s	CODE_C32FC8
	andi.w	#$00FF, d1			; PLP (restores X8)
	andi.w	#$00FF, d2
	ori	#$11, ccr			; SEC
	rts

CODE_C32FC8:
	move.w	d1, d0				; TXA : CLC : ADC #$0040 : TAX
	addi.w	#$0040, d0
	move.w	d0, d1
	cmpi.w	#$0EC0, d1			; CPX #$0EC0 / BCC
	blo.s	CODE_C32F93
	andi.w	#$00FF, d1			; PLP (restores X8)
	andi.w	#$00FF, d2
	andi	#$EE, ccr			; CLC
	rts

CODE_C32FD6:
	move.b	$17(a5), d0
	andi.b	#$10, d0
	bne.s	CODE_C32FF8
	subq.b	#1, (W+$0BE9).w
	bne.s	CODE_C32FF8
	jsr	CODE_C1023D
	andi.b	#$3F, d0
	addi.b	#$10, d0
	move.b	d0, (W+$0BE9).w
	move.b	#$10, d0
	moveq	#0, d1
	move.b	$29(a5), d1
	beq.s	CODE_C32FF5
	move.b	#$04, d0
CODE_C32FF5:
	bra.w	CODE_C32F21

CODE_C32FF8:
	move.b	$17(a5), d0
	andi.b	#$10, d0
	beq.w	CODE_C3305F
	btst	#6, $17(a5)			; BIT $17 / BVC
	beq.w	CODE_C3305F
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.w	CODE_C3305F
	move.b	#$18, (W+$0000).w
	clr.b	(W+$0001).w
	move.b	#$F5, (W+$0002).w
	move.b	#$FF, (W+$0003).w
	move.b	$29(a5), d0
	beq.s	CODE_C33023
	clr.b	(W+$0002).w
	clr.b	(W+$0003).w
CODE_C33023:
	jsr	CODE_C108C5			; returns X16 in d1, Z=1 if slot found
	bne.s	CODE_C3305F
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$0A, $0A(a0,d1.w)
	move.b	(W+$0BEA).w, $0B(a0,d1.w)
	clr.b	$01(a0,d1.w)
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, $14(a0,d1.w)
	LDW	(W+$0000).w, d0			; REP #$30 : LDA $0000
	btst	#6, $14(a5)			; BIT $13 (16-bit: V = bit 6 of $14) / BVS
	bne.s	CODE_C3304E
	neg.w	d0				; EOR #$FFFF : INC
CODE_C3304E:
	LDWB	$05(a5), $06(a5), d3		; CLC : ADC $05
	add.w	d3, d0
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)	; STA $0005,x
	LDW	$08(a5), d0			; LDA $08 : CLC : ADC $0002
	LDW	(W+$0002).w, d3
	add.w	d3, d0
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)	; STA $0008,x
CODE_C3305F:
	andi.w	#$00FF, d1			; SEP #$30 (also clears X16 if C108C5 failed)
	andi.w	#$00FF, d2
	rts

CODE_C33064:
	jsr	CODE_C1083B			; PHP : JSL CODE_C1083B (returns X16)
	bne.s	CODE_C3307C
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$15, $0A(a0,d1.w)
	clr.b	$01(a0,d1.w)
	move.w	a5, d0				; REP #$20 : TDC
	subi.w	#$8000, d0
	STWB	d0, $18(a0,d1.w), $19(a0,d1.w)	; STA $0018,x
CODE_C3307C:
	andi.w	#$00FF, d1			; PLP (restores X8)
	andi.w	#$00FF, d2
	rts

DATA_C330CE_68k:
	dc.l	CODE_C330DE
	dc.l	CODE_C3314D
	dc.l	CODE_C3316F
	dc.l	CODE_C33205
	dc.l	CODE_C33254
	dc.l	CODE_C33284
	dc.l	CODE_C332AC
	dc.l	CODE_C332E5

CODE_C3307E:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01 : JSR (DATA_C330CE,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C330CE_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	moveq	#0, d0				; REP #$20 : LDA $29 : AND #$00FF
	move.b	$29(a5), d0
	addi.w	#$B300, d0			; CLC : ADC #DATA_80B300
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd 16-bit LE)
	jsr	CODE_C30450			; SEP #$20 : JSL CODE_C30450
	beq.s	CODE_C330AC
	bcs.s	CODE_C330AC
	bpl.s	CODE_C330A6
	bra.s	CODE_C330AC

CODE_C330A6:
	move.b	#$0E, d0			; LDA #$0E / TRB $14
	andi.b	#$F1, $14(a5)
	bra.s	CODE_C330B0

CODE_C330AC:
	move.b	$35(a5), d0			; LDA $35 / TSB $14
	or.b	d0, $14(a5)
CODE_C330B0:
	jsr	CODE_C3054F
	move.b	$34(a5), d0
	cmpi.b	#$05, d0
	bne.s	CODE_C330C9
	LDW	$08(a5), d0			; REP #$20 : LDA $08 : SEC : SBC $1DC8
	LDW	(W+$1DC8).w, d3
	sub.w	d3, d0
	bmi.s	CODE_C330CD
	cmpi.w	#$0080, d0			; CMP #$0080 / BCC
	blo.s	CODE_C330CD
CODE_C330C9:
	jsr	CODE_C10301
CODE_C330CD:
	rts
