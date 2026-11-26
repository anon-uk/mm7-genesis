; ---------------------------------------------------------------------------
; unit180: Boss attack state machines & helper spawn (CODE_C20CA3..CODE_C20F57).
; D = $19C0 (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C20CA3: Boss attack 1 state dispatch ------------------------------
CODE_C20CA3:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C20CA8_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C20CA8,x)

DATA_C20CA8_68k:
	dc.l	CODE_C20CB0
	dc.l	CODE_C20CCE
	dc.l	CODE_C20CE7
	dc.l	CODE_C20CE7

CODE_C20CB0:
	move.b	#$01, d0
	move.b	d0, $34(a5)
	move.b	#$04, d0
	move.b	d0, $32(a5)
	move.b	#$02, d0
	move.b	d0, $03(a5)
	moveq	#$04, d1			; LDX #$04
	jsr	CODE_C1023D
	andi.b	#$07, d0
	cmpi.b	#$05, d0			; CMP #$05 : BPL
	bpl.s	CODE_C20CCB
	jsr	CODE_C21062
CODE_C20CCB:
	move.b	d1, $36(a5)			; STX $36
	rts

CODE_C20CCE:
	jsr	CODE_C30163
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, $0C(a5)
	subq.b	#1, $34(a5)			; DEC $34
	bne.s	CODE_C20CE6
	move.b	#$05, d0
	jsr	CODE_C03C3C
	move.b	#$04, d0
	move.b	d0, $03(a5)
CODE_C20CE6:
	rts

CODE_C20CE7:
	move.b	$03(a5), d0
	cmpi.b	#$06, d0
	beq.s	CODE_C20CF3
	btst	#6, $17(a5)			; BIT $17 : BVS
	bne.s	CODE_C20D10
	tst.b	$17(a5)				; BPL
	bpl.w	CODE_C20D4E
CODE_C20CF3:
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.w	CODE_C20D4E
	move.b	$03(a5), d0
	cmpi.b	#$06, d0
	beq.s	CODE_C20D36
	subq.b	#1, $32(a5)			; DEC $32
	clr.b	$0B(a5)
	jsr	CODE_C20F58
	move.b	$32(a5), d0
	cmpi.b	#$01, d0
	bne.s	CODE_C20D0F
	move.b	#$06, d0
	move.b	d0, $03(a5)
CODE_C20D0F:
	rts

CODE_C20D10:
	move.b	$32(a5), d0
	cmpi.b	#$04, d0
	beq.s	CODE_C20D0F
	jsr	CODE_C30163
	move.b	$14(a5), d0
	andi.b	#$BF, d0
	or.b	$0C(a5), d0
	cmp.b	$14(a5), d0
	beq.s	CODE_C20D0F
	jsr	CODE_C1023D
	andi.b	#$03, d0
	bne.s	CODE_C20D36
	move.b	#$08, d0
	move.b	d0, $36(a5)
	move.b	d0, $34(a5)
	bra.s	CODE_C20D42

CODE_C20D36:
	moveq	#$20, d1			; LDX #$20
	move.b	$36(a5), d0
	cmpi.b	#$06, d0
	bne.s	CODE_C20D40
	moveq	#$12, d1			; LDX #$12
CODE_C20D40:
	move.b	d1, $34(a5)			; STX $34
CODE_C20D42:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
CODE_C20D4E:
	rts

; -- CODE_C20D4F: Boss attack 2 state dispatch ------------------------------
CODE_C20D4F:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C20D54_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C20D54,x)

DATA_C20D54_68k:
	dc.l	CODE_C20D5E
	dc.l	CODE_C20D7C
	dc.l	CODE_C20DB5
	dc.l	CODE_C20D99
	dc.l	CODE_C20DB5

CODE_C20D5E:
	move.b	#$66, d0
	move.b	d0, $34(a5)
	move.b	#$03, d0
	move.b	d0, $32(a5)
	move.b	#$0A, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $03(a5)
	jsr	CODE_C21062
	cmpi.b	#$04, d1			; CPX #$04 : BNE
	bne.s	CODE_C20D79
	moveq	#$08, d1			; LDX #$08
CODE_C20D79:
	move.b	d1, $36(a5)			; STX $36
	rts

CODE_C20D7C:
	subq.b	#1, $34(a5)			; DEC $34
	move.b	$34(a5), d0
	cmpi.b	#$14, d0
	beq.s	CODE_C20DA2
	cmpi.b	#$28, d0
	bne.s	CODE_C20DB4
	move.b	#$02, d0
	move.b	d0, $0B(a5)
CODE_C20D8C:
	jsr	CODE_C20F58
	subq.b	#1, $32(a5)			; DEC $32
	bne.s	CODE_C20D8C
	move.b	#$05, d0
	move.b	d0, $32(a5)
	bra.s	CODE_C20DB4

CODE_C20D99:
	move.b	$17(a5), d0
	bpl.s	CODE_C20DB4
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C20DB4
CODE_C20DA2:
	jsr	CODE_C30163
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$10, d0
	move.b	d0, $34(a5)
CODE_C20DB4:
	rts

CODE_C20DB5:
	subq.b	#1, $34(a5)			; DEC $34
	bne.w	CODE_C20E06
	move.b	$03(a5), d0
	cmpi.b	#$08, d0
	beq.s	CODE_C20DC5
	move.b	#$01, d0
	jsr	CODE_C03C3C
CODE_C20DC5:
	move.b	#$3C, d0
	move.b	d0, $34(a5)
	move.b	$03(a5), d0
	cmpi.b	#$08, d0
	bne.s	CODE_C20DEE
	move.b	#$04, d0
	move.b	d0, $0B(a5)
	addq.b	#1, $35(a5)			; INC $35
	move.b	$35(a5), d0
	cmpi.b	#$10, d0			; CMP #$10 : BCC
	blo.s	CODE_C20DDD
	clr.b	$35(a5)
CODE_C20DDD:
	move.b	$32(a5), d0
	cmpi.b	#$05, d0
	bne.s	CODE_C20DEB
	jsr	CODE_C1023D
	andi.b	#$0F, d0
	move.b	d0, $35(a5)
CODE_C20DEB:
	jsr	CODE_C20F58
CODE_C20DEE:
	move.b	#$08, d0
	subq.b	#1, $32(a5)			; DEC $32
	bne.s	CODE_C20E04
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$10, d0
	move.b	d0, $34(a5)
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$00, d0
CODE_C20E04:
	move.b	d0, $03(a5)
CODE_C20E06:
	rts

; -- CODE_C20E07: Boss jump state dispatch ----------------------------------
CODE_C20E07:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C20E0C_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C20E0C,x)

DATA_C20E0C_68k:
	dc.l	CODE_C20E10
	dc.l	CODE_C20E40

CODE_C20E10:
	; REP #$20 (A16 X8)
	move.w	#$0700, d0
	STW	d0, $1A(a5)
	move.w	#$FF80, d0
	STW	d0, $18(a5)
	jsr	CODE_C30163
	bcs.s	CODE_C20E29
	; REP #$20
	move.w	#$0080, d0
	STW	d0, $18(a5)
CODE_C20E29:
	; SEP #$20 (A8 X8)
	move.b	#$08, d0
	move.b	d0, $36(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $03(a5)
	clr.b	$33(a5)
	clr.b	$32(a5)
	clr.b	$29(a5)
	rts

CODE_C20E40:
	move.b	$33(a5), d0
	cmpi.b	#$02, d0
	bne.s	CODE_C20E71
	jsr	CODE_C102A9
	jsr	CODE_C10301
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq.s	CODE_C20E5E
	clr.b	$29(a5)
	move.b	#$4E, d0
	jsr	CODE_C031DA
	bra.s	CODE_C20E7A

CODE_C20E5E:
	move.b	d0, d3
	andi.b	#$0C, d3			; BIT #$0C : BEQ
	beq.w	CODE_C20EB7
	; REP #$20 (A16 X8)
	LDW	$1A(a5), d0
	bmi.s	CODE_C20E6C
	beq.s	CODE_C20E6C
	clr.w	$1A(a5)				; STZ $1A (A16)
CODE_C20E6C:
	clr.w	$18(a5)				; STZ $18 (A16)
	; SEP #$20
	rts

CODE_C20E71:
	move.b	$17(a5), d0
	bpl.w	CODE_C20EB7
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.w	CODE_C20EB7
CODE_C20E7A:
	move.b	$32(a5), d0
	beq.s	CODE_C20E95
	moveq	#0, d1
	move.b	$33(a5), d1			; LDX $33
	cmpi.b	#$04, d1
	bne.s	CODE_C20E95
	move.b	#$0C, d0
	jsr	CODE_C03C3C
	move.b	#$0C, d0
	move.b	d0, $02(a5)
	clr.b	$32(a5)
	move.b	#$01, d0
	move.b	d0, $35(a5)
	rts

CODE_C20E95:
	moveq	#0, d1
	move.b	$33(a5), d1			; LDX $33
	lea	(DATA_80A7E2).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	moveq	#0, d1
	move.b	$33(a5), d1			; LDX $33
	cmpi.b	#$04, d1
	bne.s	CODE_C20EB2
	move.b	$35(a5), d0
	beq.s	CODE_C20EAA
	clr.b	$35(a5)
CODE_C20EAA:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$10, d0
	move.b	d0, $34(a5)
CODE_C20EB2:
	lea	(DATA_80A7E2+1).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $33(a5)
CODE_C20EB7:
	rts

; -- CODE_C20F35: spawn boss companion/effect object type $04 ---------------
CODE_C20F35:
	jsr	CODE_C1083B			; returns X16, Z=1 on success
	bne.s	CODE_C20F55
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)			; STA $0000,x
	move.b	#$04, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	; REP #$20 (A16 X16)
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
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $0C(a0,d1.w)		; STA $000C,x
	ror.w	#8, d0
	move.b	d0, $0D(a0,d1.w)
	ror.w	#8, d0
CODE_C20F55:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts
