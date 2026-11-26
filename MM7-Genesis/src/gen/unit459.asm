; ---------------------------------------------------------------------------
; unit459: Bank $C1 object routines: CODE_C145B7..CODE_C152CC
;          (state dispatchers, CODE_C14E20 facing, CODE_C14EB4 follower).
; D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C145B7: dispatch on $02 (5 entries) --------------------------------
CODE_C145B7:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C145C5_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

DATA_C145C5_68k:
	dc.l	CODE_C145CF
	dc.l	CODE_C145DC
	dc.l	CODE_C14607
	dc.l	CODE_C14614
	dc.l	CODE_C145E4

CODE_C145CF:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$0D, d0
	jsr	CODE_C03C3C
	jmp	CODE_C14C84

CODE_C145DC:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bpl	CODE_C14606
CODE_C145E4:
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	#$3F, d0
	jsr	CODE_C03205
	move.b	#$00, d0
	move.b	d0, $12(a5)
	move.w	#$B89B, d0			; REP #$20 : LDA #DATA_81B89B
	STW	d0, $2C(a5)
	move.w	#$0800, d0
	STW	d0, $1A(a5)
	move.b	#$25, d0			; SEP #$20
	jsr	CODE_C03C3C
CODE_C14606:
	rts

CODE_C14607:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bpl	CODE_C14613
	move.b	#$06, d0
	move.b	d0, $02(a5)
CODE_C14613:
	rts

CODE_C14614:
	jsr	CODE_C10270
	LDW	$08(a5), d0			; REP #$21 : LDA $08 (C = 0)
	addi.w	#$0018, d0			; ADC #$0018
	bmi	CODE_C14629
	LDW	(W+$1DC8).w, d3
	cmp.w	d3, d0				; CMP $1DC8 : BCC
	blo	CODE_C14629
	rts

CODE_C14629:
	jsr	CODE_C108EF
	rts

; -- CODE_C14630 -------------------------------------------------------------
CODE_C14630:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02 : BNE
	bne	CODE_C14658
	addq.b	#1, $02(a5)			; INC $02
	move.b	#$0C, d0
	jsr	CODE_C03C3C
	jsr	CODE_C14C84
	move.w	#$0140, d1			; REP #$10 : LDX #$0140
	STW	d1, $1A(a5)
	move.w	#$0080, d1
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq	CODE_C14650
	move.w	#$FF80, d1
CODE_C14650:
	STW	d1, $18(a5)			; STX $18
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	#$20, d0
	move.b	d0, $1C(a5)
CODE_C14658:
	jsr	CODE_C102A9
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03CC4
	move.b	$17(a5), d0
	bpl	CODE_C14671
	clr.b	$39(a5)
	jmp	CODE_C14AD1

CODE_C14671:
	rts

; -- CODE_C146B1: dispatch on $02 (8 entries) --------------------------------
CODE_C146B1:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C146BF_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

DATA_C146BF_68k:
	dc.l	CODE_C146CF
	dc.l	CODE_C146DE
	dc.l	CODE_C1471A
	dc.l	CODE_C14788
	dc.l	CODE_C1484C
	dc.l	CODE_C14889
	dc.l	CODE_C148D1
	dc.l	CODE_C148FA

; -- CODE_C14999 -------------------------------------------------------------
CODE_C14999:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bpl	CODE_C149A4
	jmp	CODE_C14AD1

CODE_C149A4:
	rts

; -- CODE_C149A5: dispatch on $02 (4 entries) --------------------------------
CODE_C149A5:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C149BB_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	move.b	$0E(a5), d0
	bne	CODE_C149BA
	jsr	CODE_C108EF
CODE_C149BA:
	rts

DATA_C149BB_68k:
	dc.l	CODE_C149C3
	dc.l	CODE_C149D8
	dc.l	CODE_C149EB
	dc.l	CODE_C14A0C

; -- CODE_C14AD1: $01 = 4, $02 = $39 ----------------------------------------
CODE_C14AD1:
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	$39(a5), d0
	move.b	d0, $02(a5)
CODE_C14AD9:
	rts

; -- CODE_C14ADA: dispatch on $02 (5 entries) --------------------------------
CODE_C14ADA:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C14AF0_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	move.b	$0E(a5), d0
	bne	CODE_C14AEF
	jsr	CODE_C108EF
CODE_C14AEF:
	rts

DATA_C14AF0_68k:
	dc.l	CODE_C14AFA
	dc.l	CODE_C14B17
	dc.l	CODE_C14B50
	dc.l	CODE_C14B63
	dc.l	CODE_C14C2B

CODE_C14AFA:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	jsr	CODE_C14C89
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.w	sr, d6				; keep SNES carry returned by C03C3C (C/X)
	clr.b	$39(a5)
	LDW	(W+$0B96).w, d0			; REP #$20 : LDA $0B96
	move.w	#$00FF, d3
	sub.w	d3, d0				; SBC #$00FF (no SEC: borrow = !carry)
	btst	#0, d6
	bne	CODE_C14AFA_nb
	subq.w	#1, d0
CODE_C14AFA_nb:
	STW	d0, (W+$0B96).w
	rts

; -- CODE_C14E20: facing flag $14 bit 6 from X compare -----------------------
CODE_C14E20:
	move.b	#$40, d0
	andi.b	#$BF, $14(a5)			; TRB $14
	LDWB	$05(a5), $06(a5), d1		; REP #$10 : LDX $05
	LDWB	(W+$0C05).w, (W+$0C06).w, d3
	cmp.w	d3, d1				; CPX $0C05
	bhs	CODE_C14E31			; BCS
	ori.b	#$40, $14(a5)			; TSB $14
CODE_C14E31:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

; -- CODE_C14EB4: follow player ----------------------------------------------
CODE_C14EB4:
	move.b	(W+$0BC7).w, d0
	cmpi.b	#$09, d0
	beq	CODE_C14EC0
	jsr	CODE_C108EF
	rts

CODE_C14EC0:
	move.b	$01(a5), d0
	bne	CODE_C14EE2
	addq.b	#1, $01(a5)			; INC $01
	move.w	#$A4B9, d0			; REP #$20 : LDA #DATA_80A4B9
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	clr.w	$0C(a5)				; STZ $0C
	move.w	#$BBFA, d0			; LDA #DATA_81BBFA
	STW	d0, $2C(a5)
	move.b	#$04, d0			; SEP #$20
	or.b	d0, $14(a5)			; TSB $14
	move.b	#$70, d0
	move.b	d0, $12(a5)
	move.b	#$FF, d0
	move.b	d0, $02(a5)
CODE_C14EE2:
	move.b	#$C0, d0
	andi.b	#$3F, $14(a5)			; TRB $14
	move.b	(W+$0C14).w, d0
	andi.b	#$C0, d0
	or.b	d0, $14(a5)			; TSB $14
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; REP #$20 : LDA $0C05 (odd)
	STWB	d0, $05(a5), $06(a5)
	LDW	(W+$0C08).w, d0
	STW	d0, $08(a5)
	moveq	#0, d1
	move.b	(W+$0C13).w, d1			; SEP #$20 : LDX $0C13
	move.b	$02(a5), d3
	cmp.b	d3, d1				; CPX $02
	beq	CODE_C14F22
	move.b	d1, $02(a5)			; STX $02
	move.b	d1, $13(a5)			; STX $13
	lea	DATA_80A4BD, a0
	move.b	(a0,d1.w), d0
	andi.b	#$7F, d0
	move.b	d0, $0F(a5)
	move.b	(a0,d1.w), d0
	andi.b	#$80, d0
	eori.b	#$80, d0
	move.b	d0, $2F(a5)
	move.b	#$80, d0
	or.b	d0, $11(a5)			; TSB $11
	move.b	#$28, d0
	move.b	d0, $15(a5)
	jsr	CODE_C03A99
CODE_C14F22:
	move.b	#$20, d0
	move.b	d0, $15(a5)
	clr.b	$30(a5)
	move.b	(W+$0C0E).w, d0
	beq	CODE_C14F35
	move.b	$0F(a5), d0
	beq	CODE_C14F35
	jsr	CODE_C03C9E
CODE_C14F35:
	rts

; -- CODE_C15046 -------------------------------------------------------------
CODE_C15046:
	jsr	CODE_C1504A
	rts

; -- CODE_C152CC: BIT $17 bit 6 and $16 == 1 -> drop caller, jump C14F49 ------
CODE_C152CC:
	btst	#6, $17(a5)			; BIT $17 : BVC
	beq	CODE_C152DA
	move.b	$16(a5), d0
	subq.b	#1, d0				; DEC A
	bne	CODE_C152DA
	addq.l	#4, sp				; PLA : PLA (drop JSR return)
	jmp	CODE_C14F49

CODE_C152DA:
	rts
