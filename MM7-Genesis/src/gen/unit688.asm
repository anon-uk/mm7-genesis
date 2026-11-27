; ---------------------------------------------------------------------------
; unit688: Bank $C3 routines CODE_C35E39 .. CODE_C361E3 (shard c3a). D = current object (a5), DB = $80.
; ---------------------------------------------------------------------------

CODE_C35E39:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C35E5F
	move.b	#$11, d0			; LDA.b #$11
	jsr	CODE_C35EBC			; JSR.w CODE_C35EBC
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $35
	move.b	d0, $35(a5)
	jsr	CODE_C35EFF			; JSR.w CODE_C35EFF
	move.b	#$01, d1			; LDX.b #$01
	move.b	#$10, d0			; LDA.b #$10
	; AND.b $37
	and.b	$37(a5), d0
	bne	CODE_C35E53
	move.b	#$FF, d1			; LDX.b #$FF
CODE_C35E53:
	move.b	d1, d0			; TXA
	; STA.b $35
	move.b	d0, $35(a5)
	jsr	CODE_C35ED8			; JSR.w CODE_C35ED8
	move.b	#$30, d0			; LDA.b #$30
	; STA.b $32
	move.b	d0, $32(a5)
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C35E5F:
	jsr	CODE_C102CD			; JSL.l CODE_C102CD
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C35E7B
	move.b	#$30, d0			; LDA.b #$30
	; STA.b $32
	move.b	d0, $32(a5)
	; LDA.b $35
	move.b	$35(a5), d0
	; CLC
	; ADC.b $37
	add.b	$37(a5), d0
	andi.b	#$1F, d0			; AND.b #$1F
	; STA.b $37
	move.b	d0, $37(a5)
	jsr	CODE_C35ED8			; JSR.w CODE_C35ED8
CODE_C35E7B:
	jsr	CODE_C30450			; JSL.l CODE_C30450
	bne	CODE_C35E93
	jsr	CODE_C3054F			; JSL.l CODE_C3054F
	bne	CODE_C35E93
	move.b	#$00, d0			; LDA.b #$00
	; STA.b $28
	move.b	d0, $28(a5)
	jsr	CODE_C106AD			; JSL.l CODE_C106AD
	move.b	d0, d1			; TAX
	bne	CODE_C35E93
	rts			; RTS
CODE_C35E93:
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
	rts			; RTS
CODE_C35E9A:
	; LDA.b $03
	move.b	$03(a5), d0
	bne	CODE_C35EA5
	move.b	#$12, d0			; LDA.b #$12
	jsr	CODE_C35EBC			; JSR.w CODE_C35EBC
	addq.b	#1, $03(a5)			; INC.b $03
CODE_C35EA5:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	tst.b	$17(a5)			; BIT.b $17
	bpl	CODE_C35EBB
	clr.b	$32(a5)			; STZ.b $32
	jsr	CODE_C35F56			; JSR.w CODE_C35F56
	addq.b	#1, $32(a5)			; INC.b $32
	jsr	CODE_C35F56			; JSR.w CODE_C35F56
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
CODE_C35EBB:
	rts			; RTS
CODE_C35EBC:
	; CMP.b $33
	cmp.b	$33(a5), d0
	beq	CODE_C35EC6
	; STA.b $33
	move.b	d0, $33(a5)
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
CODE_C35EC6:
	rts			; RTS
CODE_C35EC7:
	move.b	#$44, d0			; LDA.b #$44
	; STA.b $12
	move.b	d0, $12(a5)
	; LDA.b $14
	move.b	$14(a5), d0
	andi.b	#$00, d0			; AND.b #$00
	ori.b	#$2A, d0			; ORA.b #$2A
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $15
	move.b	d0, $15(a5)
	rts			; RTS
CODE_C35ED8:
	; LDA.b $37
	move.b	$37(a5), d0
	lsl.b	#1, d0			; ASL
	lsl.b	#1, d0			; ASL
	move.b	d0, d1			; TAX
	; REP.b #$20
	; LDA.w DATA_80E893,x
	lea	DATA_80E893, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; LDA.w DATA_80E893+$02,x
	lea	DATA_80E893+2, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	tst.w	d0
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	; SEP.b #$20
	rts			; RTS
CODE_C35EEC:
	; REP.b #$20
	; CLC
	; LDA.w DATA_80C6B2,x
	lea	DATA_80C6B2, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	move.b	$06(a5), d3		; ADC.b $05 (REP #$21: carry-in 0)
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	move	sr, d6		; keep this ADC carry for the ADC at C35EF8 (no CLC between)
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.w DATA_80C6B2+$02,x
	lea	DATA_80C6B2+2, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	move.w	$08(a5), d3		; ADC.b $08
	ror.w	#8, d3
	move	d6, ccr		; carry-in = carry out of the previous ADC
	addx.w	d3, d0
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$20
	rts			; RTS
CODE_C35EFF:
	; REP.b #$20
	; LDA.b $35
	move.b	$36(a5), d0
	lsl.w	#8, d0
	move.b	$35(a5), d0
	andi.w	#$0003, d0			; AND.w #$0003
	lsl.w	#1, d0			; ASL
	lsl.w	#1, d0			; ASL
	addi.w	#$C6A2, d0			; ADC.w #DATA_80C6A2
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; SEP.b #$20
	rts			; RTS
CODE_C35F10:
	move.b	#$00, d0			; LDA.b #$00
	ror.w	#8, d0			; XBA
	; LDA.b $1C
	move.b	$1C(a5), d0
	bpl	CODE_C35F1A
	ror.w	#8, d0			; XBA
	subq.b	#1, d0			; DEC
	ror.w	#8, d0			; XBA
CODE_C35F1A:
	; REP.b #$20
	; CLC
	; ADC.b $1A
	move.w	$1A(a5), d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	; LDA.b $1D
	move.b	$1E(a5), d0
	lsl.w	#8, d0
	move.b	$1D(a5), d0
	; CLC
	; ADC.b $18
	move.w	$18(a5), d3
	ror.w	#8, d3
	add.w	d3, d0
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; SEP.b #$20
	jsr	CODE_C102CD			; JSL.l CODE_C102CD
	rts			; RTS
CODE_C35F2E:
	move.b	d0, -(sp)			; PHA
	; REP.b #$10
	jsr	CODE_C108C5			; JSL.l CODE_C108C5
	bne	CODE_C35F52
	lea	(W).w, a0
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	move.b	#$03, d0			; LDA.b #$03
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	move.b	(sp)+, d0			; PLA
	; STA.w $000B,x
	move.b	d0, $0B(a0,d1.w)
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
	; STA.w $0008,x
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C35F52:
	move.b	(sp)+, d0			; PLA
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C35F56:
	; REP.b #$10
	jsr	CODE_C1083B			; JSL.l CODE_C1083B
	bne	CODE_C35F80
	lea	(W).w, a0
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	move.b	#$1B, d0			; LDA.b #$1B
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	; LDA.b $32
	move.b	$32(a5), d0
	; STA.w $000B,x
	move.b	d0, $0B(a0,d1.w)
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
	; STA.w $0008,x
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	move.w	#$000F, d0			; LDA.w #$000F
	; STA.w $0018,x
	move.b	d0, $18(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $19(a0,d1.w)
	ror.w	#8, d0
	; STA.w $001A,x
	move.b	d0, $1A(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $1B(a0,d1.w)
	ror.w	#8, d0
CODE_C35F80:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C3617B:
	subq.b	#1, $33(a5)			; DEC.b $33
	bne	CODE_C3618B
	move.b	#$FA, d0			; LDA.b #$FA
	; STA.b $33
	move.b	d0, $33(a5)
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $34
	move.b	d0, $34(a5)
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
CODE_C3618B:
	jsr	CODE_C102CD			; JSL.l CODE_C102CD
	jsr	CODE_C30450			; JSL.l CODE_C30450
	rts			; RTS
CODE_C36194:
	; LDA.b $33
	move.b	$33(a5), d0
	beq	CODE_C361A5
	subq.b	#1, $33(a5)			; DEC.b $33
	subq.b	#1, $34(a5)			; DEC.b $34
	bne	CODE_C361A5
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $34
	move.b	d0, $34(a5)
	jsr	CODE_C36261			; JSR.w CODE_C36261
CODE_C361A5:
	jsr	CODE_C102CD			; JSL.l CODE_C102CD
	jsr	CODE_C30450			; JSL.l CODE_C30450
	rts			; RTS
CODE_C361AE:
	; LDX.b $03
	move.b	$03(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C361C5,x)
	add.w	d3, d3
	lea	DATA_C361C5_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	jsr	CODE_C30450			; JSL.l CODE_C30450
	; REP.b #$10
	; LDX.b $36
	move.w	$36(a5), d1
	ror.w	#8, d1
	; LDA.w $0035,x
	lea	(W).w, a0
	move.b	$35(a0,d1.w), d0
	; SEP.b #$10
	move	sr, d6			; flags live across SEP: preserved
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move	d6, ccr
	bpl	CODE_C361C4
	clr.b	$2E(a5)			; STZ.b $2E
CODE_C361C4:
	rts			; RTS
CODE_C361CD:
	subq.b	#1, $33(a5)			; DEC.b $33
	bne	CODE_C361E2
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $29
	move.b	d0, $29(a5)
	move.b	#$17, d0			; LDA.b #$17
	; CLC
	; ADC.b $35
	add.b	$35(a5), d0
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
CODE_C361E2:
	rts			; RTS
CODE_C361E3:
	jsr	CODE_C10301			; JSL.l CODE_C10301
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	bne.s	CODE_C361EB_sk
	jmp	CODE_C36202
CODE_C361EB_sk:
	clr.b	$29(a5)			; STZ.b $29
	; REP.b #$20
	clr.w	$18(a5)			; STZ.b $18
	clr.w	$1A(a5)			; STZ.b $1A
	clr.b	$1D(a5)			; STZ.b $1D
	clr.b	$1E(a5)
	; SEP.b #$20
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $33
	move.b	d0, $33(a5)
	rts			; RTS
	even
DATA_C361C5_68k:
	dc.l	CODE_C361CD
	dc.l	CODE_C361E3
	dc.l	CODE_C36207
	dc.l	CODE_C3622A
