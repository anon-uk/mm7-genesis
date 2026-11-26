; ---------------------------------------------------------------------------
; unit610: Bank $C2 routines CODE_C2F664 .. CODE_C2F844 (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit610.notes.md.
; ---------------------------------------------------------------------------

CODE_C2F664:
	jsr	CODE_C3054F			; JSL.l CODE_C3054F
	jsr	CODE_C30450			; JSL.l CODE_C30450
	beq	CODE_C2F6AA
	bpl	CODE_C2F67B
CODE_C2F670:
	clr.b	$2E(a5)			; STZ.b $2E
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $01
	move.b	d0, $01(a5)
	clr.b	$02(a5)			; STZ.b $02
	clr.b	$03(a5)			; STZ.b $03
	rts			; RTS
CODE_C2F67B:
	move.b	#$0E, d0			; LDA.b #$0E
	; TRB.b $14
	move.b	d0, d5
	not.b	d5
	and.b	d5, $14(a5)
	; LDA.w $0BDE
	move.b	(W+$0BDE).w, d0
	cmpi.b	#$08, d0			; CMP.b #$08
	beq	CODE_C2F695
	cmpi.b	#$0F, d0			; CMP.b #$0F
	bne	CODE_C2F6AA
	; LDA.b $2E
	move.b	$2E(a5), d0
	; SEC
	subi.b	#$04, d0			; SBC.b #$04
	blo	CODE_C2F670
	beq	CODE_C2F670
	; STA.b $2E
	move.b	d0, $2E(a5)
CODE_C2F695:
	; LDA.b $2E
	move.b	$2E(a5), d0
	; SEC
	subi.b	#$04, d0			; SBC.b #$04
	blo	CODE_C2F670
	beq	CODE_C2F670
	; STA.b $2E
	move.b	d0, $2E(a5)
	; LDA.b $02
	move.b	$02(a5), d0
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C2F6AA:
	rts			; RTS
CODE_C2F6AB:
	; REP.b #$20
	andi.w	#$00FF, d0			; AND.w #$00FF
	lsl.w	#1, d0			; ASL
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	lsl.w	#1, d0			; ASL
	lsl.w	#1, d0			; ASL
	lsl.w	#1, d0			; ASL
	addi.w	#$0754, d0			; ADC.w #$0754
	; STA.w $0002
	ror.w	#8, d0
	move.w	d0, (W+$0002).w
	ror.w	#8, d0
	; LDA.w $0004
	move.w	(W+$0004).w, d0
	ror.w	#8, d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	move.b	d0, d1			; TAX
	; LDA.w DATA_80BA4D,x
	lea	DATA_80BA4D, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	; LDA.w $0000
	move.w	(W+$0000).w, d0
	ror.w	#8, d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	; CLC
	addi.w	#$05FF, d0			; ADC.w #$05FF
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
	; LDA.w $0000
	move.w	(W+$0000).w, d0
	ror.w	#8, d0
	; STA.b $3A
	ror.w	#8, d0
	move.w	d0, $3A(a5)
	ror.w	#8, d0
	; LDA.w $0002
	move.w	(W+$0002).w, d0
	ror.w	#8, d0
	; STA.b $3C
	ror.w	#8, d0
	move.w	d0, $3C(a5)
	ror.w	#8, d0
	; SEP.b #$20
	jsr	CODE_C02CB5			; JSL.l CODE_C02CB5
	rts			; RTS
CODE_C2F6E8:
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C2F6F9,x)
	add.w	d3, d3
	lea	DATA_C2F6F9_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	; LDA.b $3E
	move.b	$3E(a5), d0
	bne	CODE_C2F6F6
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	rts			; RTS
CODE_C2F6F6:
	subq.b	#1, $3E(a5)			; DEC.b $3E
	rts			; RTS
CODE_C2F6FD:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	move.b	#$29, d0			; LDA.b #$29
	; STA.b $14
	move.b	d0, $14(a5)
	; LDA.w $0B73
	move.b	(W+$0B73).w, d0
	; CLC
	addi.b	#$F3, d0			; ADC.b #$F3
	move.b	#$40, d1			; LDX.b #$40
	jsr	CODE_C008F4			; JSL.l CODE_C008F4
	move.b	#$7C, d0			; LDA.b #$7C
	; STA.b $12
	move.b	d0, $12(a5)
	clr.b	$15(a5)			; STZ.b $15
	; LDA.b $0B
	move.b	$0B(a5), d0
	move.b	d0, d2			; TAY
	lsl.b	#1, d0			; ASL
	move.b	d0, d1			; TAX
	; LDA.w DATA_80BA7B,y
	lea	DATA_80BA7B, a1
	move.b	(a1,d2.w), d0
	; STA.b $3E
	move.b	d0, $3E(a5)
	; REP.b #$20
	move.w	#$7FFF, d0			; LDA.w #$7FFF
	; STA.b $38
	ror.w	#8, d0
	move.w	d0, $38(a5)
	ror.w	#8, d0
	; LDA.w DATA_80BA5B,x
	lea	DATA_80BA5B, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $33
	move.b	d0, $33(a5)
	ror.w	#8, d0
	move.b	d0, $34(a5)
	ror.w	#8, d0
	; LDA.w DATA_80BA6B,x
	lea	DATA_80BA6B, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $36
	ror.w	#8, d0
	move.w	d0, $36(a5)
	ror.w	#8, d0
	move.w	#$0200, d0			; LDA.w #$0200
	; STA.b $3A
	ror.w	#8, d0
	move.w	d0, $3A(a5)
	ror.w	#8, d0
	move.w	#$0100, d0			; LDA.w #$0100
	; STA.b $3C
	ror.w	#8, d0
	move.w	d0, $3C(a5)
	ror.w	#8, d0
	; SEP.b #$20
	clr.b	$32(a5)			; STZ.b $32
	clr.b	$35(a5)			; STZ.b $35
	clr.b	$3F(a5)			; STZ.b $3F
CODE_C2F744:
	jsr	CODE_C2F7A6			; JSR.w CODE_C2F7A6
	; REP.b #$20
	; CLC
	; LDA.b $32
	move.w	$32(a5), d0
	ror.w	#8, d0
	; ADC.b $3A
	move.w	$3A(a5), d3
	ror.w	#8, d3
	add.w	d3, d0
	move	sr, d7
	; STA.b $32
	ror.w	#8, d0
	move.w	d0, $32(a5)
	ror.w	#8, d0
	move	d7, ccr		; restore saved flags
	bcc	CODE_C2F753
	; INC.b $34
	move.w	$34(a5), d3
	ror.w	#8, d3
	addq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, $34(a5)
	ror.w	#8, d3
CODE_C2F753:
	; LDA.b $33
	move.b	$34(a5), d0
	lsl.w	#8, d0
	move.b	$33(a5), d0
	cmpi.w	#$0168, d0			; CMP.w #$0168
	blo	CODE_C2F75D
	subi.w	#$0168, d0			; SBC.w #$0168
CODE_C2F75D:
	; STA.b $33
	move.b	d0, $33(a5)
	ror.w	#8, d0
	move.b	d0, $34(a5)
	ror.w	#8, d0
	; LDA.b $35
	move.b	$36(a5), d0
	lsl.w	#8, d0
	move.b	$35(a5), d0
	; CLC
	; ADC.b $3C
	move.w	$3C(a5), d3
	ror.w	#8, d3
	add.w	d3, d0
	move	sr, d7
	; STA.b $35
	move.b	d0, $35(a5)
	ror.w	#8, d0
	move.b	d0, $36(a5)
	ror.w	#8, d0
	move	d7, ccr		; restore saved flags
	bcc	CODE_C2F76A
	; INC.b $37
	move.b	$38(a5), d3
	lsl.w	#8, d3
	move.b	$37(a5), d3
	addq.w	#1, d3
	move.b	d3, $37(a5)
	ror.w	#8, d3
	move.b	d3, $38(a5)
	ror.w	#8, d3
CODE_C2F76A:
	; LDA.b $36
	move.w	$36(a5), d0
	ror.w	#8, d0
	cmpi.w	#$0168, d0			; CMP.w #$0168
	blo	CODE_C2F774
	subi.w	#$0168, d0			; SBC.w #$0168
CODE_C2F774:
	; STA.b $36
	ror.w	#8, d0
	move.w	d0, $36(a5)
	ror.w	#8, d0
	clr.w	$04(a5)			; STZ.b $04
	clr.b	$07(a5)			; STZ.b $07
	clr.b	$08(a5)
	; LDA.w $0C05
	move.b	(W+$0C06).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.w $0C08
	move.w	(W+$0C08).w, d0
	ror.w	#8, d0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; LDA.b $33
	move.b	$34(a5), d0
	lsl.w	#8, d0
	move.b	$33(a5), d0
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
	; LDA.b $36
	move.w	$36(a5), d0
	ror.w	#8, d0
	; STA.w $0002
	ror.w	#8, d0
	move.w	d0, (W+$0002).w
	ror.w	#8, d0
	; LDA.b $38
	move.w	$38(a5), d0
	ror.w	#8, d0
	; STA.w $0008
	ror.w	#8, d0
	move.w	d0, (W+$0008).w
	ror.w	#8, d0
	lsr.w	#1, d0			; LSR
	lsr.w	#1, d0			; LSR
	lsr.w	#1, d0			; LSR
	; STA.w $000A
	ror.w	#8, d0
	move.w	d0, (W+$000A).w
	ror.w	#8, d0
	; SEP.b #$20
	jsr	CODE_C16384			; JSL.l CODE_C16384
	jsr	CODE_C102CD			; JSL.l CODE_C102CD
	bra	CODE_C2F824
CODE_C2F7A6:
	; LDX.b $3F
	move.b	$3F(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C2F7AB,x)
	add.w	d3, d3
	lea	DATA_C2F7AB_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2F7B3:
	; REP.b #$20
	; LDA.b $3A
	move.w	$3A(a5), d0
	ror.w	#8, d0
	addi.w	#$0008, d0			; ADC.w #$0008
	; STA.b $3A
	ror.w	#8, d0
	move.w	d0, $3A(a5)
	ror.w	#8, d0
	; LDA.b $38
	move.w	$38(a5), d0
	ror.w	#8, d0
	; SEC
	subi.w	#$0050, d0			; SBC.w #$0050
	; STA.b $38
	ror.w	#8, d0
	move.w	d0, $38(a5)
	ror.w	#8, d0
	cmpi.w	#$2000, d0			; CMP.w #$2000
	; SEP.b #$20
	bhs	CODE_C2F7D3
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $3F
	move.b	d0, $3F(a5)
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $03
	move.b	d0, $03(a5)
CODE_C2F7D3:
	rts			; RTS
CODE_C2F7D4:
	; REP.b #$20
	; LDA.b $3A
	move.w	$3A(a5), d0
	ror.w	#8, d0
	addi.w	#$0008, d0			; ADC.w #$0008
	; STA.b $3A
	ror.w	#8, d0
	move.w	d0, $3A(a5)
	ror.w	#8, d0
	; SEP.b #$20
	subq.b	#1, $03(a5)			; DEC.b $03
	bne	CODE_C2F7E7
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $3F
	move.b	d0, $3F(a5)
CODE_C2F7E7:
	rts			; RTS
CODE_C2F7E8:
	; REP.b #$20
	; LDA.b $38
	move.w	$38(a5), d0
	ror.w	#8, d0
	; SEC
	subi.w	#$0200, d0			; SBC.w #$0200
	; STA.b $38
	ror.w	#8, d0
	move.w	d0, $38(a5)
	ror.w	#8, d0
	cmpi.w	#$0400, d0			; CMP.w #$0400
	; SEP.b #$20
	bhs	CODE_C2F81C
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $3F
	move.b	d0, $3F(a5)
	; LDA.w $0C0A
	move.b	(W+$0C0A).w, d0
	beq	CODE_C2F80B
	move.b	#$06, d0			; LDA.b #$06
	; STA.w $0C01
	move.b	d0, (W+$0C01).w
	jsr	CODE_C10CA5			; JSL.l CODE_C10CA5
CODE_C2F80B:
	; LDX.w $0B73
	move.b	(W+$0B73).w, d1
	; LDA.w DATA_809FEC,x
	lea	DATA_809FEC, a1
	move.b	(a1,d1.w), d0
	move.b	#$10, d1			; LDX.b #$10
	jsr	CODE_C008F4			; JSL.l CODE_C008F4
	move.b	#$0A, d0			; LDA.b #$0A
	; STA.w $0C55
	move.b	d0, (W+$0C55).w
CODE_C2F81C:
	rts			; RTS
CODE_C2F81D:
	addq.l	#4, sp		; PLA : PLA (drop the JSR return address)
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
	rts			; RTS
CODE_C2F824:
	; REP.b #$20
	move.w	#$003C, d0			; LDA.w #$003C
	move.b	#$00, d1			; LDX.b #$00
CODE_C2F82B:
	; CMP.b $33
	move.b	$34(a5), d3
	lsl.w	#8, d3
	move.b	$33(a5), d3
	cmp.w	d3, d0
	bhs	CODE_C2F835
	addq.b	#1, d1			; INX
	addi.w	#$003C, d0			; ADC.w #$003C
	bra	CODE_C2F82B
CODE_C2F835:
	; SEP.b #$20
	; LDA.w DATA_80BA83,x
	lea	DATA_80BA83, a1
	move.b	(a1,d1.w), d0
	; STA.b $0F
	move.b	d0, $0F(a5)
	; LDA.w DATA_80BA89,x
	lea	DATA_80BA89, a1
	move.b	(a1,d1.w), d0
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	rts			; RTS
CODE_C2F844:
	; LDA.b $33
	move.b	$33(a5), d0
	; TSB.b $14
	or.b	d0, $14(a5)
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C2F84E,x)
	add.w	d3, d3
	lea	DATA_C2F84E_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	rts			; RTL
	even
DATA_C2F6F9_68k:
	dc.l	CODE_C2F6FD
	dc.l	CODE_C2F744
	even
DATA_C2F7AB_68k:
	dc.l	CODE_C2F7B3
	dc.l	CODE_C2F7D4
	dc.l	CODE_C2F7E8
	dc.l	CODE_C2F81D
	even
DATA_C2F84E_68k:
	dc.l	CODE_C2F856
	dc.l	CODE_C2F8AD
	dc.l	CODE_C2F904
	dc.l	CODE_C2F909
