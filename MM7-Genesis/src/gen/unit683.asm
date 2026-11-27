; ---------------------------------------------------------------------------
; unit683: Bank $C3 routines (shard c3a): C34289, C34361, C3436F, C343BB, C34F6E..C35029.
; D = current object (a5), DB = $80. A8 X8 entry. See unit683.notes.md.
; ---------------------------------------------------------------------------

; state dispatch: JMP (DATA_C3428E,x), X = $03
CODE_C34289:
	move.b	$03(a5), d1			; LDX.b $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3428E_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C34361:
	move.b	$3A(a5), d0
	move.b	d0, (W+$0000).w
	jsr	CODE_C2108C
	move.b	#$02, d0
	move.b	d0, $02(a5)
CODE_C3436F:
	rts

; state dispatch: JMP (DATA_C343C0,x), X = $03
CODE_C343BB:
	move.b	$03(a5), d1			; LDX.b $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C343C0_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C34F6E:
	subq.b	#1, $33(a5)
	bne	CODE_C34FBC
	move.b	#$30, d0
	move.b	d0, $33(a5)
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	move.b	$39(a5), d3
	cmp.b	d3, d0				; CMP.b $39
	bne	CODE_C34F84
	addq.b	#2, d0				; INC / INC
	andi.b	#$0F, d0
CODE_C34F84:
	move.b	d0, $39(a5)
	move.b	d0, d1				; TAX
	lea	(DATA_80BD8B).l, a0
	move.b	(a0,d1.w), d0			; LDA.w DATA_80BD8B,x
	move.b	d0, (W+$0000).w
	jsr	CODE_C10893
	bne	CODE_C34FBA
	lea	(W+$0000).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)			; STA.w $0000,x
	move.b	#$50, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$02, d0
	move.b	d0, $0B(a0,d1.w)
	clr.w	d0				; REP #$21: LDA.w $0000 / AND.w #$00FF
	move.b	(W+$0000).w, d0
	LDW	(W+$1DFC).w, d3
	add.w	d3, d0				; ADC.w $1DFC (carry clear)
	move.b	d0, $05(a0,d1.w)		; STA.w $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	move.w	#$0018, d0			; CLC / LDA.w #$0018
	LDW	(W+$1E00).w, d3
	add.w	d3, d0
	move.b	d0, $08(a0,d1.w)		; STA.w $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
CODE_C34FBA:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
CODE_C34FBC:
	rts

CODE_C34FBD:
	jsr	CODE_C1083B
	bne	CODE_C34FD8
	lea	(W+$0000).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$2D, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$02, d0
	move.b	d0, $0B(a0,d1.w)
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $0C(a0,d1.w)		; STA.w $000C,x
	ror.w	#8, d0
	move.b	d0, $0D(a0,d1.w)
	ror.w	#8, d0
CODE_C34FD8:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C34FDB:
	jsr	CODE_C1083B
	bne	CODE_C35014
	lea	(W+$0000).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$2D, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$04, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	$12(a5), d0
	move.b	d0, $12(a0,d1.w)
	move.b	$13(a5), d0
	move.b	d0, $13(a0,d1.w)
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)
	move.b	$15(a5), d0
	move.b	d0, $15(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDWB	$08(a5), $09(a5), d0
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $0C(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $0D(a0,d1.w)
	ror.w	#8, d0
CODE_C35014:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C35017:
	move.b	$14(a5), d0
	andi.b	#$F1, d0
	ori.b	#$0E, d0
	move.b	d0, $14(a5)
	rts

CODE_C35020:
	move.b	$14(a5), d0
	andi.b	#$F1, d0
	ori.b	#$0C, d0
	move.b	d0, $14(a5)
	rts

CODE_C35029:
	jsr	CODE_C1083B
	bne	CODE_C35050
	lea	(W+$0000).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$2D, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$08, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	(W+$0000).w, d0			; LDA.w $0000
	move.b	d0, $14(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDWB	$08(a5), $09(a5), d0
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
CODE_C35050:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

DATA_C3428E_68k:
	dc.l	CODE_C3429C, CODE_C342F5, CODE_C342F8, CODE_C3431E
	dc.l	CODE_C34330, CODE_C34337, CODE_C3434D

DATA_C343C0_68k:
	dc.l	CODE_C343C4, CODE_C343DC
