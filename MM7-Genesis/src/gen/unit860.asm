; ---------------------------------------------------------------------------
; unit860: Bank $D8 object routines (CODE_D8BAB3..CODE_D8BD47).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_D8BAB3:
	moveq	#0, d1
	move.b	$0B(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8BAB8_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_D8BAB8_68k:
	dc.l	CODE_D8BABC
	dc.l	CODE_D8BB71

CODE_D8BABC:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8BAED_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	#$02, d0
	move.b	d0, $30(a5)
	jsr	CODE_C30450
	beq.s	CODE_D8BADB
	move.b	(W+$0BDE).w, d0
	beq.s	CODE_D8BAD4
	cmpi.b	#$09, d0
	bne.s	CODE_D8BAD7
CODE_D8BAD4:
	jsr	CODE_D8BDC2
CODE_D8BAD7:
	move.b	#$40, d0
	move.b	d0, $2E(a5)
CODE_D8BADB:
	jsr	CODE_C3054F
	beq.s	CODE_D8BAEC
	move.b	(W+$0BE1).w, d0
	bne.s	CODE_D8BAEC
	jsr	CODE_D8BE11
	jsr	CODE_D8BE2E
CODE_D8BAEC:
	rts

DATA_D8BAED_68k:
	dc.l	CODE_D8BAF1
	dc.l	CODE_D8BB42

CODE_D8BAF1:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D61).l, d0		; LDA.l $7EFD61
	move.b	d0, $15(a5)
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, (W+$0000).w
	move.b	(WRAM7E+$7E61).l, d0		; LDA.l $7EFE61
	andi.b	#$BF, d0
	ori.b	#$20, d0
	or.b	(W+$0000).w, d0
	move.b	d0, $14(a5)
	move.b	#$61, d0
	move.b	d0, $12(a5)
	move.b	#$40, d0
	move.b	d0, $2E(a5)
	move.b	#$02, d0
	move.b	d0, $31(a5)
	clr.b	$2F(a5)
	clr.b	$29(a5)
	move.w	#$0030, d0			; BIT $14 : REP #$21 : LDA #$0030 : BVS
	btst	#6, $14(a5)
	bne.s	CODE_D8BB2F
	move.w	#$FFD0, d0
CODE_D8BB2F:
	LDWB	$05(a5), $06(a5), d3		; ADC $05 : STA $05
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
	LDWB	$08(a5), $09(a5), d0		; CLC : LDA #$0000 : ADC $08 : STA $08
	STWB	d0, $08(a5), $09(a5)
	move.w	#$BE13, d0			; LDA #DATA_80BE13 : STA $23 : SEP #$20
	STWB	d0, $23(a5), $24(a5)
CODE_D8BB42:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8BB47_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_D8BB47_68k:
	dc.l	CODE_D8BB4B
	dc.l	CODE_D8BB5F

CODE_D8BB4B:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	move.b	#$04, d0
	move.b	d0, $32(a5)
	move.b	#$64, d0
	jsr	CODE_C031DA
CODE_D8BB5F:
	subq.b	#1, $32(a5)
	bne.s	CODE_D8BB68
	jsr	CODE_C108EF
	rts

CODE_D8BB68:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_D8BB71:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8BB76_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_D8BB76_68k:
	dc.l	CODE_D8BB7C
	dc.l	CODE_D8BBAD
	dc.l	CODE_D8BCDF

CODE_D8BB7C:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D61).l, d0		; LDA.l $7EFD61
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E61).l, d0		; LDA.l $7EFE61
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$61, d0
	move.b	d0, $12(a5)
	clr.b	$2E(a5)
	move.b	#$02, d0
	move.b	d0, $31(a5)
	move.b	#$01, d0
	move.b	d0, $2F(a5)
	clr.b	$30(a5)
	clr.b	$29(a5)
	move.w	#$BE1C, d0			; REP #$20 : LDA #DATA_80BE1C : STA $23 : SEP #$20
	STWB	d0, $23(a5), $24(a5)
CODE_D8BBAD:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8BBB3_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

DATA_D8BBB3_68k:
	dc.l	CODE_D8BBB7
	dc.l	CODE_D8BC3B

CODE_D8BBB7:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8BBF9_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$00(a5), d0
	beq.s	CODE_D8BBF4
	move.b	(W+$0C2F).w, d0
	or.b	(W+$0BCA).w, d0
	or.b	(W+$0BCB).w, d0
	bne.s	CODE_D8BBF4
	move.b	(W+$0C4F).w, d0
	andi.b	#$08, d0
	bne.s	CODE_D8BBF4
	move.w	#$0C00, d1			; REP #$10 : LDX #$0C00
	jsr	CODE_C30371
	move	sr, d7				; preserve carry across SEP #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move	d7, ccr
	bcc.s	CODE_D8BBF4
	jsr	CODE_D8BDAA
	jsr	CODE_C3099F
	move.b	#$68, d0
	jsr	CODE_C031DA
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
CODE_D8BBF4:
	jsr	CODE_C10301
	rts

DATA_D8BBF9_68k:
	dc.l	CODE_D8BBFD
	dc.l	CODE_D8BC20

CODE_D8BBFD:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	d0, $29(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.w	#$0000, d0			; REP #$20 : LDA #$0000 : STA $1A : STZ $18 : SEP #$20
	STWB	d0, $1A(a5), $1B(a5)
	clr.b	$18(a5)
	clr.b	$19(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	clr.b	$25(a5)
	move.b	#$5D, d0
	jsr	CODE_C031DA
CODE_D8BC20:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq.s	CODE_D8BC32
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$68, d0
	jsr	CODE_C031DA
CODE_D8BC32:
	jsr	CODE_C102A9
	jsr	CODE_C03C9E
	rts

CODE_D8BC3B:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8BC9F_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	$00(a5), d0
	beq.s	CODE_D8BC78
	move.b	(W+$0C2F).w, d0
	or.b	(W+$0BCA).w, d0
	or.b	(W+$0BCB).w, d0
	bne.s	CODE_D8BC78
	move.b	(W+$0C02).w, d0
	cmpi.b	#$3A, d0
	beq.s	CODE_D8BC78
	move.w	#$0C00, d1			; REP #$10 : LDX #$0C00
	jsr	CODE_C30371
	move	sr, d7				; preserve carry across SEP #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move	d7, ccr
	bcc.s	CODE_D8BC78
	jsr	CODE_C309EC
	move.b	(W+$0C02).w, d0
	cmpi.b	#$3A, d0
	bne.s	CODE_D8BC78
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_D8BC78:
	move.b	(W+$0BC7).w, d0
	cmpi.b	#$04, d0
	bne.s	CODE_D8BC9E
	move.b	#$02, d0
	move.b	d0, $30(a5)
	jsr	CODE_C30450
	beq.s	CODE_D8BC9E
	move.b	(W+$0BDE).w, d0
	cmpi.b	#$06, d0
	bne.s	CODE_D8BC9A
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_D8BC9A:
	move.b	#$40, d0
	move.b	d0, $2E(a5)
CODE_D8BC9E:
	rts

DATA_D8BC9F_68k:
	dc.l	CODE_D8BCA3
	dc.l	CODE_D8BCC0

CODE_D8BCA3:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$40, d0
	move.b	d0, $2E(a5)
	clr.b	$2F(a5)
	move.b	#$3C, d0
	move.b	d0, $32(a5)
	move.w	#$BE25, d0			; REP #$20 : LDA #DATA_80BE25 : STA $23 : SEP #$20
	STWB	d0, $23(a5), $24(a5)
CODE_D8BCC0:
	subq.b	#1, $32(a5)
	bne.s	CODE_D8BCD6
	move.b	#$05, d0
	move.b	d0, (W+$0000).w
CODE_D8BCC9:
	jsr	CODE_D8BD82
	subq.b	#1, (W+$0000).w
	bne.s	CODE_D8BCC9
	jsr	CODE_C108EF
	rts

CODE_D8BCD6:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_D8BCDF:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8BCE5_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

DATA_D8BCE5_68k:
	dc.l	CODE_D8BCEB
	dc.l	CODE_D8BD21
	dc.l	CODE_D8BD50

CODE_D8BCEB:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8BCF0_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_D8BCF0_68k:
	dc.l	CODE_D8BCF4
	dc.l	CODE_D8BD0F

CODE_D8BCF4:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$0C, d0
	jsr	CODE_C03C3C
	move.b	#$06, d0
	move.b	d0, $32(a5)
	move.b	#$05, d0
	move.b	d0, (W+$0000).w
CODE_D8BD07:
	jsr	CODE_D8BD82
	subq.b	#1, (W+$0000).w
	bne.s	CODE_D8BD07
CODE_D8BD0F:
	subq.b	#1, $32(a5)
	bne.s	CODE_D8BD18
	jsr	CODE_C108EF
	rts

CODE_D8BD18:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_D8BD21:
	moveq	#0, d1
	move.b	$03(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8BD26_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_D8BD26_68k:
	dc.l	CODE_D8BD2A
	dc.l	CODE_D8BD2E

CODE_D8BD2A:
	move.b	#$02, d0
	move.b	d0, $03(a5)
CODE_D8BD2E:
	move.b	(W+$0C02).w, d0
	cmpi.b	#$3A, d0
	beq.s	CODE_D8BD47
	move.b	#$05, d0
	move.b	d0, (W+$0000).w
CODE_D8BD3A:
	jsr	CODE_D8BD82
	subq.b	#1, (W+$0000).w
	bne.s	CODE_D8BD3A
	jsr	CODE_C108EF
	rts

CODE_D8BD47:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts
