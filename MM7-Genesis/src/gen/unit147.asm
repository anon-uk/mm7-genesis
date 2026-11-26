; ---------------------------------------------------------------------------
; unit147: bank C3 scroll/palette-script helpers (CODE_C3D854 .. CODE_C3FF6B)
; and bank D8 routines (CODE_D88B00, CODE_D8EB0E .. CODE_D8EBDB).
; Translated from build/work/unit147.txt. D varies (object pages), so direct
; page operands use a5. DB = $80 throughout.
; ---------------------------------------------------------------------------

; Local helper: a0 = Genesis address of DB=$80 : d3.w (low RAM below $8000,
; bank $80 ROM from $8000). Keeps all data registers and flags-independent X.
CODE_C3D861_db80:
	movea.w	d3, a0				; sign-extended
	tst.w	d3
	bmi.s	CODE_C3D861_db80rom
	adda.l	#W, a0
	rts
CODE_C3D861_db80rom:
	adda.l	#SNESROM+$10000, a0		; $FFFFxxxx + $110000 = SNESROM+xxxx
	rts

; -- CODE_C3D854 ---------------------------------------------------------------
CODE_C3D854:
	jsr	CODE_C100F0			; returns SNES carry in C
	bcc.s	CODE_C3D860
	jsr	CODE_C108DE
CODE_C3D860:
	rts

; -- CODE_C3D861 ---------------------------------------------------------------
CODE_C3D861:
	move.b	$02(a5), d1			; LDX $02 (X8)
	bne	CODE_C3D895
	move.b	$0B(a5), d1			; LDX $0B : BPL
	bpl.s	CODE_C3D87C
	LDW	(W+$0C04).w, d0			; LDA $0C04 : SEC : SBC #$0180
	move.w	d0, d3
	subi.w	#$0180, d0
	STW	d0, (W+$0C04).w
	cmpi.w	#$0180, d3			; BCS (no borrow)
	bhs	CODE_C3D88B
	LDW	(W+$0C06).w, d3			; DEC $0C06 (16)
	subq.w	#1, d3
	STW	d3, (W+$0C06).w
	bra	CODE_C3D88B

CODE_C3D87C:
	LDW	(W+$0C04).w, d0			; LDA #$0180 : CLC : ADC $0C04
	addi.w	#$0180, d0
	scs	d4
	STW	d0, (W+$0C04).w
	tst.b	d4				; BCC
	beq.s	CODE_C3D88B
	LDW	(W+$0C06).w, d3			; INC $0C06 (16)
	addq.w	#1, d3
	STW	d3, (W+$0C06).w
CODE_C3D88B:
	move.b	(W+$1DC6).w, d0			; LDA $1DC5 (16, odd)
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	LDW	(W+$1DFA).w, d3			; CMP $1DFA
	cmp.w	d3, d0
	bne	CODE_C3D8D8
	move.b	$03(a5), d3			; INC $02 (16)
	lsl.w	#8, d3
	move.b	$02(a5), d3
	addq.w	#1, d3
	move.b	d3, $02(a5)
	lsr.w	#8, d3
	move.b	d3, $03(a5)
CODE_C3D895:
	move.b	(W+$0050).w, d1			; LDX $0050 (X8)
	bne	CODE_C3D8D8
	move.b	$0F(a5), d1			; REP #$10 : LDX $0E (16)
	lsl.w	#8, d1
	move.b	$0E(a5), d1
	move.w	d1, d3
	bsr	CODE_C3D861_db80		; a0 = $80:X
	move.b	1(a0), d0			; LDA $0000,x
	lsl.w	#8, d0
	move.b	(a0), d0
	STW	d0, (W+$1DFA).w
	move.b	3(a0), d0			; LDA $0002,x
	lsl.w	#8, d0
	move.b	2(a0), d0
	STW	d0, (W+$1DFC).w
	move.b	5(a0), d0			; LDA $0004,x
	lsl.w	#8, d0
	move.b	4(a0), d0
	STW	d0, (W+$1DFE).w
	move.b	7(a0), d0			; LDA $0006,x
	lsl.w	#8, d0
	move.b	6(a0), d0
	STW	d0, (W+$1E00).w
	move.w	#$0003, d0
	STW	d0, (W+$1E02).w
	jsr	CODE_C30EE7
	clr.b	(W+$0BBF).w			; SEP #$20 : STZ (8)
	clr.b	(W+$0BC0).w
	clr.b	(W+$0BC1).w
	clr.b	(W+$0BC2).w
	clr.b	(W+$0BC3).w
	clr.b	(W+$0BC6).w
	jsr	CODE_C108DE
CODE_C3D8D8:
	rts

; -- CODE_C3DE65: state dispatch on $01 (D = object) ----------------------------
CODE_C3DE65:
	move.b	$01(a5), d1			; LDX $01 (X8)
	move.w	d1, d3				; JMP (DATA_C3DE6A,x)
	add.w	d3, d3
	lea	DATA_C3DE6A_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3DE6A_68k:				; X = 0,2
	dc.l	CODE_C3DE6E
	dc.l	CODE_C3DE91

CODE_C3DE6E:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	$0B(a5), d0			; LDA $0B : ASL : TAX (X8)
	add.b	d0, d0
	move.b	d0, d1
	lea	DATA_80DC1E, a0			; REP #$30 : LDA DATA_80DC1E,x
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	move.w	d0, d1				; TAX (16)
	addq.w	#2, d0				; INC : INC
	move.b	d0, $0E(a5)			; STA $0E (16)
	ror.w	#8, d0
	move.b	d0, $0F(a5)
	ror.w	#8, d0
	move.w	d1, d3
	bsr	CODE_C3D861_db80		; a0 = $80:X
	move.b	(a0), d0			; SEP #$20 : LDA $0000,x
	move.b	d0, $04(a5)
	move.b	1(a0), d0			; LDA $0001,x
	move.b	d0, $07(a5)
	move.b	#$01, d0
	move.b	d0, $03(a5)
	rts					; returns X16 (d1.w = pointer)

CODE_C3DE91:
	subq.b	#1, $03(a5)			; DEC $03
	bne	CODE_C3DEAE
	move.b	$0F(a5), d3			; LDA ($0E) (8)
	lsl.w	#8, d3
	move.b	$0E(a5), d3
	bsr	CODE_C3D861_db80
	move.b	(a0), d0
	jsr	CODE_C02D96
	subq.b	#1, $07(a5)			; DEC $07
	bne	CODE_C3DEA4
	jsr	CODE_C108EF
	rts

CODE_C3DEA4:
	move.b	$0F(a5), d3			; INC $0E (16)
	lsl.w	#8, d3
	move.b	$0E(a5), d3
	addq.w	#1, d3
	move.b	d3, $0E(a5)
	lsr.w	#8, d3
	move.b	d3, $0F(a5)
	move.b	$04(a5), d0
	move.b	d0, $03(a5)
CODE_C3DEAE:
	rts

; -- CODE_C3FF6B: load palette set from DATA_80FB04 by $0B73 / $0B7E -----------
CODE_C3FF6B:
	moveq	#0, d0
	move.b	(W+$0B73).w, d0			; LDA $0B73 : AND #$00FF
	add.w	d0, d0				; ASL : TAX
	move.w	d0, d1
	moveq	#0, d0
	move.b	(W+$0B7E).w, d0			; LDA $0B7E : AND #$00FF
	move.b	d0, (W+$0000).w			; STA $0000 (16)
	clr.b	(W+$0001).w
	move.w	d0, d3				; ASL : ADC $0000 (ASL carry is 0)
	add.w	d0, d0
	add.w	d3, d0
	lea	DATA_80FB04, a0			; CLC : ADC DATA_80FB04,x
	move.b	1(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	add.w	d3, d0
	move.w	d0, d1				; TAX
	move.b	(a0,d1.w), d0			; SEP #$20 : LDA DATA_80FB04,x
	move.w	d1, -(sp)			; PHX
	jsr	CODE_C008E8
	move.w	(sp)+, d1			; PLX
	lea	DATA_80FB04, a0			; REP #$20 : LDA DATA_80FB04+1,x
	move.b	2(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	1(a0,d1.w), d0
	STW	d0, (W+$0300).w
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_D88B00 (not run): init $7F:C000 HDMA-style tables -------------------
CODE_D88B00:
	move.w	#$0004, d0			; PHP : REP #$30
	STW	d0, (W+$0BF0).w
	clr.w	(W+$0BF2).w
	clr.w	(W+$0BF4).w
	clr.w	(W+$0BF6).w
	move.w	#$0015, d2
	jsr	CODE_C0076F
	move.w	#$001C, d2
	jsr	CODE_C0076F
	clr.w	(W+$0BF8).w
	move.w	#$0102, d0			; STA.l $7FC018
	lea	(SRAM7F+$C000).l, a1
	move.b	d0, $18(a1)
	move.b	#$01, $19(a1)
	moveq	#0, d1				; LDX #$0000 : TXY
	moveq	#0, d2
CODE_D88B2E:
	lea	(SRAM7F+$C000).l, a1
	move.w	#$007F, d0
	move.b	d0, $0C(a1,d1.w)		; STA $7FC00C,x (16)
	move.b	#$00, $0D(a1,d1.w)
	move.b	d0, $2C(a1,d1.w)		; STA $7FC02C,x
	move.b	#$00, $2D(a1,d1.w)
	move.b	d0, $0F(a1,d1.w)		; STA $7FC00F,x
	move.b	#$00, $10(a1,d1.w)
	move.b	d0, $2F(a1,d1.w)		; STA $7FC02F,x
	move.b	#$00, $30(a1,d1.w)
	move.w	#$C018, d0
	move.b	d0, $01(a1,d1.w)		; STA $7FC001,x
	move.b	#$C0, $02(a1,d1.w)
	move.b	d0, $04(a1,d1.w)		; STA $7FC004,x
	move.b	#$C0, $05(a1,d1.w)
	move.b	d0, $0D(a1,d1.w)		; STA $7FC00D,x
	move.b	#$C0, $0E(a1,d1.w)
	move.b	d0, $10(a1,d1.w)		; STA $7FC010,x
	move.b	#$C0, $11(a1,d1.w)
	addq.w	#1, d0				; INC -> $C019
	move.b	d0, $21(a1,d1.w)		; STA $7FC021,x
	move.b	#$C0, $22(a1,d1.w)
	move.b	d0, $24(a1,d1.w)		; STA $7FC024,x
	move.b	#$C0, $25(a1,d1.w)
	move.b	d0, $2D(a1,d1.w)		; STA $7FC02D,x
	move.b	#$C0, $2E(a1,d1.w)
	move.b	d0, $30(a1,d1.w)		; STA $7FC030,x
	move.b	#$C0, $31(a1,d1.w)
	move.w	d2, d0				; TYA : CLC : ADC #$C100
	addi.w	#$C100, d0
	move.b	d0, $07(a1,d1.w)		; STA $7FC007,x
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, $08(a1,d1.w)
	move.b	d0, $0A(a1,d1.w)		; STA $7FC00A,x
	move.b	d3, $0B(a1,d1.w)
	addi.w	#$0100, d0			; CLC : ADC #$0100
	move.b	d0, $27(a1,d1.w)		; STA $7FC027,x
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, $28(a1,d1.w)
	move.b	d0, $2A(a1,d1.w)		; STA $7FC02A,x
	move.b	d3, $2B(a1,d1.w)
	move.w	#$0000, d0
	move.b	d0, $13(a1,d1.w)		; STA $7FC013,x
	move.b	d0, $14(a1,d1.w)
	move.b	d0, $33(a1,d1.w)		; STA $7FC033,x
	move.b	d0, $34(a1,d1.w)
	move.w	#$0200, d2			; LDY #$0200
	move.w	d1, d0				; TXA : CLC : ADC #$0040 : TAX
	addi.w	#$0040, d0
	move.w	d0, d1
	cmpi.w	#$0080, d0
	bne	CODE_D88B2E
	move.b	(W+$0923).w, d0			; SEP #$20
	eori.b	#$40, d0
	move.b	d0, (W+$0923).w
	move.b	(W+$092A).w, d0
	eori.b	#$40, d0
	move.b	d0, (W+$092A).w
	jsr	CODE_D88BAF
	andi.w	#$00FF, d1			; PLP (assumes an X8 caller)
	andi.w	#$00FF, d2
	rts

; -- CODE_D8EB0E: state dispatch on $01 ----------------------------------------
CODE_D8EB0E:
	move.b	$01(a5), d1			; LDX $01 (X8)
	move.w	d1, d3				; JSR (DATA_D8EB14,x)
	add.w	d3, d3
	lea	DATA_D8EB14_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

DATA_D8EB14_68k:				; X = 0,2,..,$0A
	dc.l	CODE_D8EB20
	dc.l	CODE_D8EBA6
	dc.l	CODE_D8EBE0
	dc.l	CODE_D8EC02
	dc.l	CODE_D8EC37
	dc.l	CODE_D8ECBD

CODE_D8EB20:
	move.b	#$80, d0
	move.b	d0, $00(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	$0B(a5), d0
	beq	CODE_D8EB66
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$20, d0
	move.b	d0, $15(a5)
	move.b	#$3A, d0
	move.b	d0, $12(a5)
	move.b	#$24, d0
	move.b	d0, $14(a5)
	move.b	#$20, d0
	jsr	CODE_C03C3C
	move.w	#$0970, d0			; REP #$20
	move.b	d0, $05(a5)			; STA $05 (16)
	move.b	#$09, $06(a5)
	move.w	#$0290, d0
	move.b	d0, $08(a5)			; STA $08 (16)
	move.b	#$02, $09(a5)
	move.w	#$C176, d0			; LDA #DATA_81C176 (SNES low word)
	move.b	d0, $2C(a5)
	move.b	#$C1, $2D(a5)
	move.b	#$20, d1			; SEP #$20 : LDX #$20
	move.b	#$52, d0
	jsr	CODE_C008F4
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

CODE_D8EB66:
	move.b	#$06, d0
	move.b	d0, $01(a5)
	move.b	#$60, d0
	move.b	d0, $15(a5)
	move.b	#$74, d0
	move.b	d0, $12(a5)
	move.b	#$2E, d0
	move.b	d0, $14(a5)
	move.b	#$08, d0
	jsr	CODE_C03C3C
	move.w	#$0948, d0			; REP #$20
	move.b	d0, $05(a5)
	move.b	#$09, $06(a5)
	move.w	#$0288, d0
	move.b	d0, $08(a5)
	move.b	#$02, $09(a5)
	move.w	#$D181, d0			; LDA #DATA_81D181 (SNES low word)
	move.b	d0, $2C(a5)
	move.b	#$D1, $2D(a5)
	move.b	#$70, d1			; SEP #$20 : LDX #$70
	move.b	#$A5, d0
	jsr	CODE_C008F4
	clr.b	(W+$0BE8).w
	clr.b	(W+$0BE9).w
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

CODE_D8EBA6:
	move.b	(W+$0BE8).w, d0
	cmpi.b	#$04, d0
	blo	CODE_D8EBCC
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$12(a5)
	move.b	#$25, d0
	jsr	CODE_C03C3C
	move.w	#$B89B, d0			; REP #$20 : LDA #DATA_81B89B (SNES low word)
	move.b	d0, $2C(a5)
	move.b	#$B8, $2D(a5)
	move.w	#$0800, d0
	move.b	d0, $1A(a5)
	move.b	#$08, $1B(a5)
	jsr	CODE_C03A99			; SEP #$20
	rts

CODE_D8EBCC:
	move.b	(W+$0BE9).w, d0
	beq.s	CODE_D8EBD7
	move.b	#$40, d0			; TSB $14
	or.b	d0, $14(a5)
	bra.s	CODE_D8EBDB

CODE_D8EBD7:
	move.b	#$40, d0			; TRB $14
	andi.b	#$BF, $14(a5)
CODE_D8EBDB:
	jsr	CODE_C03C9E
	rts
