; ---------------------------------------------------------------------------
; unit181: Boss projectile spawner & segmented worm/snake enemy
; (CODE_C20F58..CODE_C211FA). D = object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C20F58: spawn boss projectile type $25 ----------------------------
CODE_C20F58:
	jsr	CODE_C10893			; returns X16, Z=1 on success
	bne.s	CODE_C20F84
	lea	(W).w, a0
	move.b	#$25, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	move.b	d0, (a0,d1.w)			; STA $0000,x
	move.b	$14(a5), d0
	andi.b	#$60, d0
	move.b	d0, $14(a0,d1.w)		; STA $0014,x
	move.w	d1, d2				; TXY (X16)
	move.b	$0B(a5), d0
	move.b	d0, $0B(a0,d1.w)		; STA $000B,x
	; REP #$20 (A16 X16)
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $0C(a0,d1.w)		; STA $000C,x
	ror.w	#8, d0
	move.b	d0, $0D(a0,d1.w)
	ror.w	#8, d0
	moveq	#0, d0
	move.b	$0B(a5), d0			; LDA $0B : AND #$00FF
	move.w	d0, d1				; TAX (X16)
	; SEP #$20 (A8 X16)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C20F87_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C20F87,x)

CODE_C20F84:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

DATA_C20F87_68k:
	dc.l	CODE_C20F93
	dc.l	CODE_C20FC1
	dc.l	CODE_C20FE5
	dc.l	CODE_C21031
	dc.l	CODE_C21031
	dc.l	CODE_C21031

CODE_C20F93:
	move.w	d2, d1				; TYX (X16)
	; BIT $14 : REP #$20 (A16 X16)
	move.w	#$0015, d0
	STW	d0, (W+$0000).w
	move.w	#$0004, d0
	STW	d0, (W+$0002).w
	btst	#6, $14(a5)			; BVS
	bne.s	CODE_C20FAC
	move.w	#$FFEB, d0
	STW	d0, (W+$0000).w
CODE_C20FAC:
	lea	(W).w, a0
	LDWB	$05(a5), $06(a5), d0
	LDW	(W+$0000).w, d3
	add.w	d3, d0				; CLC : ADC $0000
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	LDW	(W+$0002).w, d3
	add.w	d3, d0				; CLC : ADC $0002
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C20FC1:
	move.w	d2, d1				; TYX (X16)
	lea	(W).w, a0
	move.b	$32(a5), d0
	move.b	d0, $39(a0,d1.w)		; STA $0039,x
	; REP #$20 (A16 X16)
	move.w	#$0009, d0
	btst	#6, $14(a5)			; BIT $14 : BVS
	bne.s	CODE_C20FD3
	move.w	#$FFF7, d0
CODE_C20FD3:
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; CLC : ADC $05
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	addi.w	#$FFE8, d0			; CLC : ADC #$FFE8
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C20FE5:
	; REP #$20 (A16 X16)
	move.w	d2, d1				; TYX
	moveq	#0, d0
	move.b	$35(a5), d0			; LDA $35 : AND #$00FF
	add.w	d0, d0				; ASL
	move.w	d0, d2				; TAY
	lea	(DATA_80A7FC).l, a0
	move.b	1(a0,d2.w), d0			; LDA DATA_80A7FC,y (16-bit LE)
	lsl.w	#8, d0
	move.b	(a0,d2.w), d0
	STW	d0, (W+$0000).w
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0
	addi.w	#$0030, d0			; CLC : ADC #$0030
	STW	d0, (W+$0002).w
	LDWB	(W+$0C05).w, (W+$0C06).w, d0
	LDW	(W+$0000).w, d3
	add.w	d3, d0				; CLC : ADC $0000
	LDW	(W+$0002).w, d3
	cmp.w	d3, d0				; CMP $0002 : BCC
	blo.s	CODE_C2101F
	STW	d0, (W+$0002).w
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0
	addi.w	#$00D0, d0			; CLC : ADC #$00D0
	LDW	(W+$0002).w, d3
	cmp.w	d3, d0				; CMP $0002 : BCC
	blo.s	CODE_C2101F
	LDW	(W+$0002).w, d0
	bra.s	CODE_C21022

CODE_C2101F:
	LDWB	(W+$0C05).w, (W+$0C06).w, d0
CODE_C21022:
	lea	(W).w, a0
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	addi.w	#$0018, d0			; CLC : ADC #$0018
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C21062: choose next boss state based on screen X ------------------
CODE_C21062:
	moveq	#$06, d1			; LDX #$06
	; REP #$21 (A16 X8, CLC)
	LDWB	(W+$0C05).w, (W+$0C06).w, d0
	LDWB	$05(a5), $06(a5), d3
	sub.w	d3, d0				; SEC : SBC $05 : BCS
	bhs.s	CODE_C2107B
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0
	addi.w	#$0040, d0			; ADC #$0040 (C=0 from fallthrough)
	LDWB	$05(a5), $06(a5), d3
	sub.w	d3, d0				; SEC : SBC $05 : BCS
	bhs.s	CODE_C21087
	bra.s	CODE_C21089

CODE_C2107B:
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0
	addi.w	#$00C0, d0			; CLC : ADC #$00C0
	LDWB	$05(a5), $06(a5), d3
	sub.w	d3, d0				; SEC : SBC $05 : BCS
	bhs.s	CODE_C21089
CODE_C21087:
	moveq	#$04, d1			; LDX #$04
CODE_C21089:
	; SEP #$20
	rts

; -- CODE_C210BC: segmented enemy main dispatch -----------------------------
CODE_C210BC:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C210C1_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C210C1,x)

DATA_C210C1_68k:
	dc.l	CODE_C210C7
	dc.l	CODE_C21115
	dc.l	CODE_C212BA

CODE_C210C7:
	jsr	CODE_C3024A
	clr.b	$35(a5)
	clr.b	$1C(a5)
	; REP #$20 (A16 X8)
	clr.w	$38(a5)				; STZ $38 (A16)
	clr.w	$3A(a5)				; STZ $3A (A16)
	clr.w	$3C(a5)				; STZ $3C (A16)
	move.w	#$A82C, d0			; LDA #DATA_80A82C (low 16)
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	; SEP #$20 (A8 X8)
	move.b	$0B(a5), d0
	bne.s	CODE_C210F6
	jsr	CODE_C30163
	move.b	#$08, d0
	btst	#6, $14(a5)			; BIT $14 : BVS
	bne.s	CODE_C210EE
	move.b	#$18, d0
CODE_C210EE:
	move.b	d0, $33(a5)
	clr.b	$36(a5)
	clr.b	$37(a5)
	bra.s	CODE_C2110B

CODE_C210F6:
	; REP #$10 (A8 X16)
	LDW	$36(a5), d1			; LDX $36
	lea	(W).w, a0
	move.b	$14(a0,d1.w), d0		; LDA $0014,x
	andi.b	#$40, d0
	or.b	$14(a5), d0
	move.b	d0, $14(a5)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	$0B(a5), d0
	cmpi.b	#$03, d0
	beq.s	CODE_C2110E
CODE_C2110B:
	jsr	CODE_C21333
CODE_C2110E:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	rts

; -- CODE_C21115: segmented enemy active update -----------------------------
CODE_C21115:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C21134_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_C21134,x)
	jsr	CODE_C03C9E
	jsr	CODE_C3054F
	jsr	CODE_C30450
	beq.s	CODE_C21130
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
CODE_C21130:
	bsr.s	CODE_C2113E
	rts

DATA_C21134_68k:
	dc.l	CODE_C21168
	dc.l	CODE_C211FB
	dc.l	CODE_C211FB
	dc.l	CODE_C21266
	dc.l	CODE_C21287

CODE_C2113E:
	move.b	$1C(a5), d0
	beq.s	CODE_C21149
	jsr	CODE_C100F0
	bcs.s	CODE_C21150
	rts

CODE_C21149:
	jsr	CODE_C301E2
	bcs.s	CODE_C21150
	rts

CODE_C21150:
	move.b	#$80, d0
	move.b	d0, $1C(a5)
	move.b	$36(a5), d0
	beq.s	CODE_C2115D
	move.b	$38(a5), d0
	beq.s	CODE_C2115D
	rts

CODE_C2115D:
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts

; -- CODE_C21168: segmented enemy move & turn trigger -----------------------
CODE_C21168:
	move.b	$03(a5), d0
	bne.s	CODE_C21177
	move.b	#$00, d0
	jsr	CODE_C03C3C
	jsr	CODE_C2137B
	addq.b	#1, $03(a5)			; INC $03
CODE_C21177:
	jsr	CODE_C03C17
	jsr	CODE_C102CD
	jsr	CODE_C213A5
	; REP #$10 (A8 X16)
	LDW	$38(a5), d1			; LDX $38
	beq.s	CODE_C2118F
	lea	(W).w, a0
	move.b	$1C(a0,d1.w), d0		; LDA $001C,x
	move.b	d0, $1C(a5)
	bra.s	CODE_C21197

CODE_C2118F:
	move.b	$0E(a5), d0
	beq.s	CODE_C21197
	move.b	#$01, d0
	move.b	d0, $1C(a5)
CODE_C21197:
	move.b	$1C(a5), d0
	beq.s	CODE_C211BE
	; REP #$30 (A16 X16)
	LDW	$36(a5), d1			; LDX $36
	bne.s	CODE_C211A5
	LDW	$3A(a5), d0
	beq.s	CODE_C211C4
CODE_C211A5:
	LDW	$3A(a5), d0
	beq.s	CODE_C211BE
	LDWB	$05(a5), $06(a5), d3
	cmp.w	d3, d0				; CMP $05 (SNES C = $3A >= $05)
	scc	d4				; $FF if SNES C=1 else $00
	add.b	d4, d4				; X = SNES C
	roxl.b	#1, d0				; SEP #$20 : ROL
	move.b	$1D(a5), d3
	eor.b	d3, d0
	andi.b	#$01, d0
	beq.s	CODE_C211BE
	move.b	$34(a5), d0
	move.b	d0, $33(a5)
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C211BE:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C2138F
	rts

CODE_C211C4:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	moveq	#$20, d1			; LDX #$20
	jsr	CODE_C301B4
	bcc.s	CODE_C211F7			; fallthrough guarantees SNES C=1
	move.b	$14(a5), d0
	ori	#$11, ccr			; X=1 (SNES C=1)
	roxl.b	#1, d0				; ROL x3
	roxl.b	#1, d0
	roxl.b	#1, d0
	move.b	d0, (W+$0000).w
	; REP #$20 (A16 X8)
	LDWB	$05(a5), $06(a5), d0
	STW	d0, $3A(a5)
	LDW	$08(a5), d0
	LDW	(W+$0C08).w, d3
	cmp.w	d3, d0				; CMP $0C08 (SNES C = $08 >= $0C08)
	scc	d4
	add.b	d4, d4				; X = SNES C
	; SEP #$20 (A8 X8)
	move.b	(W+$0000).w, d0			; move.b preserves X
	roxl.b	#1, d0				; ROL
	andi.b	#$03, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80A830).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $34(a5)
	move.b	d0, $33(a5)
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C211F7:
	jsr	CODE_C2138F
	rts
