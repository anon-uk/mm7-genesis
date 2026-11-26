; ---------------------------------------------------------------------------
; unit140: bank C3 HUD/menu-state helpers (CODE_C30E73 .. CODE_C31010) and a
; small object state machine (CODE_C33685 .. CODE_C337F6).
; Translated from build/work/unit140.txt. DB = $80 throughout, so absolute
; $0xxx operands are (W+$xxxx).w. Direct page (D = object) is a5.
; PHP/PLP pairs only save widths here; the caller's flags restored by PLP are
; not reproduced (no caller tests flags after these RTLs).
; ---------------------------------------------------------------------------

; -- CODE_C30E73 ---------------------------------------------------------------
CODE_C30E73:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	moveq	#$05, d2			; LDY #$05
	bsr	CODE_C30FC2
	bcs	CODE_C30EA4
	move.b	d0, (W+$0C53).w
	clr.b	(W+$0C60).w
	move.b	#$00, d0
CODE_C30E85:
	move.b	d0, (W+$0C54).w
	clr.b	(W+$0C55).w
	addq.b	#1, (W+$0BC6).w
	move.b	(W+$0C02).w, d0
	cmpi.b	#$1E, d0
	beq	CODE_C30E99
	cmpi.b	#$1A, d0
	bne	CODE_C30E9F
CODE_C30E99:
	move.b	(W+$0C4A).w, d0
	move.b	d0, (W+$0C02).w
CODE_C30E9F:
	move.b	#$FF, d0
	move.b	d0, (W+$0C4A).w
CODE_C30EA4:
	rts					; PLP : RTL

; -- CODE_C30EA6 ---------------------------------------------------------------
CODE_C30EA6:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	moveq	#$02, d1			; LDX #$02
	move.b	d1, (W+$0C60).w
	bra	CODE_C30EB6

; -- CODE_C30EB0 ---------------------------------------------------------------
CODE_C30EB0:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	clr.b	(W+$0C60).w
CODE_C30EB6:
	moveq	#$05, d2			; LDY #$05
	bsr	CODE_C30FC2
	bcs	CODE_C30EA4
	move.b	d0, (W+$0C53).w
	move.b	#$02, d0
	bra	CODE_C30E85

; -- CODE_C30EC4 ---------------------------------------------------------------
CODE_C30EC4:
	move.b	#$45, d0
	bsr	CODE_C30FBA
	bcs	CODE_C30EE5
	move.b	(W+$0C02).w, d0
	cmpi.b	#$1A, d0
	beq	CODE_C30EE5
	cmpi.b	#$1E, d0
	beq	CODE_C30EE0
	cmpi.b	#$30, d0
	beq	CODE_C30EE0
	move.b	d0, (W+$0C4A).w
CODE_C30EE0:
	move.b	#$1A, d0
	move.b	d0, (W+$0C02).w
CODE_C30EE5:
	rts					; PLP : RTL

; -- CODE_C30EE7 ---------------------------------------------------------------
CODE_C30EE7:
	move.b	#$45, d0			; SEP #$20 : LDA #$45
	bsr	CODE_C30FBA			; (clears X/Y high bytes: SEP #$30 inside)
	bcs	CODE_C30F10
	clr.b	(W+$0BC6).w
	clr.b	(W+$0C53).w
	move.b	(W+$0C60).w, d0
	beq	CODE_C30F03
	clr.b	(W+$0C60).w
	jsr	CODE_C30A2F
CODE_C30F03:
	move.b	(W+$0C4A).w, d0
	bmi	CODE_C30F10
	move.b	d0, (W+$0C02).w
	move.b	#$FF, d0
	move.b	d0, (W+$0C4A).w
CODE_C30F10:
	rts					; PLP : RTL

; -- CODE_C30FBA / CODE_C30FC2: test blocking conditions -----------------------
; A (C30FBA) or Y (C30FC2) is a bit mask of conditions to check; returns
; SNES carry set (68k C = X = 1) if one of them blocks. Keeps A, X, Y
; (but the SEP #$30 clears the high bytes of X and Y, as on the SNES).
CODE_C30FBA:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.w	d0, -(sp)			; PHA
	move.w	d1, -(sp)			; PHX
	move.w	d2, -(sp)			; PHY
	bra	CODE_C30FC9

CODE_C30FC2:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.w	d0, -(sp)			; PHA
	move.w	d1, -(sp)			; PHX
	move.w	d2, -(sp)			; PHY
	move.b	d2, d0				; TYA
CODE_C30FC9:
	lsr.b	#1, d0
	bcc	CODE_C30FD1
	move.b	(W+$0C2E).w, d1
	beq	CODE_C31010
CODE_C30FD1:
	lsr.b	#1, d0
	bcc	CODE_C30FDE
	move.b	(W+$0BCA).w, d1
	bne	CODE_C31010
	move.b	(W+$0C2F).w, d1
	bne	CODE_C31010
CODE_C30FDE:
	lsr.b	#1, d0
	bcc	CODE_C30FE6
	move.b	(W+$0BDB).w, d1
	bne	CODE_C31010
CODE_C30FE6:
	lsr.b	#1, d0
	bcc	CODE_C30FEE
	move.b	(W+$0C49).w, d1
	bne	CODE_C31010
CODE_C30FEE:
	lsr.b	#1, d0
	bcc	CODE_C30FF6
	move.b	(W+$0C53).w, d1
	bne	CODE_C31010
CODE_C30FF6:
	lsr.b	#1, d0
	bcc	CODE_C31000
	move.b	(W+$0C02).w, d1
	cmpi.b	#$16, d1
	beq	CODE_C31010
CODE_C31000:
	lsr.b	#1, d0
	bcc	CODE_C3100A
	move.b	(W+$0C67).w, d0
	btst	#5, d0				; BIT #$20
	bne	CODE_C31010
CODE_C3100A:
	move.w	(sp)+, d2			; PLY
	move.w	(sp)+, d1			; PLX
	move.w	(sp)+, d0			; PLA
	andi	#$EE, ccr			; PLP : CLC
	rts

CODE_C31010:
	move.w	(sp)+, d2			; PLY
	move.w	(sp)+, d1			; PLX
	move.w	(sp)+, d0			; PLA
	ori	#$11, ccr			; PLP : SEC
	rts

; -- CODE_C33685: object state dispatch on $01 ---------------------------------
CODE_C33685:
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3				; JSR (DATA_C3368B,x)
	add.w	d3, d3
	lea	DATA_C3368B_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts					; RTL

DATA_C3368B_68k:
	dc.l	CODE_C33697
	dc.l	CODE_C336A1
	dc.l	CODE_C3380E
	dc.l	CODE_C3397A
	dc.l	CODE_C33A7E
	dc.l	CODE_C33B23

CODE_C33697:
	move.b	$0B(a5), d0			; LDA $0B : INC : ASL
	addq.b	#1, d0
	add.b	d0, d0
	move.b	d0, $01(a5)
	move.b	d0, d1				; TAX
	move.w	d1, d3				; JMP (DATA_C3368B,x)
	add.w	d3, d3
	lea	DATA_C3368B_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C336A1:
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JSR (DATA_C336AB,x)
	add.w	d3, d3
	lea	DATA_C336AB_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E
	rts

DATA_C336AB_68k:
	dc.l	CODE_C336B1
	dc.l	CODE_C33729
	dc.l	CODE_C337DA

; -- CODE_C336B1: init (spawn two child objects $47/1 and $47/2) ---------------
CODE_C336B1:
	move.b	(WRAM7E+$7D71).l, d0		; LDA $7EFD71
	move.b	d0, $15(a5)
	move.b	(WRAM7E+$7E71).l, d0		; LDA $7EFE71
	ori.b	#$60, d0
	move.b	d0, $14(a5)
	move.b	#$76, d0
	move.b	d0, $12(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.w	#$0140, d0			; REP #$20 : LDA #$0140
	move.b	d0, $18(a5)			; STA $18 (16)
	move.b	#$01, $19(a5)
	move.w	#$0060, d0
	STW	d0, (W+$1DD6).w
	STW	d0, (W+$1DD8).w
	move.b	#$62, d0			; SEP #$20 : LDA #$62
	move.b	d0, (W+$0C14).w
	addq.b	#1, (W+$0BC6).w
	jsr	CODE_C10889			; X16 = free slot, Z = found
	bne	CODE_C3371D
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$47, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$01, d0
	move.b	d0, $0B(a0,d1.w)
	move.w	a5, d0				; REP #$20 : TDC
	subi.w	#$8000, d0
	move.b	d0, $0C(a0,d1.w)		; STA $000C,x (16)
	ror.w	#8, d0
	move.b	d0, $0D(a0,d1.w)
	ror.w	#8, d0
	jsr	CODE_C10889
	bne	CODE_C3371D
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$47, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$02, d0
	move.b	d0, $0B(a0,d1.w)
	move.w	a5, d0				; REP #$20 : TDC
	subi.w	#$8000, d0
	move.b	d0, $0C(a0,d1.w)		; STA $000C,x (16)
	ror.w	#8, d0
	move.b	d0, $0D(a0,d1.w)
	ror.w	#8, d0
CODE_C3371D:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$3B, d0
	jsr	CODE_C30A42
	clr.b	(W+$00F2).w
	rts

; -- CODE_C33729: main state --------------------------------------------------
CODE_C33729:
	jsr	CODE_C03C17
	jsr	CODE_C10257
	move.b	$06(a5), d0			; REP #$20 : LDA $05 (16)
	lsl.w	#8, d0
	move.b	$05(a5), d0
	addi.w	#$FFD8, d0			; CLC : ADC #$FFD8
	move.b	d0, (W+$0C05).w			; STA $0C05 (16, odd)
	ror.w	#8, d0
	move.b	d0, (W+$0C06).w
	ror.w	#8, d0
	move.b	$09(a5), d0			; LDA $08 (16)
	lsl.w	#8, d0
	move.b	$08(a5), d0
	addi.w	#$FFF7, d0			; CLC : ADC #$FFF7
	STW	d0, (W+$0C08).w
	move.b	(W+$00F2).w, d0			; SEP #$20 : LDA $00F2 : ASL : TAX
	add.b	d0, d0
	move.b	d0, d1
	move.w	d1, d3				; JSR (DATA_C33750,x)
	add.w	d3, d3
	lea	DATA_C33750_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

DATA_C33750_68k:
	dc.l	CODE_C33792
	dc.l	CODE_C337A6
	dc.l	CODE_C337AE
	dc.l	CODE_C337A6
	dc.l	CODE_C337A7
	dc.l	CODE_C337F7
	dc.l	CODE_C337A6
	dc.l	CODE_C337A6
	dc.l	CODE_C337A6
	dc.l	CODE_C337A6
	dc.l	CODE_C337F7
	dc.l	CODE_C337A6
	dc.l	CODE_C337A6
	dc.l	CODE_C337A6
	dc.l	CODE_C337A6
	dc.l	CODE_C337F7
	dc.l	CODE_C337A6
	dc.l	CODE_C337AE
	dc.l	CODE_C337A6
	dc.l	CODE_C337A7
	dc.l	CODE_C337C3
	dc.l	CODE_C337F7
	dc.l	CODE_C337A6
	dc.l	CODE_C337A6
	dc.l	CODE_C337A6
	dc.l	CODE_C337A6
	dc.l	CODE_C337F7
	dc.l	CODE_C337A6
	dc.l	CODE_C337BC
	dc.l	CODE_C337A6
	dc.l	CODE_C337B5
	dc.l	CODE_C337F7
	dc.l	CODE_C337A6

CODE_C33792:
	move.b	$05(a5), d0
	cmpi.b	#$80, d0
	blo	CODE_C337A6			; BCC
	jsr	CODE_C337F7
	move.b	#$12, d0
	move.b	d0, (W+$00F1).w
	move.b	#$3D, d0
	jsr	CODE_C30A42
CODE_C337A6:
	rts

CODE_C337A7:
	move.b	#$3D, d0
	jsr	CODE_C30A42
	rts

CODE_C337AE:
	move.b	#$36, d0
	jsr	CODE_C30A42
	rts

CODE_C337B5:
	move.b	#$3E, d0
	jsr	CODE_C30A42
	rts

CODE_C337BC:
	move.b	#$35, d0
	jsr	CODE_C30A42
	rts

CODE_C337C3:
	move.b	$06(a5), d0
	cmpi.b	#$08, d0
	blo	CODE_C337D9			; BCC
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$3E, d0
	jsr	CODE_C30A42
CODE_C337D9:
	rts

; -- CODE_C337DA: state 2 ------------------------------------------------------
CODE_C337DA:
	move.b	$17(a5), d0
	bmi	CODE_C337EA
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bpl	CODE_C337E9
	addq.b	#1, (W+$00F2).w
CODE_C337E9:
	rts

CODE_C337EA:
	move.b	(W+$00F2).w, d0
	cmpi.b	#$20, d0
	bhs	CODE_C337F6			; BCS
	add.b	d0, d0				; ASL : TAX
	move.b	d0, d1
	move.w	d1, d3				; JMP (DATA_C33750,x)
	add.w	d3, d3
	lea	DATA_C33750_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C337F6:
	rts
