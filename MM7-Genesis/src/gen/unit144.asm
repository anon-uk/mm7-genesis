; ---------------------------------------------------------------------------
; unit144: bank C3 object state handlers (CODE_C3A364 .. CODE_C3A7AD).
; Translated from build/work/unit144.txt.
; All code runs with DB=$80 and D = the object (a5 = W+D, set by the caller).
; 16-bit direct-page values are accessed byte-wise (LDWB/STWB) because D is
; not always known.
; ---------------------------------------------------------------------------

CODE_C3A364:
	jsr	CODE_C03C17
	jsr	CODE_C10270
	LDWB	$08(a5), $09(a5), d0		; LDA $08 (16)
	cmpi.w	#$0270, d0
	blo	CODE_C3A38D			; CMP / BCC
	move.w	#$000A, d0
	STWB	d0, $02(a5), $03(a5)		; STA $02 (16)
	move.w	#$0040, d0
	STWB	d0, $1A(a5), $1B(a5)		; STA $1A (16)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$B4, d0
	move.b	d0, $03(a5)
CODE_C3A38D:
	jsr	CODE_C03C9E
	rts

CODE_C3A392:
	subq.b	#1, $03(a5)			; DEC $03
	bne	CODE_C3A3A0
	move.b	#$0C, d0
	move.b	d0, $02(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
CODE_C3A3A0:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C3A3A9:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bpl	CODE_C3A3C6
	move.b	#$0E, d0
	move.b	d0, $02(a5)
	move.b	#$76, d0
	jsr	CODE_C03205
	move.w	#$0180, d0
	STWB	d0, $1A(a5), $1B(a5)		; STA $1A (16)
	bra	CODE_C3A3CE

CODE_C3A3C6:
	beq	CODE_C3A3CE			; Z from LDA $17
	move.b	#$5C, d0
	jsr	CODE_C03205
CODE_C3A3CE:
	jsr	CODE_C03C9E
	rts

CODE_C3A3D3:
	jsr	CODE_C10270
	LDWB	$08(a5), $09(a5), d0		; LDA $08 (16)
	cmpi.w	#$01F0, d0
	bhs	CODE_C3A404			; CMP / BCS
	move.w	#$0900, d0
	STW	d0, (W+$1DFC).w
	STW	d0, (W+$1DFA).w
	move.w	#$0200, d0
	STW	d0, (W+$1E00).w
	move.w	#$0200, d0
	STW	d0, (W+$1DFE).w
	move.b	#$01, d0
	move.b	d0, (W+$0B74).w
	addq.b	#1, (W+$0BE8).w			; INC.w $0BE8
	jsr	CODE_C108EF
	rts

CODE_C3A404:
	jsr	CODE_C03C9E
	rts

CODE_C3A40B:
	move.b	$02(a5), d0
	bne	CODE_C3A430
	addq.b	#1, $02(a5)			; INC $02
	move.w	#$0950, d0
	STWB	d0, $05(a5), $06(a5)
	move.w	#$0200, d0
	STWB	d0, $08(a5), $09(a5)
	move.w	#$0220, d0
	STWB	d0, $18(a5), $19(a5)
	move.w	#$FF00, d0
	STWB	d0, $1A(a5), $1B(a5)
	move.w	#$FFF4, d0
	STWB	d0, $1D(a5), $1E(a5)
	clr.b	$1C(a5)
CODE_C3A430:
	jsr	CODE_C03C17
	jsr	CODE_C1028F
	LDWB	$08(a5), $09(a5), d0
	cmpi.w	#$0240, d0
	blo	CODE_C3A448			; CMP / SEP / BCC
	jsr	CODE_C108EF
	rts

CODE_C3A448:
	jsr	CODE_C03C9E
	rts

CODE_C3A44D:
	move.b	$02(a5), d0
	bne	CODE_C3A472
	addq.b	#1, $02(a5)
	move.w	#$09A0, d0
	STWB	d0, $05(a5), $06(a5)
	move.w	#$0200, d0
	STWB	d0, $08(a5), $09(a5)
	move.w	#$FE80, d0
	STWB	d0, $18(a5), $19(a5)
	move.w	#$FF00, d0
	STWB	d0, $1A(a5), $1B(a5)
	move.w	#$0007, d0
	STWB	d0, $1D(a5), $1E(a5)
	clr.b	$1C(a5)
CODE_C3A472:
	jsr	CODE_C03C17
	jsr	CODE_C1028F
	LDWB	$08(a5), $09(a5), d0
	cmpi.w	#$0240, d0
	blo	CODE_C3A48A
	jsr	CODE_C108EF
	rts

CODE_C3A48A:
	jsr	CODE_C03C9E
	rts

CODE_C3A490:
	move.b	$02(a5), d0
	bne	CODE_C3A4B5
	addq.b	#1, $02(a5)
	move.w	#$0920, d0
	STWB	d0, $05(a5), $06(a5)
	move.w	#$0200, d0
	STWB	d0, $08(a5), $09(a5)
	move.w	#$0300, d0
	STWB	d0, $18(a5), $19(a5)
	move.w	#$FF00, d0
	STWB	d0, $1A(a5), $1B(a5)
	move.w	#$FFF4, d0
	STWB	d0, $1D(a5), $1E(a5)
	clr.b	$1C(a5)
CODE_C3A4B5:
	jsr	CODE_C03C17
	jsr	CODE_C1028F
	LDWB	$08(a5), $09(a5), d0
	cmpi.w	#$0240, d0
	blo	CODE_C3A4CD
	jsr	CODE_C108EF
	rts

CODE_C3A4CD:
	jsr	CODE_C03C9E
	rts

CODE_C3A4D3:
	move.b	$02(a5), d0
	bne	CODE_C3A4F8
	addq.b	#1, $02(a5)
	move.w	#$09E0, d0
	STWB	d0, $05(a5), $06(a5)
	move.w	#$0200, d0
	STWB	d0, $08(a5), $09(a5)
	move.w	#$FD00, d0
	STWB	d0, $18(a5), $19(a5)
	move.w	#$FF00, d0
	STWB	d0, $1A(a5), $1B(a5)
	move.w	#$000C, d0
	STWB	d0, $1D(a5), $1E(a5)
	clr.b	$1C(a5)
CODE_C3A4F8:
	jsr	CODE_C03C17
	jsr	CODE_C1028F
	LDWB	$08(a5), $09(a5), d0
	cmpi.w	#$0240, d0
	blo	CODE_C3A510
	jsr	CODE_C108EF
	rts

CODE_C3A510:
	jsr	CODE_C03C9E
	rts

CODE_C3A516:
	move.b	$02(a5), d0
	bne	CODE_C3A544
	addq.b	#1, $02(a5)
	move.b	#$1C, d0
	jsr	CODE_C03205
	jsr	CODE_C1023D			; (A16) random
	andi.w	#$001F, d0
	addi.w	#$0970, d0			; CLC : ADC
	STWB	d0, $05(a5), $06(a5)
	jsr	CODE_C1023D
	andi.w	#$001F, d0
	addi.w	#$0250, d0
	STWB	d0, $08(a5), $09(a5)
	move.b	#$30, d0
	or.b	d0, $14(a5)			; TSB $14
CODE_C3A544:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bpl	CODE_C3A551
	jsr	CODE_C108EF
	rts

CODE_C3A551:
	jsr	CODE_C03C9E
	rts

; X16 here: X = object pointer from $0C (low RAM, DB=$80).
CODE_C3A556:
	LDWB	$0C(a5), $0D(a5), d1		; LDX $0C (16)
	lea	(W).w, a0
	LDWB	0(a0,d1.w), 1(a0,d1.w), d0	; LDA $0000,x
	tst.w	d0
	bne	CODE_C3A564
	jsr	CODE_C108EF			; (A16 X16, as on the SNES)
	rts

CODE_C3A564:
	LDWB	5(a0,d1.w), 6(a0,d1.w), d0	; LDA $0005,x
	STWB	d0, $05(a5), $06(a5)
	LDWB	8(a0,d1.w), 9(a0,d1.w), d0	; LDA $0008,x
	STWB	d0, $08(a5), $09(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C03C17
	jsr	CODE_C03C98
	rts

; -- CODE_C3A744: dispatch on $01 through DATA_C3A749 --------------------------
CODE_C3A744:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3A749_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C3A749,x)

DATA_C3A749_68k:
	dc.l	CODE_C3A751
	dc.l	CODE_C3A783
	dc.l	CODE_C3A7B2
	dc.l	CODE_C3A7D2

CODE_C3A751:
	move.b	#$00, d0
	jsr	CODE_C302A5
	ori.b	#$30, d0
	or.b	d0, $14(a5)			; TSB $14
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	$0B(a5), d0
	add.b	d0, d0				; ASL
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX (X8)
	lea	DATA_80CDA5, a0
	LDWB	0(a0,d1.w), 1(a0,d1.w), d0	; LDA.w DATA_80CDA5,x (16)
	STWB	d0, $05(a5), $06(a5)
	move.w	#$0296, d0
	STWB	d0, $08(a5), $09(a5)
	move.w	#$FEC0, d0
	STWB	d0, $18(a5), $19(a5)
	move.b	2(a0,d1.w), d0			; LDA.w DATA_80CDA5+2,x (8)
	move.b	d0, $1C(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	rts

CODE_C3A783:
	move.b	(W+$1DC6).w, d0			; LDA.w $1DC5 (16, odd address)
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	cmpi.w	#$0E80, d0
	bne	CODE_C3A7AD
	; SEP #$30: X/Y high bytes already 0 (X8 on entry, X not changed)
	subq.b	#1, $1C(a5)			; DEC $1C
	bne	CODE_C3A7A5
	move.b	#$40, d0
	or.b	d0, $14(a5)			; TSB $14
	move.b	#$20, d0
	move.b	d0, $1C(a5)
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
CODE_C3A7A5:
	jsr	CODE_C10257
	jsr	CODE_C03C17
CODE_C3A7AD:
	jsr	CODE_C03C9E
	rts
