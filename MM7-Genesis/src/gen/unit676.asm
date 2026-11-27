; ---------------------------------------------------------------------------
; unit676: Bank $C3 routines CODE_C31F3A .. CODE_C32922 (shard c3a). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit676.notes.md.
; ---------------------------------------------------------------------------

CODE_C31F3A:
	; LDA.b $3A
	move.b	$3A(a5), d0
	beq	CODE_C31F45
	clr.b	$3A(a5)			; STZ.b $3A
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $02
	move.b	d0, $02(a5)
	rts			; RTS
CODE_C31F45:
	addq.b	#1, $3A(a5)			; INC.b $3A
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $02
	move.b	d0, $02(a5)
	rts			; RTS
CODE_C31F4C:
	jsr	CODE_C30450			; JSL.l CODE_C30450
	beq	CODE_C31F7A
	bpl	CODE_C31F5D
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $01
	move.b	d0, $01(a5)
	clr.b	$02(a5)			; STZ.b $02
	clr.b	$03(a5)			; STZ.b $03
	rts			; RTS
CODE_C31F5D:
	bcs	CODE_C31F7A
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $33
	move.b	d0, $33(a5)
	; LDA.b $3B
	move.b	$3B(a5), d0
	andi.b	#$F0, d0			; AND.b #$F0
	; STA.w $0000
	move.b	d0, (W+$0000).w
	; LDA.b $2E
	move.b	$2E(a5), d0
	andi.b	#$F0, d0			; AND.b #$F0
	; CMP.w $0000
	cmp.b	(W+$0000).w, d0
	beq	CODE_C31F7A
	; LDA.b $2E
	move.b	$2E(a5), d0
	; STA.b $3B
	move.b	d0, $3B(a5)
	jsr	CODE_C32001			; JSR.w CODE_C32001
CODE_C31F7A:
	rts			; RTS
CODE_C31FA3:
	; REP.b #$10
	jsr	CODE_C1083B			; JSL.l CODE_C1083B
	bne	CODE_C31FD5
	lea	(W).w, a0
	addq.b	#1, $00(a0,d1.w)			; INC.w $0000,x
	move.b	#$1B, d0			; LDA.b #$1B
	; STA.w $000A,x
	move.b	d0, $0A(a0,d1.w)
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$01, d0			; AND.b #$01
	; STA.w $000B,x
	lea	(W).w, a0
	move.b	d0, $0B(a0,d1.w)
	; REP.b #$20
	; CLC
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	addi.w	#$FFED, d0			; ADC.w #$FFED
	; STA.w $0005,x
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; CLC
	addi.w	#$0007, d0			; ADC.w #$0007
	; STA.w $0008,x
	move.b	d0, $08(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	clr.b	$18(a0,d1.w)			; STZ.w $0018,x
	clr.b	$19(a0,d1.w)
	clr.b	$1A(a0,d1.w)			; STZ.w $001A,x
	clr.b	$1B(a0,d1.w)
CODE_C31FD5:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	rts			; RTS
CODE_C31FF6:
	; CMP.b $35
	cmp.b	$35(a5), d0
	beq	CODE_C32000
	; STA.b $35
	move.b	d0, $35(a5)
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
CODE_C32000:
	rts			; RTS
CODE_C3208E:
	move.b	#$F6, d0			; LDA.b #$F6
	move.b	#$03, d2			; LDY.b #$03
	jsr	CODE_C031B7			; JSL.l CODE_C031B7
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $34
	move.b	d0, $34(a5)
	jsr	CODE_C30353			; JSL.l CODE_C30353
	bcs	CODE_C320AA
	move.b	#$F0, d0			; LDA.b #$F0
	jsr	CODE_C30EB0			; JSL.l CODE_C30EB0
CODE_C320AA:
	rts			; RTS
CODE_C320AB:
	subq.b	#1, $34(a5)			; DEC.b $34
	bne	CODE_C320B3
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
CODE_C320B3:
	rts			; RTS
CODE_C320B4:
	jsr	CODE_C302EB			; JSL.l CODE_C302EB
	bcs	CODE_C32115
	clr.b	$02(a5)			; STZ.b $02
	move.b	#$0A, d0			; LDA.b #$0A
	; STA.b $35
	move.b	d0, $35(a5)
	ori.b	#$20, d0			; ORA.b #$20
	; STA.b $14
	move.b	d0, $14(a5)
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $15
	move.b	d0, $15(a5)
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $0F
	move.b	d0, $0F(a5)
	move.b	#$49, d0			; LDA.b #$49
	; STA.b $12
	move.b	d0, $12(a5)
	clr.b	$2E(a5)			; STZ.b $2E
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $31
	move.b	d0, $31(a5)
	move.b	#$09, d0			; LDA.b #$09
	; STA.b $30
	move.b	d0, $30(a5)
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $01
	move.b	d0, $01(a5)
	clr.b	$3F(a5)			; STZ.b $3F
	clr.b	$0D(a5)			; STZ.b $0D
	clr.b	$3B(a5)			; STZ.b $3B
	clr.b	$2F(a5)			; STZ.b $2F
	clr.b	$3D(a5)			; STZ.b $3D
	; REP.b #$20
	move.w	#$C5F0, d0			; LDA.w #DATA_81C5F0
	; STA.b $2C
	ror.w	#8, d0
	move.w	d0, $2C(a5)
	ror.w	#8, d0
	; LDA.w $1DC5
	move.b	(W+$1DC6).w, d0
	lsl.w	#8, d0
	move.b	(W+$1DC5).w, d0
	; CLC
	addi.w	#$00C0, d0			; ADC.w #$00C0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.w $1DC8
	move.w	(W+$1DC8).w, d0
	ror.w	#8, d0
	; SEC
	subi.w	#$0030, d0			; SBC.w #$0030
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$67, d0			; LDA.b #$67
	move.b	#$50, d1			; LDX.b #$50
	jsr	CODE_C008F4			; JSL.l CODE_C008F4
	move.b	#$04, d0			; LDA.b #$04
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	jsr	CODE_C03A99			; JSL.l CODE_C03A99
CODE_C32115:
	rts			; RTS
CODE_C322EC:
	; LDX.b $03
	move.b	$03(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C322F1,x)
	add.w	d3, d3
	lea	DATA_C322F1_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C32376:
	subq.b	#1, $34(a5)			; DEC.b $34
	bne	CODE_C32380
	; LDA.b $3A
	move.b	$3A(a5), d0
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
CODE_C32380:
	rts			; RTS
CODE_C32381:
	; LDX.b $03
	move.b	$03(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C32386,x)
	add.w	d3, d3
	lea	DATA_C32386_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C325C5:
	rts			; RTS
CODE_C325C6:
	jsr	CODE_C32A20			; JSR.w CODE_C32A20
	bne	CODE_C325C5
	move.b	#$05, d0			; LDA.b #$05
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	clr.b	$0F(a5)			; STZ.b $0F
	clr.b	$0C(a5)			; STZ.b $0C
	move.b	#$12, d0			; LDA.b #$12
	; STA.b $03
	move.b	d0, $03(a5)
	btst	#6, $14(a5)			; BIT.b $14
	move	sr, d7
	; REP.b #$20
	move.w	#$0100, d0			; LDA.w #$0100
	; STA.b $1A
	ror.w	#8, d0
	move.w	d0, $1A(a5)
	ror.w	#8, d0
	move.w	#$FFFD, d0			; LDA.w #$FFFD
	move	d7, ccr		; restore saved flags
	bne	CODE_C325EA
	move.w	#$0003, d0			; LDA.w #$0003
CODE_C325EA:
	; CLC
	; ADC.w $0C05
	move.b	(W+$0C06).w, d3
	lsl.w	#8, d3
	move.b	(W+$0C05).w, d3
	add.w	d3, d0
	; STA.b $05
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	d0, $06(a5)
	ror.w	#8, d0
	; LDA.w $0C08
	move.w	(W+$0C08).w, d0
	ror.w	#8, d0
	; SEC
	subi.w	#$0008, d0			; SBC.w #$0008
	; STA.b $08
	ror.w	#8, d0
	move.w	d0, $08(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $34
	move.b	d0, $34(a5)
CODE_C325FF:
	rts			; RTS
CODE_C32633:
	; LDX.b $03
	move.b	$03(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C32638,x)
	add.w	d3, d3
	lea	DATA_C32638_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C32784:
	; LDX.b $03
	move.b	$03(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C32789,x)
	add.w	d3, d3
	lea	DATA_C32789_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C3280B:
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	bne	CODE_C32822
	move.b	d0, d3			; BIT.b #$0C
	andi.b	#$0C, d3
	beq	CODE_C32819
	clr.b	$18(a5)			; STZ.b $18
	clr.b	$19(a5)			; STZ.b $19
CODE_C32819:
	jsr	CODE_C102A9			; JSL.l CODE_C102A9
	jsr	CODE_C10301			; JSL.l CODE_C10301
	rts			; RTS
CODE_C32822:
	move.b	#$5B, d1			; LDX.b #$5B
	; LDA.b $3D
	move.b	$3D(a5), d0
	andi.b	#$01, d0			; AND.b #$01
	bne	CODE_C3282C
	move.b	#$5C, d1			; LDX.b #$5C
CODE_C3282C:
	; STX.b $3D
	move.b	d1, $3D(a5)
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$29(a5)			; STZ.b $29
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$4E, d0			; LDA.b #$4E
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $34
	move.b	d0, $34(a5)
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $3A
	move.b	d0, $3A(a5)
	jsr	CODE_C30163			; JSL.l CODE_C30163
	rts			; RTS
CODE_C3284D:
	; LDX.b $03
	move.b	$03(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C32852,x)
	add.w	d3, d3
	lea	DATA_C32852_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C32917:
	; LDA.w $0C02
	move.b	(W+$0C02).w, d0
	cmpi.b	#$2C, d0			; CMP.b #$2C
	bne	CODE_C32922
	jsr	CODE_C30A89			; JSL.l CODE_C30A89
CODE_C32922:
	; LDA.b $35
	move.b	$35(a5), d0
	; STA.w $0000
	move.b	d0, (W+$0000).w
	jsr	CODE_C2108C			; JSL.l CODE_C2108C
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	move.b	#$02, d0			; LDA.b #$02
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	jsr	CODE_C03A99			; JSL.l CODE_C03A99
	rts			; RTS
	even
DATA_C322F1_68k:
	dc.l	CODE_C322FB
	dc.l	CODE_C32310
	dc.l	CODE_C32343
	dc.l	CODE_C3234D
	dc.l	CODE_C3234D
	even
DATA_C32386_68k:
	dc.l	CODE_C3239C
	dc.l	CODE_C323C4
	dc.l	CODE_C323E8
	dc.l	CODE_C32418
	dc.l	CODE_C324B5
	dc.l	CODE_C324F8
	dc.l	CODE_C32562
	dc.l	CODE_C3259B
	dc.l	CODE_C325C6
	dc.l	CODE_C32600
	dc.l	CODE_C32628
	even
DATA_C32638_68k:
	dc.l	CODE_C3264E
	dc.l	CODE_C32667
	dc.l	CODE_C3269A
	dc.l	CODE_C326A9
	dc.l	CODE_C326C7
	dc.l	CODE_C326E1
	dc.l	CODE_C3270C
	dc.l	CODE_C32732
	dc.l	CODE_C32753
	dc.l	CODE_C32763
	dc.l	CODE_C32773
	even
DATA_C32789_68k:
	dc.l	CODE_C32795
	dc.l	CODE_C327A4
	dc.l	CODE_C327B4
	dc.l	CODE_C327C4
	dc.l	CODE_C327D3
	dc.l	CODE_C327FC
	even
DATA_C32852_68k:
	dc.l	CODE_C3285A
	dc.l	CODE_C32877
	dc.l	CODE_C328D3
	dc.l	CODE_C328F4
