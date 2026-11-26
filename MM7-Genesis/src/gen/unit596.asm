; ---------------------------------------------------------------------------
; unit596: Bank $C2 routines CODE_C2C68D .. CODE_C2C871 (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit596.notes.md.
; ---------------------------------------------------------------------------

CODE_C2C68D:
	rts			; RTS
CODE_C2C68E:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	; LDA.w $00F2
	move.b	(W+$00F2).w, d0
	subq.b	#1, d0			; DEC
	bne	CODE_C2C69E
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
CODE_C2C69E:
	subq.b	#1, d0			; DEC
	bne	CODE_C2C6A9
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$5A, d0			; LDA.b #$5A
	; STA.b $32
	move.b	d0, $32(a5)
CODE_C2C6A9:
	rts			; RTS
CODE_C2C6AA:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3			; JSR.w (DATA_C2C711,x)
	add.w	d3, d3
	lea	DATA_C2C711_68k, a1
	movea.l	(a1,d3.w), a1
	jsr	(a1)
	; LDA.b $33
	move.b	$33(a5), d0
	beq	CODE_C2C6C4
	subq.b	#1, $33(a5)			; DEC.b $33
	bne	CODE_C2C6B7
CODE_C2C6B7:
	; LDA.b $34
	move.b	$34(a5), d0
	; TSB.b $14
	or.b	d0, $14(a5)
	; LDA.b $33
	move.b	$33(a5), d0
	lsr.b	#1, d0			; LSR
	bcc	CODE_C2C6C4
	move.b	#$0E, d0			; LDA.b #$0E
	; TRB.b $14
	move.b	d0, d5
	not.b	d5
	and.b	d5, $14(a5)
CODE_C2C6C4:
	jsr	CODE_C2CD2C			; JSR.w CODE_C2CD2C
	jsr	CODE_C2CD1B			; JSR.w CODE_C2CD1B
	jsr	CODE_C10301			; JSL.l CODE_C10301
	; LDA.w $0C2E
	move.b	(W+$0C2E).w, d0
	beq	CODE_C2C705
	jsr	CODE_C3054F			; JSL.l CODE_C3054F
	; LDA.b $2E
	move.b	$2E(a5), d0
	; STA.b $35
	move.b	d0, $35(a5)
	jsr	CODE_C30450			; JSL.l CODE_C30450
	beq	CODE_C2C70A
	bcs	CODE_C2C70A
	move	sr, -(sp)			; PHP
	; LDA.b $33
	move.b	$33(a5), d0
	bne	CODE_C2C70B
	; LDA.b $02
	move.b	$02(a5), d0
	cmpi.b	#$10, d0			; CMP.b #$10
	beq	CODE_C2C70B
	move	(sp)+, ccr			; PLP
	bmi	CODE_C2C6F8
	; LDA.w $0BDE
	move.b	(W+$0BDE).w, d0
	cmpi.b	#$02, d0			; CMP.b #$02
	bne	CODE_C2C706
CODE_C2C6F8:
	move.b	#$10, d0			; LDA.b #$10
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
	; LDA.b $2E
	move.b	$2E(a5), d0
	bne	CODE_C2C705
	addq.b	#1, (W+$0BCA).w			; INC.w $0BCA
CODE_C2C705:
	rts			; RTS
CODE_C2C706:
	move.b	#$32, d0			; LDA.b #$32
	; STA.b $33
	move.b	d0, $33(a5)
CODE_C2C70A:
	rts			; RTS
CODE_C2C70B:
	move	(sp)+, ccr			; PLP
	; LDA.b $35
	move.b	$35(a5), d0
	; STA.b $2E
	move.b	d0, $2E(a5)
	rts			; RTS
CODE_C2C727:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$3C, d0			; LDA.b #$3C
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$1E, d0			; LDA.b #$1E
	; STA.b $2E
	move.b	d0, $2E(a5)
	clr.b	$33(a5)			; STZ.b $33
	clr.b	$2F(a5)			; STZ.b $2F
	; LDA.b $14
	move.b	$14(a5), d0
	andi.b	#$0E, d0			; AND.b #$0E
	; STA.b $34
	move.b	d0, $34(a5)
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $31
	move.b	d0, $31(a5)
	rts			; RTS
CODE_C2C742:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C2C75B
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$0B, d0			; LDA.b #$0B
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$1F, d0			; LDA.b #$1F
	jsr	CODE_C030B7			; JSL.l CODE_C030B7
	move.b	#$0C, d0			; LDA.b #$0C
	jmp	CODE_C2CE1D
CODE_C2C75B:
	rts			; RTS
CODE_C2C75C:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	; LDA.w $00F2
	move.b	(W+$00F2).w, d0
	subq.b	#1, d0			; DEC
	bne	CODE_C2C76D
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	rts			; RTS
CODE_C2C76D:
	subq.b	#1, d0			; DEC
	bne	CODE_C2C778
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$5A, d0			; LDA.b #$5A
	; STA.b $32
	move.b	d0, $32(a5)
CODE_C2C778:
	rts			; RTS
CODE_C2C779:
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C2C793
	jsr	CODE_C30EE7			; JSL.l CODE_C30EE7
	move.b	#$0C, d1			; LDX.b #$0C
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	cmpi.b	#$80, d0			; CMP.b #$80
	bhs	CODE_C2C78D
	move.b	#$08, d1			; LDX.b #$08
CODE_C2C78D:
	; STX.b $02
	move.b	d1, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
	clr.b	$38(a5)			; STZ.b $38
CODE_C2C793:
	rts			; RTS
CODE_C2C794:
	; LDX.b $03
	move.b	$03(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C2C799,x)
	add.w	d3, d3
	lea	DATA_C2C799_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2C79D:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$03, d0			; LDA.b #$03
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$05, d0			; LDA.b #$05
	; LDX.b $38
	move.b	$38(a5), d1
	beq	CODE_C2C7AD
	move.b	#$12, d0			; LDA.b #$12
CODE_C2C7AD:
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	jsr	CODE_C30163			; JSL.l CODE_C30163
	rts			; RTS
CODE_C2C7B6:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	btst	#6, $17(a5)			; BIT.b $17
	beq	CODE_C2C7D3
	move.b	#$28, d0			; LDA.b #$28
	jsr	CODE_C03205			; JSL.l CODE_C03205
	move.b	#$60, d0			; LDA.b #$60
	btst	#6, $14(a5)			; BIT.b $14
	beq	CODE_C2C7CC
	move.b	#$20, d0			; LDA.b #$20
CODE_C2C7CC:
	move.b	#$00, d1			; LDX.b #$00
	move.b	#$00, d2			; LDY.b #$00
	jsr	CODE_C2CDB8			; JSR.w CODE_C2CDB8
CODE_C2C7D3:
	; LDA.b $17
	move.b	$17(a5), d0
	bpl	CODE_C2C7F1
	jsr	CODE_C30163			; JSL.l CODE_C30163
	subq.b	#1, $32(a5)			; DEC.b $32
	bne	CODE_C2C7F1
	move.b	#$0A, d1			; LDX.b #$0A
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	cmpi.b	#$80, d0			; CMP.b #$80
	blo	CODE_C2C7EB
	move.b	#$0C, d1			; LDX.b #$0C
CODE_C2C7EB:
	; STX.b $02
	move.b	d1, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
	clr.b	$38(a5)			; STZ.b $38
CODE_C2C7F1:
	rts			; RTS
CODE_C2C7F2:
	; LDX.b $03
	move.b	$03(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C2C7F7,x)
	add.w	d3, d3
	lea	DATA_C2C7F7_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2C7FF:
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$02, d0			; LDA.b #$02
	; LDX.b $38
	move.b	$38(a5), d1
	beq	CODE_C2C80B
	move.b	#$13, d0			; LDA.b #$13
CODE_C2C80B:
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	jsr	CODE_C30163			; JSL.l CODE_C30163
	; REP.b #$10
	move.w	#$FE80, d1			; LDX.w #$FE80
	btst	#6, $14(a5)			; BIT.b $14
	beq	CODE_C2C81F
	move.w	#$0180, d1			; LDX.w #$0180
CODE_C2C81F:
	; STX.b $18
	ror.w	#8, d1
	move.w	d1, $18(a5)
	ror.w	#8, d1
	; SEP.b #$10
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	clr.b	$36(a5)			; STZ.b $36
	rts			; RTS
CODE_C2C826:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	btst	#6, $17(a5)			; BIT.b $17
	bne	CODE_C2C870
	jsr	CODE_C10257			; JSL.l CODE_C10257
	jsr	CODE_C2CD77			; JSR.w CODE_C2CD77
	move.b	#$E0, d0			; LDA.b #$E0
	; STA.b $27
	move.b	d0, $27(a5)
	clr.b	$28(a5)			; STZ.b $28
	jsr	CODE_C106AD			; JSL.l CODE_C106AD
	cmpi.b	#$30, d0			; CMP.b #$30
	bhs	CODE_C2C866
	; REP.b #$20
	; CLC
	; LDA.b $18
	move.w	$18(a5), d0
	ror.w	#8, d0
	bmi	CODE_C2C856
	addi.w	#$0040, d0			; ADC.w #$0040
	cmpi.w	#$0380, d0			; CMP.w #$0380
	blo	CODE_C2C861
	move.w	#$0380, d0			; LDA.w #$0380
	bra	CODE_C2C861
CODE_C2C856:
	subi.w	#$0040, d0			; SBC.w #$003F
	cmpi.w	#$FC80, d0			; CMP.w #$FC80
	bhs	CODE_C2C861
	move.w	#$FC80, d0			; LDA.w #$FC80
CODE_C2C861:
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; SEP.b #$20
	rts			; RTS
CODE_C2C866:
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $03
	move.b	d0, $03(a5)
	move.b	#$03, d0			; LDA.b #$03
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
CODE_C2C870:
	rts			; RTS
CODE_C2C871:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jsr	CODE_C10257			; JSL.l CODE_C10257
	jsr	CODE_C2CD77			; JSR.w CODE_C2CD77
	; REP.b #$20
	; CLC
	; LDA.b $18
	move.w	$18(a5), d0
	ror.w	#8, d0
	bpl.s	CODE_C2C880_sk
	jmp	CODE_C2C88C
CODE_C2C880_sk:
	subi.w	#$0080, d0			; SBC.w #$007F
	bmi.s	CODE_C2C885_sk
	jmp	CODE_C2C894
CODE_C2C885_sk:
	move.w	#$0000, d0			; LDA.w #$0000
	jmp	CODE_C2C894
	even
DATA_C2C711_68k:
	dc.l	CODE_C2C727
	dc.l	CODE_C2C742
	dc.l	CODE_C2C75C
	dc.l	CODE_C2C779
	dc.l	CODE_C2C794
	dc.l	CODE_C2C7F2
	dc.l	CODE_C2C8C0
	dc.l	CODE_C2C9A7
	dc.l	CODE_C2CA23
	dc.l	CODE_C2CA9A
	dc.l	CODE_C2CABB
	even
DATA_C2C799_68k:
	dc.l	CODE_C2C79D
	dc.l	CODE_C2C7B6
	even
DATA_C2C7F7_68k:
	dc.l	CODE_C2C7FF
	dc.l	CODE_C2C826
	dc.l	CODE_C2C871
	dc.l	CODE_C2C8A3
