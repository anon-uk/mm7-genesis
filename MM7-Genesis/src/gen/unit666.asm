; ---------------------------------------------------------------------------
; unit666: Bank $C3 object routines, C32077..C34D53 (unported stubs of shard c3a).
; D = current object (a5), DB = $80.
; ---------------------------------------------------------------------------

JMPTBL666	macro	tbl			; JMP (tbl,x): d1.w = byte offset into dw table
	move.w	d1, d3
	add.w	d3, d3
	lea	\tbl, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)
	endm
JSRTBL666	macro	tbl
	move.w	d1, d3
	add.w	d3, d3
	lea	\tbl, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	endm

; -- CODE_C32077 (X8): JSR (table,x) ----------------------------------------
CODE_C32077:
	moveq	#0, d1
	move.b	$01(a5), d1
	JSRTBL666	DATA_C3207D_68k
	rts

; -- CODE_C32E6A (A16 X16) --------------------------------------------------
CODE_C32E6A:
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0
	cmpi.w	#$0FB0, d0
	bne	CODE_C32EA3
	; SEP #$20
	jsr	CODE_C1086D
	bne	CODE_C32E9D
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x
	move.b	#$08, d0
	move.b	d0, $0A(a0,d1.w)
CODE_C32E84:
	lea	(W).w, a0
	move.b	#$02, d0
	move.b	d0, $0B(a0,d1.w)
	; REP #$20
	move.w	#$1090, d0
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	move.w	#$0560, d0
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	move.w	#$0FB0, d0
	STW	d0, (W+$1DFC).w
CODE_C32E9D:
	; SEP #$20
	addq.b	#2, $02(a5)			; INC $02 : INC $02
CODE_C32EA3:
	rts

; -- CODE_C32EA4 (A16 X16) --------------------------------------------------
CODE_C32EA4:
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0
	cmpi.w	#$10B0, d0
	blo	CODE_C32ECE			; CMP : BCC
	move.w	#$10F0, d0
	STW	d0, (W+$0C50).w
	move.w	#$0070, d0
	jsr	CODE_C30E73
	; SEP #$20
	move.b	#$3C, d0
	move.b	d0, (W+$0BE8).w
	move.b	#$04, d0
	move.b	d0, (W+$00F1).w
	clr.b	(W+$00F2).w
	addq.b	#2, $02(a5)			; INC $02 : INC $02
CODE_C32ECE:
	rts

; -- CODE_C32ECF (A8 X8): dispatch on $00F2 ----------------------------------
CODE_C32ECF:
	move.b	(W+$00F2).w, d0
	add.b	d0, d0				; ASL
	moveq	#0, d1				; TAX
	move.b	d0, d1
	JMPTBL666	DATA_C32ED7_68k

; -- CODE_C32F50 (A16 X16): drops its return address when $0B8E < 0 ----------
CODE_C32F50:
	LDW	(W+$0B8E).w, d0
	tst.w	d0
	bpl	CODE_C32F5D
	addq.l	#4, sp				; PLA (drop JSR return)
	jsr	CODE_C108EF
	rts					; RTL
CODE_C32F5D:
	move.w	#$0FB0, d0
	STW	d0, (W+$1DFA).w
	move.w	#$1160, d0
	STWB	d0, $05(a5), $06(a5)
	move.w	#$059A, d0
	STW	d0, $08(a5)
	; SEP #$20
	clr.b	(W+$00F2).w
	move.b	#$80, d0
	move.b	d0, $00(a5)
	rts

; -- CODE_C33128 (A8): PLA PLA drops the JSR return when $0B8F < 0 -----------
CODE_C33128:
	move.b	(W+$0B8F).w, d0
	bpl	CODE_C33134
CODE_C3312D:
	addq.l	#4, sp				; PLA : PLA (drop JSR return)
	jsr	CODE_C108EF
	rts					; RTL
CODE_C33134:
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$00, d0
	move.b	d0, $34(a5)
	jsr	CODE_C03C3C
	; REP #$20
	move.w	#$1184, d0
	STWB	d0, $05(a5), $06(a5)
	move.w	#$05A0, d0
	STW	d0, $08(a5)
	rts					; returns with A16

; -- CODE_C331E4 (A8 X8) ----------------------------------------------------
CODE_C331E4:
	move.b	(W+$00F2).w, d0
	cmpi.b	#$03, d0
	bne.s	CODE_C331FB
	addq.b	#1, (W+$00F2).w
	move.b	$14(a5), d0
	eori.b	#$40, d0
	move.b	d0, $14(a5)
	; REP #$30
	jmp	CODE_C331C1
CODE_C331FB:
	cmpi.b	#$0A, d0
	bne.s	CODE_C33204
	move.b	#$01, d0
	move.b	d0, (W+$0BEF).w
CODE_C33204:
	rts

; -- CODE_C33247 (A16) ------------------------------------------------------
CODE_C33247:
	move.w	#$1100, d0
	STW	d0, (W+$1DFA).w
	jsr	CODE_C30EE7
	rts

; -- CODE_C33281 ------------------------------------------------------------
CODE_C33281:
	addq.b	#1, $02(a5)
	rts

; -- CODE_C332AC (A8 X8) ----------------------------------------------------
CODE_C332AC:
	jsr	CODE_C1028F
	jsr	CODE_C32F7B
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq.s	CODE_C332C5
	move.b	#$02, d0
	jsr	CODE_C33347
	move.b	$0B(a5), d0
	add.b	d0, d0				; ASL
	moveq	#0, d1				; TAX
	move.b	d0, d1
	JMPTBL666	DATA_C332CA_68k
CODE_C332C5:
	move.b	#$03, d0
	jmp	CODE_C33347

; -- CODE_C332E5 (X8) -------------------------------------------------------
CODE_C332E5:
	moveq	#0, d1
	move.b	$02(a5), d1
	JMPTBL666	DATA_C332EA_68k

; -- CODE_C33352 (X8) -------------------------------------------------------
CODE_C33352:
	moveq	#0, d1
	move.b	$01(a5), d1
	JMPTBL666	DATA_C33357_68k

; -- CODE_C33DA9 (A16 -> A8) ------------------------------------------------
CODE_C33DA9:
	LDW	$1A(a5), d0
	cmpi.w	#$FC00, d0
	bhs.s	CODE_C33DB8			; CMP : BCS
	addi.w	#$0010, d0			; CLC : ADC #$0010
	STW	d0, $1A(a5)
CODE_C33DB8:
	; SEP #$20
	jsr	CODE_C102CD
	subq.b	#1, $33(a5)
	bne.s	CODE_C33DC6
	move.b	#$80, d0
	move.b	d0, $35(a5)
CODE_C33DC6:
	rts

; -- CODE_C33E14 (X8) -------------------------------------------------------
CODE_C33E14:
	moveq	#0, d1
	move.b	$0B(a5), d1
	JMPTBL666	DATA_C33E19_68k

; -- CODE_C34B3E (A8 X8) ----------------------------------------------------
CODE_C34B3E:
	moveq	#0, d1
	move.b	$03(a5), d1
	JSRTBL666	DATA_C34B63_68k
	move.b	(W+$0C4F).w, d0
	andi.b	#$08, d0
	bne.s	CODE_C34B4C
	clr.b	$3A(a5)
CODE_C34B4C:
	addq.b	#1, $3A(a5)
	move.b	$3A(a5), d0
	cmpi.b	#$3C, d0
	blo.s	CODE_C34B62			; CMP : BCC
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$01, d0
	moveq	#1, d1				; LDX #$01
	jsr	CODE_C02655
CODE_C34B62:
	rts

; -- CODE_C34C27 (X8) -------------------------------------------------------
CODE_C34C27:
	moveq	#0, d1
	move.b	$03(a5), d1
	JSRTBL666	DATA_C34C31_68k
	jsr	CODE_C10301
	rts

; -- CODE_C34CEC (X8) -------------------------------------------------------
CODE_C34CEC:
	moveq	#0, d1
	move.b	$03(a5), d1
	JSRTBL666	DATA_C34CF6_68k
	jsr	CODE_C10301
	rts

; -- CODE_C34D53 (X8) -------------------------------------------------------
CODE_C34D53:
	moveq	#0, d1
	move.b	$02(a5), d1
	JMPTBL666	DATA_C34D58_68k

DATA_C3207D_68k:
	dc.l	CODE_C32083, CODE_C32116, CODE_C3290E
DATA_C32ED7_68k:
	dc.l	CODE_C32EEB, CODE_C32F0C, CODE_C32EFD, CODE_C32EFD
	dc.l	CODE_C32EFD, CODE_C32F02, CODE_C32EF9, CODE_C32F08
	dc.l	CODE_C32EFD, CODE_C32E16
DATA_C332CA_68k:
	dc.l	CODE_C332E4, CODE_C332CE
DATA_C332EA_68k:
	dc.l	CODE_C332F0, CODE_C3331B, CODE_C33338
DATA_C33357_68k:
	dc.l	CODE_C3335F, CODE_C33371, CODE_C33450, CODE_C33591
DATA_C33E19_68k:
	dc.l	CODE_C33E1D, CODE_C34370
DATA_C34B63_68k:
	dc.l	CODE_C34B6D, CODE_C34B7D, CODE_C34B93, CODE_C34BA9, CODE_C34BF4
DATA_C34C31_68k:
	dc.l	CODE_C34C39, CODE_C34C89, CODE_C34CBB, CODE_C34CE1
DATA_C34CF6_68k:
	dc.l	CODE_C34CFC, CODE_C34D20, CODE_C34D48
DATA_C34D58_68k:
	dc.l	CODE_C34D5E, CODE_C34D5F, CODE_C34EC0
