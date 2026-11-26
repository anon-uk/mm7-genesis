; ---------------------------------------------------------------------------
; unit829: Bank $D8 object code CODE_D8A0AF..CODE_D8A564 (round-2 stubs)
; D = object slot (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_D8A0AF:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	$0B(a5), d0
	addq.b	#2, d0				; INC : INC
	add.b	d0, d0				; ASL
	move.b	d0, $02(a5)
	move.b	$0B(a5), d0
	addi.b	#$14, d0			; CLC : ADC #$14
	add.b	d0, d0				; ASL
	moveq	#0, d2
	move.b	d0, d2				; TAY (X8)
	jsr	CODE_C03A3A
	move.b	#$09, d0
	move.b	d0, $12(a5)
	clr.b	$15(a5)
	move.b	#$26, d0
	move.b	d0, $14(a5)
	move.b	#$00, d0
	move.b	d0, $0F(a5)
	move.b	#$19, d0
	jsr	CODE_C03C3C
	move.w	#$0400, d0			; REP #$20
	STW	d0, $1A(a5)
	clr.w	$18(a5)				; STZ.b $18 (16-bit)
	move.w	#$BB1B, d0			; LDA #DATA_80BB1B : STA $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.b	#$40, d0			; SEP #$20
	move.b	d0, $1C(a5)
	move.b	d0, $29(a5)
	move.b	#$F0, d0
	move.b	d0, $32(a5)
CODE_D8A0F3:
	jsr	CODE_C102A9
	LDW	$1A(a5), d0			; REP #$20
	cmpi.w	#$FA00, d0
	bpl	CODE_D8A103
	move.w	#$FA00, d0
CODE_D8A103:
	STW	d0, $1A(a5)
	jsr	CODE_C10301			; SEP #$20
	move.b	$25(a5), d0
	btst	#1, d0				; BIT #$02 : BEQ
	beq	CODE_D8A121
	move.b	$02(a5), d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$29(a5)
	clr.w	$18(a5)				; REP #$20 : STZ.b $18
	clr.w	$1A(a5)
CODE_D8A121:
	jsr	CODE_C03C9E
	rts

CODE_D8A126:
	bra	CODE_D8A163

CODE_D8A129:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02 : BNE
	bne	CODE_D8A146
	move.b	$32(a5), d0
	beq	CODE_D8A134
	bra	CODE_D8A163

CODE_D8A134:
	addq.b	#1, $02(a5)
	move.b	#$14, d0
	jsr	CODE_C03C3C
	move.b	#$1B, d0
	jsr	CODE_C03205
	move.b	#$01, d0
	move.b	d0, $31(a5)
CODE_D8A146:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	move.b	$17(a5), d0
	bpl	CODE_D8A156
	jsr	CODE_C108EF
CODE_D8A156:
	rts

CODE_D8A163:
	move.b	$32(a5), d0
	beq	CODE_D8A175
	cmpi.b	#$40, d0
	bhs	CODE_D8A16E
	lsr.b	#1, d0				; LSR : BCS
	bcs	CODE_D8A172
CODE_D8A16E:
	jsr	CODE_C03C9E
CODE_D8A172:
	subq.b	#1, $32(a5)
	rts

CODE_D8A175:
	jsr	CODE_C108EF
	rts

CODE_D8A1A1:
	jsr	CODE_C3024A
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$08, d0
	move.b	d0, $0F(a5)
	move.w	#$BBE4, d0			; REP #$30 : LDA #DATA_80BBE4 : STA $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	rts

CODE_D8A1B7:
	move.b	(W+$0BC7).w, d0
	cmpi.b	#$04, d0
	bne	CODE_D8A1D1
	jsr	CODE_C30450
	beq	CODE_D8A1D1
	addq.b	#2, $01(a5)			; INC $01 : INC $01
	addq.b	#1, (W+$0BE8).w
	move.b	#$01, d0
	jsr	CODE_C03C3C
CODE_D8A1D1:
	rts

CODE_D8A202:
	jsr	CODE_C3024A
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	clr.b	$34(a5)
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	lea	(DATA_80BC33).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $01(a5)
	lea	(DATA_80BC35).l, a0
	move.b	(a0,d1.w), d0
	move.b	$14(a5), d3
	eor.b	d3, d0				; EOR $14
	move.b	d0, $14(a5)
	move.b	#(DATA_80BC2F&$FF), $23(a5)	; LDA.b #DATA_80BC2F : STA $23
	move.b	#((DATA_80BC2F>>8)&$FF), $24(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
	move.b	$08(a5), d0
	move.b	d0, $32(a5)
	move.b	$09(a5), d0
	move.b	d0, $33(a5)
	move.b	#$30, d0
	move.b	d0, $1C(a5)
	move.b	(W+$0BE9).w, d0
	lea	(DATA_80BC37).l, a0
	cmp.b	(a0,d1.w), d0			; CMP.w DATA_80BC37,x : BCC
	blo	CODE_D8A247
	jsr	CODE_C108DE
	addq.l	#4, sp				; PLA : PLA (drop caller's return address) : RTL
	rts

CODE_D8A247:
	cmpi.b	#$01, d1			; CPX #$01
	bne	CODE_D8A255
	move.b	(W+$0BE9).w, d0
	bne	CODE_D8A255
	move.b	#$01, d0
	move.b	d0, (W+$0BE8).w
CODE_D8A255:
	rts

CODE_D8A256:
	jsr	CODE_C30450
	beq	CODE_D8A289
	move.b	(W+$0BC7).w, d0
	cmpi.b	#$01, d0
	beq	CODE_D8A26B
	bra	CODE_D8A289

CODE_D8A265:
	jsr	CODE_C30450
	beq	CODE_D8A289
CODE_D8A26B:
	move.b	#$01, d0
	moveq	#4, d2				; LDY #$04
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	cmpi.b	#$02, d1
	beq	CODE_D8A27F
	move.b	$14(a5), d0
	eori.b	#$80, d0
	move.b	d0, $14(a5)
	move.b	#$02, d0
	moveq	#8, d2				; LDY #$08
CODE_D8A27F:
	move.b	d0, (W+$0BE8).w
	move.b	d2, $01(a5)
	jsr	CODE_C03C3C
	rts

CODE_D8A289:
	move.b	$34(a5), d0
	addq.b	#1, $34(a5)
	andi.b	#$3F, d0
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX (X8)
	lea	(DATA_80A5F2).l, a0		; REP #$30 : LDA.w DATA_80A5F2,x : AND #$00FF
	moveq	#0, d0
	move.b	(a0,d1.w), d0
	btst	#7, d0				; BIT #$0080 : BEQ
	beq	CODE_D8A2A4
	lsr.w	#1, d0
	ori.w	#$FF80, d0
	bra	CODE_D8A2A5

CODE_D8A2A4:
	lsr.w	#1, d0
CODE_D8A2A5:
	LDW	$32(a5), d3			; CLC : ADC $32
	add.w	d3, d0
	STW	d0, $08(a5)
	rts

CODE_D8A2AB:
	jsr	CODE_C30450
	move.b	$16(a5), d0
	subq.b	#1, d0				; DEC
	bne	CODE_D8A2CE
	btst	#7, $17(a5)			; BIT $17 : BPL
	beq	CODE_D8A2CE
	move.b	$14(a5), d0
	eori.b	#$80, d0
	move.b	d0, $14(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$06, d0
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B : BNE
	bne	CODE_D8A2CC
	move.b	#$0A, d0
CODE_D8A2CC:
	move.b	d0, $01(a5)
CODE_D8A2CE:
	rts

CODE_D8A2CF:
	btst	#7, $17(a5)			; BIT $17 : BPL
	beq	CODE_D8A2E6
CODE_D8A2D3:
	jsr	CODE_C102A9
	btst	#7, $1B(a5)			; REP #$20 : BIT $1A (N = bit 15) : BPL
	beq	CODE_D8A2E6
	move.w	#$FA00, d0
	LDW	$1A(a5), d3
	cmp.w	d3, d0				; CMP $1A : BCC
	blo	CODE_D8A2E6
	STW	d0, $1A(a5)
CODE_D8A2E6:
	jsr	CODE_C30450
	rts

CODE_D8A303:
	jsr	CODE_C3024A
	move.b	d0, $36(a5)			; STA $36 (A as returned by C3024A)
	move.b	#$30, d0
	or.b	d0, $14(a5)			; TSB $14
	or.b	d0, (W+$0C14).w			; TSB.w $0C14
	move.b	#$FF, d0
	move.b	d0, $33(a5)
	clr.b	$37(a5)
	clr.b	$38(a5)
	clr.b	$3E(a5)
	move.b	#$08, d0
	move.b	d0, $0F(a5)
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8A323_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_D8A323,x)

DATA_D8A323_68k:
	dc.l	CODE_D8A331
	dc.l	CODE_D8A37E
	dc.l	CODE_D8A3A5
	dc.l	CODE_D8A3B9
	dc.l	CODE_D8A3D3
	dc.l	CODE_D8A3E3
	dc.l	CODE_D8A3E1

CODE_D8A401:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8A40B_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8A40B,x)
	jsr	CODE_C03C9E
	rts

DATA_D8A40B_68k:
	dc.l	CODE_D8A413
	dc.l	CODE_D8A480
	dc.l	CODE_D8A500
	dc.l	CODE_D8A54B

CODE_D8A564:
	move.b	$36(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	jsr	CODE_C30CAD
	move.b	$3D(a5), d0
	beq	CODE_D8A57D
	move.b	(W+$00D2).w, d0
	andi.b	#$01, d0
	beq	CODE_D8A57B
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
CODE_D8A57B:
	subq.b	#1, $3D(a5)
CODE_D8A57D:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8A58E_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8A58E,x)
	jsr	CODE_C03C9E
	jsr	CODE_D8AAD2
	jsr	CODE_C3054F
	rts

DATA_D8A58E_68k:
	dc.l	CODE_D8A59E
	dc.l	CODE_D8A5E0
	dc.l	CODE_D8A620
	dc.l	CODE_D8A686
	dc.l	CODE_D8A6BD
	dc.l	CODE_D8A715
	dc.l	CODE_D8A75E
	dc.l	CODE_D8A7A3
