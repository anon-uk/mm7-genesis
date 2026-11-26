; ---------------------------------------------------------------------------
; unit865: Bank $D8 boss/sub-object routines (CODE_D8C865..CODE_D8CAA9).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_D8C865:
	move.b	#$03, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $03(a5)
	rts

CODE_D8C870:
	rts

CODE_D8C871:
	move.b	#$07, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $03(a5)
	rts

CODE_D8C87C:
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	#$09, d0
	jsr	CODE_C03C3C
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : CLC : ADC #$FFE0 : STA $0C05
	addi.w	#$FFE0, d0
	STWB	d0, (W+$0C05).w, (W+$0C06).w
	LDWB	$08(a5), $09(a5), d0		; LDA $08 : STA $0C08 : SEP #$20
	STW	d0, (W+$0C08).w
	rts

CODE_D8C899:
	rts

CODE_D8C89A:
	move.b	#$06, d0
	jsr	CODE_C03C3C
	move.b	#$0C, d0
	move.b	d0, $03(a5)
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : CLC : ADC #$FFE0 : STA $0C05
	addi.w	#$FFE0, d0
	STWB	d0, (W+$0C05).w, (W+$0C06).w
	LDWB	$08(a5), $09(a5), d0		; LDA $08 : STA $0C08 : SEP #$20
	STW	d0, (W+$0C08).w
	rts

CODE_D8C8B7:
	rts

CODE_D8C8B8:
	jsr	CODE_D8CC64
	bcs.s	CODE_D8C8C7
	move.b	#$0E, d0
	move.b	d0, $03(a5)
	move.b	#$08, d0
	jsr	CODE_C03C3C
CODE_D8C8C7:
	rts

CODE_D8C8C8:
	jsr	CODE_D8CC64
	bcs.s	CODE_D8C8D1
	clr.b	$02(a5)
	clr.b	$03(a5)
CODE_D8C8D1:
	rts

CODE_D8C8D2:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8C8F9_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	move.b	$14(a5), d0
	andi.b	#$F1, d0
	move.b	d0, $14(a5)
	LDWB	$3E(a5), $3F(a5), d1		; REP #$10 : LDX $3E
	lea	(W).w, a0
	move.b	$14(a0,d1.w), d0
	andi.b	#$0E, d0
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	or.b	$14(a5), d0
	move.b	d0, $14(a5)
	jsr	CODE_C03C9E
	rts

DATA_D8C8F9_68k:
	dc.l	CODE_D8C8FD
	dc.l	CODE_D8C908

CODE_D8C8FD:
	move.b	#$07, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $02(a5)
	rts

CODE_D8C908:
	LDWB	$3E(a5), $3F(a5), d1		; REP #$10 : LDX $3E : LDA $0002,x : CMP #$02 : SEP #$10 : BNE
	lea	(W).w, a0
	move.b	$02(a0,d1.w), d0
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	cmpi.b	#$02, d0
	bne.s	CODE_D8C91D
	move.b	#$02, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
CODE_D8C91D:
	rts

CODE_D8C91E:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8C932_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc.s	CODE_D8C931
	move.b	#$08, d0
	move.b	d0, $02(a5)
CODE_D8C931:
	rts

DATA_D8C932_68k:
	dc.l	CODE_D8C93C
	dc.l	CODE_D8C96D
	dc.l	CODE_D8C96D
	dc.l	CODE_D8C96D
	dc.l	CODE_D8C98B

CODE_D8C93C:
	move.b	(W+$0C02).w, d0
	cmpi.b	#$40, d0
	bne.s	CODE_D8C949
	jsr	CODE_C30C59
	bra.s	CODE_D8C951

CODE_D8C949:
	cmpi.b	#$32, d0
	bne.s	CODE_D8C951
	jsr	CODE_C30A89
CODE_D8C951:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$31, d0
	jsr	CODE_C031DA
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	clr.b	$1A(a5)				; REP #$20 : STZ $1A : STZ $18
	clr.b	$1B(a5)
	clr.b	$18(a5)
	clr.b	$19(a5)
	move.w	#$BF1F, d0			; LDA #DATA_80BF1F : STA $23 : SEP #$20
	STWB	d0, $23(a5), $24(a5)
	rts

CODE_D8C96D:
	jsr	CODE_C102A9
	move.b	$02(a5), d0
	cmpi.b	#$06, d0
	beq.s	CODE_D8C98B
	jsr	CODE_C10301
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_D8C99D
	move.b	$02(a5), d0
	cmpi.b	#$04, d0
	bne.s	CODE_D8C98C
	move.b	#$06, d0
	move.b	d0, $02(a5)
CODE_D8C98B:
	rts

CODE_D8C98C:
	LDWB	$1A(a5), $1B(a5), d0		; REP #$20 : LDA $1A : EOR #$FFFF : INC : LSR : STA $1A : SEP #$20
	neg.w	d0
	lsr.w	#1, d0
	STWB	d0, $1A(a5), $1B(a5)
	move.b	#$04, d0
	move.b	d0, $02(a5)
CODE_D8C99D:
	rts

CODE_D8C99E:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8C9B3_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	LDWB	$3E(a5), $3F(a5), d1		; REP #$10 : LDX $3E : LDA $0000,x : SEP #$10 : BNE
	lea	(W).w, a0
	move.b	(a0,d1.w), d0
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	tst.b	d0
	bne.s	CODE_D8C9B2
	jsr	CODE_C108EF
CODE_D8C9B2:
	rts

DATA_D8C9B3_68k:
	dc.l	CODE_D8C9B7
	dc.l	CODE_D8CBDE

CODE_D8C9B7:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8CA7D_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C30450
	beq.w	CODE_D8CA30
	move.b	(W+$0BDE).w, d0
	cmpi.b	#$13, d0
	beq.s	CODE_D8C9F0
	cmpi.b	#$0F, d0
	beq.s	CODE_D8C9F0
	cmpi.b	#$02, d0
	bne.w	CODE_D8CA30
	LDWB	(W+$0BDF).w, (W+$0BE0).w, d1	; REP #$10 : LDX $0BDF (odd)
	lea	(W).w, a0
	move.w	#$0002, d0			; BIT $0014,x : REP #$20 : LDA #$0002 : BVS
	btst	#6, $14(a0,d1.w)
	bne.s	CODE_D8C9E3
	move.w	#$FFFE, d0
CODE_D8C9E3:
	LDWB	$05(a5), $06(a5), d3		; CLC : ADC $05 : STA $05
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C10301
	bra.s	CODE_D8CA30

CODE_D8C9F0:
	move.b	$02(a5), d0
	cmpi.b	#$08, d0
	bne.s	CODE_D8CA0C
	LDWB	$3E(a5), $3F(a5), d1		; REP #$10 : LDX $3E
	lea	(W).w, a0
	ori.b	#$10, $37(a0,d1.w)		; LDA #$10 : ORA $0037,x : STA $0037,x
	move.b	#$02, d0
	move.b	d0, $01(a5)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_D8CBDE
	rts

CODE_D8CA0C:
	move.b	$02(a5), d0
	cmpi.b	#$0A, d0
	beq.s	CODE_D8CA30
	LDWB	$3E(a5), $3F(a5), d1		; REP #$10 : LDX $3E
	lea	(W).w, a0
	ori.b	#$04, $37(a0,d1.w)		; LDA #$04 : ORA $0037,x : STA $0037,x
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	move.w	#$0C00, d1			; LDX #$0C00
	jsr	CODE_C10A4A
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_D8CB5F
	bra.s	CODE_D8CA76

CODE_D8CA30:
	move.w	#$0C00, d1			; REP #$10 : LDX #$0C00
	jsr	CODE_C10A4A
	bcc.s	CODE_D8CA76
	move.b	(W+$0C26).w, d0
	btst	#0, d0				; BIT #$01 : BNE
	bne.s	CODE_D8CA5C
	move.b	(W+$0C26).w, d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_D8CA4F
	move.b	$25(a5), d0
	andi.b	#$0C, d0			; BIT #$0C : BNE
	bne.s	CODE_D8CA5C
CODE_D8CA4F:
	move.b	$02(a5), d0
	cmpi.b	#$08, d0
	bne.s	CODE_D8CA76
	move.b	(W+$0C26).w, d0
	andi.b	#$0C, d0
	beq.s	CODE_D8CA76
CODE_D8CA5C:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	LDWB	$3E(a5), $3F(a5), d1		; REP #$10 : LDX $3E
	lea	(W).w, a0
	ori.b	#$01, $37(a0,d1.w)		; LDA #$01 : ORA $0037,x : STA $0037,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	#$06, d0
	jsr	CODE_C30B1E
CODE_D8CA76:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C03C9E
	rts

DATA_D8CA7D_68k:
	dc.l	CODE_D8CA89
	dc.l	CODE_D8CAA9
	dc.l	CODE_D8CAA9
	dc.l	CODE_D8CB24
	dc.l	CODE_D8CB25
	dc.l	CODE_D8CB5F

CODE_D8CA89:
	clr.b	$18(a5)				; REP #$20 : STZ $18 : STZ $1A
	clr.b	$19(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	move.w	#$BEC4, d0			; LDA #DATA_80BEC4 : STA $23 : SEP #$20
	STWB	d0, $23(a5), $24(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$03, d0
	move.b	d0, $34(a5)
	rts

CODE_D8CAA9:
	jsr	CODE_C102A9
	LDWB	$3E(a5), $3F(a5), d1		; REP #$10 : LDX $3E
	jsr	CODE_C30371
	bcs.s	CODE_D8CAA9_hit			; BCC CODE_D8CACC (in unit866)
	jmp	CODE_D8CACC
CODE_D8CAA9_hit:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	LDWB	$3E(a5), $3F(a5), d1		; REP #$10 : LDX $3E
	lea	(W).w, a0
	ori.b	#$02, $37(a0,d1.w)		; LDA #$02 : ORA $0037,x : STA $0037,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts
