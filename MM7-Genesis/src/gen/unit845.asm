; ---------------------------------------------------------------------------
; unit845: Bank $D8 state tables D8E569 / D8E5D1 / D8E682 with their targets,
;          spawn helpers D8E6C8, D8E71F, D8E74D/E761 and compare helpers
;          D8E785, D8E796 (CODE_D8E569..CODE_D8E7B0).
; D = object slot (a5), DB = $80, A8 X8 unless noted.
; CODE_D8E785 returns the SNES carry (A >= $0100) in C/X (carry-return).
; CODE_D8E796 returns Z (EOR result) and C = SNES carry of its CMP (the
; caller at D8E60E uses that live carry for an SBC).
; `BIT.b $13` with A16 reads word $13/$14: V = bit 6 of $14.
; ---------------------------------------------------------------------------

CODE_D8E569:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8E56E_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_D8E56E,x)

DATA_D8E56E_68k:
	dc.l	CODE_D8E576
	dc.l	CODE_D8E592
	dc.l	CODE_D8E5A1
	dc.l	CODE_D8E5B4

CODE_D8E576:
	clr.b	$32(a5)
	jsr	CODE_D8E71F
	addq.b	#1, $32(a5)
	jsr	CODE_D8E71F
	move.b	#$42, d0
	jsr	CODE_C031DA
	move.b	#$02, d0
	move.b	d0, (W+$0BEA).w
	clr.b	$32(a5)
	move.b	#$02, d0
	jsr	CODE_D8E6C8
CODE_D8E592:
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$04, d0
	move.b	d0, $0B(a5)
	move.b	#$25, d0
	move.b	d0, $3D(a5)
	rts

CODE_D8E5A1:
	move.b	#$04, d0
	move.b	d0, $32(a5)
CODE_D8E5A5:
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$00, d0
	move.b	d0, $0B(a5)
	move.b	#$35, d0
	move.b	d0, $3D(a5)
	rts

CODE_D8E5B4:
	move.b	$38(a5), d0
	eori.b	#$01, d0
	move.b	d0, $38(a5)
	subq.b	#1, $32(a5)
	bne	CODE_D8E5A5
	jsr	CODE_D8E796
	bne	CODE_D8E5CA
	move.b	#$0C, d0
	moveq	#0, d1
	move.b	(W+$0BEA).w, d1			; LDX.w $0BEA : BNE
	bne	CODE_D8E5CC
CODE_D8E5CA:
	move.b	#$0E, d0
CODE_D8E5CC:
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts

; ---------------------------------------------------------------------------
CODE_D8E5D1:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8E5D6_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_D8E5D6,x)

DATA_D8E5D6_68k:
	dc.l	CODE_D8E5E0
	dc.l	CODE_D8E5EF
	dc.l	CODE_D8E5FE
	dc.l	CODE_D8E638
	dc.l	CODE_D8E664

CODE_D8E5E0:
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$01, d0
	move.b	d0, $0B(a5)
	move.b	#$16, d0
	move.b	d0, $3D(a5)
	rts

CODE_D8E5EF:
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$02, d0
	move.b	d0, $0B(a5)
	move.b	#$26, d0
	move.b	d0, $3D(a5)
	rts

CODE_D8E5FE:
	move.b	#$06, d0
	move.b	d0, $03(a5)
	jsr	CODE_D8E796			; Z result, C = SNES carry of its CMP
	beq	CODE_D8E60E
	move.w	#$0000, d0			; REP #$20 : LDA #$0000
	bra	CODE_D8E629
CODE_D8E60E:
	scs	d6				; d6 = $FF if SNES carry (C) is set: live carry for SBC
	LDWB	$05(a5), $06(a5), d0		; LDA $05
	LDWB	(W+$0C05).w, (W+$0C06).w, d3
	sub.w	d3, d0				; SBC.w $0C05 (no SEC: carry from CMP in D8E796)
	tst.b	d6
	bne	CODE_D8E60E_c1
	subq.w	#1, d0				; carry clear: extra borrow
CODE_D8E60E_c1:
	tst.w	d0				; N of the SBC result
	bpl	CODE_D8E61B
	neg.w	d0				; EOR #$FFFF : INC
CODE_D8E61B:
	andi.w	#$00FF, d0
	lsl.w	#3, d0				; ASL x3
	btst	#6, $14(a5)			; BIT.b $13 (A16) : V = bit 6 of $14 ; BVS
	bne	CODE_D8E629
	neg.w	d0
CODE_D8E629:
	STW	d0, $18(a5)
	move.w	#$0300, d0
	STW	d0, $1A(a5)
	move.b	#$30, d0			; SEP #$20
	move.b	d0, $1C(a5)
	clr.b	$25(a5)
CODE_D8E638:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_D8E65B
	move.b	#$4D, d0
	jsr	CODE_C031DA
	move.b	#$08, d0
	moveq	#1, d1				; LDX #$01
	jsr	CODE_C0265B
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$03, d0
	move.b	d0, $0B(a5)
	move.b	#$46, d0
	move.b	d0, $3D(a5)
	rts
CODE_D8E65B:
	jsr	CODE_C102A9
	jsr	CODE_C10301
	rts

CODE_D8E664:
	jsr	CODE_D8E796
	bne	CODE_D8E673
	move.b	#$0C, d0
	moveq	#0, d1
	move.b	(W+$0BEA).w, d1			; LDX.w $0BEA : BEQ
	beq	CODE_D8E673
	jmp	CODE_D8E5EF
CODE_D8E673:
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$04, d0
	move.b	d0, $0B(a5)
	move.b	#$07, d0
	move.b	d0, $3D(a5)
	rts

; ---------------------------------------------------------------------------
CODE_D8E682:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8E687_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_D8E687,x)

DATA_D8E687_68k:
	dc.l	CODE_D8E68B
	dc.l	CODE_D8E69A

CODE_D8E68B:
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$05, d0
	move.b	d0, $0B(a5)
	move.b	#$17, d0
	move.b	d0, $3D(a5)
	rts

CODE_D8E69A:
	move.b	$38(a5), d0
	eori.b	#$01, d0
	move.b	d0, $38(a5)
	jsr	CODE_D8E785
	bcc	CODE_D8E68B			; carry-return convention
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$01, d0
	move.b	d0, $0B(a5)
	move.b	#$04, d0
	move.b	d0, $3D(a5)
	rts

; ---------------------------------------------------------------------------
CODE_D8E6C8:
	move.b	d0, (W+$0000).w			; STA.w $0000
	add.b	d0, d0				; ASL
	moveq	#0, d1				; TAX
	move.b	d0, d1
	lea	DATA_80C415, a0			; REP #$21 : LDA.w DATA_80C415,x (LE)
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	btst	#6, $14(a5)			; BIT.b $14 (before REP) : BVC
	beq	CODE_D8E6DA
	neg.w	d0				; EOR #$FFFF : INC
CODE_D8E6DA:
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; ADC $05 (C=0 from REP #$21; INC left C alone)
	STW	d0, (W+$0002).w
	lea	DATA_80C41D, a0			; CLC : LDA.w DATA_80C41D,x
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	LDW	$08(a5), d3
	add.w	d3, d0				; ADC $08
	STW	d0, (W+$0004).w
	jsr	CODE_C1083B			; SEP #$20 : slot in d1, Z flag
	bne	CODE_D8E71C
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$38, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	$32(a5), d0
	move.b	d0, $0B(a0,d1.w)
	move.b	(W+$0000).w, d0
	move.b	d0, $1F(a0,d1.w)
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)
	LDW	(W+$0002).w, d0			; REP #$20
	move.b	d0, $05(a0,d1.w)		; STA.w $0005,x (odd)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	(W+$0004).w, d0
	STW	d0, $08(a0,d1.w)
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $1D(a0,d1.w)		; STA.w $001D,x (odd)
	ror.w	#8, d0
	move.b	d0, $1E(a0,d1.w)
	ror.w	#8, d0
CODE_D8E71C:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_D8E71F:
	jsr	CODE_C10893			; slot in d1 (X16), Z flag
	bne	CODE_D8E74A
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$5D, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$08, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	$32(a5), d0
	move.b	d0, $35(a0,d1.w)
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20
	move.b	d0, $05(a0,d1.w)		; STA.w $0005,x (odd)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	STW	d0, $08(a0,d1.w)
CODE_D8E74A:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_D8E74D:
	clr.b	(W+$0000).w
CODE_D8E750:
	jsr	CODE_D8E761
	addq.b	#1, (W+$0000).w			; INC.w $0000 : INC.w $0000
	addq.b	#1, (W+$0000).w
	move.b	(W+$0000).w, d0
	cmpi.b	#$08, d0
	blo	CODE_D8E750			; BCC
	rts

CODE_D8E761:
	jsr	CODE_C10893			; slot in d1 (X16), Z flag
	bne	CODE_D8E782
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$5D, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	(W+$0000).w, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)
	move.w	a5, d0				; REP #$20 : TDC : STA.w $0037,x
	subi.w	#$8000, d0
	move.b	d0, $37(a0,d1.w)		; (odd address)
	ror.w	#8, d0
	move.b	d0, $38(a0,d1.w)
	ror.w	#8, d0
CODE_D8E782:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_D8E785:
	LDW	(W+$1DFC).w, d0			; REP #$21 : LDA $1DFC (C=0)
	addi.w	#$0100, d0			; ADC #$0100
	LDWB	$05(a5), $06(a5), d3
	sub.w	d3, d0				; SEC : SBC $05
	cmpi.w	#$0100, d0			; CMP #$0100 : SEP #$20 : RTS
	bhs	CODE_D8E785_set
	andi	#$EE, ccr			; carry clear
	rts
CODE_D8E785_set:
	ori	#$11, ccr			; carry set
	rts

CODE_D8E796:
	clr.b	(W+$0000).w
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05
	LDWB	(W+$0C05).w, (W+$0C06).w, d3
	cmp.w	d3, d0				; CMP.w $0C05
	scc	d4				; d4 = $FF if SNES carry set (A >= M)
	bhs	CODE_D8E7A9			; BCS
	move.b	#$40, d0
	or.b	d0, (W+$0000).w			; TSB.w $0000
CODE_D8E7A9:
	move.b	#$40, d0
	and.b	$14(a5), d0			; AND $14
	move.b	(W+$0000).w, d3
	eor.b	d3, d0				; EOR.w $0000 (sets Z)
	move	sr, d5				; return Z (and N) from the EOR, C = SNES carry
	andi.w	#$FFEE, d5
	tst.b	d4
	beq	CODE_D8E7A9_nc
	ori.w	#$0011, d5
CODE_D8E7A9_nc:
	move	d5, ccr
	rts
