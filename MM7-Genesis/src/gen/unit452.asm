; ---------------------------------------------------------------------------
; unit452: Player jump/wall/knockback/freeze/shock/Rush-Jet states
; (CODE_C11948..CODE_C11B79). Hand-translated from Routine_Macros_MM7.asm.
; D = $0C00 (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C11948:
	rts

CODE_C11949:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : JMP (DATA_C1194E,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C1194E_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C1194E_68k:
	dc.l	CODE_C11967
	dc.l	CODE_C1197D
	dc.l	CODE_C11960
	dc.l	CODE_C11956

CODE_C11956:
	move.w	#$070E, d1			; REP #$10 : LDX #$070E
	bsr.s	CODE_C119A5
	bra.s	CODE_C1196A

CODE_C11960:
	bsr.s	CODE_C119A2			; REP #$10 : JSR CODE_C119A2
	bra.s	CODE_C1196A

CODE_C11967:
	bsr.s	CODE_C11998
CODE_C1196A:
	moveq	#$2F, d1
	jsr	CODE_C125F0
	bcs.s	CODE_C1197D			; carry return
	moveq	#$29, d1
	jsr	CODE_C12603
	bcs.s	CODE_C1197D			; carry return
	move.b	#$0B, d0
	jsr	CODE_C13115
CODE_C1197D:
	moveq	#$2F, d1
	jsr	CODE_C1265D
	bcs.s	CODE_C11995			; carry return
	moveq	#$29, d1
	jsr	CODE_C126BC
	bcs.s	CODE_C11995			; carry return
	moveq	#$0C, d1
	jsr	CODE_C1307B
	moveq	#$0B, d1
	jsr	CODE_C1311F
CODE_C11995:
	jmp	CODE_C112E8

CODE_C11998:
	LDWB	$5B(a5), $5C(a5), d1		; REP #$10 : LDX $5B (odd)
	move.b	$41(a5), d0
	btst	#7, d0				; BIT #$80 : BEQ
	beq.s	CODE_C119A5
CODE_C119A2:
	move.w	#$079C, d1			; LDX #$079C
CODE_C119A5:
	STW	d1, $1A(a5)			; STX $1A
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	#$02, $03(a5)
	clr.b	$4C(a5)
	clr.b	$4D(a5)
	rts

CODE_C119B2:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : BNE
	bne.s	CODE_C119BF
	move.b	#$0D, d0
	jsr	CODE_C03C3C
	bsr.s	CODE_C119F5
CODE_C119BF:
	clr.b	$18(a5)
	clr.b	$19(a5)
	move.b	$5A(a5), d0
	andi.b	#$0C, d0			; BIT #$0C : BEQ
	beq.s	CODE_C119D8
	eori.b	#$40, $14(a5)			; LDA $14 : EOR #$40 : STA $14
	move.b	#$02, $31(a5)
	jsr	CODE_C30ABC
	rts

CODE_C119D8:
	move.w	#$F800, d1			; REP #$10 : LDX #$F800
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq.s	CODE_C119E4
	move.w	#$0800, d1			; LDX #$0800
CODE_C119E4:
	STW	d1, $18(a5)			; STX $18
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C03C17
	move.b	#$20, $1C(a5)
	jsr	CODE_C102A9
	rts

CODE_C119F5:
	addq.b	#1, $03(a5)
	clr.b	$75(a5)
	clr.w	$4C(a5)				; REP #$20 : STZ $4C
	move.w	#$0200, d0
	STW	d0, $1A(a5)			; STA $1A : SEP #$20
	rts

CODE_C11A05:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : JMP (DATA_C11A0A,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C11A0A_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C11A0A_68k:
	dc.l	CODE_C11A0E
	dc.l	CODE_C11A17

CODE_C11A0E:
	move.b	#$3A, d0
	jsr	CODE_C03C3C
	bsr.s	CODE_C11A59
CODE_C11A17:
	jsr	CODE_C12226
	bsr.s	CODE_C11A6F
	jsr	CODE_C03C17
	jsr	CODE_C12577
	bcc.s	CODE_C11A36			; carry return
	move.b	$61(a5), d0
	andi.b	#$1F, d0
	bne.s	CODE_C11A32
	move.b	#$01, d0
	jsr	CODE_C30AD3
CODE_C11A32:
	subq.b	#1, $61(a5)
	bne.s	CODE_C11A3D
CODE_C11A36:
	move.b	#$3C, $2F(a5)
	jmp	CODE_C13293

CODE_C11A3D:
	move.b	$5A(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_C11A4A
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	clr.b	$29(a5)
	rts

CODE_C11A4A:
	move.b	$61(a5), d0
	cmpi.b	#$BC, d0			; CMP #$BC : BCS
	bhs.s	CODE_C11A58
	jsr	CODE_C102A9
	jsr	CODE_C3724D
CODE_C11A58:
	rts

CODE_C11A59:
	move.b	#$C0, d0
	move.b	d0, $61(a5)
	addq.b	#1, d0				; INC
	move.b	d0, $2F(a5)
	move.b	#$02, $03(a5)
	clr.b	$66(a5)
	move.b	#$01, d0
	jsr	CODE_C30AD3
	jmp	CODE_C11843

CODE_C11A6F:
	move.b	#$50, d0
	moveq	#$10, d1
	jsr	CODE_C008F4
	rts

CODE_C11A78:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : BNE
	bne.s	CODE_C11A85
	move.b	#$00, d0
	jsr	CODE_C03C3C
	bsr.s	CODE_C11AAA
CODE_C11A85:
	jsr	CODE_C12226
	bsr.s	CODE_C11AB3
	subq.b	#1, $61(a5)
	bne.s	CODE_C11A92
	jmp	CODE_C13293

CODE_C11A92:
	move.b	$5A(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_C11A9F
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	clr.b	$29(a5)
	rts

CODE_C11A9F:
	move.b	$61(a5), d0
	cmpi.b	#$C0, d0			; CMP #$C0 : BCS
	bhs.s	CODE_C11AA9
	jsr	CODE_C102A9
CODE_C11AA9:
	rts

CODE_C11AAA:
	addq.b	#1, $03(a5)
	move.b	#$C8, $61(a5)
	jmp	CODE_C11843

CODE_C11AB3:
	move.b	#$7D, d0
	moveq	#$10, d1
	jsr	CODE_C008F4
	rts

CODE_C11ADE:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : BNE
	bne.s	CODE_C11AEB
	move.b	#$27, d0
	jsr	CODE_C03C3C
	bsr.s	CODE_C11B18
CODE_C11AEB:
	clr.b	$18(a5)
	clr.b	$19(a5)
	move.b	$5A(a5), d0
	move.b	d0, d3
	andi.b	#$0F, d3			; BIT #$0F : BEQ
	beq.s	CODE_C11AFF
	btst	#1, d0				; BIT #$02 : BNE
	bne.s	CODE_C11AFC
	jmp	CODE_C132C0

CODE_C11AFC:
	jmp	CODE_C13293

CODE_C11AFF:
	move.w	#$FC80, d1			; REP #$10 : LDX #$FC80
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq.s	CODE_C11B0B
	move.w	#$0380, d1			; LDX #$0380
CODE_C11B0B:
	STW	d1, $18(a5)			; STX $18
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C03C17
	jsr	CODE_C102A9
	rts

CODE_C11B18:
	addq.b	#1, $03(a5)
	clr.b	$75(a5)
	clr.w	$4C(a5)				; REP #$20 : STZ $4C
	move.w	#$04C0, d0
	STW	d0, $1A(a5)			; STA $1A : SEP #$20
	rts

CODE_C11B28:
	move.b	#$3C, $2F(a5)
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : JMP (DATA_C11B31,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C11B31_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C11B31_68k:
	dc.l	CODE_C11B3B
	dc.l	CODE_C11B52
	dc.l	CODE_C11B68
	dc.l	CODE_C11B85
	dc.l	CODE_C11BB1

CODE_C11B3B:
	move.b	#$02, $03(a5)
	moveq	#$33, d1
	jsr	CODE_C125F0
	bcs.s	CODE_C11B52			; carry return
	moveq	#$2D, d1
	jsr	CODE_C12603
	bcs.s	CODE_C11B52			; carry return
	move.b	#$1C, d0
	jsr	CODE_C13115
CODE_C11B52:
	jsr	CODE_C13242
	jsr	CODE_C11CA0
CODE_C11B58:
	move.b	#$80, $61(a5)
	clr.w	$18(a5)				; REP #$20 : STZ $18
	clr.w	$1A(a5)				; LDA #$0000 : STA $1A : SEP #$20
	rts

CODE_C11B68:
	jsr	CODE_C11CA0
CODE_C11B6B:
	move.b	$5A(a5), d0
	btst	#0, d0				; BIT #$01 : BNE
	bne.s	CODE_C11B75
	subq.b	#1, $61(a5)
	bne.s	CODE_C11B79
CODE_C11B75:
	move.b	#$06, $03(a5)
CODE_C11B79:
	move.b	#$08, $64(a5)
	jsr	CODE_C11BF6
	jsr	CODE_C102CD
	rts
