; ---------------------------------------------------------------------------
; unit504: Bank $C2 enemy sub-handlers & helpers (CODE_C21F71..CODE_C2220A).
; D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C21F71:
	jsr	CODE_C100F0
	bcc	CODE_C21F7C
	jsr	CODE_C108EF
	rts

CODE_C21F7C:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C21F9C_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C10301
	move.b	$25(a5), d0
	andi.b	#$0C, d0			; BIT #$0C : BEQ
	beq	CODE_C21F9B
	eori.b	#$40, $14(a5)
	; REP #$20
	LDW	$18(a5), d0
	neg.w	d0				; EOR #$FFFF : INC
	STW	d0, $18(a5)
CODE_C21F9B:
	rts

DATA_C21F9C_68k:
	dc.l	CODE_C21FA6
	dc.l	CODE_C22006
	dc.l	CODE_C22045
	dc.l	CODE_C2206E
	dc.l	CODE_C2209D

CODE_C21FA6:
	move.b	$03(a5), d0
	bne	CODE_C21FBA
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	clr.b	$25(a5)
	addq.b	#1, $29(a5)
	move.b	#$5D, d0
	jsr	CODE_C031DA
	addq.b	#1, $03(a5)
CODE_C21FBA:
	jsr	CODE_C03C17
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C21FD7
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	; REP #$20
	LDW	$1A(a5), d0
	neg.w	d0				; EOR #$FFFF : INC
	lsr.w	#1, d0				; LSR
	STW	d0, $1A(a5)
	; SEP #$20
CODE_C21FD7:
	move.b	$25(a5), d0
	andi.b	#$01, d0
	beq	CODE_C21FE1
	clr.b	$1A(a5)
	clr.b	$1B(a5)
CODE_C21FE1:
	; REP #$20
	LDW	$1A(a5), d0
	bpl	CODE_C21FF5
	cmpi.w	#$FB00, d0			; CMP #$FB00 : BCS
	bhs	CODE_C21FF5
	move.w	#$FB00, d0
	STW	d0, $1A(a5)
	; SEP #$20
	clr.b	$1C(a5)
CODE_C21FF5:
	; SEP #$20
	jsr	CODE_C102A9
	bsr	CODE_C2218C
	bsr	CODE_C221A8
	jsr	CODE_C03C9E
	rts

CODE_C22006:
	move.b	$03(a5), d0
	bne	CODE_C22014
	move.b	#$02, d0
	move.b	d0, $32(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	addq.b	#1, $03(a5)
CODE_C22014:
	jsr	CODE_C03C17
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C22036
	; REP #$20
	LDW	$1A(a5), d0
	neg.w	d0				; EOR #$FFFF : INC
	STW	d0, $1A(a5)
	; SEP #$20
	subq.b	#1, $32(a5)
	bne	CODE_C22036
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	bra	CODE_C22040

CODE_C22036:
	jsr	CODE_C102A9
	bsr	CODE_C2218C
	bsr	CODE_C221A8
CODE_C22040:
	jsr	CODE_C03C9E
	rts

CODE_C22045:
	move.b	$03(a5), d0
	bne	CODE_C2204D
	clr.b	$29(a5)
	addq.b	#1, $03(a5)
CODE_C2204D:
	jsr	CODE_C03C17
	move.b	$25(a5), d0
	andi.b	#$02, d0
	bne	CODE_C2205F
	move.b	#$00, d0
	move.b	d0, $02(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
CODE_C2205F:
	jsr	CODE_C10257
	bsr	CODE_C2218C
	bsr	CODE_C221A8
	jsr	CODE_C03C9E
	rts

CODE_C2206E:
	move.b	$03(a5), d0
	bne	CODE_C2207E
	move.b	#$09, d0
	jsr	CODE_C03C3C
	move.b	#$01, d0
	move.b	d0, $32(a5)
	addq.b	#1, $03(a5)
CODE_C2207E:
	subq.b	#1, $32(a5)
	bne	CODE_C22098
	; REP #$20
	move.w	#$A9A6, d0			; LDA #DATA_80A9A6
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	; SEP #$20
	jsr	CODE_C3054F
	jsr	CODE_C10165
	jsr	CODE_C108EF
	rts

CODE_C22098:
	jsr	CODE_C03C9E
	rts

CODE_C2209D:
	move.b	$03(a5), d0
	bne	CODE_C220A9
	move.b	#$08, d0
	jsr	CODE_C03C3C
	addq.b	#1, $03(a5)
CODE_C220A9:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bpl	CODE_C220C7
	; REP #$20
	move.w	#$A9A6, d0			; LDA #DATA_80A9A6
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	; SEP #$20
	jsr	CODE_C3054F
	jsr	CODE_C10165
	jsr	CODE_C108EF
	rts

CODE_C220C7:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	bne	CODE_C220D1
	jsr	CODE_C102A9
CODE_C220D1:
	bsr	CODE_C2218C
	bsr	CODE_C221A8
	jsr	CODE_C03C9E
	rts

CODE_C220DC:
	move.b	$02(a5), d0
	bne	CODE_C220E8
	move.b	#$0A, d0
	jsr	CODE_C03C3C
	addq.b	#1, $02(a5)
CODE_C220E8:
	jsr	CODE_C03C17
	; REP #$10 (X16)
	LDW	$2C(a5), d1			; LDX $2C (even)
	lea	(W).w, a0
	move.b	$14(a0,d1.w), d0		; LDA $0014,x
	move.b	d0, $14(a5)
	; REP #$20 (A16 X16)
	move.b	$06(a0,d1.w), d0		; LDA $0005,x
	lsl.w	#8, d0
	move.b	$05(a0,d1.w), d0
	STWB	d0, $05(a5), $06(a5)		; STA $05 (odd)
	move.b	$09(a0,d1.w), d0		; LDA $0008,x
	lsl.w	#8, d0
	move.b	$08(a0,d1.w), d0
	STW	d0, $08(a5)			; STA $08 (even)
	move.b	$01(a0,d1.w), d0		; LDA $0000,x (16-bit)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	tst.w	d0				; BNE from 16-bit LDA
	bne	CODE_C2210D
	jsr	CODE_C108EF
	rts

CODE_C2210D:
	jsr	CODE_C03C9E
	rts

CODE_C22112:
	; REP #$10 (A8 X16)
	move.b	d0, -(sp)			; PHA
	jsr	CODE_C10889			; returns X16 in d1, Z=1 on success
	bne	CODE_C22135
	move.b	(sp)+, d0			; PLA
	lea	(W).w, a0
	move.b	d0, $0B(a0,d1.w)		; STA $000B,x
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$0C, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	STW	d1, $2C(a5)			; STX $2C (even)
	; REP #$20
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $2C(a0,d1.w)		; STA $002C,x
	ror.w	#8, d0
	move.b	d0, $2D(a0,d1.w)
	ror.w	#8, d0
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.w	#$0000, d0			; LDA #$0000 (sets Z=1 for caller)
	rts

CODE_C22135:
	move.b	(sp)+, d0			; PLA
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$01, d0			; sets Z=0 for caller
	rts

CODE_C2213B:
	move.b	$35(a5), d0
	bne	CODE_C2215D
	move.b	$14(a5), d0
	move.b	d0, $1D(a5)
	jsr	CODE_C30163
	move.b	$1D(a5), d0
	move.b	$14(a5), d3
	eor.b	d3, d0
	bne	CODE_C22152
	move.b	$1D(a5), d0
	move.b	d0, $14(a5)
	rts

CODE_C22152:
	addq.b	#1, $35(a5)
	move.b	#$10, d0
	move.b	d0, $36(a5)
	move.b	$1D(a5), d0
	move.b	d0, $14(a5)
	rts

CODE_C2215D:
	subq.b	#1, $36(a5)
	bne	CODE_C2217F
	move.b	#$10, d0
	move.b	d0, $36(a5)
	move.b	$34(a5), d0
	beq	CODE_C2217F
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq	CODE_C2216F
	ori.b	#$80, d0
CODE_C2216F:
	bsr	CODE_C22112
	bne	CODE_C2217F
	subq.b	#1, $34(a5)
	moveq	#0, d1
	move.b	$34(a5), d1			; LDX $34
	lea	(DATA_80A9AF).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
CODE_C2217F:
	rts

CODE_C22180:
	move.b	$34(a5), d0
	cmpi.b	#$03, d0
	bne	CODE_C2218B
	move.b	d1, d0				; TXA
	jsr	CODE_C03C3C
CODE_C2218B:
	rts

CODE_C2218C:
	moveq	#$0A, d1			; LDX #$0A
	moveq	#$10, d2			; LDY #$10
	jsr	CODE_C30189
	bcc	CODE_C2219D
	move.b	#$06, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts

CODE_C2219D:
	subq.b	#1, $36(a5)
	bne	CODE_C221A7
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C221A7:
	rts

CODE_C221A8:
	jsr	CODE_C30450
	jsr	CODE_C15DB5
	bvs	CODE_C221BB
	beq	CODE_C221BA
	move.b	#$06, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C221BA:
	rts

CODE_C221BB:
	addq.l	#4, sp				; PLA : PLA (drop caller return addr)
	jsr	CODE_C108EF
	rts

CODE_C221C2:
	move.b	$0B(a5), d0
	btst	#6, $0B(a5)			; BIT $0B : BVC
	beq	CODE_C221CB
	addq.b	#3, d0				; CLC : ADC #$03
CODE_C221CB:
	andi.b	#$0F, d0
	subq.b	#1, d0				; DEC
	lsl.b	#1, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX (X8 -> high byte 0)
	; REP #$31 (A16, X16, C=0)
	lea	(DATA_80A9BF).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, (W+$0000).w			; STA $0000
	lea	(DATA_80A9B3).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, (W+$0002).w			; STA $0002
	btst	#6, $14(a5)			; BIT $13 (A16: bit 14 = bit 6 of $14) : BVS
	bne	CODE_C221F3
	LDW	(W+$0000).w, d0
	neg.w	d0				; EOR #$FFFF : INC
	STW	d0, (W+$0000).w
	LDW	(W+$0002).w, d0
	neg.w	d0				; EOR #$FFFF : INC
CODE_C221F3:
	; C=0 here (REP #$31 cleared C; EOR/INC/STA/LDA do not touch C)
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; ADC $05 (C=0 -> sets X=C)
	STWB	d0, $05(a5), $06(a5)		; preserves X
	move.w	#$FFFC, d0			; preserves X
	LDW	$08(a5), d3			; preserves X
	addx.w	d3, d0				; ADC $08 (live C from ADC $05)
	STW	d0, $08(a5)
	LDW	(W+$0000).w, d0
	STW	d0, $18(a5)
	lea	(DATA_80A9CB).l, a0
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, $1A(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts
