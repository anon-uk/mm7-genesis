; ---------------------------------------------------------------------------
; unit200: Bank $C2 boss/enemy AI routines (CODE_C29478..CODE_C29709).
; D = ???? (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C29478:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2947D_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2947D_68k:
	dc.l	CODE_C29481
	dc.l	CODE_C29489

CODE_C29481:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$20, d0
	move.b	d0, $32(a5)
CODE_C29489:
	subq.b	#1, $32(a5)
	bne.s	CODE_C29491
	jsr	CODE_C108EF
CODE_C29491:
	rts

CODE_C29492:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C29497_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C29497_68k:
	dc.l	CODE_C2949D
	dc.l	CODE_C294EE
	dc.l	CODE_C29670

CODE_C2949D:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D4C).l, d0		; LDA.l $7EFD4C
	move.b	d0, $15(a5)
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, (W+$0000).w
	move.b	(WRAM7E+$7E4C).l, d0		; LDA.l $7EFE4C
	andi.b	#$F1, d0
	andi.b	#$BF, d0
	ori.b	#$28, d0
	or.b	(W+$0000).w, d0
	move.b	d0, $3C(a5)
	move.b	d0, $14(a5)
	move.b	#$46, d0
	move.b	d0, $12(a5)
	moveq	#0, d1
	move.b	$3D(a5), d1
	lea	(DATA_80B23E).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	clr.b	$31(a5)
	move.b	#$01, d0
	move.b	d0, $2F(a5)
	clr.b	$30(a5)
	moveq	#0, d1
	move.b	$3D(a5), d1			; REP #$20 : LDA $3D : TAX (X8)
	lea	(DATA_80B22C).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0	; LDA DATA_80B22C,x (16 LE)
	STW	d0, $36(a5)
	move.w	#$B223, d0			; LDA #DATA_80B223 : STA $23
	STWB	d0, $23(a5), $24(a5)
	clr.b	$38(a5)				; SEP #$20
	clr.b	$39(a5)
	rts

CODE_C294EE:
	move.b	$3C(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2952C_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	LDW	$34(a5), d1			; REP #$10 : LDX $34
	lea	(W).w, a0
	move.b	$01(a0,d1.w), d0
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	cmpi.b	#$04, d0
	bne.s	CODE_C2950B
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	rts

CODE_C2950B:
	LDW	$34(a5), d1			; REP #$10 : LDX $34
	lea	(W).w, a0
	move.b	$34(a0,d1.w), d0
	andi.b	#$01, d0
	beq.s	CODE_C2951A
	andi.b	#$F1, $14(a5)			; LDA #$0E : TRB $14
CODE_C2951A:
	LDW	$34(a5), d1			; REP #$10 : LDX $34
	lea	(W).w, a0
	move.b	$01(a0,d1.w), d0
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	cmpi.b	#$06, d0
	bne.s	CODE_C2952B
	jsr	CODE_C108EF
CODE_C2952B:
	rts

DATA_C2952C_68k:
	dc.l	CODE_C29534
	dc.l	CODE_C295EC
	dc.l	CODE_C295EF
	dc.l	CODE_C29635

CODE_C29534:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2958E_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
CODE_C29539:
	LDW	$34(a5), d1			; REP #$10 : LDX $34
	lea	(W).w, a0
	move.b	$02(a0,d1.w), d0
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	cmpi.b	#$04, d0
	bne.s	CODE_C2954D
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts

CODE_C2954D:
	LDW	$3A(a5), d0			; BIT $14 : REP #$21 : LDA $3A : ADC $36
	LDW	$36(a5), d3
	add.w	d3, d0
	andi.w	#$01FF, d0
	STW	d0, $36(a5)
	move.b	$38(a5), d0			; SEP #$20
	move.b	d0, (W+$0006).w
	move.b	$39(a5), d0
	move.b	d0, (W+$0007).w
	jsr	CODE_C27948
	LDW	$34(a5), d1			; REP #$30 : LDX $34
	lea	(W).w, a0
	LDWB	$05(a0,d1.w), $06(a0,d1.w), d0	; LDA $0005,x : ADC $0002 : STA $05
	LDW	(W+$0002).w, d3
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
	LDWB	$08(a0,d1.w), $09(a0,d1.w), d0	; CLC : LDA $0008,x : ADC $0004 : STA $08
	LDW	(W+$0004).w, d3
	add.w	d3, d0
	STW	d0, $08(a5)
	move.b	$02(a0,d1.w), d0		; SEP #$20 : LDA $0002,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

DATA_C2958E_68k:
	dc.l	CODE_C29594
	dc.l	CODE_C295B5
	dc.l	CODE_C295CC

CODE_C29594:
	move.b	$3D(a5), d0
	lsl.b	#1, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80B247).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0	; REP #$20 : LDA DATA_80B247,x : STA $18
	STW	d0, $18(a5)
	lea	(DATA_80B259).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0	; LDA DATA_80B259,x : STA $3A
	STW	d0, $3A(a5)
	move.w	#$0018, d0
	STWB	d0, $1D(a5), $1E(a5)		; STA $1D (odd, 16-bit)
	clr.b	$38(a5)				; SEP #$20
	moveq	#0, d1
	move.b	$3D(a5), d1
	lea	(DATA_80B26B).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $03(a5)
	rts

CODE_C295B5:
	jsr	CODE_C2970D
	jsr	CODE_C2976D
	move.b	$19(a5), d0
	bpl.s	CODE_C295C3
	move.b	#$04, d0
	move.b	d0, $03(a5)
CODE_C295C3:
	move.b	$39(a5), d0
	cmpi.b	#$30, d0
	bhs.s	CODE_C295CB
	addq.b	#1, $39(a5)
CODE_C295CB:
	rts

CODE_C295CC:
	jsr	CODE_C29717
	jsr	CODE_C2976D
	bpl.s	CODE_C295C3
	move.b	#$02, d0
	move.b	d0, $03(a5)
	jsr	CODE_C29730
	move.w	#$0300, d0			; REP #$20
	STW	d0, $18(a5)
	move.w	#$0018, d0
	STWB	d0, $1D(a5), $1E(a5)		; STA $1D (odd, 16-bit)
	clr.b	$38(a5)				; SEP #$20
	rts

CODE_C295EF:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2960A_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C3054F
	beq.s	CODE_C29609
	move.b	(W+$0BE1).w, d0
	bne.s	CODE_C29609
	jsr	CODE_C30BEC
	move.b	#$06, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C29609:
	rts

DATA_C2960A_68k:
	dc.l	CODE_C2960E
	dc.l	CODE_C29631

CODE_C2960E:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	LDW	$34(a5), d1			; REP #$10 : LDX $34
	lea	(W).w, a0
	move.b	$14(a0,d1.w), d3		; BIT $0014,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.w	#$0020, d0			; REP #$20 : LDA #$0020
	btst	#6, d3				; BVS
	bne.s	CODE_C29625
	move.w	#$FFE0, d0
CODE_C29625:
	STW	d0, $3A(a5)
	move.b	#$0C, d0			; SEP #$20
	move.b	d0, $39(a5)
	move.b	d0, $38(a5)
CODE_C29631:
	bra	CODE_C2954D

CODE_C29635:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C29644_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	(W+$0C02).w, d0
	cmpi.b	#$2C, d0
	beq.s	CODE_C29643
	bra.s	CODE_C29670

CODE_C29643:
	rts

DATA_C29644_68k:
	dc.l	CODE_C29648
	dc.l	CODE_C2966D

CODE_C29648:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.w	#$0C00, d0			; REP #$20
	STW	d0, $34(a5)
	move.w	#$0020, d0			; BIT $14 : REP #$20 : LDA #$0020
	btst	#6, $14(a5)			; BVS
	bne.s	CODE_C29661
	move.w	#$FFE0, d0
CODE_C29661:
	STW	d0, $3A(a5)
	move.b	#$18, d0			; SEP #$20
	move.b	d0, $39(a5)
	move.b	d0, $38(a5)
CODE_C2966D:
	bra	CODE_C2954D

CODE_C29670:
	jsr	CODE_C10165
	jsr	CODE_C108EF
	rts

CODE_C29679:
	move.b	#$03, d0
	move.b	d0, $32(a5)
CODE_C2967D:
	jsr	CODE_C1023D
	move.b	d0, (W+$0000).w
	move.b	#$80, d0
	move.b	d0, (W+$0002).w
	clr.b	(W+$0003).w
	move.b	$32(a5), d0
	andi.b	#$01, d0
	beq.s	CODE_C296A0
	LDW	(W+$0002).w, d0			; REP #$20 : LDA $0002 : EOR #$FFFF : INC : STA $0002
	neg.w	d0
	STW	d0, (W+$0002).w
CODE_C296A0:
	jsr	CODE_C1023D
	andi.b	#$40, d0
	move.b	d0, (W+$0004).w
	jsr	CODE_C1023D
	andi.b	#$07, d0
	move.b	d0, $33(a5)
	jsr	CODE_C1083B
	bne	CODE_C29703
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
	lea	(DATA_80B1F2).l, a1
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
CODE_C29703:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	subq.b	#1, $32(a5)
	beq.s	CODE_C29703_ret
	bra	CODE_C2967D
CODE_C29703_ret:
	jmp	CODE_C2970C
