; ---------------------------------------------------------------------------
; unit780: Bank $C3 upper routines (CODE_C3BEEC..CODE_C3C16D).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C3BEEC:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3BEF1_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3BEF1_68k:
	dc.l	CODE_C3BEF5
	dc.l	CODE_C3BF09

CODE_C3BEF5:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	$14(a5), d0
	andi.b	#$F1, d0
	ori.b	#$0C, d0
	move.b	d0, $14(a5)
	move.b	#$04, d0
	move.b	d0, $1F(a5)
CODE_C3BF09:
	move.b	$02(a5), d0
	bne.s	CODE_C3BF1A
	subq.b	#1, $1F(a5)
	bne.s	CODE_C3BF19
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$08, d0
	move.b	d0, $1F(a5)
CODE_C3BF19:
	rts

CODE_C3BF1A:
	subq.b	#1, $1F(a5)
	bne.s	CODE_C3BF23
	jsr	CODE_C108EF
	rts

CODE_C3BF23:
	LDWB	$0C(a5), $0D(a5), d1		; REP #$10 : LDX $0C
	lea	(W).w, a0
	move.b	$13(a0,d1.w), d0		; LDA $0013,x
	move.b	d0, $13(a5)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C03C9E
	rts

CODE_C3BF33:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3BF38_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3BF38_68k:
	dc.l	CODE_C3BF3C
	dc.l	CODE_C3BF56

CODE_C3BF3C:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D61).l, d0		; LDA.l $7EFD61
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E61).l, d0		; LDA.l $7EFE61
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$61, d0
	move.b	d0, $12(a5)
CODE_C3BF56:
	move.b	#$E3, d0
	moveq	#$10, d1
	jsr	CODE_C008F4
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3BF63_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3BF63_68k:
	dc.l	CODE_C3BF69
	dc.l	CODE_C3BF79
	dc.l	CODE_C3BF91

CODE_C3BF69:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	clr.b	$1F(a5)
	move.b	#$10, d0
	move.b	d0, $0C(a5)
CODE_C3BF79:
	subq.b	#1, $0C(a5)
	bne.s	CODE_C3BF87
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	#$0E, d0
	jsr	CODE_C03C3C
CODE_C3BF87:
	jsr	CODE_C3C1C0
	bcs.s	CODE_C3BF90
	jsr	CODE_C03C9E
CODE_C3BF90:
	rts

CODE_C3BF91:
	jsr	CODE_C3C1C0
	bcs.s	CODE_C3BF9A
	jsr	CODE_C03C9E
CODE_C3BF9A:
	rts

CODE_C3BF9B:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3BFA0_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3BFA0_68k:
	dc.l	CODE_C3BFA4
	dc.l	CODE_C3BFEC

CODE_C3BFA4:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D61).l, d0		; LDA.l $7EFD61
	move.b	d0, $15(a5)
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, (W+$0000).w
	move.b	(WRAM7E+$7E61).l, d0		; LDA.l $7EFE61
	andi.b	#$B1, d0
	ori.b	#$28, d0
	or.b	(W+$0000).w, d0
	move.b	d0, $14(a5)
	move.b	#$61, d0
	move.b	d0, $12(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
	move.w	#$000C, d0			; BIT $14 : REP #$21 : LDA #$000C : BVC
	btst	#6, $14(a5)
	beq.s	CODE_C3BFDC
	move.w	#$FFF4, d0
CODE_C3BFDC:
	LDWB	(W+$0C05).w, (W+$0C06).w, d3	; ADC $0C05 (C=0 from REP #$21)
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
	LDW	(W+$0C08).w, d0
	STWB	d0, $08(a5), $09(a5)
	move.b	#$08, d0			; SEP #$20
	move.b	d0, $0C(a5)
CODE_C3BFEC:
	subq.b	#1, $0C(a5)
	bne.s	CODE_C3BFF5
	jsr	CODE_C108EF
	rts

CODE_C3BFF5:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C3BFFE:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3C003_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3C003_68k:
	dc.l	CODE_C3C007
	dc.l	CODE_C3C067

CODE_C3C007:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D61).l, d0		; LDA.l $7EFD61
	move.b	d0, $15(a5)
	jsr	CODE_C1023D
	andi.b	#$03, d0
	lsl.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80D0AC).l, a0		; BIT $14 : REP #$20 : LDA DATA_80D0AC,x
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	btst	#6, $14(a5)			; BVC CODE_C3C02A
	beq.s	CODE_C3C02A
	neg.w	d0				; EOR #$FFFF : INC
CODE_C3C02A:
	STWB	d0, $18(a5), $19(a5)
	lea	(DATA_80D0B4).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STWB	d0, $1A(a5), $1B(a5)
	LDWB	(W+$0C05).w, (W+$0C06).w, d0
	STWB	d0, $05(a5), $06(a5)
	LDW	(W+$0C08).w, d0
	STWB	d0, $08(a5), $09(a5)
	move.b	#$40, d0			; SEP #$20
	move.b	d0, $1C(a5)
	jsr	CODE_C1023D
	andi.b	#$C0, d0
	move.b	d0, (W+$0000).w
	move.b	(WRAM7E+$7E61).l, d0		; LDA.l $7EFE61
	andi.b	#$F1, d0
	ori.b	#$22, d0
	or.b	(W+$0000).w, d0
	move.b	d0, $14(a5)
	move.b	#$61, d0
	move.b	d0, $12(a5)
	jsr	CODE_C1023D
	andi.b	#$01, d0
	ori.b	#$06, d0
	jsr	CODE_C03C3C
CODE_C3C067:
	jsr	CODE_C100F0
	bcc.s	CODE_C3C072
	jsr	CODE_C108EF
	rts

CODE_C3C072:
	jsr	CODE_C102A9
	jsr	CODE_C03C9E
	rts

CODE_C3C07B:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3C080_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3C080_68k:
	dc.l	CODE_C3C084
	dc.l	CODE_C3C0DD

CODE_C3C084:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D61).l, d0		; LDA.l $7EFD61
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E61).l, d0		; LDA.l $7EFE61
	andi.b	#$F1, d0
	ori.b	#$28, d0
	move.b	d0, $14(a5)
	move.b	#$61, d0
	move.b	d0, $12(a5)
	move.b	#$0F, d0
	jsr	CODE_C03C3C
	jsr	CODE_C1023D
	andi.b	#$1F, d0
	move.b	d0, (W+$0000).w
	jsr	CODE_C1023D
	andi.b	#$1F, d0
	move.b	d0, (W+$0002).w
	moveq	#0, d0				; REP #$21 : LDA $0000 : AND #$00FF
	move.b	(W+$0000).w, d0
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; ADC $05 (C=0)
	subi.w	#$0010, d0			; SEC : SBC #$0010
	STWB	d0, $05(a5), $06(a5)
	moveq	#0, d0				; CLC : LDA $0002 : AND #$00FF
	move.b	(W+$0002).w, d0
	LDWB	$08(a5), $09(a5), d3
	add.w	d3, d0				; ADC $08
	subi.w	#$0010, d0			; SEC : SBC #$0010
	STWB	d0, $08(a5), $09(a5)
	move.b	#$04, d0			; SEP #$20
	move.b	d0, $0C(a5)
CODE_C3C0DD:
	subq.b	#1, $0C(a5)
	bne.s	CODE_C3C0E6
	jsr	CODE_C108EF
	rts

CODE_C3C0E6:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C3C0EF:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3C0F4_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3C0F4_68k:
	dc.l	CODE_C3C0F8
	dc.l	CODE_C3C164

CODE_C3C0F8:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D61).l, d0		; LDA.l $7EFD61
	move.b	d0, $15(a5)
	ori.b	#$26, d0
	move.b	d0, $14(a5)
	jsr	CODE_C1023D
	andi.b	#$40, d0
	or.b	d0, $14(a5)			; TSB $14
	move.b	#$09, d0
	move.b	d0, $12(a5)
	move.b	#$11, d0
	jsr	CODE_C03C3C
	jsr	CODE_C1023D
	andi.b	#$07, d0
	move.b	d0, (W+$0000).w
	jsr	CODE_C1023D
	andi.b	#$07, d0
	move.b	d0, (W+$0002).w
	move.w	#$0100, d0			; BIT $14 : REP #$21 : LDA #$0100 : BVS
	btst	#6, $14(a5)
	bne.s	CODE_C3C13A
	move.w	#$FF00, d0
CODE_C3C13A:
	STWB	d0, $18(a5), $19(a5)
	moveq	#0, d0				; LDA $0000 : AND #$00FF
	move.b	(W+$0000).w, d0
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; ADC $05 (C=0 from REP #$21)
	subi.w	#$0008, d0			; SEC : SBC #$0008
	STWB	d0, $05(a5), $06(a5)
	moveq	#0, d0				; CLC : LDA $0002 : AND #$00FF
	move.b	(W+$0002).w, d0
	LDWB	$08(a5), $09(a5), d3
	add.w	d3, d0				; ADC $08
	STWB	d0, $08(a5), $09(a5)
	move.w	#$0200, d0
	STWB	d0, $1A(a5), $1B(a5)
	move.b	#$30, d0			; SEP #$20
	move.b	d0, $1C(a5)
	move.b	#$10, d0
	move.b	d0, $0C(a5)
CODE_C3C164:
	subq.b	#1, $0C(a5)
	bne.s	CODE_C3C16D
	jsr	CODE_C108EF
	rts

CODE_C3C16D:
	jsr	CODE_C102A9
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts
