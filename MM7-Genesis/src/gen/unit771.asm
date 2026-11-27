; ---------------------------------------------------------------------------
; unit771: Bank $C3 routines CODE_C3FB29 .. CODE_C3FF50 (shard c3b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit771.notes.md.
; ---------------------------------------------------------------------------

CODE_C3FB29:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C3FB2C:
	; REP.b #$10
	jsr	CODE_C10893			; JSL.l CODE_C10893
	bne	CODE_C3FB29
	move.b	#$80, d0			; LDA.b #$80
	; STA.w $000B,x
	lea	(W).w, a0
	move.b	d0, $0B(a0,d1.w)
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	clr.b	$01(a0,d1.w)			; STZ.w $0001,x
	move.b	#$53, d0			; LDA.b #$53
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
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
	move.w	a5, d0			; TDC
	subi.w	#$8000, d0
	; STA.w $0032,x
	move.b	d0, $32(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $33(a0,d1.w)
	ror.w	#8, d0
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C3FB57:
	; REP.b #$30
	move.w	#$16C0, d1			; LDX.w #$16C0
CODE_C3FB5C:
	; LDA.w $000A,x
	lea	(W).w, a0
	move.b	$0B(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	$0A(a0,d1.w), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	cmpi.w	#$000B, d0			; CMP.w #$000B
	bne	CODE_C3FB6D
	move.w	#$0004, d0			; LDA.w #$0004
	; STA.w $0001,x
	move.b	d0, $01(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $02(a0,d1.w)
	ror.w	#8, d0
CODE_C3FB6D:
	move.w	d1, d0			; TXA
	; CLC
	addi.w	#$0030, d0			; ADC.w #$0030
	move.w	d0, d1			; TAX
	cmpi.w	#$19C0, d1			; CPX.w #$19C0
	blo	CODE_C3FB5C
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C3FEBE:
	; REP.b #$10
CODE_C3FEC0:
	jsr	CODE_C10818			; JSL.l CODE_C10818
	bne	CODE_C3FEE1
	lea	(W).w, a0
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	clr.b	$01(a0,d1.w)			; STZ.w $0001,x
	clr.b	$02(a0,d1.w)			; STZ.w $0002,x
	move.b	#$0A, d0			; LDA.b #$0A
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	; LDA.b $02
	move.b	$02(a5), d0
	; STA.w $000B,x
	move.b	d0, $0B(a0,d1.w)
	addq.b	#1, $02(a5)			; INC.b $02
	; LDA.b $02
	move.b	$02(a5), d0
	; CMP.b $03
	cmp.b	$03(a5), d0
	blo	CODE_C3FEC0
CODE_C3FEE1:
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C3FEF3:
	; LDA.w $1DC8
	move.w	(W+$1DC8).w, d0
	ror.w	#8, d0
	cmpi.w	#$0239, d0			; CMP.w #$0239
	blo	CODE_C3FF1D
	; LDA.w $1DC5
	move.b	(W+$1DC6).w, d0
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	cmpi.w	#$0537, d0			; CMP.w #$0537
	blo	CODE_C3FF1D
	rts			; RTS
CODE_C3FF04:
	; LDA.w $1DC8
	move.w	(W+$1DC8).w, d0
	ror.w	#8, d0
	cmpi.w	#$0339, d0			; CMP.w #$0339
	blo	CODE_C3FF1D
	rts			; RTS
CODE_C3FF0D:
	; LDA.w $1DC8
	move.w	(W+$1DC8).w, d0
	ror.w	#8, d0
	cmpi.w	#$0339, d0			; CMP.w #$0339
	bhs	CODE_C3FF1D
	cmpi.w	#$01FF, d0			; CMP.w #$01FF
	blo	CODE_C3FF1D
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C3FF1D:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	; LDX.b $0B
	move.b	$0B(a5), d1
	; LDA.w DATA_80E085,x
	lea	DATA_80E085, a1
	move.b	(a1,d1.w), d0
	; STA.w $0000
	move.b	d0, (W+$0000).w
	; LDA.w DATA_80E085+$01,x
	lea	DATA_80E085+1, a1
	move.b	(a1,d1.w), d0
	; STA.w $0001
	move.b	d0, (W+$0001).w
	; REP.b #$10
	move.w	#$16C0, d2			; LDY.w #$16C0
CODE_C3FF32:
	; LDA.w $0000,y
	lea	(W).w, a0
	move.b	$00(a0,d2.w), d0
	beq	CODE_C3FF50
	; LDA.w $000A,y
	move.b	$0A(a0,d2.w), d0
	cmpi.b	#$0A, d0			; CMP.b #$0A
	bne	CODE_C3FF50
	; LDA.w $000B,y
	move.b	$0B(a0,d2.w), d0
	; CMP.w $0000
	cmp.b	(W+$0000).w, d0
	blo	CODE_C3FF50
	; CMP.w $0001
	cmp.b	(W+$0001).w, d0
	bhs	CODE_C3FF50
	move.b	#$04, d0			; LDA.b #$04
	; STA.w $0001,y
	move.b	d0, $01(a0,d2.w)
CODE_C3FF50:
	; REP.b #$20
	move.w	d2, d0			; TYA
	; CLC
	addi.w	#$0030, d0			; ADC.w #$0030
	move.w	d0, d2			; TAY
	cmpi.w	#$19C0, d0			; CMP.w #$19C0
	; SEP.b #$20
	blo	CODE_C3FF32
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
	rts			; RTS
