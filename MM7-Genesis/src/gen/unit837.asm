; ---------------------------------------------------------------------------
; unit837: Bank $D8 object code CODE_D8A9F3..CODE_D8ABB6 (round-2 stubs plus
;          the small helpers they call: AAC7, AB24, AB42, AB70, ABA3, and the
;          adjacent table targets AA61/AA80/AAB3).
; D = object slot (a5), DB = $80, A8 X8 unless noted.
; CODE_D8AB24 returns d0.b = parent's $37 byte (N/V are derived by callers
; with tst.b / btst #6, d0).
; ---------------------------------------------------------------------------

CODE_D8A9F3:
	move.b	#$01, d0
	jsr	CODE_D8AAC7
	moveq	#0, d1				; REP #$31 : LDX $34 (C=0)
	LDW	$34(a5), d1
	move.b	$17(a5), d0			; LDA $17 : AND #$0001
	andi.w	#$0001, d0
	not.w	d0				; EOR #$FFFF : INC
	addq.w	#1, d0
	lea	(W).w, a0
	LDW	$08(a0,d1.w), d3		; CLC : ADC $0008,x
	add.w	d3, d0
	STW	d0, $08(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_D8AB24
	btst	#6, d0				; BVC (V = bit 6 of parent's $37)
	beq	CODE_D8AA17
	clr.b	$02(a5)
	clr.b	$03(a5)
CODE_D8AA17:
	btst	#7, $17(a5)			; BIT $17 : BMI
	bne	CODE_D8AA23
	jsr	CODE_C03C17
	btst	#6, $17(a5)			; BIT $17 : BVS
	bne	CODE_D8AA27
CODE_D8AA23:
	jsr	CODE_C03C9E
CODE_D8AA27:
	rts

CODE_D8AA28:
	move.b	$03(a5), d0
	bne	CODE_D8AA32
	addq.b	#1, $14(a5)
	addq.b	#1, $14(a5)
	addq.b	#1, $03(a5)
CODE_D8AA32:
	jsr	CODE_D8AB24
	move.b	d0, $37(a5)
	andi.b	#$01, d0			; LSR (C = bit 0) : LDA #$00 : ADC #$02
	addq.b	#2, d0
	jsr	CODE_D8AAC7
	jsr	CODE_C03C17
	move.b	$37(a5), d0
	andi.b	#$10, d0
	bne	CODE_D8AA59
	subq.b	#1, $14(a5)
	subq.b	#1, $14(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
	move.b	#$12, d0
	jsr	CODE_C03C3C
	clr.b	$33(a5)
CODE_D8AA59:
	jsr	CODE_C03C9E
	jsr	CODE_D8AB12
	rts

CODE_D8AA61:
	jsr	CODE_D8AB31
	move.b	$03(a5), d0
	bne	CODE_D8AA78
	moveq	#0, d1				; REP #$10 : LDX $34
	LDW	$34(a5), d1
	lea	(W).w, a0
	move.b	$3A(a0,d1.w), d0		; LDA.w $003A,x ; SEP #$20 (X stays 16)
	bpl	CODE_D8AA78
	jsr	CODE_C108EF
	rts

CODE_D8AA78:
	jsr	CODE_C03C9E
	jsr	CODE_D8AB12
	rts

CODE_D8AA80:
	jsr	CODE_C30CAD
	move.b	$03(a5), d0
	bne	CODE_D8AAA8
	jsr	CODE_C1083B			; REP #$10 (X16 result in d1)
	bne	CODE_D8AAAC
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x (8-bit memory)
	move.b	#$33, d0
	move.b	d0, $0A(a0,d1.w)
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $0C(a0,d1.w)		; STA.w $000C,x (low byte of D)
	ror.w	#8, d0				; XBA
	move.b	d0, $0D(a0,d1.w)		; STA.w $000D,x (high byte of D)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	$36(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	addq.b	#1, $03(a5)
CODE_D8AAA8:
	move.b	#$01, d0
	move.b	d0, $3E(a5)
CODE_D8AAAC:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C03C9E
	rts

CODE_D8AAB3:
	jsr	CODE_C03C9E
	moveq	#0, d1				; REP #$10 : LDX $34
	LDW	$34(a5), d1
	lea	(W).w, a0
	move.b	(a0,d1.w), d0			; LDA.w $0000,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	tst.b	d0				; BNE
	bne	CODE_D8AAC6
	jsr	CODE_C108EF
CODE_D8AAC6:
	rts

CODE_D8AAC7:
	cmp.b	$33(a5), d0			; CMP $33
	beq	CODE_D8AAD1
	move.b	d0, $33(a5)
	jsr	CODE_C03C3C
CODE_D8AAD1:
	rts

CODE_D8AAD2:
	move.b	(W+$0C2E).w, d0
	beq	CODE_D8AB11
	jsr	CODE_C30450			; returns N/Z/C in flags
	beq	CODE_D8AB11
	move	sr, d7				; PHP
	move.b	$3D(a5), d0
	bne	CODE_D8AB0C
	move	d7, ccr				; PLP
	bmi	CODE_D8AAF7
	bcs	CODE_D8AB11
	move.b	#$19, d0
	jsr	CODE_C031DA
	move.b	#$20, d0
	move.b	d0, $3D(a5)
	move.b	$2E(a5), d0
	move.b	d0, $3C(a5)
	bra	CODE_D8AB11

CODE_D8AAF7:
	move.b	(W+$0C2E).w, d0
	beq	CODE_D8AB11
	addq.b	#1, (W+$0BCA).w
	jsr	CODE_C30C59
	move.b	#$0E, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
	rts

CODE_D8AB0C:
	move.b	$3C(a5), d0			; PLP discarded
	move.b	d0, $2E(a5)
CODE_D8AB11:
	rts

CODE_D8AB12:
	moveq	#0, d1				; REP #$10 : LDX $34
	LDW	$34(a5), d1
	lea	(W).w, a0
	move.b	$3E(a0,d1.w), d0		; LDA.w $003E,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	d0, $3E(a5)			; STA $3E (sets Z for BEQ)
	beq	CODE_D8AB23
	move.b	#$10, d0
	move.b	d0, $01(a5)
CODE_D8AB23:
	rts

CODE_D8AB24:
	moveq	#0, d1				; REP #$10 : LDX $34
	LDW	$34(a5), d1
	lea	(W).w, a0
	move.b	$37(a0,d1.w), d0		; LDA.w $0037,x : BIT.w $0037,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	tst.b	d0
	rts

CODE_D8AB31:
	moveq	#0, d1				; REP #$30 : LDX $34
	LDW	$34(a5), d1
	lea	(W).w, a0
	LDWB	$05(a0,d1.w), $06(a0,d1.w), d0	; LDA.w $0005,x (odd)
	move.b	d0, $05(a5)			; STA $05
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	LDW	$08(a0,d1.w), d0		; LDA.w $0008,x
	STW	d0, $08(a5)			; STA $08
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_D8AB42:
	jsr	CODE_C10889			; REP #$10 : returns slot in d1, Z flag
	bne	CODE_D8AB6D
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	$0A(a5), d0
	move.b	d0, $0A(a0,d1.w)
	move.b	$0B(a5), d0
	move.b	d0, $0B(a0,d1.w)
	move.b	$3A(a5), d0
	move.b	d0, $3A(a0,d1.w)
	move.b	$32(a5), d0
	move.b	d0, $32(a0,d1.w)
	move.w	a5, d0				; REP #$20 : TDC
	subi.w	#$8000, d0
	STW	d0, $34(a0,d1.w)		; STA.w $0034,x
	STW	d1, (W+$0000).w			; STX.w $0000
	move.w	#$0000, d0			; LDA #$0000
CODE_D8AB6D:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_D8AB70:
	move.b	d0, -(sp)			; PHA
	jsr	CODE_C108C5			; REP #$10 : slot in d1, Z flag
	bne	CODE_D8AB9F
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	#$15, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	(sp)+, d0			; PLA
	move.b	d0, $0B(a0,d1.w)
	move.w	a5, d0				; REP #$21 : TDC
	subi.w	#$8000, d0
	STW	d0, $2C(a0,d1.w)		; STA.w $002C,x
	LDW	(W+$0000).w, d0			; LDA.w $0000 (C=0)
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; ADC $05
	move.b	d0, $05(a0,d1.w)		; STA.w $0005,x (odd address)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	(W+$0002).w, d0			; LDA.w $0002
	LDW	$08(a5), d3
	add.w	d3, d0				; CLC : ADC $08
	STW	d0, $08(a0,d1.w)		; STA.w $0008,x
	andi.w	#$00FF, d1			; SEP #$32
	andi.w	#$00FF, d2
	rts

CODE_D8AB9F:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(sp)+, d0			; PLA
	rts

CODE_D8ABA3:
	move.b	$3B(a5), d0
	addq.b	#1, d0				; INC A
	cmpi.b	#$0C, d0
	bne	CODE_D8ABAC
	move.b	#$00, d0
CODE_D8ABAC:
	move.b	d0, $3B(a5)
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	DATA_80BC39, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts
