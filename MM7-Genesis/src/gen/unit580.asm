; ---------------------------------------------------------------------------
; unit580: Bank $C2 upper-half routines (CODE_C275A1..CODE_C27831).
; D = ???? (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C275A1:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$10, d0
	move.b	d0, $32(a5)
CODE_C275A9:
	subq.b	#1, $32(a5)
	bne.s	CODE_C275C1
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.w	#$0400, d0			; BIT $14 : REP #$20 : LDA #$0400 : BVS
	btst	#6, $14(a5)
	bne.s	CODE_C275BD
	move.w	#$FC00, d0
CODE_C275BD:
	STW	d0, $18(a5)			; STA $18 : SEP #$20
CODE_C275C1:
	rts

CODE_C275C2:
	move.b	$25(a5), d0
	andi.b	#$0C, d0
	beq.s	CODE_C275CF
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts

CODE_C275CF:
	jsr	CODE_C10257
	rts

CODE_C275D4:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C275DA_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

DATA_C275DA_68k:
	dc.l	CODE_C275DE
	dc.l	CODE_C275F8

CODE_C275DE:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$5E, d0
	jsr	CODE_C031DA
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	moveq	#0, d1
	move.b	d0, d1
	lea	(DATA_80AFDC).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $37(a5)
	move.b	#$10, d0
	move.b	d0, $32(a5)
CODE_C275F8:
	subq.b	#1, $32(a5)
	bne.s	CODE_C27600
	jsr	CODE_C108EF
CODE_C27600:
	rts

CODE_C27601:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2760B_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	rts

DATA_C2760B_68k:
	dc.l	CODE_C27611
	dc.l	CODE_C27619
	dc.l	CODE_C2762D

CODE_C27611:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$10, d0
	move.b	d0, $32(a5)
CODE_C27619:
	subq.b	#1, $32(a5)
	bne.s	CODE_C2762C
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.w	#$0300, d0			; REP #$20 : LDA #$0300
	STW	d0, $1A(a5)
	clr.w	$18(a5)				; STZ $18 : SEP #$20
CODE_C2762C:
	rts

CODE_C2762D:
	move.b	$25(a5), d0
	andi.b	#$01, d0
	beq.s	CODE_C27640
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$74, d0
	jsr	CODE_C031DA
	rts

CODE_C27640:
	jsr	CODE_C10270
	rts

CODE_C27645:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2764B_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

DATA_C2764B_68k:
	dc.l	CODE_C2764F
	dc.l	CODE_C276A6

CODE_C2764F:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D46).l, d0		; LDA.l $7EFD46
	move.b	d0, $15(a5)
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, (W+$0000).w
	move.b	(WRAM7E+$7E46).l, d0		; LDA.l $7EFE46
	andi.b	#$BF, d0
	ori.b	#$20, d0
	or.b	(W+$0000).w, d0
	move.b	d0, $14(a5)
	move.b	#$38, d0
	move.b	d0, $12(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $31(a5)
	move.b	#$01, d0
	move.b	d0, $2F(a5)
	clr.b	$30(a5)
	moveq	#0, d1				; REP #$20 : LDX $0B (X8)
	move.b	$0B(a5), d1
	lea	(DATA_80AFFC).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0	; LDA DATA_80AFFC,x (16 LE)
	STW	d0, $36(a5)
	move.w	#$AFEC, d0			; LDA #DATA_80AFEC : STA $23 (odd)
	STWB	d0, $23(a5), $24(a5)
	clr.b	$38(a5)				; SEP #$20
	move.b	#$06, d0
	move.b	d0, $39(a5)
	move.b	$0B(a5), d0
	cmpi.b	#$0A, d0
	bne.s	CODE_C276A5
	move.b	#$06, d0
	move.b	d0, $02(a5)
CODE_C276A5:
	rts

CODE_C276A6:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C276AC_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

DATA_C276AC_68k:
	dc.l	CODE_C276BA
	dc.l	CODE_C2773D
	dc.l	CODE_C2773F
	dc.l	CODE_C2777E
	dc.l	CODE_C27809
	dc.l	CODE_C27832
	dc.l	CODE_C2789C

CODE_C276BA:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2771D_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
CODE_C276BF:
	move.w	#$0018, d0			; BIT $14 : REP #$21 : LDA #$0018 : BVS
	btst	#6, $14(a5)
	bne.s	CODE_C276CB
	move.w	#$FFE8, d0
CODE_C276CB:
	LDW	$36(a5), d3			; ADC $36 (C=0 from REP #$21)
	add.w	d3, d0
	andi.w	#$01FF, d0
	STW	d0, $36(a5)
	move.b	$38(a5), d0			; SEP #$20
	move.b	d0, (W+$0006).w
	move.b	d0, (W+$0007).w
	jsr	CODE_C27948
	LDW	$34(a5), d1			; REP #$31 : LDX $34
	lea	(W).w, a0
	LDWB	$05(a0,d1.w), $06(a0,d1.w), d0	; LDA $0005,x : ADC $0002 : STA $05
	LDW	(W+$0002).w, d3
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
	LDWB	$08(a0,d1.w), $09(a0,d1.w), d0	; CLC : LDA $0008,x : ADC $0004 : STA $08
	LDW	(W+$0004).w, d3
	add.w	d3, d0
	STW	d0, $08(a5)
	move.b	$36(a0,d1.w), d0		; SEP #$20 : LDA $0036,x
	bne.s	CODE_C27719
	move.b	$02(a0,d1.w), d0
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	cmpi.b	#$08, d0
	bne.s	CODE_C2770A
	move.b	#$0C, d0
CODE_C27706:
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C2770A:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	jsr	CODE_C27A0A
	jsr	CODE_C27A3C
	rts

CODE_C27719:
	andi.w	#$00FF, d1			; restore X8 invariant (branched before SEP #$10)
	andi.w	#$00FF, d2
	move.b	#$0A, d0
	bra.s	CODE_C27706

DATA_C2771D_68k:
	dc.l	CODE_C27721
	dc.l	CODE_C2772A

CODE_C27721:
	move.b	#$02, d0
	move.b	d0, $03(a5)
CODE_C27725:
	move.b	#$01, d0
	move.b	d0, $32(a5)
	rts

CODE_C2772A:
	subq.b	#1, $32(a5)
	bne.s	CODE_C2773C
	addq.b	#1, $38(a5)
	move.b	$38(a5), d0
	cmpi.b	#$1A, d0
	bne.s	CODE_C27725
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C2773C:
	rts

CODE_C2773D:
	bra.w	CODE_C276BF

CODE_C2773F:
	move.b	#$06, d0
	move.b	d0, $02(a5)
	andi.b	#$BF, $14(a5)			; LDA #$40 : TRB $14
	jsr	CODE_C10893
	bne.s	CODE_C27771
	lea	(W).w, a0			; X16 from CODE_C10893
	move.b	#$01, d0
	move.b	d0, $00(a0,d1.w)
	move.b	#$28, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$0A, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	$14(a5), d0
	andi.b	#$0E, d0
	move.b	d0, $14(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : STA $0005,x
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	LDW	$08(a5), d0			; LDA $08 : STA $0008,x
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
CODE_C27771:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	jsr	CODE_C3054F
	rts

CODE_C2777E:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C27794_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	jsr	CODE_C3054F
	rts

DATA_C27794_68k:
	dc.l	CODE_C2779A
	dc.l	CODE_C277D0
	dc.l	CODE_C277FE

CODE_C2779A:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	d0, $29(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
	move.b	$0B(a5), d0
	cmpi.b	#$0A, d0
	bne.s	CODE_C277B0
	ori.b	#$40, $14(a5)			; LDA #$40 : TSB $14
CODE_C277B0:
	move.w	#$FE00, d0			; BIT $14 : REP #$20 : LDA #$FE00 : BVC
	btst	#6, $14(a5)
	beq.s	CODE_C277BC
	move.w	#$0200, d0
CODE_C277BC:
	STW	d0, $18(a5)
	move.w	#$0200, d0
	STW	d0, $1A(a5)
	move.w	#$AFF5, d0			; LDA #DATA_80AFF5 : STA $23 (odd)
	STWB	d0, $23(a5), $24(a5)
	move.b	#$40, d0			; SEP #$20
	move.b	d0, $1C(a5)
	clr.b	$25(a5)
CODE_C277D0:
	move.b	$25(a5), d0
	andi.b	#$0C, d0
	beq.s	CODE_C277E2
	LDW	$18(a5), d0			; REP #$20 : LDA $18 : EOR #$FFFF : INC : STA $18
	neg.w	d0
	STW	d0, $18(a5)			; SEP #$20
CODE_C277E2:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq.s	CODE_C277F9
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	clr.b	$29(a5)
	move.b	#$40, d0
	move.b	d0, $32(a5)
	rts

CODE_C277F9:
	jsr	CODE_C102A9
	rts

CODE_C277FE:
	subq.b	#1, $32(a5)
	bne.s	CODE_C27808
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C27808:
	rts

CODE_C27809:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2780E_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2780E_68k:
	dc.l	CODE_C27812
	dc.l	CODE_C2781A

CODE_C27812:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$20, d0
	move.b	d0, $32(a5)
CODE_C2781A:
	subq.b	#1, $32(a5)
	bne.s	CODE_C27823
	jsr	CODE_C108EF
	rts

CODE_C27823:
	jsr	CODE_C03C17
	move.b	$32(a5), d0
	andi.b	#$01, d0
	beq.s	CODE_C27831
	jsr	CODE_C03C9E
CODE_C27831:
	rts
