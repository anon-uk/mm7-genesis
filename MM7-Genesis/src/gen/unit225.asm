; ============================================================================
; unit225.asm — Wave 1 live-playtest follow-up stubs:
;   CODE_C06C06 (Password digit copy)
;   CODE_C287C1 (Freeze Man boss init)
;   CODE_C3BB53..CODE_C3BC21 (Burst Man stage water/bubble splash effect)
;   CODE_C27260 (Burst Man boss state timer)
; ============================================================================

; -- CODE_C06C06: Copy 16 password bytes $1E42..$1E51 -> $1DF2..$1E01 -------
CODE_C06C06:
	move.w	#$000F, d1			; LDX #$0F
	lea	(W+$1E42).w, a0
	lea	(W+$1DF2).w, a1
CODE_C06C08:
	move.b	(a0,d1.w), d0
	move.b	d0, (a1,d1.w)
	subq.b	#1, d1				; DEX
	bpl.s	CODE_C06C08
	andi.w	#$00FF, d1
	rts

; -- CODE_C287C1: Freeze Man boss init ---------------------------------------
CODE_C287C1:
	move.b	#$02, $01(a5)
	ori.b	#$80, $00(a5)			; TSB $00
	move.b	#$55, $12(a5)
	move.b	#$06, $0F(a5)
	move.b	#$40, $15(a5)
	; REP #$20
	move.w	#(DATA_81C8C5-SNESROM)&$FFFF, d0
	move.b	d0, $2C(a5)
	ror.w	#8, d0
	move.b	d0, $2D(a5)
	move.w	#(DATA_80B146-SNESROM)&$FFFF, d0
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	move.b	$06(a5), d0			; LDA $05 : AND #$FF00 : ADC #$01C0
	lsl.w	#8, d0
	addi.w	#$01C0, d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	move.b	(W+$1DFF).w, d0			; LDA $1DFE : ADC #$00B0
	lsl.w	#8, d0
	move.b	(W+$1DFE).w, d0
	addi.w	#$00B0, d0
	move.b	d0, $08(a5)
	ror.w	#8, d0
	move.b	d0, $09(a5)
	; SEP #$20
	move.b	#$2E, $14(a5)			; #$0E | #$20
	move.b	#$0E, $34(a5)
	move.b	#$1C, $2E(a5)
	move.b	#$03, $31(a5)
	move.b	#$09, d0
	jsr	CODE_C03C3C
	jsr	CODE_C03A99
	clr.b	$29(a5)
	clr.b	$35(a5)
	clr.b	$2F(a5)
	clr.b	$36(a5)
	clr.b	$3A(a5)
	rts

; -- CODE_C27260: Burst Man boss state timer ---------------------------------
CODE_C27260:
	subq.b	#1, $32(a5)			; DEC $32
	bne.s	CODE_C27268
	move.b	#$08, $01(a5)
CODE_C27268:
	jsr	CODE_C3054F
	rts

; -- CODE_C3BB53: Burst Man water/bubble splash effect -----------------------
CODE_C3BB53:
	moveq	#0, d1
	move.b	$0B(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3BB58_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3BB58_68k:
	dc.l	CODE_C3BB5C
	dc.l	CODE_C3BBA7

CODE_C3BB5C:
	tst.b	$01(a5)
	bne.s	CODE_C3BB85
	addq.b	#1, $01(a5)
	ori.b	#$80, $00(a5)
	move.b	(WRAM7E+$7D73).l, $15(a5)	; $7EFD73
	move.b	(WRAM7E+$7E73).l, d0		; $7EFE73
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$78, $12(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$0F, d0
	jsr	CODE_C031DA
	rts

CODE_C3BB85:
	; REP #$20
	move.b	(W+$0BE3).w, d0
	lsl.w	#8, d0
	move.b	(W+$0BE2).w, d0
	beq.s	CODE_C3BB99
	move.b	d0, $08(a5)
	ror.w	#8, d0
	move.b	d0, $09(a5)
	; SEP #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C3BB9E
	tst.b	$17(a5)
	bpl.s	CODE_C3BB9E
CODE_C3BB99:
	jsr	CODE_C108EF
	rts

CODE_C3BB9E:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C3BBA7:
	moveq	#0, d1
	move.b	$01(a5), d1
	bne.s	CODE_C3BBDA
	addq.b	#1, $01(a5)
	move.b	(WRAM7E+$7D73).l, $15(a5)
	move.b	(WRAM7E+$7E73).l, d0
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	ori.b	#$80, $00(a5)
	move.b	#$78, $12(a5)
	jsr	CODE_C1023D
	andi.b	#$01, d0
	addq.b	#1, d0
	jsr	CODE_C03C3C
	jsr	CODE_C1023D
	andi.b	#$07, d0
	move.b	d0, $1D(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
CODE_C3BBDA:
	; REP #$20
	move.b	$1B(a5), d0
	lsl.w	#8, d0
	move.b	$1A(a5), d0
	cmpi.w	#$0130, d0
	bhs.s	CODE_C3BBE8
	addi.w	#$000C, d0			; C=0 from BCC/BLO
	move.b	d0, $1A(a5)
	ror.w	#8, d0
	move.b	d0, $1B(a5)
CODE_C3BBE8:
	moveq	#0, d1
	move.b	$1D(a5), d1
	lea	(DATA_80D072).l, a0
	moveq	#0, d0
	move.b	(a0,d1.w), d0
	cmpi.w	#$0080, d0
	blo.s	CODE_C3BBF8
	ori.w	#$FF00, d0
CODE_C3BBF8:
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	; SEP #$20
	move.b	$1D(a5), d0
	addq.b	#1, d0
	cmpi.b	#$0A, d0
	blo.s	CODE_C3BC08
	moveq	#0, d0
CODE_C3BC08:
	move.b	d0, $1D(a5)
	jsr	CODE_C10270
	; REP #$21 (SEC + A16)
	move.b	$09(a5), d0
	lsl.w	#8, d0
	move.b	$08(a5), d0
	subi.w	#$0003, d0
	move.b	(W+$0BE3).w, d3
	lsl.w	#8, d3
	move.b	(W+$0BE2).w, d3
	cmp.w	d3, d0
	bhs.s	CODE_C3BC21
CODE_C3BC1C:
	jsr	CODE_C108EF
	rts

CODE_C3BC21:
	jsr	CODE_C03C9E
	tst.b	$0E(a5)
	beq.s	CODE_C3BC1C
	rts

; -- CODE_C30D1F: Trap player inside bubble (Burst Man) ----------------------
CODE_C30D1F:
	move.w	sr, -(sp)			; PHP
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$05, d0
	jsr	CODE_C30FBA
	bcs.s	CODE_C30D3C
	move.b	#$03, (W+$0C26).w
	; REP #$20
	move.b	$05(a5), (W+$0C05).w
	move.b	$06(a5), (W+$0C06).w
	move.b	$08(a5), (W+$0C08).w
	move.b	$09(a5), (W+$0C09).w
CODE_C30D3C:
	move.w	(sp)+, ccr			; PLP
	rts

; -- CODE_C272BD..CODE_C27364: Burst Man bomb-in-bubble object ---------------
CODE_C272BD:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C27305_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$02(a5), d0
	cmpi.b	#$04, d0
	beq.s	CODE_C272D8
	cmpi.b	#$06, d0
	beq.s	CODE_C272E4
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	bra.s	CODE_C272E9

CODE_C272D8:
	cmpi.b	#$10, $32(a5)
	bne.s	CODE_C272E9
	jsr	CODE_C10165
	bra.s	CODE_C27304

CODE_C272E4:
	jsr	CODE_C108EF
	rts

CODE_C272E9:
	tst.b	$39(a5)
	bne.s	CODE_C27304
	; REP #$10
	move.b	$38(a5), d1
	lsl.w	#8, d1
	move.b	$37(a5), d1
	lea	(W).w, a0
	move.b	$39(a0,d1.w), d0
	move.b	d0, $39(a5)
	bne.s	CODE_C27302
	move.b	$05(a0,d1.w), $05(a5)
	move.b	$08(a0,d1.w), $08(a5)
CODE_C27302:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
CODE_C27304:
	rts

DATA_C27305_68k:
	dc.l	CODE_C271DE
	dc.l	CODE_C27309

CODE_C27309:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2730E_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2730E_68k:
	dc.l	CODE_C27314
	dc.l	CODE_C27325
	dc.l	CODE_C2735C

CODE_C27314:
	move.b	#$3C, $32(a5)
	move.b	#$02, $02(a5)
	move.b	#$01, $03(a5)
	clr.b	$25(a5)
	clr.b	$39(a5)
	rts

CODE_C27325:
	tst.b	$39(a5)
	beq.s	CODE_C27332
	btst	#1, $25(a5)
	bne.s	CODE_C27332
	jsr	CODE_C2726D
CODE_C27332:
	subq.b	#1, $32(a5)
	bne.s	CODE_C2735B
	moveq	#0, d1
	move.b	$03(a5), d1
	cmpi.b	#$04, d1
	beq.s	CODE_C2734B
	lea	(DATA_80AEB5).l, a0
	move.b	(a0,d1.w), $32(a5)
	lea	(DATA_80AEB1).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	addq.b	#1, $03(a5)
	rts

CODE_C2734B:
	move.b	#$04, $02(a5)
	move.b	#$10, $32(a5)
	move.b	#(DATA_80AEF2-SNESROM)&$FF, $23(a5)
	move.b	#((DATA_80AEF2-SNESROM)>>8)&$FF, $24(a5)
CODE_C2735B:
	rts

CODE_C2735C:
	subq.b	#1, $32(a5)
	bne.s	CODE_C27364
	move.b	#$06, $02(a5)
CODE_C27364:
	jsr	CODE_C3054F
	rts

; -- CODE_C25648: 1-UP pickup object -----------------------------------------
CODE_C25648:
	jsr	CODE_C03C17
	tst.b	$02(a5)
	beq.s	CODE_C25655
	jsr	CODE_C25791
	bra.s	CODE_C25658

CODE_C25655:
	jsr	CODE_C25780
CODE_C25658:
	jsr	CODE_C25774
	bcc.s	CODE_C25675
	cmpi.b	#$09, (W+$0B81).w
	bhs.s	CODE_C2566D
	addq.b	#1, (W+$0B81).w
	move.b	#$12, d0
	jsr	CODE_C03205
CODE_C2566D:
	jsr	CODE_C256E5
	jsr	CODE_C108EF
	rts

CODE_C25675:
	jmp	CODE_C2573A



