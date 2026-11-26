; ---------------------------------------------------------------------------
; unit199: Bank $C2 boss/enemy AI routines (CODE_C291BE..CODE_C2945D).
; D = $1A00 / ???? (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C291BE:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq.s	CODE_C291CA
	move.b	#$06, d0
	move.b	d0, $03(a5)
	clr.b	$29(a5)
CODE_C291CA:
	jsr	CODE_C102A9
	rts

CODE_C291CF:
	LDW	$0C(a5), d1			; REP #$10 : LDX $0C
	lea	(W).w, a0
	move.b	$3B(a0,d1.w), d0
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	tst.b	d0
	beq.s	CODE_C291E0
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C291E0:
	rts

CODE_C291E1:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C29218_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	move.w	#$0C00, d1			; REP #$10 : LDX #$0C00
	jsr	CODE_C10A4A
	bcc.s	CODE_C2920F
	move.b	(W+$0016).w, d0
	andi.b	#$0C, d0
	beq.s	CODE_C2920F
	move.b	(W+$0C25).w, d0
	andi.b	#$0C, d0
	beq.s	CODE_C2920F
	move.b	#$05, d0
	jsr	CODE_C30ABC
	move.b	#$06, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C2920F:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

DATA_C29218_68k:
	dc.l	CODE_C2921C
	dc.l	CODE_C29248

CODE_C2921C:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	clr.b	$34(a5)
	LDW	$0C(a5), d1			; REP #$10 : LDX $0C
	lea	(W).w, a0
	btst	#6, $14(a0,d1.w)		; BIT $0014,x
	beq.s	CODE_C2921C_neg
	move.w	#$0200, d0			; REP #$30 : BVS
	move.w	#$0040, d1
	bra.s	CODE_C2923B
CODE_C2921C_neg:
	move.w	#$FE00, d0
	move.w	#$FFC0, d1
CODE_C2923B:
	STW	d0, $18(a5)
	STWB	d1, $1D(a5), $1E(a5)		; STX $1D (odd, 16-bit)
	clr.w	$1A(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	clr.b	$1C(a5)
	jsr	CODE_C297AD
CODE_C29248:
	move.b	$25(a5), d0
	andi.b	#$0C, d0
	beq.s	CODE_C2925C
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$40, d0
	moveq	#$04, d1
	jsr	CODE_C02669
CODE_C2925C:
	jsr	CODE_C1028F
	rts

CODE_C292A5:
	move.w	#$0C00, d1			; REP #$10 : LDX #$0C00
	jsr	CODE_C10A4A
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C292B7:
	move.b	#$08, d0
	move.b	d0, $32(a5)
CODE_C292BB:
	jsr	CODE_C1023D
	move.b	d0, (W+$0000).w
	jsr	CODE_C1023D
	andi.b	#$03, d0
	lsl.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80B208).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, (W+$0002).w
	move.b	1(a0,d1.w), d0
	move.b	d0, (W+$0003).w
	move.b	$32(a5), d0
	andi.b	#$01, d0
	beq.s	CODE_C292EA
	LDW	(W+$0002).w, d0			; REP #$20 : LDA $0002 : EOR #$FFFF : INC : STA $0002
	neg.w	d0
	STW	d0, (W+$0002).w
CODE_C292EA:
	jsr	CODE_C1023D
	andi.b	#$40, d0
	move.b	d0, (W+$0004).w
	jsr	CODE_C1023D
	andi.b	#$07, d0
	move.b	d0, $33(a5)
	jsr	CODE_C1083B
	bne	CODE_C2934D
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$14, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$08, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	(W+$0004).w, d0
	move.b	d0, $14(a0,d1.w)
	move.b	$33(a5), d0
	move.b	d0, $0C(a0,d1.w)
	clr.b	$0D(a0,d1.w)
	move.b	#$40, d0
	move.b	d0, $1C(a0,d1.w)
	move.b	(W+$0004).w, d0
	move.b	d0, $14(a0,d1.w)
	move.b	(W+$0000).w, d0
	move.b	d0, $1A(a0,d1.w)
	andi.b	#$03, d0
	moveq	#0, d2
	move.b	d0, d2				; TAY (A8 X16, B=0)
	lea	(DATA_80B210).l, a1
	move.b	(a1,d2.w), d0
	move.b	d0, $1B(a0,d1.w)
	LDW	(W+$0002).w, d0			; REP #$20 : LDA $0002 : STA $0018,x
	STWB	d0, $18(a0,d1.w), $19(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; LDA $05 : STA $0005,x
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	LDW	$08(a5), d0			; LDA $08 : STA $0008,x
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
	clr.b	$1D(a0,d1.w)			; STZ $001D,x (16-bit)
	clr.b	$1E(a0,d1.w)
CODE_C2934D:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	subq.b	#1, $32(a5)
	beq.s	CODE_C29356
	bra	CODE_C292BB

CODE_C29356:
	jsr	CODE_C108EF
	rts

CODE_C2935B:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C29360_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C29360_68k:
	dc.l	CODE_C29368
	dc.l	CODE_C29391
	dc.l	CODE_C2945E
	dc.l	CODE_C29478

CODE_C29368:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	d0, $29(a5)
	move.b	#$01, d0
	move.b	d0, $2F(a5)
	clr.b	$30(a5)
	move.w	#$B214, d0			; REP #$20 : LDA #DATA_80B214
	STWB	d0, $23(a5), $24(a5)
	LDW	$0C(a5), d1			; REP #$10 : LDX $0C
	lea	(W).w, a0
	move.b	$3F(a0,d1.w), d0
	move.b	d0, $2E(a5)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	clr.b	$25(a5)
	clr.b	$33(a5)
	clr.b	$34(a5)
	clr.b	$38(a5)
	rts

CODE_C29391:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C29397_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

DATA_C29397_68k:
	dc.l	CODE_C2939D
	dc.l	CODE_C293EC
	dc.l	CODE_C2940E

CODE_C2939D:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	moveq	#0, d1
	move.b	$3D(a5), d1
	move.b	#$FE, d0
CODE_C293A5:
	addq.b	#2, d0				; CLC : ADC #$02
	subq.b	#1, d1				; DEX
	bpl.s	CODE_C293A5
	move.b	d0, $33(a5)
	move.b	#$02, d0
	move.b	d0, $32(a5)
CODE_C293B1:
	jsr	CODE_C10893
	bne.s	CODE_C293E8
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$2C, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$06, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	$33(a5), d0
	move.b	d0, $3D(a0,d1.w)
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : STA $0005,x
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	LDW	$08(a5), d0			; LDA $08 : STA $0008,x
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
	move.w	a5, d0				; TDC : STA $0034,x
	subi.w	#$8000, d0
	STWB	d0, $34(a0,d1.w), $35(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	addq.b	#1, $33(a5)
	subq.b	#1, $32(a5)
	bpl.s	CODE_C293B1
CODE_C293E8:
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	jsr	CODE_C2977F
	rts

CODE_C293EC:
	LDW	$0C(a5), d1			; REP #$10 : LDX $0C
	lea	(W).w, a0
	LDWB	$05(a0,d1.w), $06(a0,d1.w), d0	; REP #$20 : LDA $0005,x : STA $05
	STWB	d0, $05(a5), $06(a5)
	LDWB	$08(a0,d1.w), $09(a0,d1.w), d0	; LDA $0008,x : STA $08
	STW	d0, $08(a5)
	move.b	$38(a0,d1.w), d0		; SEP #$20 : LDA $0038,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	tst.b	d0
	beq.s	CODE_C2940A
	move.b	#$04, d0
	move.b	d0, $02(a5)
	rts

CODE_C2940A:
	jsr	CODE_C2977F
	rts

CODE_C2940E:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C29414_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

DATA_C29414_68k:
	dc.l	CODE_C29418
	dc.l	CODE_C2944D

CODE_C29418:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	$3D(a5), d0
	lsl.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80B21D).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0	; REP #$20 : LDA DATA_80B21D,x : STA $1D
	STWB	d0, $1D(a5), $1E(a5)
	move.w	#$0200, d0
	STW	d0, $18(a5)
	clr.w	$1A(a5)
	LDW	$0C(a5), d1			; REP #$10 : LDX $0C
	lea	(W).w, a0
	btst	#6, $14(a0,d1.w)		; BIT $0013,x (A16: V = bit 14 = bit 6 of $14)
	bne.s	CODE_C29447			; BVS
	LDWB	$1D(a5), $1E(a5), d0
	neg.w	d0
	STWB	d0, $1D(a5), $1E(a5)
	LDW	$18(a5), d0
	neg.w	d0
	STW	d0, $18(a5)
CODE_C29447:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	clr.b	$1C(a5)
	clr.b	$34(a5)
CODE_C2944D:
	jsr	CODE_C1028F
	jsr	CODE_C100F0
	bcc.s	CODE_C2945D
	move.b	#$06, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
CODE_C2945D:
	rts
