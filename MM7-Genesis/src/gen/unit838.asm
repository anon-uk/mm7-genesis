; ---------------------------------------------------------------------------
; unit838: Bank $D8 object code CODE_D8ADE0..CODE_D8AE9A (round-2 stubs) and
;          CODE_D8B035.. (see below).
; D = object slot (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_D8ADE0:
	move.b	(W+$0C25).w, d0
	andi.b	#$02, d0
	beq	CODE_D8AE02
	move.b	(W+$0C02).w, d0
	cmpi.b	#$00, d0
	bne	CODE_D8AE02
	bra	CODE_D8ADFE

CODE_D8ADF0:
	moveq	#$27, d1			; LDX #$27
	jsr	CODE_C30339
	bcc	CODE_D8AE02			; carry-return convention
	move.b	#$3E, d0
	jsr	CODE_C031DA
CODE_D8ADFE:
	addq.b	#1, $3A(a5)			; INC $3A : INC $3A
	addq.b	#1, $3A(a5)
CODE_D8AE02:
	rts

CODE_D8AE03:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_D8AE13
	move.b	#$0E, d0
	move.b	d0, $34(a5)
	jsr	CODE_C03C3C
	bra	CODE_D8ADFE
CODE_D8AE13:
	jsr	CODE_C10270
	rts

CODE_D8AE18:
	move.b	$17(a5), d0
	bpl	CODE_D8AE2D
	move.b	$16(a5), d0
	subq.b	#1, d0				; DEC A
	bne	CODE_D8AE2D
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	lea	DATA_80BD0D, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $01(a5)
	clr.b	$3A(a5)
	clr.b	(W+$00F2).w
CODE_D8AE2D:
	rts

CODE_D8AE45:
	addq.b	#1, (W+$00F2).w
	move.b	#$1D, d0
	move.b	d0, (W+$00F1).w
CODE_D8AE4D:
	move.b	#$06, d0
	rts

CODE_D8AE50:
	jsr	CODE_C1083B			; returns slot in d1 (X16), Z flag
	bne	CODE_D8AE67
	lea	(W).w, a0
	addq.b	#1, (W+$00F1).w
	addq.b	#1, (W+$00F2).w
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	#$1A, d0
	move.b	d0, $0A(a0,d1.w)
	clr.b	$0B(a0,d1.w)
CODE_D8AE67:
	bra	CODE_D8AE4D

CODE_D8AE69:
	move.b	#$05, d0
	rts

CODE_D8AE6C:
	jsr	CODE_C302C0
	addq.b	#1, (W+$00F2).w
	bra	CODE_D8AE4D

CODE_D8AE75:
	jsr	CODE_C302D0
	bcc	CODE_D8AE4D			; carry-return convention
	move.b	#$0A, d0
	move.b	d0, (W+$0BE8).w
	clr.b	(W+$0BE9).w
	move.b	#$06, d0
	move.b	d0, $01(a5)
	jsr	CODE_C30163
	clr.b	(W+$0BC6).w
	move.w	#$0166, d1			; REP #$10 : LDX #$0166
	btst	#6, $14(a5)			; BIT $14 : BVS
	bne	CODE_D8AE9A
	move.w	#$FE9A, d1
CODE_D8AE9A:
	STW	d1, $18(a5)			; STX $18 (X16, stays X16 after return)
	bra	CODE_D8AE4D

CODE_D8B035:
	jsr	CODE_D8B956
	jsr	CODE_C30163
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_D8B096
	move.b	#$4E, d0
	jsr	CODE_C031DA
	move.b	$3A(a5), d0
	bne	CODE_D8B052
	move.b	#$30, d0
	jsr	CODE_C30EB0
CODE_D8B052:
	moveq	#4, d1				; LDX #$04
	addq.b	#1, $3B(a5)			; INC $3B
	moveq	#0, d0				; REP #$20 : LDA $3B : AND #$00FF
	move.b	$3B(a5), d0
	cmpi.w	#$0003, d0
	bhs	CODE_D8B08F			; BCS
	LDWB	$05(a5), $06(a5), d0		; LDA $05
	LDWB	(W+$0C05).w, (W+$0C06).w, d3
	sub.w	d3, d0				; SEC : SBC.w $0C05
	bpl	CODE_D8B06E
	neg.w	d0				; EOR #$FFFF : INC
CODE_D8B06E:
	cmpi.w	#$0030, d0
	bhs	CODE_D8B08F			; BCS
	LDWB	$05(a5), $06(a5), d0
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d3
	sub.w	d3, d0				; SEC : SBC.w $1DC5
	cmpi.w	#$0080, d0
	bhs	CODE_D8B083			; BCS
	move.w	#$0166, d0
	bra	CODE_D8B086
CODE_D8B083:
	move.w	#$FE9A, d0
CODE_D8B086:
	STW	d0, $18(a5)
	move.w	#$06F0, d0
	STW	d0, $1A(a5)
	moveq	#2, d1				; LDX #$02
CODE_D8B08F:
	move.b	d1, $3A(a5)			; STX $3A (X8)
	moveq	#$2D, d1			; LDX #$2D
	move.b	d1, (W+$0BE8).w			; STX.w $0BE8 (X8: one byte)
CODE_D8B096:
	move.b	#$12, d0			; SEP #$30
	btst	#7, $1B(a5)			; BIT $1B : BPL
	beq	CODE_D8B0A0
	move.b	#$13, d0
CODE_D8B0A0:
	jsr	CODE_D8B9C1
	jsr	CODE_C102A9
	jsr	CODE_C32F77
	rts

CODE_D8B0AC:
	jsr	CODE_D8B956
	move.b	(W+$0C2E).w, d0
	beq	CODE_D8B115
	jsr	CODE_C30163
	subq.b	#1, (W+$0BE8).w
	bne	CODE_D8B115
	jsr	CODE_C1083B			; slot in d1 (X16), Z flag
	bne	CODE_D8B115
	move.b	#$1F, d0
	move.b	d0, (W+$00F1).w
	move.b	$0B(a5), d0
	beq	CODE_D8B0D2
	addq.b	#1, (W+$00F1).w			; INC.w $00F1 : INC.w $00F1
	addq.b	#1, (W+$00F1).w
CODE_D8B0D2:
	clr.b	(W+$00F2).w
	addq.b	#1, $3A(a5)			; INC $3A : INC $3A
	addq.b	#1, $3A(a5)
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	#$1A, d0
	move.b	d0, $0A(a0,d1.w)
	move.w	#$0030, d0			; REP #$20 : LDA #$0030
	moveq	#0, d2				; LDY $05 (Y16)
	LDWB	$05(a5), $06(a5), d2
	LDWB	(W+$0C05).w, (W+$0C06).w, d3
	cmp.w	d3, d2				; CPY.w $0C05
	blo	CODE_D8B0F0			; BCC
	move.w	#$0070, d0
CODE_D8B0F0:
	move.w	d1, -(sp)			; PHX
	jsr	CODE_C30EB0			; (PHP/PLP: flags not used afterwards)
	move.w	(sp)+, d1			; PLX
	LDWB	$05(a5), $06(a5), d0
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d3
	sub.w	d3, d0				; SEC : SBC.w $1DC5
	cmpi.w	#$00C0, d0
	blo	CODE_D8B108			; BCC
	move.w	#$00C0, d0
	bra	CODE_D8B110
CODE_D8B108:
	cmpi.w	#$0040, d0
	bhs	CODE_D8B110			; BCS
	move.w	#$0040, d0
CODE_D8B110:
	lea	(W).w, a0			; SEP #$20
	move.b	d0, $0B(a0,d1.w)		; STA.w $000B,x
CODE_D8B115:
	move.b	#$09, d0
	jmp	CODE_D8B9C1

CODE_D8B11A:
	move.b	(W+$00F2).w, d0
	beq	CODE_D8B133
	move.b	#$3F, d0
	jsr	CODE_C031DA
	move.b	#$08, d0
	move.b	d0, $33(a5)
	move.b	#$10, d0
	move.b	d0, $01(a5)
	clr.b	$3A(a5)
	move.b	#$0F, d0
	bra	CODE_D8B13B
CODE_D8B133:
	move.b	#$08, d0
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B : BEQ
	beq	CODE_D8B13B
	move.b	#$1C, d0
CODE_D8B13B:
	jmp	CODE_D8B9C1
