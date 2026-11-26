; ---------------------------------------------------------------------------
; unit830: Bank $D8 object code CODE_D8A7E2..CODE_D8B020 (round-2 stubs)
; D = object slot (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_D8A7E2:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8A7F3_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8A7F3,x)
	jsr	CODE_C30450
	jsr	CODE_C03C9E
	jsr	CODE_D8AB12
	rts

DATA_D8A7F3_68k:
	dc.l	CODE_D8A801
	dc.l	CODE_D8A823
	dc.l	CODE_D8A865
	dc.l	CODE_D8A885
	dc.l	CODE_D8A8BE
	dc.l	CODE_D8A8E2
	dc.l	CODE_D8A91A

CODE_D8A947:
	jsr	CODE_D8AB31
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8A953_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8A953,x)
	jsr	CODE_D8AB12
	rts

DATA_D8A953_68k:
	dc.l	CODE_D8A957
	dc.l	CODE_D8A976

CODE_D8A999:
	jsr	CODE_C30450
	jsr	CODE_C3054F
	jsr	CODE_D8AB31
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8A9AD_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8A9AD,x)
	jsr	CODE_D8AB12
	rts

DATA_D8A9AD_68k:
	dc.l	CODE_D8A9B3
	dc.l	CODE_D8A9F3
	dc.l	CODE_D8AA28

CODE_D8AA61:
	jsr	CODE_D8AB31
	move.b	$03(a5), d0
	bne	CODE_D8AA78
	LDW	$34(a5), d1			; REP #$10 : LDX.b $34 (16-bit)
	lea	(W).w, a0
	move.b	$3A(a0,d1.w), d0		; LDA.w $003A,x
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
	jsr	CODE_C1083B			; REP #$10 ; returns slot in d1, Z = ok
	bne	CODE_D8AAAC
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	#$33, d0
	move.b	d0, $0A(a0,d1.w)
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $0C(a0,d1.w)		; STA.w $000C,x
	ror.w	#8, d0				; XBA
	move.b	d0, $0D(a0,d1.w)		; STA.w $000D,x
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
	LDW	$34(a5), d1			; REP #$10 : LDX.b $34
	lea	(W).w, a0
	move.b	(a0,d1.w), d0			; LDA.w $0000,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	tst.b	d0
	bne	CODE_D8AAC6
	jsr	CODE_C108EF
CODE_D8AAC6:
	rts

; -- CODE_D8ACF1: object init -------------------------------------------------
CODE_D8ACF1:
	move.b	(DATA_80DD6B+$02).l, d0
	move.b	d0, $03(a5)
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$25(a5)
	clr.b	(W+$0BEA).w
	clr.b	$37(a5)
	clr.b	$38(a5)
	addq.b	#1, (W+$0BC6).w
	move.b	#$02, d0
	move.b	d0, $01(a5)
	clr.b	$3A(a5)
	clr.b	$3B(a5)
	clr.b	$2F(a5)
	clr.b	$29(a5)
	move.b	#$40, d0
	move.b	d0, $15(a5)
	move.b	d0, $1C(a5)
	move.b	#$4A, d0
	move.b	d0, $12(a5)
	move.b	#$08, d0
	move.b	d0, $14(a5)
	move.b	d0, $33(a5)
	clr.b	$2E(a5)
	clr.b	$32(a5)
	clr.b	$35(a5)
	move.b	#$04, d0
	move.b	d0, $31(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	#$0F, d0
	add.b	$0B(a5), d0			; CLC : ADC $0B
	move.b	d0, $30(a5)
	move.b	#$68, d0
	moveq	#$40, d1
	jsr	CODE_C008F4
	move.b	#$74, d0
	moveq	#$60, d1
	jsr	CODE_C008F4
	move.b	#$0D, d0
	move.b	d0, $34(a5)
	jsr	CODE_C03C3C
	clr.w	$18(a5)				; REP #$20 : STZ.b $18
	clr.b	$1D(a5)				; STZ.b $1D (16-bit, odd address)
	clr.b	$1E(a5)
	clr.w	$1A(a5)
	move.w	#$C77F, d0			; LDA #DATA_81C77F : STA $2C
	STW	d0, $2C(a5)
	move.w	#$B2E6, d0			; LDA #DATA_80B2E6 : STA $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	LDW	(W+$1DC8).w, d0
	subi.w	#$0040, d0			; SEC : SBC #$0040
	STW	d0, $08(a5)
	move.w	#$F800, d0
	STW	d0, $1A(a5)
	moveq	#$3C, d1			; LDX #$3C (X8)
	move.b	d1, (W+$0BE8).w		; STX.w $0BE8 (8-bit)
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	bne	CODE_D8ADB1
	move.w	#$1E60, d1			; REP #$30 : LDX #$1E60
CODE_D8AD7D:
	lea	(W).w, a0
	moveq	#0, d0
	move.b	$0A(a0,d1.w), d0
	cmpi.w	#$001F, d0
	bne	CODE_D8AD9C
	moveq	#0, d0
	move.b	(a0,d1.w), d0			; LDA.w $0000,x : AND #$00FF
	beq	CODE_D8AD9C
	move.l	a5, -(sp)			; PHD
	lea	(W).w, a5			; TXA : TCD
	adda.w	d1, a5
	move.w	d1, -(sp)			; PHX
	jsr	CODE_C108DE
	move.w	(sp)+, d1			; PLX
	movea.l	(sp)+, a5			; PLD
CODE_D8AD9C:
	move.w	d1, d0				; TXA
	addi.w	#$0010, d0			; CLC : ADC #$0010
	move.w	d0, d1				; TAX
	cmpi.w	#$1F60, d1
	blo	CODE_D8AD7D
	move.w	#$0017, d0
	STW	d0, (W+$00BA).w
	clr.w	(W+$00BC).w
	rts

CODE_D8ADB1:
	move.w	#$0600, d0
	STW	d0, (W+$1DFA).w
	move.w	#$0640, d0
	STW	d0, (W+$0C50).w
	move.w	#$0070, d0
	jsr	CODE_C30E73
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$F6, d0
	moveq	#3, d2				; LDY #$03
	jsr	CODE_C031B7
	rts

CODE_D8ADCF:
	addq.b	#1, $2F(a5)
	moveq	#0, d1
	move.b	$3A(a5), d1			; LDX $3A
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8ADD6_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_D8ADD6,x)

DATA_D8ADD6_68k:
	dc.l	CODE_D8ADE0
	dc.l	CODE_D8ADFE
	dc.l	CODE_D8ADF0
	dc.l	CODE_D8AE03
	dc.l	CODE_D8AE18

CODE_D8AE2E:
	addq.b	#1, $2F(a5)
	move.b	(W+$00F2).w, d0
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8AE3B_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8AE3B,x)
	jmp	CODE_D8B9C1

DATA_D8AE3B_68k:
	dc.l	CODE_D8AE45
	dc.l	CODE_D8AE50
	dc.l	CODE_D8AE69
	dc.l	CODE_D8AE6C
	dc.l	CODE_D8AE75

CODE_D8AE9E:
	move.b	(W+$0BE9).w, d0
	cmpi.b	#$05, d0
	bhs	CODE_D8AEAA
	jsr	CODE_D8B974
	bra	CODE_D8AEAD

CODE_D8AEAA:
	jsr	CODE_D8BA6B
CODE_D8AEAD:
	move.b	$35(a5), d0
	bne	CODE_D8AEFB
	subq.b	#1, (W+$0BE8).w
	bne	CODE_D8AEFB
	move.b	#$0A, d0
	move.b	d0, (W+$0BE8).w
	addq.b	#1, $29(a5)
	move.b	#$08, d0
	move.b	d0, $01(a5)
	clr.b	$3A(a5)
	move.b	(W+$0BC9).w, d0
	beq	CODE_D8AECC
	jsr	CODE_C30163
CODE_D8AECC:
	move.b	d0, $3B(a5)
	move.w	#$04E6, d1			; REP #$10 : LDX #$04E6
	addq.b	#1, (W+$0BE9).w
	move.b	(W+$0BE9).w, d0
	cmpi.b	#$05, d0
	blo	CODE_D8AEE4
	move.b	#$0A, d0
	move.b	d0, $01(a5)
	move.w	#$05A8, d1
CODE_D8AEE4:
	move	sr, -(sp)			; JSL C1023D does PHP...PLP: N/Z/C of the caller survive
	jsr	CODE_C1023D
	move	(sp)+, ccr
	bpl	CODE_D8AEED
	move.w	#$06F0, d1
CODE_D8AEED:
	STW	d1, $1A(a5)			; STX.b $1A
	move.b	#$40, d0
	andi.b	#$BF, $14(a5)			; TRB $14
	btst	#7, $19(a5)			; BIT $19 : BMI
	bne	CODE_D8AEFB
	move.b	#$40, d0
	ori.b	#$40, $14(a5)			; TSB $14
CODE_D8AEFB:
	andi.w	#$00FF, d2			; SEP #$30
	move.b	#$10, d0
	moveq	#0, d1
	move.b	$3A(a5), d1			; LDX $3A : BNE
	bne	CODE_D8AF05
	move.b	#$2A, d0
CODE_D8AF05:
	jmp	CODE_D8B9C1

CODE_D8AF08:
	jsr	CODE_D8B974
	jsr	CODE_D8BA3F
	move.b	$05(a5), d0
	move.b	d0, (W+$0010).w
	move.b	$06(a5), d0
	move.b	d0, (W+$0011).w
	jsr	CODE_C102A9
	jsr	CODE_C32F77
	move.b	$3B(a5), d0
	beq	CODE_D8AF2E
	move.b	(W+$0010).w, d0
	move.b	d0, $05(a5)
	move.b	(W+$0011).w, d0
	move.b	d0, $06(a5)
CODE_D8AF2E:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_D8AF6E
	move.b	#$4E, d0
	jsr	CODE_C031DA
	clr.b	$29(a5)
	move.b	(W+$0BE9).w, d0
	cmpi.b	#$04, d0
	bne	CODE_D8AF47
	jsr	CODE_C30163
CODE_D8AF47:
	clr.b	$3A(a5)
	move.b	#$2A, d0
	move.b	d0, $34(a5)
	move.b	#$03, d0
	moveq	#0, d1
	move.b	$35(a5), d1			; LDX $35 : BEQ
	beq	CODE_D8AF5F
	addq.b	#1, $3A(a5)
	move.b	#$10, d0
	move.b	d0, $34(a5)
	btst	#6, $17(a5)			; BIT $17 : BVS
	bne	CODE_D8AF5F
	move.b	#$2D, d0
CODE_D8AF5F:
	jsr	CODE_C03C3C
	move.b	#$06, d0
	move.b	d0, $01(a5)
	btst	#6, $17(a5)			; BIT $17 : BVS
	bne	CODE_D8AF6E
	clr.b	$35(a5)
	rts

CODE_D8AF6E:
	move.b	#$04, d0
	moveq	#0, d1
	move.b	$3A(a5), d1			; LDX $3A : BNE
	bne	CODE_D8AF8A
	move.b	$3B(a5), d0
	beq	CODE_D8AF82
	move.b	#$12, d0
	btst	#7, $1B(a5)			; BIT $1B : BPL
	beq	CODE_D8AF8A
	move.b	#$13, d0
	bra	CODE_D8AF8A

CODE_D8AF82:
	move.b	#$12, d0
	btst	#7, $1B(a5)			; BIT $1B : BPL
	beq	CODE_D8AF8A
	move.b	#$13, d0
CODE_D8AF8A:
	jmp	CODE_D8B9C1

CODE_D8AF8D:
	jsr	CODE_D8BA6B
	jsr	CODE_D8BA3F
	move.b	$05(a5), d0
	move.b	d0, (W+$0010).w
	move.b	$06(a5), d0
	move.b	d0, (W+$0011).w
	jsr	CODE_C102A9
	jsr	CODE_C32F77
	move.b	$3B(a5), d0
	beq	CODE_D8AFB3
	move.b	(W+$0010).w, d0
	move.b	d0, $05(a5)
	move.b	(W+$0011).w, d0
	move.b	d0, $06(a5)
CODE_D8AFB3:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_D8AFE1
	move.b	#$4E, d0
	jsr	CODE_C031DA
	move.b	#$2A, d0
	move.b	d0, $34(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	move.b	(W+$0BE9).w, d0
	cmpi.b	#$06, d0
	bne	CODE_D8AFDB
	clr.b	(W+$0BE9).w
	jsr	CODE_C30163
	move.b	#$0C, d0
	bra	CODE_D8AFDD

CODE_D8AFDB:
	move.b	#$06, d0
CODE_D8AFDD:
	move.b	d0, $01(a5)
	clr.b	$29(a5)
CODE_D8AFE1:
	bra	CODE_D8AF6E

CODE_D8AFE3:
	jsr	CODE_C30163
	move.b	#$08, d0
	move.b	d0, $33(a5)
	btst	#6, $17(a5)			; BIT $17 : BVC
	beq	CODE_D8B000
	move.b	$16(a5), d0
	subq.b	#1, d0				; DEC
	bne	CODE_D8B000
	move.b	#$1E, d0
	move.b	d0, $36(a5)
	move.b	#$01, d0
	move.b	d0, (W+$0004).w
	jsr	CODE_D8B9DE
CODE_D8B000:
	btst	#7, $17(a5)			; BIT $17 : BPL
	beq	CODE_D8B01B
	move.b	$16(a5), d0
	subq.b	#1, d0				; DEC
	bne	CODE_D8B01B
	move.b	#$06, d0
	move.b	d0, $01(a5)
	move.w	#$0166, d1			; REP #$10 : LDX #$0166
	btst	#6, $14(a5)			; BIT $14 : BVS
	bne	CODE_D8B019
	move.w	#$FE9A, d1
CODE_D8B019:
	STW	d1, $18(a5)			; STX.b $18
CODE_D8B01B:
	move.b	#$10, d0
	jmp	CODE_D8B9C1

CODE_D8B020:
	jsr	CODE_D8B8F6
	jsr	CODE_D8B913
	addq.b	#1, $2F(a5)
	moveq	#0, d1
	move.b	$3A(a5), d1			; LDX $3A
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8B02D_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_D8B02D,x)

DATA_D8B02D_68k:
	dc.l	CODE_D8B035
	dc.l	CODE_D8B035
	dc.l	CODE_D8B0AC
	dc.l	CODE_D8B11A
