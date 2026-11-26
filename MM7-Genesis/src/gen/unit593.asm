; ---------------------------------------------------------------------------
; unit593: Bank $C2 routines CODE_C2C03F .. CODE_C2C255 (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit593.notes.md.
; ---------------------------------------------------------------------------

CODE_C2C03F:
	; LDA.b $0B
	move.b	$0B(a5), d0
	cmpi.b	#$02, d0			; CMP.b #$02
	bhs	CODE_C2C068
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; CLC
	addi.w	#$0008, d0			; ADC.w #$0008
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDX.b $0B
	move.b	$0B(a5), d1
	; LDA.w DATA_80B83A,x
	lea	DATA_80B83A, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	; CLC
	addi.w	#$0010, d0			; ADC.w #$0010
	; CLC
	; ADC.b $08
	move.w	$08(a5), d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$30
CODE_C2C068:
	; LDA.b $0B
	move.b	$0B(a5), d0
	lsl.b	#1, d0			; ASL
	move.b	d0, d1			; TAX
	lsl.b	#1, d0			; ASL
	move.b	d0, d2			; TAY
	; LDA.w DATA_80B84C+$01,x
	lea	DATA_80B84C+1, a1
	move.b	(a1,d1.w), d0
	; STA.b $01
	move.b	d0, $01(a5)
	; LDA.w DATA_80B85C,y
	lea	DATA_80B85C, a1
	move.b	(a1,d2.w), d0
	; STA.w $0008
	move.b	d0, (W+$0008).w
	; LDA.w DATA_80B85C+$01,y
	lea	DATA_80B85C+1, a1
	move.b	(a1,d2.w), d0
	; STA.w $0009
	move.b	d0, (W+$0009).w
	; LDA.w DATA_80B85C+$02,y
	lea	DATA_80B85C+2, a1
	move.b	(a1,d2.w), d0
	; STA.w $000A
	move.b	d0, (W+$000A).w
	; LDA.w DATA_80B85C+$03,y
	lea	DATA_80B85C+3, a1
	move.b	(a1,d2.w), d0
	; STA.w $000B
	move.b	d0, (W+$000B).w
	; LDA.w DATA_80B84C,x
	lea	DATA_80B84C, a1
	move.b	(a1,d1.w), d0
	; STA.b $32
	move.b	d0, $32(a5)
	jsr	CODE_C02DA6			; JSL.l CODE_C02DA6
	rts			; RTS
CODE_C2C095:
	; LDA.w $00D2
	move.b	(W+$00D2).w, d0
	andi.b	#$03, d0			; AND.b #$03
	bne	CODE_C2C0CD
	jsr	CODE_C1083B			; JSL.l CODE_C1083B
	bne	CODE_C2C0CD
	lea	(W).w, a0
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	clr.b	$01(a0,d1.w)			; STZ.w $0001,x
	clr.b	$14(a0,d1.w)			; STZ.w $0014,x
	; REP.b #$20
	move.w	#$7110, d0			; LDA.w #$7110
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $0B(a0,d1.w)
	ror.w	#8, d0
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; CLC
	addi.w	#$0028, d0			; ADC.w #$0028
	; STA.w $0008,x
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.w	#$000F, d0			; AND.w #$000F
	; SEC
	subi.w	#$0008, d0			; SBC.w #$0008
	; CLC
	; ADC.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	; STA.w $0005,x
	lea	(W).w, a0
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
CODE_C2C0CD:
	; SEP.b #$30
	btst	#6, $17(a5)			; BIT.b $17
	beq	CODE_C2C11B
	; LDA.b $16
	move.b	$16(a5), d0
	subq.b	#1, d0			; DEC
	bne	CODE_C2C129
	move.b	#$38, d0			; LDA.b #$38
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	move.b	#$08, d2			; LDY.b #$08
CODE_C2C0E0:
	jsr	CODE_C1083B			; JSL.l CODE_C1083B
	bne	CODE_C2C112
	lea	(W).w, a0
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	move.b	#$06, d0			; LDA.b #$06
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$01, d0			; AND.b #$01
	; CLC
	addi.b	#$28, d0			; ADC.b #$28
	; STA.w $000B,x
	lea	(W).w, a0
	move.b	d0, $0B(a0,d1.w)
	move.b	#$0F, d0			; LDA.b #$0F
	; STA.w $001C,x
	move.b	d0, $1C(a0,d1.w)
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.w $0005,x
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; SEC
	subi.w	#$0020, d0			; SBC.w #$0020
	; STA.w $0008,x
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	subq.b	#1, d2			; DEY
	bne	CODE_C2C0E0
CODE_C2C112:
	; SEP.b #$30
	; LDA.b $32
	move.b	$32(a5), d0
	addq.b	#1, d0			; INC
	jsr	CODE_C02D96			; JSL.l CODE_C02D96
CODE_C2C11B:
	tst.b	$17(a5)			; BIT.b $17
	bpl	CODE_C2C129
	; LDA.b $16
	move.b	$16(a5), d0
	subq.b	#1, d0			; DEC
	bne	CODE_C2C129
CODE_C2C124:
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
	rts			; RTS
CODE_C2C129:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	rts			; RTS
CODE_C2C132:
	; LDA.b $0B
	move.b	$0B(a5), d0
	lsl.b	#1, d0			; ASL
	move.b	d0, d1			; TAX
	move.w	d1, d3			; JSR.w (DATA_C2C14C,x)
	add.w	d3, d3
	lea	DATA_C2C14C_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C2C14B
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	jsr	CODE_C100F0			; JSL.l CODE_C100F0
	bcs	CODE_C2C17F
CODE_C2C14B:
	rts			; RTS
CODE_C2C156:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C2C217,x)
	add.w	d3, d3
	lea	DATA_C2C217_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	; SEP.b #$30
	; LDA.b $0E
	move.b	$0E(a5), d0
	beq	CODE_C2C1D6
	; LDA.b $33
	move.b	$33(a5), d0
	; TSB.b $14
	or.b	d0, $14(a5)
	jsr	CODE_C3054F			; JSL.l CODE_C3054F
	jsr	CODE_C30450			; JSL.l CODE_C30450
	beq	CODE_C2C1B8
	bcs	CODE_C2C1B8
	bpl	CODE_C2C18D
CODE_C2C173:
	jsr	CODE_C10165			; JSL.l CODE_C10165
	move.b	#$04, d0			; LDA.b #$04
	jsr	CODE_C107BF			; JSL.l CODE_C107BF
	addq.l	#4, sp		; PLA : PLA (drop the JSR return address)
CODE_C2C17F:
	; SEP.b #$20
	; LDA.b $0B
	move.b	$0B(a5), d0
	beq	CODE_C2C188
	subq.b	#1, (W+$0BE9).w			; DEC.w $0BE9
CODE_C2C188:
	jsr	CODE_C108DE			; JSL.l CODE_C108DE
	rts			; RTS
CODE_C2C18D:
	move.b	#$43, d0			; LDA.b #$43
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	move.b	#$0E, d0			; LDA.b #$0E
	; TRB.b $14
	move.b	d0, d5
	not.b	d5
	and.b	d5, $14(a5)
	; LDA.b $01
	move.b	$01(a5), d0
	cmpi.b	#$02, d0			; CMP.b #$02
	bne	CODE_C2C1B8
	move.b	#$01, d0			; LDA.b #$01
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	; REP.b #$10
	move.b	#$40, d0			; LDA.b #$40
	; TRB.b $14
	move.b	d0, d5
	not.b	d5
	and.b	d5, $14(a5)
	; LDX.w $0BDF
	move.b	(W+$0BE0).w, d1
	lsl.w	#8, d1
	move.b	(W+$0BDF).w, d1
	; LDA.w $0014,x
	lea	(W).w, a0
	move.b	$14(a0,d1.w), d0
	andi.b	#$40, d0			; AND.b #$40
	; TSB.b $14
	or.b	d0, $14(a5)
	rts			; RTS
CODE_C2C1B8:
	; LDA.b $01
	move.b	$01(a5), d0
	cmpi.b	#$06, d0			; CMP.b #$06
	bhs	CODE_C2C1D6
	jsr	CODE_C106D4			; JSL.l CODE_C106D4
	cmpi.b	#$0B, d0			; CMP.b #$0B
	beq	CODE_C2C1D6
	cmpi.b	#$0C, d0			; CMP.b #$0C
	beq	CODE_C2C1D6
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $01
	move.b	d0, $01(a5)
	clr.b	$02(a5)			; STZ.b $02
	move.b	#$02, d0			; LDA.b #$02
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
CODE_C2C1D6:
	rts			; RTS
CODE_C2C1D7:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C2C339,x)
	add.w	d3, d3
	lea	DATA_C2C339_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	; SEP.b #$30
	jsr	CODE_C3054F			; JSL.l CODE_C3054F
	jsr	CODE_C30450			; JSL.l CODE_C30450
	beq	CODE_C2C1EC
	bcs	CODE_C2C1EC
	bra	CODE_C2C173
CODE_C2C1EC:
	; LDA.b $01
	move.b	$01(a5), d0
	cmpi.b	#$06, d0			; CMP.b #$06
	beq	CODE_C2C216
	; REP.b #$30
	; LDX.b $3B
	move.b	$3C(a5), d1
	lsl.w	#8, d1
	move.b	$3B(a5), d1
	tst.w	d1
	beq	CODE_C2C216
	; LDA.w $0000,x
	lea	(W).w, a0
	move.b	$01(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$00(a0,d1.w), d0
	tst.w	d0
	bne	CODE_C2C201
CODE_C2C1FD:
	clr.b	$3B(a5)			; STZ.b $3B
	clr.b	$3C(a5)
	bra	CODE_C2C216
CODE_C2C201:
	; LDA.w $000A,x
	lea	(W).w, a0
	move.b	$0B(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$0A(a0,d1.w), d0
	cmpi.w	#$0038, d0			; CMP.w #$0038
	bne	CODE_C2C1FD
	; LDA.w $0001,x
	move.b	$02(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$01(a0,d1.w), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	cmpi.w	#$0006, d0			; CMP.w #$0006
	bne	CODE_C2C216
	; STA.b $01
	move.b	d0, $01(a5)
	ror.w	#8, d0
	move.b	d0, $02(a5)
	ror.w	#8, d0
CODE_C2C216:
	rts			; RTS
CODE_C2C21F:
	jsr	CODE_C3024A			; JSL.l CODE_C3024A
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	clr.b	$0F(a5)			; STZ.b $0F
	clr.b	$0E(a5)			; STZ.b $0E
	clr.b	$03(a5)			; STZ.b $03
	move.b	#$3C, d0			; LDA.b #$3C
	; STA.b $32
	move.b	d0, $32(a5)
	; LDA.b $14
	move.b	$14(a5), d0
	andi.b	#$0E, d0			; AND.b #$0E
	; STA.b $33
	move.b	d0, $33(a5)
	move.b	#$F4, d0			; LDA.b #$F4
	; STA.b $28
	move.b	d0, $28(a5)
	clr.b	$27(a5)			; STZ.b $27
	; REP.b #$30
	jsr	CODE_C106D4			; JSL.l CODE_C106D4
	cmpi.w	#$000B, d0			; CMP.w #$000B
	beq	CODE_C2C255
	cmpi.w	#$000C, d0			; CMP.w #$000C
	beq	CODE_C2C255
	addq.l	#8, sp		; PLA.w : PLA.w (drops two 68k return addresses: handler JSR + C2C156 JSR)
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
CODE_C2C255:
	move.w	#$B88C, d0			; LDA.w #DATA_80B88C
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	rts			; RTS
	even
DATA_C2C14C_68k:
	dc.l	CODE_C2C156
	dc.l	CODE_C2C1D7
	dc.l	CODE_C2C1D7
	dc.l	CODE_C2C1D7
	dc.l	CODE_C2C1D7
	even
DATA_C2C217_68k:
	dc.l	CODE_C2C21F
	dc.l	CODE_C2C25B
	dc.l	CODE_C2C2A1
	dc.l	CODE_C2C2FF
	even
DATA_C2C339_68k:
	dc.l	CODE_C2C341
	dc.l	CODE_C2C39D
	dc.l	CODE_C2C3B8
	dc.l	CODE_C2C447
