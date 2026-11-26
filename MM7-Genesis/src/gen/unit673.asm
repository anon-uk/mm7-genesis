; ---------------------------------------------------------------------------
; unit673: Bank $C3 enemy handlers (CODE_C36AE6..CODE_C37802, stub list c3a).
; D = current object (a5), DB = $80. Entry A8 X8 unless noted.
; INC/DEC/STZ on memory use the accumulator width (M flag).
; ---------------------------------------------------------------------------

; -- CODE_C36AE6: init (falls out via RTS) ------------------------------------
CODE_C36AE6:
	move.b	(WRAM7E+$7E5D).l, d0		; LDA $7EFE5D
	move.b	d0, $32(a5)
	or.b	$14(a5), d0
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	(WRAM7E+$7D5D).l, d0		; LDA $7EFD5D
	move.b	d0, $15(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	#$5A, d0
	move.b	d0, $12(a5)
	move.b	#$02, d0
	move.b	d0, $31(a5)
	move.b	#$04, d0
	move.b	d0, $2E(a5)
	move.b	#$02, d0
	move.b	d0, $30(a5)
	clr.b	$33(a5)
	clr.b	$29(a5)
	clr.b	$2F(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	; BIT $14 : REP #$20 : ... BVC
	move.w	#$C7E1, d0			; LDA #DATA_80C7E1
	STWB	d0, $23(a5), $24(a5)
	clr.w	$1A(a5)				; STZ $1A
	btst	#6, $14(a5)			; V = bit 6 of $14
	beq	CODE_C36B2F_lo			; BVC
	move.w	#$01E0, d0
	bra	CODE_C36B2F
CODE_C36B2F_lo:
	move.w	#$FE20, d0
CODE_C36B2F:
	STW	d0, $18(a5)
	; SEP #$20
	move.b	#$02, d0
	move.b	d0, $01(a5)
	rts

CODE_C36B38:
	jsr	CODE_C102A9
	jsr	CODE_C10301
	move.b	$25(a5), d0
	move.b	d0, d3				; BIT #$0C
	andi.b	#$0C, d3
	beq	CODE_C36B5A
	; REP #$20
	LDW	$18(a5), d0
	neg.w	d0				; EOR #$FFFF : INC
	STW	d0, $18(a5)
	; SEP #$20
	move.b	$14(a5), d0
	eori.b	#$40, d0
	move.b	d0, $14(a5)
	move.b	$25(a5), d0
CODE_C36B5A:
	move.b	d0, d3				; BIT #$02
	andi.b	#$02, d3
	beq	CODE_C36B7A
	move.b	#$00, d0
	move.b	d0, $1A(a5)
	move.b	#$06, d0
	move.b	d0, $1B(a5)
	move.b	#$43, d0
	jsr	CODE_C031DA
	move.b	#$08, d0
	moveq	#0, d1
	move.b	$33(a5), d1			; LDX $33
	bne	CODE_C36B76
	move.b	#$09, d0
	move.b	d0, $33(a5)
CODE_C36B76:
	jsr	CODE_C03C3C
CODE_C36B7A:
	rts

; -- CODE_C36BC9: init, returns A16 X16 ---------------------------------------
CODE_C36BC9:
	addq.b	#1, $01(a5)			; INC $01
	addq.b	#1, $01(a5)
	move.b	#$02, d0
	move.b	d0, $0F(a5)
	move.b	#$00, d0
	move.b	d0, $3A(a5)
	move.b	d0, $3B(a5)
	ror.w	#8, d0				; XBA
	; REP #$10 (X16)
	move.w	#$C7EA, d2			; LDY #DATA_80C7EA
	STWB	d2, $23(a5), $24(a5)
	move.b	#$28, d0
	move.b	d0, $3A(a5)
	move.w	#$000D, d1			; LDX #$000D
	lea	(WRAM7E+$7D00).l, a0
	move.b	(a0,d1.w), d0			; LDA $7EFD00,x
	move.b	d0, $15(a5)
	lea	(WRAM7E+$7E00).l, a0
	move.b	(a0,d1.w), d0			; LDA $7EFE00,x
	ori.b	#$36, d0
	move.b	d0, $14(a5)
	move.b	#$00, d0
	LDWB	$0B(a5), $0C(a5), d1		; LDX $0B (16-bit)
	cmpi.w	#$0010, d1
	bhs	CODE_C36BFF
	move.b	#$40, d0
CODE_C36BFF:
	or.b	d0, $14(a5)			; TSB $14
	move.b	#$02, d0
	move.b	d0, $31(a5)
	move.b	#$09, d0
	move.b	d0, $12(a5)
	move.w	d2, -(sp)			; PHY
	move.b	#$12, d0
	jsr	CODE_C03C3C
	move.w	(sp)+, d2			; PLY
	; REP #$31 (A16 X16, C=0)
	LDWB	$0B(a5), $0C(a5), d0
	andi.w	#$001F, d0
	add.w	d0, d0				; ASL
	add.w	d0, d0				; ASL
	move.w	d0, d1				; TAX
	lea	(DATA_80E913).l, a0		; odd ROM offset: byte reads
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0			; LDA DATA_80E913,x
	STW	d0, $18(a5)
	move.b	3(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0			; LDA DATA_80E913+$02,x
	STW	d0, $1A(a5)
	rts					; returns A16 X16
CODE_C36C28:
	jsr	CODE_C102CD
	rts

; -- CODE_C36C38 --------------------------------------------------------------
CODE_C36C38:
	move.b	(WRAM7E+$7D5D).l, d0		; LDA $7EFD5D
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E5D).l, d0		; LDA $7EFE5D
	ori.b	#$20, d0
	or.b	$14(a5), d0
	move.b	d0, $14(a5)
	move.b	#$5A, d0
	move.b	d0, $12(a5)
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	d0, $2E(a5)
	clr.b	$30(a5)
	move.b	#$03, d0
	move.b	d0, $31(a5)
	clr.b	$0F(a5)
	clr.b	$2F(a5)
	; REP #$10 : LDX $3C (unused) : LDX #DATA_80C7EE : STX $23 : SEP #$10
	move.w	#$C7EE, d1
	STWB	d1, $23(a5), $24(a5)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C03C9E
	move.b	#$03, d0
	moveq	#0, d1
	move.b	$3F(a5), d1			; LDX $3F
	cmpi.b	#$0F, d1
	bmi	CODE_C36C79
	cmpi.b	#$12, d1
	bpl	CODE_C36C79
	move.b	#$0A, d0
CODE_C36C79:
	jsr	CODE_C03C3C
	move.b	#$27, d0
	jsr	CODE_C031DA
	rts
CODE_C36C84:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JSR (DATA_C36C96,x)
	add.w	d3, d3
	lea	DATA_C36C96_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E
	jsr	CODE_C30450
	jsr	CODE_C3054F
	rts

DATA_C36C96_68k:
	dc.l	CODE_C36C9E
	dc.l	CODE_C36D05
	dc.l	CODE_C36D19
	dc.l	CODE_C36D3A

; -- CODE_C36D53 --------------------------------------------------------------
CODE_C36D53:
	; REP #$10 (X16)
	move.w	#$0008, d2			; LDY #$0008
CODE_C36D58:
	move.w	$32(a5,d2.w), d1		; LDX $32,y (even)
	ror.w	#8, d1
	lea	(W).w, a0
	move.b	#$04, d0
	move.b	d0, $01(a0,d1.w)		; STA $0001,x
	subq.w	#2, d2				; DEY : DEY
	bpl	CODE_C36D58
	LDW	$0C(a5), d1			; LDX $0C
	lea	(W).w, a0
	move.b	#$04, d0
	move.b	d0, $01(a0,d1.w)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C108EF
	rts

; -- CODE_C36F45 --------------------------------------------------------------
CODE_C36F45:
	clr.b	$02(a5)
	clr.b	$03(a5)
	addq.b	#1, $01(a5)			; INC $01
	addq.b	#1, $01(a5)
	move.b	#$19, d0
	move.b	d0, $12(a5)
	move.b	(WRAM7E+$7D27).l, d0		; LDA $7EFD27
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E27).l, d0		; LDA $7EFE27
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	$0B(a5), d0
	add.b	d0, d0				; ASL
	moveq	#0, d1				; TAX
	move.b	d0, d1
	lea	(DATA_80C7F2).l, a0
	move.b	1(a0,d1.w), d0			; LDA DATA_80C7F2+$01,x
	or.b	d0, $14(a5)			; TSB $14
	move.b	(a0,d1.w), d0			; LDA DATA_80C7F2,x
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $31(a5)
	; REP #$30 (A16 X16)
	moveq	#0, d0
	move.b	$0B(a5), d0			; LDA $0B : AND #$00FF
	add.w	d0, d0				; ASL
	add.w	d0, d0				; ASL
	move.w	d0, d1				; TAX
	lea	(DATA_80C7FA).l, a0
	LDW	(a0,d1.w), d0			; LDA DATA_80C7FA,x (even)
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; CLC : ADC $05
	STWB	d0, $05(a5), $06(a5)
	cmpi.w	#$0C20, d0
	bne	CODE_C36F90
	LDW	$02(a5), d3			; INC $02 (16-bit)
	addq.w	#1, d3
	STW	d3, $02(a5)
CODE_C36F90:
	lea	(DATA_80C7FA).l, a0
	LDW	2(a0,d1.w), d0			; LDA DATA_80C7FA+$02,x
	LDW	$08(a5), d3
	add.w	d3, d0				; CLC : ADC $08
	STW	d0, $08(a5)
	cmpi.w	#$0340, d0
	bne	CODE_C36F9F
	LDW	$02(a5), d3			; INC $02 (16-bit)
	addq.w	#1, d3
	STW	d3, $02(a5)
CODE_C36F9F:
	rts					; returns A16 X16

; -- CODE_C36FA0 --------------------------------------------------------------
CODE_C36FA0:
	move.b	$16(a5), d0
	subq.b	#1, d0				; DEC
	bne	CODE_C36FC2
	btst	#6, $17(a5)			; BIT $17 : BVS
	bne	CODE_C36FB9
	tst.b	$17(a5)				; BPL
	bpl	CODE_C36FC2
	; REP #$10
	LDW	$38(a5), d1			; LDX $38
	lea	(W).w, a0
	addq.b	#1, $1B(a0,d1.w)		; INC $001B,x
	jsr	CODE_C108EF
	addq.l	#4, sp				; PLA : PLA (drops the JSR return address)
	rts
CODE_C36FB9:
	move.b	$02(a5), d0
	cmpi.b	#$02, d0
	bne	CODE_C36FC2
	addq.b	#1, (W+$0BEE).w			; INC $0BEE
CODE_C36FC2:
	rts

; -- CODE_C37077 --------------------------------------------------------------
CODE_C37077:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	bne	CODE_C370AC
	addq.b	#1, $02(a5)			; INC $02
	move.b	#$7B, d0
	move.b	d0, $12(a5)
	move.b	#$00, d0
	move.b	d0, $0F(a5)
	move.b	#$29, d0
	move.b	d0, $14(a5)
	clr.b	$15(a5)
	move.b	#$02, d0
	move.b	d0, $31(a5)
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	; REP #$21 (A16, C=0)
	move.w	#$C832, d0			; LDA #DATA_80C832
	STWB	d0, $23(a5), $24(a5)
	lea	(DATA_80E893).l, a0		; odd ROM offset: byte reads
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0			; LDA DATA_80E893,x
	add.w	d0, d0				; ASL
	STW	d0, $18(a5)
	move.b	3(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0			; LDA DATA_80E893+$02,x
	add.w	d0, d0				; ASL
	STW	d0, $1A(a5)
	; SEP #$20
	move.b	#$04, d0
	jsr	CODE_C03C3C
CODE_C370AC:
	jsr	CODE_C102CD
	jsr	CODE_C03C9E
	jsr	CODE_C3054F
	bne	CODE_C370BE
	move.b	$0E(a5), d0
	bne	CODE_C370C2
CODE_C370BE:
	jsr	CODE_C108EF
CODE_C370C2:
	rts
CODE_C370C3:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JMP (DATA_C370C8,x)
	add.w	d3, d3
	lea	DATA_C370C8_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C370C8_68k:
	dc.l	CODE_C370CE
	dc.l	CODE_C37111
	dc.l	CODE_C3711E

CODE_C3714A:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JSR (DATA_C37154,x)
	add.w	d3, d3
	lea	DATA_C37154_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E
	rts

DATA_C37154_68k:
	dc.l	CODE_C37162
	dc.l	CODE_C37199
	dc.l	CODE_C371BA
	dc.l	CODE_C371D0
	dc.l	CODE_C371F9
	dc.l	CODE_C37210
	dc.l	CODE_C37223

; -- CODE_C376D2 --------------------------------------------------------------
CODE_C376D2:
	move.b	#$4C, d0
	jsr	CODE_C302A5
	move.b	d0, $35(a5)
	clr.b	$2F(a5)
	clr.b	$29(a5)
	move.b	#$FF, d0
	move.b	d0, $33(a5)
	move.b	$0B(a5), d0
	bmi	CODE_C37726
	; REP #$20
	move.w	#$C893, d0			; LDA #DATA_80C893
	STWB	d0, $23(a5), $24(a5)
	; SEP #$21 (A8, carry set: not used afterwards)
	move.b	#$18, d0
	move.b	d0, $36(a5)
	move.b	#$04, d0
	move.b	d0, $31(a5)
	clr.b	$34(a5)
	move.b	#$05, d0
	jsr	CODE_C37B86
	jsr	CODE_C03C17
	move.b	$14(a5), d0
	ori.b	#$30, d0
	addq.b	#2, d0				; INC : INC
	move.b	d0, $14(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	$0B(a5), d0
	bne	CODE_C3771C
	move.b	#$49, d0
	jsr	CODE_C031DA
	jsr	CODE_C37BCA
	rts
CODE_C3771C:
	move.b	$0B(a5), d0
	cmpi.b	#$03, d0
	beq	CODE_C37725
	jsr	CODE_C37BCA
CODE_C37725:
	rts
CODE_C37726:
	; REP #$20
	move.w	#$C89B, d0			; LDA #DATA_80C89B
	STWB	d0, $23(a5), $24(a5)
	; SEP #$20
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$08, d0
	move.b	d0, $0F(a5)
	move.b	#$02, d0
	move.b	d0, $30(a5)
	move.b	#$03, d0
	move.b	d0, $31(a5)
	move.b	#$06, d0
	move.b	d0, $2E(a5)
	move.b	#$06, d0
	jsr	CODE_C37B86
	move.b	$0B(a5), d0
	andi.b	#$0F, d0
	move.b	d0, $0B(a5)
	rts
CODE_C3774F:
	jsr	CODE_C100F0
	bcc	CODE_C3775A
	jsr	CODE_C108EF
	rts
CODE_C3775A:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JSR (DATA_C37760,x)
	add.w	d3, d3
	lea	DATA_C37760_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

DATA_C37760_68k:
	dc.l	CODE_C37762

; -- CODE_C377D3 --------------------------------------------------------------
CODE_C377D3:
	move.b	$35(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JSR (DATA_C37807,x)
	add.w	d3, d3
	lea	DATA_C37807_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C3054F
	jsr	CODE_C30450
	jsr	CODE_C15DB5			; flags in, V out
	bvs	CODE_C37802
	beq	CODE_C377FA
	bmi	CODE_C377F4
	move.b	#$0E, d0
	move.b	d0, d3				; TRB $14
	not.b	d3
	and.b	d3, $14(a5)
	bra	CODE_C377FA
CODE_C377F4:
	move.b	#$12, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C377FA:
	jsr	CODE_C03C9E
	jsr	CODE_C37BB8
	rts
CODE_C37802:
	jsr	CODE_C108EF
	rts

DATA_C37807_68k:
	dc.l	CODE_C3781F
	dc.l	CODE_C37858
	dc.l	CODE_C378B6
	dc.l	CODE_C378E8
	dc.l	CODE_C3791C
	dc.l	CODE_C3794D
	dc.l	CODE_C37984
	dc.l	CODE_C379F1
	dc.l	CODE_C37A37
	dc.l	CODE_C37AA0
	dc.l	CODE_C37AC9
	dc.l	CODE_C37B0E
