; ---------------------------------------------------------------------------
; unit834: Bank $D8 object init / state dispatchers
;          CODE_D8DB15, DB5F, DE6F, E086, E15C, E1F0, E6B4
; D = object (a5), DB = $80, A8 X8.
; ---------------------------------------------------------------------------

CODE_D8DB15:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	d0, $2F(a5)
	move.b	#$84, d0
	move.b	d0, $12(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D89).l, d0		; LDA.l $7EFD89
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E89).l, d0		; LDA.l $7EFE89
	andi.b	#$BF, d0
	move.b	d0, $34(a5)
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	clr.b	$2E(a5)
	move.b	#$04, d0
	move.b	d0, $31(a5)
	move.w	#$C16B, d0			; REP #$20 : LDA #DATA_80C16B : STA $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.b	#$02, d0			; SEP #$20
	jsr	CODE_C03C3C
	clr.b	$29(a5)
	clr.b	$35(a5)
	clr.b	$36(a5)
	move.b	#$01, d0
	move.b	d0, $39(a5)
	move.b	#$40, d0
	andi.b	#$BF, $14(a5)			; TRB $14
	subq.b	#1, (W+$0BCA).w
	clr.b	(W+$0BED).w
	rts

CODE_D8DB5F:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8DB69_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8DB69,x)
	jsr	CODE_C03C17
	rts

DATA_D8DB69_68k:
	dc.l	CODE_D8DB75
	dc.l	CODE_D8DBEE
	dc.l	CODE_D8DC80
	dc.l	CODE_D8DD3D
	dc.l	CODE_D8DD76
	dc.l	CODE_D8DDAF

CODE_D8DE6F:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8DE74_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_D8DE74,x)

DATA_D8DE74_68k:
	dc.l	CODE_D8DE78
	dc.l	CODE_D8DFCB

CODE_D8E086:
	addq.b	#1, $1D(a5)
	move.b	$1D(a5), d0
	cmpi.b	#$03, d0
	blo	CODE_D8E092
	move.b	#$00, d0
	move.b	d0, $1D(a5)
CODE_D8E092:
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80C1A2).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C031DA
	rts

CODE_D8E15C:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$6A, d0
	move.b	d0, $12(a5)
	move.b	#$08, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D6A).l, d0		; LDA.l $7EFD6A
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E6A).l, d0		; LDA.l $7EFE6A
	andi.b	#$BF, d0
	move.b	d0, $34(a5)
	ori.b	#$30, d0
	move.b	d0, $14(a5)
	move.b	#$1C, d0
	move.b	d0, $2E(a5)
	move.b	#$04, d0
	move.b	d0, $31(a5)
	LDW	(W+$1DFC).w, d0			; REP #$21 (C=0) : LDA.w $1DFC : ADC #$0140
	addi.w	#$0140, d0
	move.b	d0, $05(a5)			; STA.b $05 (odd)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	move.w	#$C201, d0			; LDA #DATA_80C201 : STA $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.w	#$0D75, d0			; STA.w $1E37 (odd address)
	move.b	d0, (W+$1E37).w
	ror.w	#8, d0
	move.b	d0, (W+$1E38).w
	ror.w	#8, d0
	move.w	#$0183, d0			; STA.w $1E39 (odd)
	move.b	d0, (W+$1E39).w
	ror.w	#8, d0
	move.b	d0, (W+$1E3A).w
	ror.w	#8, d0
	move.w	a5, d0				; TDC : STA.w $1E43 (odd)
	subi.w	#$8000, d0
	move.b	d0, (W+$1E43).w
	ror.w	#8, d0
	move.b	d0, (W+$1E44).w
	ror.w	#8, d0
	move.b	#$0A, d0			; SEP #$20
	move.b	d0, (W+$1E11).w
	clr.b	(W+$1E12).w
	jsr	CODE_C025C2
	move.b	#$10, d0
	jsr	CODE_C03C3C
	clr.b	$29(a5)
	clr.b	$35(a5)
	clr.b	$2F(a5)
	clr.b	$36(a5)
	jsr	CODE_D8E74D
	move.b	#$0A, d0
	move.b	d0, (W+$0000).w
	jsr	CODE_D8E761
	move.b	#$0C, d0
	move.b	d0, (W+$0000).w
	jsr	CODE_D8E761
	move.b	#$0C, d0
	move.b	d0, (W+$0BE8).w
	move.b	#$14, d0
	move.b	d0, (W+$0BE9).w
	clr.b	(W+$0BEC).w
	move.b	#$40, d0
	or.b	d0, (W+$0BEC).w			; TSB.w $0BEC
	move.b	#$01, d0
	move.b	d0, $38(a5)
	move.b	d0, $2F(a5)
	move.b	#$30, d0
	or.b	d0, (W+$0C14).w			; TSB.w $0C14
	clr.b	$3E(a5)
	rts

CODE_D8E1F0:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8E1FA_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8E1FA,x)
	jsr	CODE_C03C17
	rts

DATA_D8E1FA_68k:
	dc.l	CODE_D8E20A
	dc.l	CODE_D8E26E
	dc.l	CODE_D8E30D
	dc.l	CODE_D8E3C4
	dc.l	CODE_D8E456
	dc.l	CODE_D8E569
	dc.l	CODE_D8E5D1
	dc.l	CODE_D8E682

CODE_D8E6B4:
	move.b	$32(a5), d0
	beq	CODE_D8E6C3
	subq.b	#1, $32(a5)
	bne	CODE_D8E6C3
	clr.b	$32(a5)
	move.b	#$03, d0
	jsr	CODE_D8E6C8
CODE_D8E6C3:
	jsr	CODE_C03C17
	rts
