; ---------------------------------------------------------------------------
; unit165: Stage Select / Boss intro portrait object (CODE_C3BAA6..CODE_C3BB36).
; D = $10C0 (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C3BAA6:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3BAAB_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3BAAB_68k:
	dc.l	CODE_C3BAB3
	dc.l	CODE_C3BB23
	dc.l	CODE_C3BB36
	dc.l	CODE_C3BB3B

CODE_C3BAB3:
	move.b	#$7F, $12(a5)
	move.b	(W+$0B73).w, d0
	subq.b	#1, d0
	add.b	d0, d0
	add.b	$0B(a5), d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80D062).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	move.b	(W+$0B73).w, d0
	addi.b	#$B9, d0
	jsr	CODE_C008E8
	clr.b	$0F(a5)
	clr.b	$15(a5)
	move.b	$0B(a5), d0
	bne.s	CODE_C3BAF9
	move.b	#$02, $01(a5)
	move.b	#$33, $14(a5)
	move.b	#$20, $05(a5)			; REP #$20 : LDA #$0120 : STA $05
	move.b	#$01, $06(a5)
	move.b	#$60, $08(a5)			; LDA #$0060 : STA $08
	clr.b	$09(a5)
	clr.b	$18(a5)				; LDA #$F000 : STA $18
	move.b	#$F0, $19(a5)
	jsr	CODE_C03C98
	rts

CODE_C3BAF9:
	move.b	#$06, $01(a5)
	move.b	#$39, $14(a5)
	move.b	#$50, $05(a5)			; REP #$20 : LDA #$0050 : STA $05
	clr.b	$06(a5)
	move.b	#$80, $08(a5)			; LDA #$0080 : STA $08
	clr.b	$09(a5)
	move.b	#$10, (W+$00BD).w
	clr.b	(W+$00BC).w
	move.b	#$1F, d0
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
	rts

CODE_C3BB23:
	jsr	CODE_C10257
	move.b	$06(a5), d0			; REP #$20 : LDA $05 : CMP #$0050 : SEP #$20 : BCS
	lsl.w	#8, d0
	move.b	$05(a5), d0
	cmpi.w	#$0050, d0
	bhs.s	CODE_C3BB36
	move.b	#$04, $01(a5)
CODE_C3BB36:
	jsr	CODE_C03C98
	rts
