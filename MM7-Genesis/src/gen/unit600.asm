; ---------------------------------------------------------------------------
; unit600: Bank $C2 routines CODE_C2DB02 .. CODE_C2DCC0 (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit600.notes.md.
; ---------------------------------------------------------------------------

CODE_C2DB02:
	; LDA.b $13
	move.b	$13(a5), d0
	cmpi.b	#$15, d0			; CMP.b #$15
	bne	CODE_C2DB1F
	; LDA.b $16
	move.b	$16(a5), d0
	cmpi.b	#$02, d0			; CMP.b #$02
	bne	CODE_C2DB1F
	; LDA.b $3A
	move.b	$3A(a5), d0
	beq	CODE_C2DB1F
	subq.b	#1, $3A(a5)			; DEC.b $3A
	move.b	#$29, d0			; LDA.b #$29
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	move.b	#$02, d0			; LDA.b #$02
	jsr	CODE_C2DB9B			; JSR.w CODE_C2DB9B
CODE_C2DB1F:
	; LDA.b $17
	move.b	$17(a5), d0
	cmpi.b	#$80, d0			; CMP.b #$80
	bne	CODE_C2DB34
	; LDA.b $16
	move.b	$16(a5), d0
	cmpi.b	#$01, d0			; CMP.b #$01
	bne	CODE_C2DB34
	addq.b	#1, $02(a5)			; INC.b $02
	addq.b	#1, $02(a5)			; INC.b $02
	clr.b	$3E(a5)			; STZ.b $3E
	jsr	CODE_C2D987			; JSR.w CODE_C2D987
CODE_C2DB34:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jmp	CODE_C2E03A
CODE_C2DB3B:
	; REP.b #$20
	jsr	CODE_C2E00D			; JSR.w CODE_C2E00D
	move.w	#$B962, d0			; LDA.w #DATA_80B962
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	jsr	CODE_C10301			; JSL.l CODE_C10301
	; SEP.b #$20
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	beq	CODE_C2DB5D
	clr.b	$3E(a5)			; STZ.b $3E
	addq.b	#1, $02(a5)			; INC.b $02
	addq.b	#1, $02(a5)			; INC.b $02
	jsr	CODE_C2DF3B			; JSR.w CODE_C2DF3B
	jsr	CODE_C2D987			; JSR.w CODE_C2D987
CODE_C2DB5D:
	jmp	CODE_C2E03A
CODE_C2DB60:
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $3F
	move.b	d0, $3F(a5)
	jsr	CODE_C2E00D			; JSR.w CODE_C2E00D
	subq.b	#1, $3E(a5)			; DEC.b $3E
	bne	CODE_C2DB7A
	move.b	#$10, d0			; LDA.b #$10
	; STA.b $3E
	move.b	d0, $3E(a5)
	; LDA.b $3A
	move.b	$3A(a5), d0
	beq	CODE_C2DB7A
	subq.b	#1, $3A(a5)			; DEC.b $3A
	move.b	#$04, d0			; LDA.b #$04
	jsr	CODE_C2DB9B			; JSR.w CODE_C2DB9B
CODE_C2DB7A:
	; LDA.b $17
	move.b	$17(a5), d0
	cmpi.b	#$80, d0			; CMP.b #$80
	bne	CODE_C2DB94
	; LDA.b $16
	move.b	$16(a5), d0
	cmpi.b	#$01, d0			; CMP.b #$01
	bne	CODE_C2DB94
	subq.b	#1, $3B(a5)			; DEC.b $3B
	bne	CODE_C2DB94
	addq.b	#1, $02(a5)			; INC.b $02
	addq.b	#1, $02(a5)			; INC.b $02
	move.b	#$D8, d0			; LDA.b #$D8
	; STA.b $1C
	move.b	d0, $1C(a5)
	clr.b	$3F(a5)			; STZ.b $3F
CODE_C2DB94:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jmp	CODE_C2E03A
CODE_C2DB9B:
	move	sr, -(sp)			; PHP
	; SEP.b #$20
	; STA.b $36
	move.b	d0, $36(a5)
	jsr	CODE_C10893			; JSL.l CODE_C10893
	bne	CODE_C2DBDE
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.w $0005,x
	lea	(W).w, a0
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
	move.w	#$0001, d0			; LDA.w #$0001
	; STA.w $0000,x
	move.b	d0, $00(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $01(a0,d1.w)
	ror.w	#8, d0
	; SEP.b #$20
	; LDA.b $0A
	move.b	$0A(a5), d0
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	move.b	#$03, d0			; LDA.b #$03
	; STA.w $0031,x
	move.b	d0, $31(a0,d1.w)
	; STA.w $002E,x
	move.b	d0, $2E(a0,d1.w)
	; LDA.b $36
	move.b	$36(a5), d0
	; STA.w $000B,x
	move.b	d0, $0B(a0,d1.w)
	; LDA.b $14
	move.b	$14(a5), d0
	; STA.w $0035,x
	move.b	d0, $35(a0,d1.w)
	; LDA.b $3A
	move.b	$3A(a5), d0
	; STA.w $003C,x
	move.b	d0, $3C(a0,d1.w)
	; LDA.b $3D
	move.b	$3D(a5), d0
	; STA.w $003D,x
	move.b	d0, $3D(a0,d1.w)
	move	(sp)+, ccr			; PLP
	andi	#$EE, ccr			; CLC
	rts			; RTS
CODE_C2DBDE:
	move	(sp)+, ccr			; PLP
	ori	#$11, ccr			; SEC
	rts			; RTS
CODE_C2DBE1:
	; LDA.b $34
	move.b	$34(a5), d0
	bne	CODE_C2DBEF
	; LDA.b $03
	move.b	$03(a5), d0
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$0B, d0			; LDA.b #$0B
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
CODE_C2DBEF:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jmp	CODE_C2E03A
CODE_C2DBF6:
	; LDA.b $34
	move.b	$34(a5), d0
	bne	CODE_C2DC03
	; LDA.b $03
	move.b	$03(a5), d0
	addq.b	#1, d0			; INC
	addq.b	#1, d0			; INC
	; STA.b $02
	move.b	d0, $02(a5)
	jsr	CODE_C2D987			; JSR.w CODE_C2D987
CODE_C2DC03:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jmp	CODE_C2E03A
CODE_C2DC0A:
	subq.b	#1, $3A(a5)			; DEC.b $3A
	bne	CODE_C2DC23
	addq.b	#1, $02(a5)			; INC.b $02
	addq.b	#1, $02(a5)			; INC.b $02
	move.b	#$B8, d0			; LDA.b #$B8
	; STA.b $1C
	move.b	d0, $1C(a5)
	; REP.b #$20
	clr.w	$1A(a5)			; STZ.b $1A
	move.w	#$B962, d0			; LDA.w #DATA_80B962
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	jsr	CODE_C10301			; JSL.l CODE_C10301
CODE_C2DC23:
	jsr	CODE_C2DE9F			; JSR.w CODE_C2DE9F
	jmp	CODE_C2E0A7
CODE_C2DC29:
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	bne	CODE_C2DC38
	jsr	CODE_C2E00D			; JSR.w CODE_C2E00D
	jsr	CODE_C10301			; JSL.l CODE_C10301
	bra	CODE_C2DC4C
CODE_C2DC38:
	clr.b	$3E(a5)			; STZ.b $3E
	; LDA.b $13
	move.b	$13(a5), d0
	move.b	d0, d1			; TAX
	; LDA.l DATA_C2DC52,x
	lea	DATA_C2DC52, a1
	move.b	(a1,d1.w), d0
	; CLC
	; ADC.b $02
	add.b	$02(a5), d0
	; STA.b $02
	move.b	d0, $02(a5)
	jsr	CODE_C2DF3B			; JSR.w CODE_C2DF3B
	jsr	CODE_C2D987			; JSR.w CODE_C2D987
CODE_C2DC4C:
	jsr	CODE_C2DE9F			; JSR.w CODE_C2DE9F
	jmp	CODE_C2E0A7
CODE_C2DC68:
	; LDA.b $17
	move.b	$17(a5), d0
	cmpi.b	#$80, d0			; CMP.b #$80
	bne	CODE_C2DC7D
	; LDA.b $16
	move.b	$16(a5), d0
	cmpi.b	#$01, d0			; CMP.b #$01
	bne	CODE_C2DC7D
	addq.b	#1, $02(a5)			; INC.b $02
	addq.b	#1, $02(a5)			; INC.b $02
	jsr	CODE_C2D987			; JSR.w CODE_C2D987
	bra	CODE_C2DC81
CODE_C2DC7D:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
CODE_C2DC81:
	jsr	CODE_C2DE9F			; JSR.w CODE_C2DE9F
	jmp	CODE_C2E0A7
CODE_C2DC87:
	addq.b	#1, $3E(a5)			; INC.b $3E
	; LDA.b $3E
	move.b	$3E(a5), d0
	cmpi.b	#$1E, d0			; CMP.b #$1E
	bne	CODE_C2DC95
	move.b	#$4D, d0			; LDA.b #$4D
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
CODE_C2DC95:
	bra	CODE_C2DC68
CODE_C2DC97:
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C2E16B			; JSR.w CODE_C2E16B
	; LDA.b $33
	move.b	$33(a5), d0
	beq	CODE_C2DCB2
	move.b	#$42, d0			; LDA.b #$42
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$40, d0			; LDA.b #$40
	; TSB.b $14
	or.b	d0, $14(a5)
	clr.b	$1C(a5)			; STZ.b $1C
	; REP.b #$20
	clr.w	$18(a5)			; STZ.b $18
	clr.w	$1A(a5)			; STZ.b $1A
	bra	CODE_C2DCBA
CODE_C2DCB2:
	move.b	#$36, d0			; LDA.b #$36
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$40, d0			; LDA.b #$40
	; TRB.b $14
	move.b	d0, d5
	not.b	d5
	and.b	d5, $14(a5)
CODE_C2DCBA:
	jsr	CODE_C2DE9F			; JSR.w CODE_C2DE9F
	jmp	CODE_C2E0A7
CODE_C2DCC0:
	addq.b	#1, $02(a5)			; INC.b $02
	addq.b	#1, $02(a5)			; INC.b $02
	clr.b	$1C(a5)			; STZ.b $1C
	clr.b	$3A(a5)			; STZ.b $3A
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $3B
	move.b	d0, $3B(a5)
	; REP.b #$20
	; LDA.w $1DC5
	move.b	(W+$1DC6).w, d0
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	; CLC
	addi.w	#$0030, d0			; ADC.w #$0030
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	; LDA.w $1DC8
	move.w	(W+$1DC8).w, d0
	ror.w	#8, d0
	; CLC
	addi.w	#$0040, d0			; ADC.w #$0040
	; STA.w $0006
	ror.w	#8, d0
	move.w	d0, (W+$0006).w
	ror.w	#8, d0
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.w $0000
	ror.w	#8, d0
	move.w	d0, (W+$0000).w
	ror.w	#8, d0
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; STA.w $0002
	ror.w	#8, d0
	move.w	d0, (W+$0002).w
	ror.w	#8, d0
	jsr	CODE_C30020			; JSL.l CODE_C30020
	andi.w	#$00FF, d0			; AND.w #$00FF
	lsl.w	#1, d0			; ASL
	lsl.w	#1, d0			; ASL
	move.b	d0, d1			; TAX
	; LDA.l DATA_80E813,x
	lea	DATA_80E813, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; LDA.l DATA_80E813+$02,x
	lea	DATA_80E813+2, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	; STA.b $32
	ror.w	#8, d0
	move.w	d0, $32(a5)
	ror.w	#8, d0
	jsr	CODE_C2DE9F			; JSR.w CODE_C2DE9F
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jmp	CODE_C2E0A7
