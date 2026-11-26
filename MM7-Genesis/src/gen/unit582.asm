; ---------------------------------------------------------------------------
; unit582: Bank $C2 upper-half unported islands (CODE_C28428..CODE_C284CF,
; CODE_C286BB, CODE_C2895E, CODE_C28E55..CODE_C28F71, CODE_C29261..CODE_C2927A,
; CODE_C2945E..CODE_C29477, CODE_C295EC, CODE_C29634).
; D = ???? (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C28428:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C28432_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	rts

DATA_C28432_68k:
	dc.l	CODE_C28438
	dc.l	CODE_C2847E
	dc.l	CODE_C28497

CODE_C28438:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$0E, d0
	jsr	CODE_C03C3C
	jsr	CODE_C1083B
	bne.s	CODE_C2846C
	lea	(W).w, a0			; X16 from CODE_C1083B
	move.b	#$01, d0
	move.b	d0, $00(a0,d1.w)
	move.b	#$14, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$0E, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : STA $0005,x
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	LDW	$08(a5), d0			; LDA $08 : STA $0008,x
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
	move.w	a5, d0				; TDC : STA $000C,x
	subi.w	#$8000, d0
	STWB	d0, $0C(a0,d1.w), $0D(a0,d1.w)
CODE_C2846C:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	clr.b	$25(a5)
	clr.w	$18(a5)				; REP #$20 : STZ $18
	clr.b	$1D(a5)				; STZ $1D (odd, 16-bit)
	clr.b	$1E(a5)
	move.b	#$30, d0			; SEP #$20
	move.b	d0, $1C(a5)
	clr.b	$3F(a5)
CODE_C2847E:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq.s	CODE_C2848E
	move.b	#$04, d0
	move.b	d0, $03(a5)
	clr.b	$29(a5)
	move.b	#$20, d0
	move.b	d0, $32(a5)
CODE_C2848E:
	jsr	CODE_C102A9
	ori.b	#$04, $36(a5)			; LDA #$04 : TSB $36
	rts

CODE_C28497:
	subq.b	#1, $32(a5)
	bne.s	CODE_C284BF
	move.b	#$40, d0
	move.b	d0, $36(a5)
	tst.b	$3E(a5)				; BIT $3E : BMI
	bmi.s	CODE_C284AA
	move.b	#$0C, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts

CODE_C284AA:
	move.b	#$14, d0
	move.b	d0, $02(a5)
	move.b	#$01, d0
	move.b	d0, $33(a5)
	jsr	CODE_C30163
	move.b	$14(a5), d0
	eori.b	#$40, d0
	move.b	d0, $14(a5)
	jmp	CODE_C282EA

CODE_C284BF:
	ori.b	#$04, $36(a5)			; LDA #$04 : TSB $36
	rts

CODE_C284C4:
	tst.b	$02(a5)
	bne.s	CODE_C284CF
	move.b	#$02, d0
	move.b	d0, $02(a5)
	bsr.s	CODE_C286BB
CODE_C284CF:
	rts

CODE_C286BB:
	move.b	(WRAM7E+$7D4C).l, d0		; LDA.l $7EFD4C
	move.b	d0, $15(a5)
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, (W+$0000).w
	move.b	(WRAM7E+$7E4C).l, d0		; LDA.l $7EFE4C
	andi.b	#$F1, d0
	ori.b	#$28, d0
	or.b	(W+$0000).w, d0
	move.b	d0, $14(a5)
	move.b	#$46, d0
	move.b	d0, $12(a5)
	move.b	#$0E, d0
	jsr	CODE_C03C3C
	rts

CODE_C2895E:
	subq.b	#1, $32(a5)
	bne.s	CODE_C2895E_ret
	jmp	CODE_C2893D
CODE_C2895E_ret:
	rts

CODE_C28E55:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C28E5F_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	rts

DATA_C28E5F_68k:
	dc.l	CODE_C28E65
	dc.l	CODE_C28EAE
	dc.l	CODE_C28ED5

CODE_C28E65:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$0E, d0
	jsr	CODE_C03C3C
	clr.w	$18(a5)				; REP #$20 : STZ $18
	clr.b	$1D(a5)				; STZ $1D (odd, 16-bit)
	clr.b	$1E(a5)
	move.w	#$B197, d0			; LDA #DATA_80B197 : STA $23 (odd)
	STWB	d0, $23(a5), $24(a5)
	move.b	#$30, d0			; SEP #$20
	move.b	d0, $1C(a5)
	move.b	#$03, d0
	move.b	d0, $33(a5)
	move.b	#$05, d0
	move.b	d0, $32(a5)
CODE_C28E88:
	jsr	CODE_C1083B
	bne.s	CODE_C28EA8
	lea	(W).w, a0			; X16 from CODE_C1083B
	move.b	#$01, d0
	move.b	d0, $00(a0,d1.w)
	move.b	#$25, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$0C, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	$32(a5), d0
	move.b	d0, $1F(a0,d1.w)
	move.w	a5, d0				; REP #$20 : TDC : STA $0018,x
	subi.w	#$8000, d0
	STWB	d0, $18(a0,d1.w), $19(a0,d1.w)
CODE_C28EA8:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	subq.b	#1, $32(a5)
	bpl.s	CODE_C28E88
CODE_C28EAE:
	subq.b	#1, $32(a5)
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq.s	CODE_C28EC0
	move.b	#$04, d0
	move.b	d0, $03(a5)
	clr.b	$29(a5)
	move.b	#$20, d0
	move.b	d0, $32(a5)
CODE_C28EC0:
	jsr	CODE_C102A9
CODE_C28EC4:
	subq.b	#1, $33(a5)
	bne.s	CODE_C28ED0
	move.b	#$09, d0
	move.b	d0, $33(a5)
	jsr	CODE_C3760E
CODE_C28ED0:
	ori.b	#$04, $36(a5)			; LDA #$04 : TSB $36
	rts

CODE_C28ED5:
	subq.b	#1, $32(a5)
	bne.s	CODE_C28EE3
	move.b	#$40, d0
	move.b	d0, $36(a5)
	move.b	$39(a5), d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C28EE3:
	bra.s	CODE_C28EC4

CODE_C28EE5:
	rts

CODE_C28EE6:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C28EFC_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

DATA_C28EFC_68k:
	dc.l	CODE_C28F04
	dc.l	CODE_C28F14
	dc.l	CODE_C28F2F
	dc.l	CODE_C28F3C

CODE_C28F04:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.w	$18(a5)				; REP #$20 : STZ $18
	clr.b	$1D(a5)				; STZ $1D (odd, 16-bit)
	clr.b	$1E(a5)
	move.b	#$40, d0			; SEP #$20
	move.b	d0, $1C(a5)
CODE_C28F14:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq.s	CODE_C28F2A
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	clr.b	$29(a5)
	move.b	#$C0, d0
	move.b	d0, $32(a5)
CODE_C28F2A:
	jsr	CODE_C102A9
	rts

CODE_C28F2F:
	subq.b	#1, $32(a5)
	bne.s	CODE_C28F3B
	move.b	#$06, d0
	move.b	d0, $02(a5)
	move.b	#$04, d0
	move.b	d0, $33(a5)
CODE_C28F3B:
	rts

CODE_C28F3C:
	move.b	(W+$00D1).w, d0
	andi.b	#$01, d0
	beq.s	CODE_C28F71
	move.b	$2E(a5), d0
	cmpi.b	#$1C, d0
	bhs.s	CODE_C28F55
	addq.b	#1, $2E(a5)
	move.b	#$10, d0
	jsr	CODE_C031DA
	subq.b	#1, $33(a5)
	bne.s	CODE_C28F71
CODE_C28F55:
	subq.b	#1, (W+$0BCA).w
	subq.b	#1, (W+$0BBF).w
	subq.b	#1, (W+$0BC1).w
	subq.b	#1, (W+$0BC3).w
	jsr	CODE_C30EE7
	andi.b	#$7F, $00(a5)			; LDA #$80 : TRB $00
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	$39(a5), d0
	move.b	d0, $02(a5)
CODE_C28F71:
	rts

CODE_C29261:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C29278_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.w	#$0C00, d1			; REP #$10 : LDX #$0C00
	jsr	CODE_C10A4A
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

DATA_C29278_68k:
	dc.l	CODE_C2927A

CODE_C2927A:
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	LDW	$18(a5), d0			; REP #$20 : LDA $18 : EOR #$FFFF : INC : STA $18
	neg.w	d0
	STW	d0, $18(a5)
	LDWB	$1D(a5), $1E(a5), d0		; LDA $1D (odd) : EOR #$FFFF : INC : STA $1D
	neg.w	d0
	STWB	d0, $1D(a5), $1E(a5)		; SEP #$20
	jsr	CODE_C1028F
	jsr	CODE_C1028F
	move.b	#$40, d0
	moveq	#$04, d1
	jsr	CODE_C02669
	rts

CODE_C2945E:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C29463_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C29463_68k:
	dc.l	CODE_C29467
	dc.l	CODE_C2946F

CODE_C29467:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$20, d0
	move.b	d0, $32(a5)
CODE_C2946F:
	subq.b	#1, $32(a5)
	bne.s	CODE_C29477
	jsr	CODE_C108EF
CODE_C29477:
	rts

CODE_C295EC:
	jmp	CODE_C29539

CODE_C29634:
	rts
