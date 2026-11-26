; ---------------------------------------------------------------------------
; unit177: Enemy AI routines (CODE_C20550..CODE_C207F6).
; D = object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C20550: walk state update -----------------------------------------
CODE_C20550:
	jsr	CODE_C10257
	; REP #$21 (A16 X8, CLC)
	LDW	(W+$0C08).w, d0
	addq.w	#7, d0				; ADC #$0007
	LDW	$08(a5), d3
	cmp.w	d3, d0				; CMP $08 : SEP #$20 : BNE
	bne.s	CODE_C20566
	move.b	#$02, d0
	bra.s	CODE_C2056D

CODE_C20566:
	bsr.s	CODE_C205FA
	bcc.s	CODE_C20571
	move.b	#$04, d0
CODE_C2056D:
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C20571:
	rts

; -- CODE_C205B2: turn-around state dispatch --------------------------------
CODE_C205B2:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C205B7_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C205B7,x)

DATA_C205B7_68k:
	dc.l	CODE_C205BB
	dc.l	CODE_C205C9

CODE_C205BB:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$18, d0
	move.b	d0, $32(a5)
CODE_C205C9:
	subq.b	#1, $32(a5)			; DEC $32
	bne.s	CODE_C205D7
CODE_C205CD:
	move.b	$14(a5), d0
	eori.b	#$40, d0
	move.b	d0, $14(a5)
	move.b	#$00, d0
	jmp	CODE_C205AD			; external branch target

CODE_C205D7:
	rts

; -- CODE_C205FA: check wall/ledge/patrol boundary (returns C=1 to turn) ----
CODE_C205FA:
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	bne.s	CODE_C20616
	move.b	$25(a5), d0
	andi.b	#$0C, d0
	bne.s	CODE_C20612
	move.b	#$10, d0
	move.b	d0, $28(a5)
	move.b	#$F0, d0
	jsr	CODE_C106AD
	tst.b	d0				; CMP #$00 : BNE
	bne.s	CODE_C20614
CODE_C20612:
	ori	#$11, ccr			; SEC (C=1, X=1)
	rts

CODE_C20614:
	andi	#$EE, ccr			; CLC (C=0, X=0)
	rts

CODE_C20616:
	; REP #$21 (A16 X8, CLC)
	moveq	#0, d1				; LDX #$00
	LDWB	$33(a5), $34(a5), d0
	addi.w	#$0010, d0			; ADC #$0010
	LDWB	$05(a5), $06(a5), d3
	cmp.w	d3, d0				; CMP $05 : BCC
	blo.s	CODE_C2062F
	moveq	#$40, d1			; LDX #$40
	subi.w	#$0020, d0			; SEC : SBC #$0020
	LDWB	$05(a5), $06(a5), d3
	cmp.w	d3, d0				; CMP $05 : SEP #$20 : BCC
	blo.s	CODE_C20614
CODE_C2062F:
	; SEP #$20 (A8 X8)
	move.b	d1, (W+$0000).w			; STX $0000
	move.b	$14(a5), d0
	andi.b	#$40, d0
	cmp.b	(W+$0000).w, d0			; CMP $0000 : BEQ
	beq.s	CODE_C20614
	bra.s	CODE_C20612

; -- CODE_C2063F: flying enemy main handler ---------------------------------
CODE_C2063F:
	move.b	$37(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2067B_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_C2067B,x)
	jsr	CODE_C03C9E
	move.b	#$02, d0
	move.b	d0, $30(a5)
	jsr	CODE_C30450
	beq.s	CODE_C20676
	bpl.s	CODE_C20672
	; REP #$10 (A8 X16)
	LDWB	$35(a5), $36(a5), d1		; LDX $35 (odd)
	lea	(W).w, a0
	move.b	#$04, d0
	move.b	d0, $01(a0,d1.w)		; STA $0001,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C10165
	move.b	#$04, d0
	jsr	CODE_C107BF
	jsr	CODE_C108DE
	rts

CODE_C20672:
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
CODE_C20676:
	jsr	CODE_C3054F
	rts

DATA_C2067B_68k:
	dc.l	CODE_C2067F
	dc.l	CODE_C206FD

; -- CODE_C2067F: flying enemy init -----------------------------------------
CODE_C2067F:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$06, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D0C).l, d0		; LDA.l $7EFD0C
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E0C).l, d0		; LDA.l $7EFE0C
	move.b	d0, $37(a5)
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$08, d0
	move.b	d0, $12(a5)
	move.b	#$0B, d0
	jsr	CODE_C03C3C
	move.b	#$04, d0
	move.b	d0, $2E(a5)
	move.b	#$02, d0
	move.b	d0, $31(a5)
	clr.b	$34(a5)
	clr.b	$3A(a5)
	clr.b	$38(a5)
	clr.b	$3B(a5)
	clr.b	$2F(a5)
	move.b	#$60, d0
	move.b	d0, $33(a5)
	jsr	CODE_C30163
	; REP #$20 (A16 X8)
	move.w	#$A763, d0			; LDA #DATA_80A763 (low 16)
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	; SEP #$20 (A8 X8)
	jsr	CODE_C1083B			; returns X16, Z=1 on success
	bne.s	CODE_C206F6
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)			; STA $0000,x
	move.b	#$03, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	clr.b	$0B(a0,d1.w)			; STZ $000B,x
	move.b	$14(a5), d0
	ori.b	#$40, d0
	STWB	d1, $35(a5), $36(a5)		; STX $35 (odd)
	; REP #$20 (A16 X16)
	move.w	a5, d0				; TDC (D = a5 - W)
	subi.w	#$8000, d0
	move.b	d0, $0C(a0,d1.w)		; STA $000C,x
	ror.w	#8, d0
	move.b	d0, $0D(a0,d1.w)
	ror.w	#8, d0
	LDWB	$05(a5), $06(a5), d0
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C206F6:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C108DE
	rts

; -- CODE_C206FD: flying enemy active state ---------------------------------
CODE_C206FD:
	move.b	$14(a5), d0
	move.b	d0, $3C(a5)
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C20726_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_C20726,x)
	subq.b	#1, $38(a5)			; DEC $38
	bpl.s	CODE_C2070C
	clr.b	$38(a5)
CODE_C2070C:
	jsr	CODE_C03C17
	jsr	CODE_C100F0
	bcc.s	CODE_C20725
	; REP #$10 (A8 X16)
	LDWB	$35(a5), $36(a5), d1		; LDX $35 (odd)
	lea	(W).w, a0
	move.b	#$06, d0
	move.b	d0, $01(a0,d1.w)		; STA $0001,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C108DE
CODE_C20725:
	rts

DATA_C20726_68k:
	dc.l	CODE_C2072C
	dc.l	CODE_C207BC
	dc.l	CODE_C208F6

; -- CODE_C2072C: hover & check distance to player --------------------------
CODE_C2072C:
	moveq	#0, d1
	move.b	$3A(a5), d1			; LDX $3A
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2075D_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_C2075D,x)
	moveq	#$08, d1			; LDX #$08
	jsr	CODE_C23033
	bcs.s	CODE_C2075C
	; REP #$20 (A16 X8)
	LDWB	$05(a5), $06(a5), d0
	LDWB	(W+$0C05).w, (W+$0C06).w, d3
	sub.w	d3, d0				; SEC : SBC $0C05
	bpl.s	CODE_C20746
	neg.w	d0				; EOR #$FFFF : INC
CODE_C20746:
	cmpi.w	#$0018, d0			; CMP #$0018 : SEP #$20 : BCS
	bhs.s	CODE_C20752
	move.b	#$04, d0
	move.b	d0, $02(a5)
	rts

CODE_C20752:
	subq.b	#1, $33(a5)			; DEC $33
	bne.s	CODE_C2075C
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C2075C:
	rts

DATA_C2075D_68k:
	dc.l	CODE_C20763
	dc.l	CODE_C20779
	dc.l	CODE_C207A4

; -- CODE_C20763..CODE_C207BB: vertical bobbing oscillation -----------------
CODE_C20763:
	move.b	#$02, d0
	move.b	d0, $3A(a5)
	; REP #$20
	move.w	#$FF00, d0
	STW	d0, $1A(a5)
	; SEP #$20
	move.b	#$06, d0
	move.b	d0, $1C(a5)
	move.b	#$50, d0
	move.b	d0, $39(a5)
	rts

CODE_C20779:
	jsr	CODE_C10270
	; REP #$21 (A16 X8, CLC)
	moveq	#0, d0
	move.b	$1C(a5), d0			; LDA $1C : AND #$00FF
	LDW	$1A(a5), d3
	add.w	d3, d0				; ADC $1A
	STW	d0, $1A(a5)
	; SEP #$20
	subq.b	#1, $39(a5)			; DEC $39
	bne.s	CODE_C207A3
	move.b	#$04, d0
	move.b	d0, $3A(a5)
	; REP #$20
	move.w	#$0100, d0
	STW	d0, $1A(a5)
	; SEP #$20
	move.b	#$FA, d0
	move.b	d0, $1C(a5)
	move.b	#$50, d0
	move.b	d0, $39(a5)
CODE_C207A3:
	rts

CODE_C207A4:
	jsr	CODE_C10270
	; REP #$21 (A16 X8, CLC)
	move.w	#$FF00, d0
	move.b	$1C(a5), d0			; LDA $1C : ORA #$FF00
	LDW	$1A(a5), d3
	add.w	d3, d0				; ADC $1A
	STW	d0, $1A(a5)
	; SEP #$20
	subq.b	#1, $39(a5)			; DEC $39
	bne.s	CODE_C207BB
	bra.w	CODE_C20763

CODE_C207BB:
	rts

; -- CODE_C207BC..CODE_C207F6: attack sub-state dispatch --------------------
CODE_C207BC:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C207C1_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C207C1,x)

DATA_C207C1_68k:
	dc.l	CODE_C207C9
	dc.l	CODE_C207F0
	dc.l	CODE_C207F7
	dc.l	CODE_C208B7

CODE_C207C9:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	jsr	CODE_C30163
	moveq	#$18, d1			; LDX #$18
	move.b	$3C(a5), d0
	move.b	$14(a5), d3
	eor.b	d3, d0
	andi.b	#$40, d0
	bne.s	CODE_C207ED
	jsr	CODE_C30000
	moveq	#0, d1
	move.b	d0, d1				; TAX (X8)
	lea	(DATA_80A795).l, a0
	move.b	(a0,d1.w), d0			; LDA DATA_80A795,x
	move.b	d0, $34(a5)
	move.b	#$04, d0
	move.b	d0, $03(a5)
	rts

CODE_C207ED:
	move.b	d1, $32(a5)			; STX $32
	rts

CODE_C207F0:
	subq.b	#1, $32(a5)			; DEC $32
	bne.s	CODE_C207F6
	clr.b	$03(a5)
CODE_C207F6:
	rts
