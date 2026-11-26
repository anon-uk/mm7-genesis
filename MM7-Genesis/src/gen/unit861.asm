; ---------------------------------------------------------------------------
; unit861: Bank $D8 object helpers & boss/enemy routines (CODE_D8BD50..CODE_D8C052).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_D8BD50:
	move.b	#$03, d0
	move.b	d0, (W+$0000).w
CODE_D8BD55:
	jsr	CODE_C1083B			; returns X16 in d1, Z=1 if slot found
	bne.s	CODE_D8BD76
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$2D, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$10, d0
	move.b	d0, $0B(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : STA $0005,x
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	LDWB	$08(a5), $09(a5), d0		; LDA $08 : STA $0008,x
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
CODE_D8BD76:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	subq.b	#1, (W+$0000).w
	bne.s	CODE_D8BD55
	jsr	CODE_C108EF
	rts

CODE_D8BD82:
	jsr	CODE_C1083B			; returns X16 in d1, Z=1 if slot found
	bne.s	CODE_D8BDA7
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$2D, d0
	move.b	d0, $0A(a0,d1.w)
	clr.b	$0B(a0,d1.w)
	move.b	(W+$0000).w, d0
	move.b	d0, $14(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : STA $0005,x
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	LDWB	$08(a5), $09(a5), d0		; LDA $08 : STA $0008,x
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
CODE_D8BDA7:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_D8BDAA:
	jsr	CODE_C1083B			; returns X16 in d1, Z=1 if slot found
	bne.s	CODE_D8BDBF
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$2D, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$06, d0
	move.b	d0, $0B(a0,d1.w)
CODE_D8BDBF:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

CODE_D8BDC2:
	moveq	#0, d1				; LDX #$00
	move.b	(W+$0BDE).w, d0
	beq.s	CODE_D8BDCB
	moveq	#$02, d1			; LDX #$02
CODE_D8BDCB:
	move.b	d1, (W+$0004).w
	LDWB	(W+$0BDF).w, (W+$0BE0).w, d1	; REP #$30 : LDX $0BDF (odd)
	lea	(W).w, a0
	LDWB	$05(a0,d1.w), $06(a0,d1.w), d0	; LDA $0005,x : STA $0000
	STW	d0, (W+$0000).w
	LDWB	$08(a0,d1.w), $09(a0,d1.w), d0	; LDA $0008,x : STA $0002
	STW	d0, (W+$0002).w
	jsr	CODE_C108C5			; returns A8 X16 in d1, Z=1 if slot found
	bne.s	CODE_D8BE08
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$16, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	(W+$0004).w, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)
	LDW	(W+$0000).w, d0			; REP #$20 : LDA $0000 : STA $0005,x
	STWB	d0, $05(a0,d1.w), $06(a0,d1.w)
	LDW	(W+$0002).w, d0			; LDA $0002 : STA $0008,x
	STWB	d0, $08(a0,d1.w), $09(a0,d1.w)
CODE_D8BE08:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$1A, d0
	jsr	CODE_C031DA
	rts

CODE_D8BE11:
	jsr	CODE_C1083B
	bne.s	CODE_D8BE2B
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$2D, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$0A, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)
CODE_D8BE2B:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

CODE_D8BE2E:
	move.b	#$05, d0
	move.b	d0, (W+$0000).w
CODE_D8BE33:
	bsr.s	CODE_D8BE3C
	subq.b	#1, (W+$0000).w
	bne.s	CODE_D8BE33
	rts

CODE_D8BE3C:
	jsr	CODE_C1083B
	bne.s	CODE_D8BE56
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$2D, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$0C, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)
CODE_D8BE56:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

CODE_D8BE59:
	moveq	#0, d1
	move.b	$0B(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8BE5E_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_D8BE5E_68k:
	dc.l	CODE_D8BE64
	dc.l	CODE_D8C5E0
	dc.l	CODE_D8C99E

CODE_D8BE64:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8BE6A_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

DATA_D8BE6A_68k:
	dc.l	CODE_D8BE70
	dc.l	CODE_D8BEE2
	dc.l	CODE_D8C59E

CODE_D8BE70:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8BE75_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_D8BE75_68k:
	dc.l	CODE_D8BE7B
	dc.l	CODE_D8BE92
	dc.l	CODE_D8BE9B

CODE_D8BE7B:
	move.b	#$F6, d0
	moveq	#$03, d2			; LDY #$03
	jsr	CODE_C031B7
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$40, d0
	move.b	d0, $34(a5)
	move.b	#$F0, d0
	jsr	CODE_C30EB0
	rts

CODE_D8BE92:
	subq.b	#1, $34(a5)
	bne.s	CODE_D8BE9A
	move.b	#$04, d0
	move.b	d0, $02(a5)
CODE_D8BE9A:
	rts

CODE_D8BE9B:
	jsr	CODE_C30312
	bcs.w	CODE_D8BEE1
	clr.b	$02(a5)
	jsr	CODE_C3024A
	move.b	$14(a5), d0
	andi.b	#$0E, d0
	move.b	d0, $32(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	clr.b	$37(a5)
	clr.b	$3B(a5)
	clr.b	$0C(a5)
	clr.b	$0D(a5)
	clr.b	$26(a5)
	LDW	(W+$1DC8).w, d0			; REP #$21 : LDA $1DC8 : ADC #$FFD0
	addi.w	#$FFD0, d0
	STWB	d0, $08(a5), $09(a5)
	clr.b	$35(a5)				; STZ $35 (16)
	clr.b	$36(a5)
	clr.b	$2C(a5)				; STZ $2C (16)
	clr.b	$2D(a5)
	move.w	#$BEB2, d0			; LDA #DATA_80BEB2 : STA $23
	STWB	d0, $23(a5), $24(a5)
	LDWB	$05(a5), $06(a5), d0		; LDA $05 : STA $38 : SEP #$20
	STWB	d0, $38(a5), $39(a5)
	jsr	CODE_D8CC34
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$08, d0
	jsr	CODE_C03C3C
CODE_D8BEE1:
	rts

CODE_D8BEE2:
	move.b	$0C(a5), d0
	beq.w	CODE_D8BF43
	move.b	$0D(a5), d0
	bne.s	CODE_D8BEF7
	clr.b	$0C(a5)
	LDWB	$3E(a5), $3F(a5), d1		; REP #$10 : LDX $3E : STZ $000C,x : SEP #$10
	lea	(W).w, a0
	clr.b	$0C(a0,d1.w)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	bra.w	CODE_D8BF43

CODE_D8BEF7:
	move.b	$26(a5), d0
	beq.w	CODE_D8BF43
	subq.b	#1, $0D(a5)
	subq.b	#1, $26(a5)
	LDWB	$18(a5), $19(a5), d0		; REP #$21 : LDA $18 : STA $0000
	STW	d0, (W+$0000).w
	move.w	#$0040, d0			; LDA #$0040 : STA $18 : SEP #$20
	STWB	d0, $18(a5), $19(a5)
	jsr	CODE_C10257
	LDW	(W+$0000).w, d0			; REP #$20 : LDA $0000 : STA $18 : SEP #$20
	STWB	d0, $18(a5), $19(a5)
	jsr	CODE_C10301
	move.b	(W+$00D2).w, d0
	andi.b	#$03, d0
	cmpi.b	#$03, d0
	bne.s	CODE_D8BF2A
	jsr	CODE_D8CE01
CODE_D8BF2A:
	moveq	#0, d1				; REP #$20 : LDX $0C02 (X8) : CPX #$32 : BNE
	move.b	(W+$0C02).w, d1
	cmpi.b	#$32, d1
	bne.s	CODE_D8BF3F
	LDWB	$05(a5), $06(a5), d0		; LDA $05 : SEC : SBC $1F
	LDWB	$1F(a5), $20(a5), d3
	sub.w	d3, d0
	LDWB	(W+$0C05).w, (W+$0C06).w, d3	; CLC : ADC $0C05 : STA $0C05
	add.w	d3, d0
	STWB	d0, (W+$0C05).w, (W+$0C06).w
CODE_D8BF3F:
	bra.s	CODE_D8BF53

CODE_D8BF43:
	clr.b	$0C(a5)
	LDWB	$3E(a5), $3F(a5), d1		; REP #$10 : LDX $3E : STZ $000C,x : SEP #$10
	lea	(W).w, a0
	clr.b	$0C(a0,d1.w)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8C057_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
CODE_D8BF53:
	jsr	CODE_C03C17
	jsr	CODE_D8CC82
	move.b	$37(a5), d0
	btst	#4, d0				; BIT #$10 : BEQ
	beq.s	CODE_D8BF6C
	clr.b	$37(a5)
	move.b	#$08, d0
	move.b	d0, $33(a5)
	jsr	CODE_D8CC71
	jsr	CODE_D8CDDD
CODE_D8BF6C:
	move.b	$32(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	move.b	$37(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_D8BF84
	jsr	CODE_D8CDDD
	move.b	#$0C, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	jsr	CODE_D8C549
	bra.s	CODE_D8BF93

CODE_D8BF84:
	move.b	$37(a5), d0
	btst	#0, d0				; BIT #$01 : BEQ
	beq.s	CODE_D8BF93
	clr.b	$37(a5)
	move.b	#$08, d0
	move.b	d0, $33(a5)
	jsr	CODE_D8CC71
CODE_D8BF93:
	move.b	(W+$0C2E).w, d0
	bne.s	CODE_D8BF9B
	bra	CODE_D8C02E

CODE_D8BF9B:
	move.b	$02(a5), d0
	beq.s	CODE_D8BFA3
	move.b	$2E(a5), d0
	beq.s	CODE_D8BFE8
CODE_D8BFA3:
	move.w	#$BEB2, d0			; REP #$20 : LDA #DATA_80BEB2 : STA $23 : SEP #$20
	STWB	d0, $23(a5), $24(a5)
	clr.b	$30(a5)
	jsr	CODE_C30450
	beq.s	CODE_D8BFCD
	move.b	$02(a5), d0
	cmpi.b	#$06, d0
	beq.s	CODE_D8BFBE
	cmpi.b	#$0A, d0
	bne.s	CODE_D8BFCD
CODE_D8BFBE:
	move.b	#$01, d0
	move.b	d0, $0C(a5)
	move.b	#$10, d0
	move.b	d0, $0D(a5)
	jsr	CODE_C10301
	jsr	CODE_D8CC82
CODE_D8BFCD:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.w	#$BEBB, d0			; REP #$20 : LDA #DATA_80BEBB : STA $23 : SEP #$20
	STWB	d0, $23(a5), $24(a5)
	move.b	#$0C, d0
	move.b	d0, $30(a5)
	move.b	$2E(a5), d0
	move.b	d0, $3A(a5)
	jsr	CODE_C30450
	beq.s	CODE_D8C02E
	bpl.s	CODE_D8BFFD
CODE_D8BFE8:
	move.b	$3B(a5), d0
	bne.s	CODE_D8C018
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
	addq.b	#1, (W+$0BCA).w
	jsr	CODE_C30C59
	bra.w	CODE_D8C052

CODE_D8BFFD:
	bcs.s	CODE_D8C02E
	move.b	$02(a5), d0
	cmpi.b	#$0A, d0
	bne.s	CODE_D8C014
	move.b	#$01, d0
	move.b	d0, $0C(a5)
	move.b	#$10, d0
	move.b	d0, $0D(a5)
	jsr	CODE_C10301
	jsr	CODE_D8CC82
CODE_D8C014:
	move.b	$3B(a5), d0
	beq.s	CODE_D8C01E
CODE_D8C018:
	move.b	$3A(a5), d0
	move.b	d0, $2E(a5)
	bra.s	CODE_D8C02E

CODE_D8C01E:
	move.b	#$50, d0
	move.b	d0, $3B(a5)
	move.b	#$19, d0
	jsr	CODE_C031DA
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
	bra.s	CODE_D8C03E

CODE_D8C02E:
	move.b	$3B(a5), d0
	beq.s	CODE_D8C03E
	subq.b	#1, $3B(a5)
	move.b	$3B(a5), d0
	andi.b	#$01, d0
	bne.s	CODE_D8C03E
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
CODE_D8C03E:
	move.w	#$BED6, d0			; REP #$20 : LDA #DATA_80BED6 : STA $23 : SEP #$20
	STWB	d0, $23(a5), $24(a5)
	move.b	(W+$0C02).w, d0
	cmpi.b	#$32, d0
	beq.s	CODE_D8C052
	jsr	CODE_C3054F
CODE_D8C052:
	jsr	CODE_C03C9E
	rts

DATA_D8C057_68k:
	dc.l	CODE_D8C065
	dc.l	CODE_D8C186
	dc.l	CODE_D8C191
	dc.l	CODE_D8C25D
	dc.l	CODE_D8C368
	dc.l	CODE_D8C3E3
	dc.l	CODE_D8C549
