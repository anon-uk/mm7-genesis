; ---------------------------------------------------------------------------
; unit589: Bank $C2 routines CODE_C2B6C1 .. CODE_C2B9BC (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit589.notes.md.
; ---------------------------------------------------------------------------

CODE_C2B6C1:
	move.b	#$0E, d0			; LDA.b #$0E
	; TRB.b $14
	move.b	d0, d5
	not.b	d5
	and.b	d5, $14(a5)
CODE_C2B6C5:
	jsr	CODE_C2B6F4			; JSR.w CODE_C2B6F4
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	jsr	CODE_C100F0			; JSL.l CODE_C100F0
	bcc	CODE_C2B6D8
	; SEP.b #$20
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $01
	move.b	d0, $01(a5)
CODE_C2B6D8:
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2B6DA:
	; SEP.b #$30
	jsr	CODE_C2B70C			; JSR.w CODE_C2B70C
	jsr	CODE_C30450			; JSL.l CODE_C30450
	beq	CODE_C2B6E7
	bra	CODE_C2B6F0
CODE_C2B6E7:
	jsr	CODE_C2B72E			; JSR.w CODE_C2B72E
	bcs	CODE_C2B6F1
	jsr	CODE_C30450			; JSL.l CODE_C30450
CODE_C2B6F0:
	rts			; RTS
CODE_C2B6F1:
	move.b	#$00, d0			; LDA.b #$00
	rts			; RTS
CODE_C2B6F4:
	; SEP.b #$30
	jsr	CODE_C2B70C			; JSR.w CODE_C2B70C
	jsr	CODE_C3054F			; JSL.l CODE_C3054F
	bne	CODE_C2B708
	jsr	CODE_C2B72E			; JSR.w CODE_C2B72E
	bcs	CODE_C2B709
	jsr	CODE_C3054F			; JSL.l CODE_C3054F
CODE_C2B708:
	rts			; RTS
CODE_C2B709:
	move.b	#$00, d0			; LDA.b #$00
	rts			; RTS
CODE_C2B70C:
	move	sr, -(sp)			; PHP
	; REP.b #$30
	; LDA.b $13
	move.b	$14(a5), d0
	lsl.w	#8, d0
	move.b	$13(a5), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	move.w	d0, d1			; TAX
	; LDA.l DATA_C2B874-$01,x
	lea	DATA_C2B874-1, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	; STA.w $0002
	ror.w	#8, d0
	move.w	d0, (W+$0002).w
	ror.w	#8, d0
	lsl.w	#1, d0			; ASL
	lsl.w	#1, d0			; ASL
	lsl.w	#1, d0			; ASL
	; CLC
	; ADC.w $0002
	move.w	(W+$0002).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	; CLC
	addi.w	#$B5DB, d0			; ADC.w #DATA_80B5DB
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2B72E:
	move	sr, -(sp)			; PHP
	; REP.b #$30
	; LDA.b $13
	move.b	$14(a5), d0
	lsl.w	#8, d0
	move.b	$13(a5), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	move.w	d0, d1			; TAX
	; LDA.l DATA_C2B8CD,x
	lea	DATA_C2B8CD, a1
	move.b	1(a1,d1.w), d0
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	andi.w	#$00FF, d0			; AND.w #$00FF
	cmpi.w	#$00FF, d0			; CMP.w #$00FF
	beq	CODE_C2B756
	; STA.w $0002
	ror.w	#8, d0
	move.w	d0, (W+$0002).w
	ror.w	#8, d0
	lsl.w	#1, d0			; ASL
	lsl.w	#1, d0			; ASL
	lsl.w	#1, d0			; ASL
	; CLC
	; ADC.w $0002
	move.w	(W+$0002).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	; CLC
	addi.w	#$B770, d0			; ADC.w #DATA_80B770
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move	(sp)+, ccr			; PLP
	andi	#$EE, ccr			; CLC
	rts			; RTS
CODE_C2B756:
	move	(sp)+, ccr			; PLP
	ori	#$11, ccr			; SEC
	rts			; RTS
CODE_C2B759:
	move	sr, -(sp)			; PHP
	; REP.b #$20
	move.w	#$0040, d0			; LDA.w #$0040
	; STA.w $0002
	ror.w	#8, d0
	move.w	d0, (W+$0002).w
	ror.w	#8, d0
	lsl.w	#1, d0			; ASL
	; STA.w $0004
	ror.w	#8, d0
	move.w	d0, (W+$0004).w
	ror.w	#8, d0
	; LDA.w $0C05
	move.b	(W+$0C06).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	; SEC
	; SBC.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	sub.w	d3, d0
	; CLC
	; ADC.w $0002
	move.w	(W+$0002).w, d3
	ror.w	#8, d3
	add.w	d3, d0
	bmi	CODE_C2B77C
	; CMP.w $0004
	move.w	(W+$0004).w, d3
	ror.w	#8, d3
	cmp.w	d3, d0
	beq	CODE_C2B779
	bhs	CODE_C2B77C
CODE_C2B779:
	move	(sp)+, ccr			; PLP
	ori	#$11, ccr			; SEC
	rts			; RTS
CODE_C2B77C:
	move	(sp)+, ccr			; PLP
	andi	#$EE, ccr			; CLC
	rts			; RTS
CODE_C2B77F:
	move	sr, -(sp)			; PHP
	; SEP.b #$20
	; STA.b $3A
	move.b	d0, $3A(a5)
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	clr.b	$38(a5)			; STZ.b $38
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2B78C:
	move	sr, -(sp)			; PHP
	; SEP.b #$30
	clr.b	$39(a5)			; STZ.b $39
	; LDA.b $16
	move.b	$16(a5), d0
	cmpi.b	#$01, d0			; CMP.b #$01
	bne	CODE_C2B7AB
	; LDA.b $17
	move.b	$17(a5), d0
	cmpi.b	#$80, d0			; CMP.b #$80
	bne	CODE_C2B7A5
	clr.b	$38(a5)			; STZ.b $38
	move.b	#$80, d0			; LDA.b #$80
	; TSB.b $39
	or.b	d0, $39(a5)
	bra	CODE_C2B7A7
CODE_C2B7A5:
	addq.b	#1, $38(a5)			; INC.b $38
CODE_C2B7A7:
	move.b	#$01, d0			; LDA.b #$01
	; TSB.b $39
	or.b	d0, $39(a5)
CODE_C2B7AB:
	; LDA.b $17
	move.b	$17(a5), d0
	move.b	d0, -(sp)			; PHA
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	move.b	(sp)+, d0			; PLA
	; CMP.b $17
	cmp.b	$17(a5), d0
	beq	CODE_C2B7C7
	; LDA.b $17
	move.b	$17(a5), d0
	andi.b	#$0F, d0			; AND.b #$0F
	beq	CODE_C2B7C7
	subq.b	#1, d0			; DEC
	move.b	d0, d1			; TAX
	; LDA.l DATA_C2B7C9,x
	lea	DATA_C2B7C9, a1
	move.b	(a1,d1.w), d0
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
CODE_C2B7C7:
	move	(sp)+, ccr			; PLP
	rts			; RTS
CODE_C2B7CB:
	addq.b	#1, $01(a5)			; INC.b $01
	addq.b	#1, $01(a5)			; INC.b $01
	clr.b	$02(a5)			; STZ.b $02
	rts			; RTS
CODE_C2B7D2:
	jsr	CODE_C108DE			; JSL.l CODE_C108DE
	rts			; RTS
CODE_C2B927:
	; LDA.b $33
	move.b	$33(a5), d0
	; TSB.b $14
	or.b	d0, $14(a5)
	; LDA.b $26
	move.b	$26(a5), d0
	; TSB.b $25
	or.b	d0, $25(a5)
	clr.b	$26(a5)			; STZ.b $26
	; LDX.b $01
	move.b	$01(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C2B936,x)
	add.w	d3, d3
	lea	DATA_C2B936_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2B942:
	jsr	CODE_C1005F			; JSL.l CODE_C1005F
	move.b	d1, d0			; TXA
	lsr.b	#1, d0			; LSR
	cmpi.b	#$02, d0			; CMP.b #$02
	blo	CODE_C2B94F
	jmp	CODE_C2BB13
CODE_C2B94F:
	; REP.b #$20
	move.w	#$B7B8, d0			; LDA.w #DATA_80B7B8
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; DEC.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	subq.w	#1, d3
	move.b	d3, $05(a5)
	ror.w	#8, d3
	move.b	d3, $06(a5)
	ror.w	#8, d3
	; DEC.b $05
	move.b	$06(a5), d3
	lsl.w	#8, d3
	move.b	$05(a5), d3
	subq.w	#1, d3
	move.b	d3, $05(a5)
	ror.w	#8, d3
	move.b	d3, $06(a5)
	ror.w	#8, d3
	; SEP.b #$20
	jsr	CODE_C3024A			; JSL.l CODE_C3024A
	; LDA.b $14
	move.b	$14(a5), d0
	; STA.b $33
	move.b	d0, $33(a5)
	clr.b	$03(a5)			; STZ.b $03
	clr.b	$34(a5)			; STZ.b $34
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $0F
	move.b	d0, $0F(a5)
	; LDA.b $2E
	move.b	$2E(a5), d0
	lsr.b	#1, d0			; LSR
	addq.b	#1, d0			; INC
	; STA.b $3B
	move.b	d0, $3B(a5)
	clr.b	$3C(a5)			; STZ.b $3C
	clr.b	$37(a5)			; STZ.b $37
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $29
	move.b	d0, $29(a5)
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$07, d0			; AND.b #$07
	move.b	d0, d1			; TAX
	; LDA.w DATA_80B7CA,x
	lea	DATA_80B7CA, a1
	move.b	(a1,d1.w), d0
	; STA.b $02
	move.b	d0, $02(a5)
	; LDA.w DATA_80B7D2,x
	lea	DATA_80B7D2, a1
	move.b	(a1,d1.w), d0
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	clr.b	$32(a5)			; STZ.b $32
	; LDA.b $0B
	move.b	$0B(a5), d0
	andi.b	#$07, d0			; AND.b #$07
	lsl.b	#1, d0			; ASL
	move.b	d0, d1			; TAX
	move.w	d1, d3			; JMP.w (DATA_C2BF81,x)
	add.w	d3, d3
	lea	DATA_C2BF81_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2B996:
	jmp	CODE_C2BDE3
CODE_C2B999:
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $29
	move.b	d0, $29(a5)
	; REP.b #$20
	move.w	#$B7B8, d0			; LDA.w #DATA_80B7B8
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	move.w	#$02C0, d0			; LDA.w #$02C0
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	clr.w	$18(a5)			; STZ.b $18
	; SEP.b #$20
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $1C
	move.b	d0, $1C(a5)
	move.b	#$0A, d0			; LDA.b #$0A
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $01
	move.b	d0, $01(a5)
	rts			; RTS
CODE_C2B9BC:
	; REP.b #$20
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; CLC
	addi.w	#$FFFE, d0			; ADC.w #$FFFE
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$A0, d0			; LDA.b #$A0
	; STA.b $37
	move.b	d0, $37(a5)
	clr.b	$30(a5)			; STZ.b $30
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $01
	move.b	d0, $01(a5)
	rts			; RTS
	even
DATA_C2B936_68k:
	dc.l	CODE_C2B942
	dc.l	CODE_C2BA34
	dc.l	CODE_C2BAAB
	dc.l	CODE_C2BB13
	dc.l	CODE_C2BB44
	dc.l	CODE_C2BB7F
	even
DATA_C2BF81_68k:
	dc.l	CODE_C2B9BC
	dc.l	CODE_C2B996
	dc.l	CODE_C2B999
	dc.l	CODE_C2BA04
	dc.l	CODE_C2BA08
	dc.l	CODE_C2BA24
	dc.l	CODE_C2B9D3
	dc.l	CODE_C2BA24
