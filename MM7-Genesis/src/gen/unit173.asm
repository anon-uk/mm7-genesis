; ---------------------------------------------------------------------------
; unit173: Orbiting shield tail, signed shift helper, Wild Coil / Noise Crush
; weapon object, weapon hit check, and effect object init
; (CODE_C15673..CODE_C16564). DB = $80 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C15673: Orbiting shield movement & teardown -----------------------
; D = ????, DB = $80, A8 X8.
CODE_C15673:
	jsr	CODE_C10257
	jsr	CODE_C10270
CODE_C1567B:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$36(a5), d0
	beq	CODE_C1569C
	clr.b	$36(a5)
	clr.b	$2F(a5)
	subq.b	#1, $2E(a5)
	bne	CODE_C1569C
CODE_C15689:
	jsr	CODE_C10165
CODE_C1568D:
	move.b	(W+$0BC8).w, d0
	subq.b	#1, d0
	bne	CODE_C15699
	move.b	#$03, d0
	jsr	CODE_C031DA
CODE_C15699:
	jmp	CODE_C14F49

CODE_C1569C:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	move.b	$0A(a5), d0
	cmpi.b	#$05, d0
	beq	CODE_C156AE
	move.b	$0E(a5), d0
	beq	CODE_C1568D
CODE_C156AE:
	rts

; -- CODE_C156AF: Arithmetic right shift A by Y bits ------------------------
; D = ????, DB = $80, A16 X16.
CODE_C156AF:
	move.w	d1, -(sp)			; PHX
	move.w	d2, d1				; TYX
	beq	CODE_C156C3
	cmpi.w	#$7FFF, d0
	bhs	CODE_C156BE
CODE_C156B8:
	lsr.w	#1, d0				; LSR
	subq.w	#1, d1				; DEX : BNE
	bne	CODE_C156B8
	bra	CODE_C156C3

CODE_C156BE:
	ori	#$11, ccr			; SEC : ROR
	roxr.w	#1, d0
	subq.w	#1, d1				; DEX : BNE
	bne	CODE_C156BE
CODE_C156C3:
	move.w	(sp)+, d1			; PLX
	rts

; -- CODE_C15C37: Weapon object dispatch ------------------------------------
; D = $0CC0 (a5), DB = $80, A8 X8.
CODE_C15C37:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C15C63_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	move.b	$0E(a5), d0
	bne	CODE_C15C62
	subq.b	#1, (W+$0BC9).w			; DEC $0BC9
	; REP #$30
	LDWB	$38(a5), $39(a5), d1		; LDX $38
	lea	(W).w, a0
	adda.w	d1, a0
	clr.b	(a0)				; STZ $0000,x (16-bit)
	clr.b	1(a0)
	clr.b	2(a0)				; STZ $0002,x (16-bit)
	clr.b	3(a0)
	clr.b	$0E(a0)				; STZ $000E,x (16-bit)
	clr.b	$0F(a0)
	clr.b	$0C(a0)				; STZ $000C,x (16-bit)
	clr.b	$0D(a0)
	jmp	CODE_C14F49

CODE_C15C62:
	rts

DATA_C15C63_68k:
	dc.l	CODE_C15C67
	dc.l	CODE_C15CFE

; -- CODE_C15C67: Weapon object init ----------------------------------------
; Note: disasm writes JSR.w CODE_C04FCD, which in bank $C1 is $C1:4FCD = CODE_C14FCD.
CODE_C15C67:
	move.b	#$80, $00(a5)
	move.b	#$5A, d0
	moveq	#$20, d1
	jsr	CODE_C008F4
	jsr	CODE_C14FCD			; JSR.w $4FCD in bank $C1
	move.b	#$00, d0
	jsr	CODE_C03C3C
	jsr	CODE_C03A99
	move.b	#$0C, $1C(a5)
	clr.b	$0F(a5)
	move.b	#$F0, $3C(a5)
	; REP #$30
	clr.w	$38(a5)
	clr.w	$3A(a5)
	move.w	#$00C0, d0
	STWB	d0, $02(a5), $03(a5)
	move.w	#$0006, d0
	STWB	d0, $1D(a5), $1E(a5)		; odd
	move.w	#$0300, d0
	LDW	(W+$0C18).w, d1			; LDX $0C18
	bne	CODE_C15CB6
	move.w	#$01C0, d1
	LDWB	(W+$0C41).w, (W+$0C42).w, d0	; LDA $0C41 (odd)
	andi.w	#$0008, d0
	beq	CODE_C15CB5
	move.w	#$0020, d0
	STWB	d0, $02(a5), $03(a5)
	move.w	#$0080, d1
CODE_C15CB5:
	move.w	d1, d0				; TXA
CODE_C15CB6:
	jsr	CODE_C1504A
	btst	#7, $19(a5)			; BIT $18 (16-bit LE) : BMI
	bne	CODE_C15CC5
	LDWB	$1D(a5), $1E(a5), d0		; LDA $1D (odd)
	neg.w	d0				; EOR #$FFFF : INC
	STWB	d0, $1D(a5), $1E(a5)
CODE_C15CC5:
	move.w	#$9F82, d0			; LDA #DATA_809F82
	jsr	CODE_C15055
	move.w	#$A683, d0			; LDA #DATA_80A683
	STWB	d0, $23(a5), $24(a5)
	andi.b	#$BF, $14(a5)			; LDA #$0040 : TRB $14
	jsr	CODE_C10854
	bne	CODE_C15CF3
CODE_C15CDB:
	; REP #$20
	STWB	d1, $38(a5), $39(a5)		; STX $38
	lea	(W).w, a0
	adda.w	d1, a0
	LDWB	(a0), 1(a0), d0			; INC $0000,x (16-bit LE)
	addq.w	#1, d0
	STWB	d0, (a0), 1(a0)
	move.w	#$0008, d0
	STWB	d0, $0A(a0), $0B(a0)		; STA $000A,x
	clr.b	1(a0)				; STZ $0001,x (16-bit, odd)
	clr.b	2(a0)
	move.l	a5, d0				; TDC
	subi.w	#$8000, d0
	STWB	d0, 2(a0), 3(a0)		; STA $0002,x
	STWB	d0, $18(a0), $19(a0)		; STA $0018,x
	rts

CODE_C15CF3:
	move.w	#$15C0, d1
	clr.b	(W+$15C0).w			; STZ $15C0 (A8 X16)
	subq.b	#1, (W+$0BFA).w			; DEC $0BFA (A8 X16)
	bra	CODE_C15CDB

; -- CODE_C15CFE: Weapon object update --------------------------------------
CODE_C15CFE:
	move.b	$3A(a5), d0
	or.b	$3B(a5), d0
	beq	CODE_C15D37
	move.b	#$04, $01(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	clr.b	$36(a5)
	clr.b	$2F(a5)
	move.b	#$10, $3F(a5)
	; REP #$30
	move.w	#$0011, d0
	STWB	d0, $0A(a5), $0B(a5)
	clr.b	$01(a5)				; STZ $01 (16-bit, odd)
	clr.b	$02(a5)
	LDWB	$32(a5), $33(a5), d0
	STWB	d0, $05(a5), $06(a5)
	LDWB	$34(a5), $35(a5), d0
	STWB	d0, $08(a5), $09(a5)
	subi.w	#$0010, d0			; SEC : SBC #$0010
	STWB	d0, $3D(a5), $3E(a5)		; odd
	clr.b	$1D(a5)				; STZ $1D (16-bit, odd)
	clr.b	$1E(a5)
	clr.w	$18(a5)
	move.w	#$A68C, d0			; LDA #DATA_80A68C
	STWB	d0, $23(a5), $24(a5)
	rts

CODE_C15D37:
	move.b	#$3F, d0
	btst	#7, $36(a5)			; BIT $36 : BMI
	bne	CODE_C15D41
	btst	#6, $36(a5)			; BVS
	bne	CODE_C15D45
	and.b	$36(a5), d0			; BEQ ($3F & $36)
	beq	CODE_C15D61
CODE_C15D41:
	jsr	CODE_C10222
CODE_C15D45:
	jsr	CODE_C10165
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	subq.b	#1, (W+$0BC9).w			; DEC $0BC9
	jsr	CODE_C14F49
	; REP #$30
	LDWB	$38(a5), $39(a5), d0
	beq	CODE_C15D5F
	move.l	a5, -(sp)			; PHD
	lea	(W).w, a5			; PHA : PLD (set D = A)
	adda.w	d0, a5
	jsr	CODE_C108EF
	movea.l	(sp)+, a5			; PLD
CODE_C15D5F:
	addq.l	#4, sp				; PLA (16-bit, drop return addr to CODE_C15C37)
	rts

CODE_C15D61:
	; REP #$30
	btst	#6, $17(a5)			; BIT $16 (16-bit LE) : BVC (bit 14 = bit 6 of $17)
	beq	CODE_C15D80
	LDWB	(W+$0C05).w, (W+$0C06).w, d0
	LDWB	(W+$0C1F).w, (W+$0C20).w, d3
	sub.w	d3, d0
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
	LDW	(W+$0C08).w, d0
	LDWB	(W+$0C21).w, (W+$0C22).w, d3
	sub.w	d3, d0
	LDWB	$08(a5), $09(a5), d3
	add.w	d3, d0
	STWB	d0, $08(a5), $09(a5)
	rts

CODE_C15D80:
	jsr	CODE_C102BD
	jsr	CODE_C10301
	LDWB	$25(a5), $26(a5), d0		; LDA $25 (odd)
	bne	CODE_C15D45
	move.w	#$0200, d0
	LDWB	$1A(a5), $1B(a5), d3
	cmp.w	d3, d0				; CMP $1A : BCS
	bhs	CODE_C15D95
	STWB	d0, $1A(a5), $1B(a5)
CODE_C15D95:
	LDWB	$18(a5), $19(a5), d0
	LDWB	$1D(a5), $1E(a5), d3
	add.w	d3, d0				; CLC : ADC $1D
	STWB	d0, $18(a5), $19(a5)
	btst	#7, $1E(a5)			; BIT $1D (16-bit LE) : BPL
	beq	CODE_C15DA8
	LDWB	$02(a5), $03(a5), d0
	LDWB	$18(a5), $19(a5), d3
	cmp.w	d3, d0				; CMP $18 : BCC
	blo	CODE_C15DB4
	bra	CODE_C15DB2

CODE_C15DA8:
	LDWB	$02(a5), $03(a5), d0
	neg.w	d0				; EOR #$FFFF : INC
	LDWB	$18(a5), $19(a5), d3
	cmp.w	d3, d0				; CMP $18 : BCS
	bhs	CODE_C15DB4
CODE_C15DB2:
	STWB	d0, $18(a5), $19(a5)
CODE_C15DB4:
	rts

; -- CODE_C15E1A: Weapon hit check (returns V=1 if matched, else -> C15E16) -
; D = $19C0 (a5), DB = $80, A8 X8. Caller Z and C are live on entry!
CODE_C15E1A:
	move	sr, -(sp)			; PHP (CODE_C15E16 pops CCR)
	beq	CODE_C15E1A_exit
	bcs	CODE_C15E1A_exit
	moveq	#0, d0
	move.b	(W+$0BDE).w, d0			; LDA $0BDE : AND #$00FF
	cmpi.w	#$0009, d0
	bne	CODE_C15E1A_exit
	move.l	a5, -(sp)			; PHD
	LDWB	(W+$0BDF).w, (W+$0BE0).w, d0	; LDA $0BDF (odd)
	lea	(W).w, a5			; PHA : PLD
	adda.w	d0, a5
	LDWB	$38(a5), $39(a5), d0
	beq	CODE_C15E3E
	move.l	a5, -(sp)			; PHD
	lea	(W).w, a5			; PHA : PLD
	adda.w	d0, a5
	jsr	CODE_C108EF
	movea.l	(sp)+, a5			; PLD
CODE_C15E3E:
	jsr	CODE_C14F49
	LDWB	(W+$0BC9).w, (W+$0BCA).w, d0	; DEC $0BC9 (16-bit LE, odd)
	subq.w	#1, d0
	STWB	d0, (W+$0BC9).w, (W+$0BCA).w
	movea.l	(sp)+, a5			; PLD
	andi.w	#$00FF, d1			; PLP (restores A8 X8)
	andi.w	#$00FF, d2
	move.w	(sp)+, ccr
	ori	#$02, ccr			; SEP #$40 (set V)
	rts					; RTL

CODE_C15E1A_exit:
	jmp	CODE_C15E16

; -- CODE_C16534: Effect object init ----------------------------------------
; D = ????, DB = $80, A8 X8.
CODE_C16534:
	move.b	$01(a5), d0
	beq	CODE_C16534_init
	jmp	CODE_C16587
CODE_C16534_init:
	addq.b	#1, (W+$0BFA).w
	move.b	#$20, $15(a5)
	move.b	(W+$0C14).w, d0
	andi.b	#$F0, d0
	ori.b	#$04, d0
	move.b	d0, $14(a5)
	move.b	#$40, $12(a5)
	clr.b	$0F(a5)
	move.b	#$02, $01(a5)
	move.b	#$30, $1C(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	move.b	$0B(a5), d0
	beq	CODE_C16534_z
	jmp	CODE_C16566
CODE_C16534_z:
	move.b	#$02, d0
	jsr	CODE_C03C3C
	jmp	CODE_C16587
