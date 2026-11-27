; ---------------------------------------------------------------------------
; unit687: Bank $C3 routines CODE_C35905 .. CODE_C35E38 (shard c3a). D = current object (a5), DB = $80.
; ---------------------------------------------------------------------------

CODE_C35905:
	jsr	CODE_C10270			; JSL.l CODE_C10270
	; REP.b #$20
	; CLC
	; LDA.w $1DC8
	move.w	(W+$1DC8).w, d0
	ror.w	#8, d0
	addi.w	#$0030, d0			; ADC.w #$0030
	; CMP.b $08
	move.w	$08(a5), d3
	ror.w	#8, d3
	cmp.w	d3, d0
	; SEP.b #$20
	bhs	CODE_C3591F
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$10, d0			; LDA.b #$10
	; STA.b $33
	move.b	d0, $33(a5)
CODE_C3591F:
	rts			; RTS
CODE_C35920:
	subq.b	#1, $33(a5)			; DEC.b $33
	bne	CODE_C35961
	move.b	#$02, d2			; LDY.b #$02
	; REP.b #$20
	; CLC
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; STA.b $36
	ror.w	#8, d0
	move.w	d0, $36(a5)
	ror.w	#8, d0
	addi.w	#$000D, d0			; ADC.w #$000D
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.b $34
	ror.w	#8, d0
	move.w	d0, $34(a5)
	ror.w	#8, d0
CODE_C35935:
	; REP.b #$20
	; CLC
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; ADC.w DATA_80C5E6,y
	lea	DATA_80C5E6, a1
	move.b	1(a1,d2.w), d3
	lsl.w	#8, d3
	move.b	(a1,d2.w), d3
	add.w	d3, d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; SEP.b #$20
	; LDA.w DATA_80C5E3,y
	lea	DATA_80C5E3, a1
	move.b	(a1,d2.w), d0
	move.b	#$00, d1			; LDX.b #$00
	jsr	CODE_C1077E			; JSL.l CODE_C1077E
	subq.b	#1, d2			; DEY
	subq.b	#1, d2			; DEY
	bpl	CODE_C35935
	; REP.b #$20
	; LDA.b $34
	move.w	$34(a5), d0
	ror.w	#8, d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.b $36
	move.w	$36(a5), d0
	ror.w	#8, d0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $33
	move.b	d0, $33(a5)
CODE_C35961:
	rts			; RTS
CODE_C35962:
	; LDA.b $33
	move.b	$33(a5), d0
	beq	CODE_C3596A
	subq.b	#1, $33(a5)			; DEC.b $33
	bra	CODE_C3596E
CODE_C3596A:
	jsr	CODE_C10270			; JSL.l CODE_C10270
CODE_C3596E:
	rts			; RTS
CODE_C35A68:
	; REP.b #$10
	; LDX.b $34
	move.w	$34(a5), d1
	ror.w	#8, d1
	; LDA.w $0017,x
	lea	(W).w, a0
	move.b	$17(a0,d1.w), d0
	andi.b	#$1F, d0			; AND.b #$1F
	; CMP.b $0B
	cmp.b	$0B(a5), d0
	beq	CODE_C35A9D
	; STA.w $0000
	move.b	d0, (W+$0000).w
	; LDA.b $0B
	move.b	$0B(a5), d0
	move.w	d0, d1			; TAX
	; LDA.w $0000
	move.b	(W+$0000).w, d0
	; STA.b $0B
	move.b	d0, $0B(a5)
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	clr.b	(W+$0001).w			; STZ.w $0001
	; LDA.w DATA_80C675,x
	lea	DATA_80C675, a1
	move.b	(a1,d1.w), d0
	; STA.w $0000
	move.b	d0, (W+$0000).w
	bpl	CODE_C35A92
	move.b	#$FF, d0			; LDA.b #$FF
	; STA.w $0001
	move.b	d0, (W+$0001).w
CODE_C35A92:
	; REP.b #$20
	; CLC
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; ADC.w $0000
	move.w	(W+$0000).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$20
CODE_C35A9D:
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C35AA0:
	jsr	CODE_C102A9			; JSL.l CODE_C102A9
	jsr	CODE_C10301			; JSL.l CODE_C10301
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	beq	CODE_C35AC3
	move.b	#$5B, d0			; LDA.b #$5B
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $2F
	move.b	d0, $2F(a5)
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	; LDX.w $0C00
	move.b	(W+$0C00).w, d1
	jsr	CODE_C10A4A			; JSL.l CODE_C10A4A
CODE_C35AC3:
	rts			; RTS
CODE_C35D0F:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C35D4A
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$01, d0			; AND.b #$01
	lsl.b	#1, d0			; ASL
	lsl.b	#1, d0			; ASL
	; STA.w $0000
	move.b	d0, (W+$0000).w
	lsl.b	#1, d0			; ASL
	move.b	d0, d1			; TAX
	; REP.b #$20
	; LDA.w DATA_80C6BE,x
	lea	DATA_80C6BE, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; LDA.w DATA_80C6BE+$02,x
	lea	DATA_80C6BE+2, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	; LDA.w DATA_80C6BE+$04,x
	lea	DATA_80C6BE+4, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $1D
	move.b	d0, $1D(a5)
	ror.w	#8, d0
	move.b	d0, $1E(a5)
	ror.w	#8, d0
	; LDA.w $0000
	move.w	(W+$0000).w, d0
	ror.w	#8, d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	; CLC
	addi.w	#$C6CE, d0			; ADC.w #DATA_80C6CE
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; SEP.b #$20
	; LDA.w DATA_80C6C4,x
	lea	DATA_80C6C4, a1
	move.b	(a1,d1.w), d0
	; STA.b $1C
	move.b	d0, $1C(a5)
	; LDA.w DATA_80C6C4+$01,x
	lea	DATA_80C6C4+1, a1
	move.b	(a1,d1.w), d0
	jsr	CODE_C35EBC			; JSR.w CODE_C35EBC
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C35D4A:
	jsr	CODE_C35F10			; JSR.w CODE_C35F10
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C3054F			; JSL.l CODE_C3054F
	beq	CODE_C35D5F
	jsr	CODE_C10165			; JSL.l CODE_C10165
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
CODE_C35D5F:
	rts			; RTS
CODE_C35D72:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C35D9C
	; LDA.b $36
	move.b	$36(a5), d0
	lsl.b	#1, d0			; ASL
	lsl.b	#1, d0			; ASL
	lsl.b	#1, d0			; ASL
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $34
	move.b	d0, $34(a5)
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $0F
	move.b	d0, $0F(a5)
	move.b	#$03, d0			; LDA.b #$03
	; STA.b $36
	move.b	d0, $36(a5)
	move.b	#$03, d0			; LDA.b #$03
	; STA.b $35
	move.b	d0, $35(a5)
	move.b	d0, d1			; TAX
	; LDA.w DATA_80C69A,x
	lea	DATA_80C69A, a1
	move.b	(a1,d1.w), d0
	jsr	CODE_C35EBC			; JSR.w CODE_C35EBC
	jsr	CODE_C35EFF			; JSR.w CODE_C35EFF
	jsr	CODE_C35ED8			; JSR.w CODE_C35ED8
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C35D9C:
	jsr	CODE_C102CD			; JSL.l CODE_C102CD
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C35DBB
	; LDA.b $37
	move.b	$37(a5), d0
	addq.b	#1, d0			; INC
	andi.b	#$1F, d0			; AND.b #$1F
	; STA.b $37
	move.b	d0, $37(a5)
	addq.b	#1, $36(a5)			; INC.b $36
	; LDA.b $36
	move.b	$36(a5), d0
	lsl.b	#1, d0			; ASL
	lsl.b	#1, d0			; ASL
	lsl.b	#1, d0			; ASL
	; STA.b $32
	move.b	d0, $32(a5)
	jsr	CODE_C35ED8			; JSR.w CODE_C35ED8
CODE_C35DBB:
	subq.b	#1, $34(a5)			; DEC.b $34
	bne	CODE_C35DD9
	; LDA.b $35
	move.b	$35(a5), d0
	beq	CODE_C35DD9
	subq.b	#1, $35(a5)			; DEC.b $35
	bne	CODE_C35DCA
	jsr	CODE_C35EC7			; JSR.w CODE_C35EC7
CODE_C35DCA:
	jsr	CODE_C35EFF			; JSR.w CODE_C35EFF
	; LDX.b $35
	move.b	$35(a5), d1
	; LDA.w DATA_80C69A,x
	lea	DATA_80C69A, a1
	move.b	(a1,d1.w), d0
	jsr	CODE_C35EBC			; JSR.w CODE_C35EBC
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $34
	move.b	d0, $34(a5)
CODE_C35DD9:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C3054F			; JSL.l CODE_C3054F
	bne	CODE_C35DF7
	jsr	CODE_C30450			; JSL.l CODE_C30450
	bne	CODE_C35DF5
	clr.b	$28(a5)			; STZ.b $28
	move.b	#$F7, d0			; LDA.b #$F7
	jsr	CODE_C106AD			; JSL.l CODE_C106AD
	move.b	d0, d1			; TAX
	bne	CODE_C35DF7
	rts			; RTS
CODE_C35DF5:
	bpl	CODE_C35DFD
CODE_C35DF7:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C35DFD:
	rts			; RTS
CODE_C35DFE:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C35E12
	; LDX.b $35
	move.b	$35(a5), d1
	; LDA.w DATA_80C69E,x
	lea	DATA_80C69E, a1
	move.b	(a1,d1.w), d0
	jsr	CODE_C35EBC			; JSR.w CODE_C35EBC
	move.b	#$1B, d0			; LDA.b #$1B
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C35E12:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	; LDA.b $17
	move.b	$17(a5), d0
	bpl	CODE_C35E38
	jsr	CODE_C30000			; JSL.l CODE_C30000
	; STA.b $37
	move.b	d0, $37(a5)
	addq.b	#1, d0			; INC
	addq.b	#1, d0			; INC
	andi.b	#$1F, d0			; AND.b #$1F
	ori.b	#$C0, d0			; ORA.b #$C0
	jsr	CODE_C35F2E			; JSR.w CODE_C35F2E
	; LDA.b $37
	move.b	$37(a5), d0
	subq.b	#1, d0			; DEC
	subq.b	#1, d0			; DEC
	andi.b	#$1F, d0			; AND.b #$1F
	ori.b	#$C0, d0			; ORA.b #$C0
	jsr	CODE_C35F2E			; JSR.w CODE_C35F2E
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
CODE_C35E38:
	rts			; RTS
