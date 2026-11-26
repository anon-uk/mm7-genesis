; ---------------------------------------------------------------------------
; unit141: bank C3 object routines CODE_C337F7 .. CODE_C33B36.
; Translated from build/work/unit141.txt. D (a5) = current object.
; X-indexed object accesses use a0 = W (SNES $0000) with d1.w as the index.
; ---------------------------------------------------------------------------

; -- CODE_C337F7: spawn a $1A object (free slot from $10C0), bump $F2/$F1 ------
CODE_C337F7:
	jsr	CODE_C1083B			; JSL; Z = found, X16 = object
	bne.s	CODE_C3380B
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$1A, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	addq.b	#1, (W+$F2).w			; INC $00F2
	addq.b	#1, (W+$F1).w			; INC $00F1
CODE_C3380B:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

; -- CODE_C3380E: state dispatch on $02 (D=1A00) -------------------------------
CODE_C3380E:
	move.b	$02(a5), d1			; LDX $02 (X8)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3381C_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_C3381C,x)
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

DATA_C3381C_68k:
	dc.l	CODE_C33820
	dc.l	CODE_C3384C

CODE_C33820:
	move.b	#$68, d0
	move.b	d0, $14(a5)
	move.b	#$40, d0
	move.b	d0, $15(a5)
	move.b	#$73, d0
	move.b	d0, $12(a5)
	move.b	#$10, d0
	jsr	CODE_C03C3C
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	#$02, d0
	move.b	d0, $02(a5)
	moveq	#$40, d1			; LDX #$40
	move.b	#$A4, d0
	jsr	CODE_C008F4
	move.w	#(DATA_81D0B2&$FFFF), d0	; REP #$20 : LDA #DATA_81D0B2
	move.b	d0, $2C(a5)			; STA $2C (16)
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, $2D(a5)
	rts

CODE_C3384C:
	move.b	$0D(a5), d1			; REP #$30 : LDX $0C (16)
	lsl.w	#8, d1
	move.b	$0C(a5), d1
	lea	(W).w, a0
	move.b	$06(a0,d1.w), d0		; LDA $0005,x : CLC : ADC #$0000
	lsl.w	#8, d0
	move.b	$05(a0,d1.w), d0
	move.b	d0, $05(a5)			; STA $05
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, $06(a5)
	move.b	$09(a0,d1.w), d0		; LDA $0008,x : CLC : ADC #$0000
	lsl.w	#8, d0
	move.b	$08(a0,d1.w), d0
	move.b	d0, $08(a5)			; STA $08
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, $09(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$F2).w, d0			; LDA $00F2
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C33871_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_C33871,x)
	jsr	CODE_C03C17
	rts

DATA_C33871_68k:
	dc.l	CODE_C33900, CODE_C33900, CODE_C33900, CODE_C33900	; $00
	dc.l	CODE_C33900, CODE_C33900, CODE_C33900, CODE_C338FA
	dc.l	CODE_C33900, CODE_C33901, CODE_C33900, CODE_C33900	; $08
	dc.l	CODE_C33900, CODE_C33900, CODE_C33900, CODE_C33900
	dc.l	CODE_C33900, CODE_C33900, CODE_C33900, CODE_C33900	; $10
	dc.l	CODE_C33900, CODE_C33900, CODE_C33900, CODE_C338FA
	dc.l	CODE_C33900, CODE_C33901, CODE_C33900, CODE_C33900	; $18
	dc.l	CODE_C33900, CODE_C33900, CODE_C33900, CODE_C33900
	dc.l	CODE_C33900, CODE_C338FA, CODE_C33900, CODE_C33901	; $20
	dc.l	CODE_C33916, CODE_C33920, CODE_C33900, CODE_C33900
	dc.l	CODE_C337F7, CODE_C33900, CODE_C33908, CODE_C33900	; $28
	dc.l	CODE_C3390F, CODE_C338F1, CODE_C33900, CODE_C338FA
	dc.l	CODE_C33900, CODE_C33901, CODE_C33916, CODE_C3394D	; $30
	dc.l	CODE_C33900, CODE_C33900, CODE_C33900, CODE_C33901
	dc.l	CODE_C33900, CODE_C33900, CODE_C33900, CODE_C33900	; $38
	dc.l	CODE_C33900, CODE_C33900, CODE_C33900, CODE_C33900

CODE_C338F1:
	move.b	#$10, d0
	jsr	CODE_C03C3C
	bra	CODE_C337F7

CODE_C338FA:
	move.b	#$13, d0
	jsr	CODE_C03C3C
CODE_C33900:
	rts

CODE_C33901:
	move.b	#$10, d0
	jsr	CODE_C03C3C
	rts

CODE_C33908:
	move.b	#$14, d0
	jsr	CODE_C03C3C
	rts

CODE_C3390F:
	move.b	#$17, d0
	jsr	CODE_C03C3C
	rts

CODE_C33916:
	move.b	#$15, d0
	jsr	CODE_C03C3C
	addq.b	#1, (W+$F2).w			; INC $00F2
	rts

; -- CODE_C33920 / C3394D: spawn a $47 object (subtype 3 / 4) at D's position -
CODE_C33920:
	jsr	CODE_C10889			; JSL; Z = found, X16 = object
	bne.s	CODE_C3394A
	addq.b	#1, (W+$F2).w			; INC $00F2
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$47, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$03, d0
	move.b	d0, $0B(a0,d1.w)
	bra	CODE_C3394D_common

CODE_C3394A:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C3394D:
	jsr	CODE_C10889
	bne.s	CODE_C33977
	addq.b	#1, (W+$F2).w			; INC $00F2
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$47, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$04, d0
	move.b	d0, $0B(a0,d1.w)
; shared tail of both routines (identical SNES code)
CODE_C3394D_common:
	move.b	$06(a5), d0			; REP #$20 : LDA $05 (16)
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, $06(a0,d1.w)
	move.b	$09(a5), d0			; LDA $08
	lsl.w	#8, d0
	move.b	$08(a5), d0
	subi.w	#$0015, d0			; SEC : SBC #$0015
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, $09(a0,d1.w)
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $0C(a0,d1.w)		; STA $000C,x
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, $0D(a0,d1.w)
CODE_C33977:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C3397A: state dispatch on $02 (D=1A40) -------------------------------
CODE_C3397A:
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C33984_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_C33984,x)
	jsr	CODE_C03C9E
	rts

DATA_C33984_68k:
	dc.l	CODE_C33988
	dc.l	CODE_C339A9

CODE_C33988:
	move.b	(WRAM7E+$FD70-$8000).l, d0	; LDA.l $7EFD70
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$FE70-$8000).l, d0	; LDA.l $7EFE70
	ori.b	#$60, d0
	move.b	d0, $14(a5)
	move.b	#$75, d0
	move.b	d0, $12(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	#$02, d0
	move.b	d0, $02(a5)
	rts

CODE_C339A9:
	move.b	$0D(a5), d1			; REP #$30 : LDX $0C (16)
	lsl.w	#8, d1
	move.b	$0C(a5), d1
	lea	(W).w, a0
	move.b	$06(a0,d1.w), d0		; LDA $0005,x
	lsl.w	#8, d0
	move.b	$05(a0,d1.w), d0
	addi.w	#$FFEC, d0			; CLC : ADC #$FFEC
	move.b	d0, $05(a5)
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, $06(a5)
	move.b	$09(a0,d1.w), d0		; LDA $0008,x
	lsl.w	#8, d0
	move.b	$08(a0,d1.w), d0
	addi.w	#$FFE8, d0			; CLC : ADC #$FFE8
	move.b	d0, $08(a5)
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, $09(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$F2).w, d0			; LDA $00F2
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C339CE_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_C339CE,x)
	jsr	CODE_C03C17
	rts

DATA_C339CE_68k:
	dc.l	CODE_C33A5A, CODE_C33A5A, CODE_C33A5A, CODE_C33A5A	; $00
	dc.l	CODE_C33A5A, CODE_C33A5A, CODE_C33A5A, CODE_C33A5A
	dc.l	CODE_C33A5A, CODE_C33A5A, CODE_C33A5A, CODE_C33A5A	; $08
	dc.l	CODE_C33A53, CODE_C33A5A, CODE_C33A5D, CODE_C33A5A
	dc.l	CODE_C33A5A, CODE_C33A5A, CODE_C33A5A, CODE_C33A5A	; $10
	dc.l	CODE_C33A5A, CODE_C33A6A, CODE_C33A5A, CODE_C33A5A
	dc.l	CODE_C33A5A, CODE_C33A5A, CODE_C33A5A, CODE_C33A5A	; $18
	dc.l	CODE_C33A5A, CODE_C33A5A, CODE_C33A5A, CODE_C33A5A
	dc.l	CODE_C33A5A, CODE_C33A5A, CODE_C33A5A, CODE_C33A5A	; $20
	dc.l	CODE_C33A5A, CODE_C33A5A, CODE_C33A5A, CODE_C33A5A
	dc.l	CODE_C33A5A, CODE_C33A5A, CODE_C33A5A, CODE_C33A5A	; $28
	dc.l	CODE_C33A5A, CODE_C33A5A, CODE_C33A5A, CODE_C33A5A
	dc.l	CODE_C33A5A, CODE_C33A5A, CODE_C33A5A, CODE_C33A5A	; $30
	dc.l	CODE_C33A5A, CODE_C33A4E, CODE_C33A77, CODE_C33A5A
	dc.l	CODE_C33A6A, CODE_C33A5A, CODE_C33A5A, CODE_C33A5A	; $38
	dc.l	CODE_C33A5A, CODE_C33A5A, CODE_C33A5A, CODE_C33A5A

CODE_C33A4E:
	move.b	#$40, d0
	andi.b	#$BF, $14(a5)			; TRB $14
	rts

CODE_C33A53:
	move.b	#$01, d0
	jsr	CODE_C03C3C
	rts

CODE_C33A5A:
	clr.b	$03(a5)				; STZ $03
	rts

CODE_C33A5D:
	move.b	$03(a5), d0
	bne.s	CODE_C33A69
	move.b	#$00, d0
	jsr	CODE_C03C3C
	addq.b	#1, $03(a5)			; INC $03
CODE_C33A69:
	rts

CODE_C33A6A:
	move.b	$03(a5), d0
	bne.s	CODE_C33A76
	move.b	#$03, d0
	jsr	CODE_C03C3C
	addq.b	#1, $03(a5)			; INC $03
CODE_C33A76:
	rts

CODE_C33A77:
	move.b	#$05, d0
	jsr	CODE_C03C3C
	rts

; -- CODE_C33A7E: state dispatch on $02 (D=1A80) -------------------------------
CODE_C33A7E:
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C33A83_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C33A83,x)

DATA_C33A83_68k:
	dc.l	CODE_C33A8D
	dc.l	CODE_C33AB2
	dc.l	CODE_C33ADB
	dc.l	CODE_C33AF2
	dc.l	CODE_C33B11

CODE_C33A8D:
	move.b	(WRAM7E+$FD71-$8000).l, d0	; LDA.l $7EFD71
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$FE71-$8000).l, d0	; LDA.l $7EFE71
	andi.b	#$01, d0
	ori.b	#$62, d0
	move.b	d0, $14(a5)
	move.b	#$76, d0
	move.b	d0, $12(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $0F(a5)
	move.b	d0, $02(a5)
	jsr	CODE_C03C9E
	rts

CODE_C33AB2:
	moveq	#$17, d2			; LDY #$17
	moveq	#0, d0				; LDA ($0C),y (bank = DB $80)
	move.b	$0D(a5), d0
	lsl.w	#8, d0
	move.b	$0C(a5), d0
	ori.l	#$00800000, d0
	moveq	#0, d3
	move.w	d2, d3
	add.l	d3, d0
	jsr	GenSnesPtr
	move.b	(a0), d0
	beq.s	CODE_C33AD6
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	#$3C, d0
	move.b	d0, $32(a5)
	move.b	(W+$0C06).w, d0			; REP #$20 : LDA $0C05 (odd: bytes)
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	addi.w	#$0012, d0			; CLC : ADC #$0012
	move.b	d0, $05(a5)			; STA $05
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, $06(a5)
	LDW	(W+$0C08).w, d0			; LDA $0C08
	subi.w	#$000C, d0			; SEC : SBC #$000C
	move.b	d0, $08(a5)			; STA $08
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, $09(a5)
CODE_C33AD6:
	jsr	CODE_C03C9E
	rts

CODE_C33ADB:
	subq.b	#1, $32(a5)			; DEC $32
	bne.s	CODE_C33AED
	move.b	#$06, d0
	move.b	d0, $02(a5)
	move.b	#$38, d0
	jsr	CODE_C30A42
	move.b	#$28, d0
	move.b	d0, $32(a5)
CODE_C33AED:
	jsr	CODE_C03C9E
	rts

CODE_C33AF2:
	move.b	$32(a5), d0
	beq.s	CODE_C33B00
	subq.b	#1, $32(a5)			; DEC $32
	bne.s	CODE_C33B10
	move.b	#$40, d0
	jsr	CODE_C03205
CODE_C33B00:
	move.b	(W+$0C17).w, d0			; LDA $0C17 : BPL
	bpl.s	CODE_C33B10
	move.b	#$08, d0
	move.b	d0, $02(a5)
	bsr	CODE_C337F7
	move.b	#$18, d0
	move.b	d0, $32(a5)
CODE_C33B10:
	rts

CODE_C33B11:
	move.b	(W+$F2).w, d0
	cmpi.b	#$2C, d0			; CMP #$2C : BCC
	blo.s	CODE_C33B22
	move.b	#$3F, d0
	jsr	CODE_C30A42
	jsr	CODE_C108EF
CODE_C33B22:
	rts

; -- CODE_C33B23: state dispatch on $02 (D=1A80) -------------------------------
CODE_C33B23:
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C33B28_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C33B28,x)

DATA_C33B28_68k:
	dc.l	CODE_C33B36
	dc.l	CODE_C33B5B
	dc.l	CODE_C33B84
	dc.l	CODE_C33B9B
	dc.l	CODE_C33BC8
	dc.l	CODE_C33BE2
	dc.l	CODE_C33BFA

CODE_C33B36:
	move.b	(WRAM7E+$FD71-$8000).l, d0	; LDA.l $7EFD71
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$FE71-$8000).l, d0	; LDA.l $7EFE71
	andi.b	#$01, d0
	ori.b	#$62, d0
	move.b	d0, $14(a5)
	move.b	#$76, d0
	move.b	d0, $12(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $0F(a5)
	move.b	d0, $02(a5)
	jsr	CODE_C03C9E
	rts
