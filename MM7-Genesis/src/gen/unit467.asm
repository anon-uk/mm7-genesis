; ---------------------------------------------------------------------------
; unit467: round-2 stubs, shard c1: CODE_C17891 .. CODE_C17AF3 (DATA_C17887 /
;          DATA_C1793E fade states and the DATA_C179E6.. sub-state tables of
;          CODE_C179E1 / C17A14 / C17A4F / C17A82 / C17AB7 / C17AF3).
; D = current object (a5), DB = $80, A8 X8. See unit467.notes.md.
; ---------------------------------------------------------------------------

; -- DATA_C17887[0]: start screen fade ---------------------------------------------
CODE_C17891:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$40, d0
	move.b	d0, $32(a5)
	move.b	(W+$0C5E).w, d0
	move.b	#$70, d1			; LDX.b #$70
	jsr	CODE_C008F4			; JSL.l CODE_C008F4
	move.b	#$0E, d0
	or.b	d0, (W+$0C14).w			; TSB.w $0C14
CODE_C178A7:
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C178C0
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	(W+$00BC).w
	move.b	#$3F, d0
	move.b	d0, (W+$00BD).w
	clr.b	(W+$00BE).w
	clr.b	(W+$00BF).w
	clr.b	(W+$00C0).w
CODE_C178C0:
	rts
CODE_C178C1:
	move.b	$32(a5), d0			; CLC : LDA.b $32 : ADC.b #$08
	addi.b	#$08, d0
	move.b	d0, $32(a5)
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
	cmpi.b	#$1F, d0			; CMP.b #$1F : BCC
	blo	CODE_C178FE
	move.b	#$1F, d0
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
	move.b	#$06, d0
	move.b	d0, $01(a5)
	move.b	#$01, d0
	move.b	d0, $32(a5)
	jsr	CODE_C308DB			; JSL.l CODE_C308DB
	move.b	(W+$0C5E).w, d0
	move.b	#$70, d1			; LDX.b #$70
	jsr	CODE_C008F4			; JSL.l CODE_C008F4
	move.b	#$0B, d0
	move.b	d0, (W+$0B7D).w
	jsr	CODE_C01739			; JSL.l CODE_C01739
CODE_C178FE:
	rts
CODE_C178FF:
	move.b	$32(a5), d0			; LDA.b $32 : BEQ (Z kept to C17905)
	beq	CODE_C17905
	subq.b	#1, $32(a5)			; DEC.b $32
CODE_C17905:
	bne	CODE_C17914
	move.b	(W+$0050).w, d0			; LDA.w $0050 : BNE
	bne	CODE_C17914
	move.b	#$08, d0
	move.b	d0, $01(a5)
	move.b	#$1F, d0
	move.b	d0, $32(a5)
CODE_C17914:
	rts
CODE_C17915:
	move.b	$32(a5), d0			; SEC : LDA.b $32 : SBC.b #$03 : BPL
	subq.b	#3, d0
	bpl	CODE_C1791E
	move.b	#$00, d0
CODE_C1791E:
	move.b	d0, $32(a5)
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
	bne	CODE_C17937			; BNE (Z of A)
	clr.b	(W+$00BD).w
	andi.b	#$F3, (W+$0C14).w		; LDA.b #$0C : TRB.w $0C14
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
CODE_C17937:
	rts

; -- DATA_C1793E[0..4]: fade out/in states -------------------------------------------
CODE_C17948:
	clr.b	(W+$00BC).w
	move.b	#$3F, d0
	move.b	d0, (W+$00BD).w
	clr.b	(W+$00BE).w
	clr.b	(W+$00BF).w
	clr.b	(W+$00C0).w
CODE_C17959:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	clr.b	$32(a5)
CODE_C1795F:
	move.b	$32(a5), d0			; CLC : LDA.b $32 : ADC.b #$08
	addi.b	#$08, d0
	move.b	d0, $32(a5)
	cmp.b	(W+$0BEC).w, d0			; CMP.w $0BEC : BCC
	blo	CODE_C1796E
	move.b	d0, (W+$00BE).w
CODE_C1796E:
	cmpi.b	#$1F, d0			; CMP.b #$1F : BCC
	blo	CODE_C17985
	move.b	#$1F, d0
	move.b	d0, (W+$00BE).w
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$01, d0
	move.b	d0, $32(a5)
	move.b	#$5F, d0
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
CODE_C17985:
	rts
CODE_C17986:
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C17992
	move.b	#$06, d0
	move.b	d0, $01(a5)
	move.b	#$1F, d0
	move.b	d0, $32(a5)
CODE_C17992:
	rts
CODE_C17993:
	move.b	$32(a5), d0			; SEC : LDA.b $32 : DEC : BPL
	subq.b	#1, d0
	bpl	CODE_C1799B
	move.b	#$00, d0
CODE_C1799B:
	move.b	d0, $32(a5)
	cmp.b	(W+$0BEC).w, d0			; CMP.w $0BEC : BPL (N of the difference)
	bpl	CODE_C179A5
	move.b	(W+$0BEC).w, d0
CODE_C179A5:
	move.b	d0, (W+$00BE).w
	move.b	$32(a5), d0			; LDA.b $32 : BNE
	bne	CODE_C179B4
	move.b	#$08, d0
	move.b	d0, $01(a5)
	move.b	#$40, d0
	move.b	d0, $32(a5)
CODE_C179B4:
	rts
CODE_C179B5:
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C179BC
	jmp	CODE_C17959
CODE_C179BC:
	move.b	(W+$0BEB).w, d0			; LDA.w $0BEB : BEQ
	beq	CODE_C179CE
	clr.b	(W+$00BD).w
	move.b	#$2C, d0
	jsr	CODE_C03205			; JSL.l CODE_C03205
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
CODE_C179CE:
	rts

; -- DATA_C179D5[?] (CODE_C179CF dispatcher, ported elsewhere): C179E1 -> DATA_C179E6
CODE_C179E1:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX.b $02 : JMP.w (DATA_C179E6,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C179E6_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

	even
DATA_C179E6_68k:
	dc.l	CODE_C179EA
	dc.l	CODE_C179F6

CODE_C179EA:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$40, d0
	move.b	d0, $32(a5)
	move.b	#$08, d0
	move.b	d0, $33(a5)
CODE_C179F6:
	subq.b	#1, $33(a5)			; DEC.b $33 : BNE
	bne	CODE_C17A09
	move.b	#$04, d0
	move.b	d0, (W+$0000).w
	clr.b	(W+$0001).w
	jsr	CODE_C17C80			; JSR.w CODE_C17C80
	move.b	#$08, d0
	move.b	d0, $33(a5)
CODE_C17A09:
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C17A13
	move.b	#$02, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
CODE_C17A13:
	rts

CODE_C17A14:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX.b $02 : JMP.w (DATA_C17A19,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C17A19_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

	even
DATA_C17A19_68k:
	dc.l	CODE_C17A1D
	dc.l	CODE_C17A2F

CODE_C17A1D:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$C0, d0
	move.b	d0, $32(a5)
	move.b	#$02, d1			; LDX.b #$02 (A = $C0 passed on)
	jsr	CODE_C0265B			; JSL.l CODE_C0265B
	move.b	#$08, d0
	move.b	d0, $33(a5)
CODE_C17A2F:
	subq.b	#1, $33(a5)			; DEC.b $33 : BNE
	bne	CODE_C17A44
	move.b	#$04, d0
	move.b	d0, (W+$0000).w
	move.b	#$10, d0
	move.b	d0, (W+$0001).w
	jsr	CODE_C17C80			; JSR.w CODE_C17C80
	move.b	#$08, d0
	move.b	d0, $33(a5)
CODE_C17A44:
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C17A4E
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
CODE_C17A4E:
	rts

CODE_C17A4F:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX.b $02 : JMP.w (DATA_C17A54,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C17A54_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

	even
DATA_C17A54_68k:
	dc.l	CODE_C17A58
	dc.l	CODE_C17A66

CODE_C17A58:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$C2, d0
	move.b	#$02, d1			; LDX.b #$02
	jsr	CODE_C0265B			; JSL.l CODE_C0265B
	clr.b	$32(a5)
CODE_C17A66:
	move.b	#$06, d0
	move.b	d0, (W+$0000).w
	move.b	$32(a5), d0
	move.b	d0, (W+$0001).w
	jsr	CODE_C17C80			; JSR.w CODE_C17C80
	addq.b	#1, $32(a5)			; INC.b $32
	move.b	$32(a5), d0
	cmpi.b	#$03, d0			; CMP.b #$03 : BCC
	blo	CODE_C17A81
	move.b	#$06, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
CODE_C17A81:
	rts

CODE_C17A82:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX.b $02 : JMP.w (DATA_C17A87,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C17A87_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

	even
DATA_C17A87_68k:
	dc.l	CODE_C17A8B
	dc.l	CODE_C17A97

CODE_C17A8B:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$C0, d0
	move.b	d0, $32(a5)
	move.b	#$08, d0
	move.b	d0, $33(a5)
CODE_C17A97:
	subq.b	#1, $33(a5)			; DEC.b $33 : BNE
	bne	CODE_C17AAC
	move.b	#$04, d0
	move.b	d0, (W+$0000).w
	move.b	#$10, d0
	move.b	d0, (W+$0001).w
	jsr	CODE_C17C80			; JSR.w CODE_C17C80
	move.b	#$08, d0
	move.b	d0, $33(a5)
CODE_C17AAC:
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C17AB6
	move.b	#$08, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
CODE_C17AB6:
	rts

CODE_C17AB7:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX.b $02 : JMP.w (DATA_C17ABC,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C17ABC_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

	even
DATA_C17ABC_68k:
	dc.l	CODE_C17AC0
	dc.l	CODE_C17AD2

CODE_C17AC0:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$40, d0
	move.b	d0, $32(a5)
	move.b	#$01, d1			; LDX.b #$01 (A = $40 passed on)
	jsr	CODE_C0265B			; JSL.l CODE_C0265B
	move.b	#$08, d0
	move.b	d0, $33(a5)
CODE_C17AD2:
	subq.b	#1, $33(a5)			; DEC.b $33 : BNE
	bne	CODE_C17AE5
	move.b	#$04, d0
	move.b	d0, (W+$0000).w
	clr.b	(W+$0001).w
	jsr	CODE_C17C80			; JSR.w CODE_C17C80
	move.b	#$08, d0
	move.b	d0, $33(a5)
CODE_C17AE5:
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C17AF2
	move.b	#$0A, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	addq.b	#1, (W+$0BEB).w			; INC.w $0BEB
CODE_C17AF2:
	rts

CODE_C17AF3:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX.b $02 : JMP.w (DATA_C17AF8,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C17AF8_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

	even
DATA_C17AF8_68k:
	dc.l	CODE_C17AFC
	dc.l	CODE_C17B04

CODE_C17AFC:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$80, d0
	move.b	d0, $32(a5)
CODE_C17B04:
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C17B14
	move.b	#$08, d0
	move.b	d0, (W+$0000).w
	jsr	CODE_C17C80			; JSR.w CODE_C17C80
	jsr	CODE_C108EF			; JSL.l CODE_C108EF
CODE_C17B14:
	rts
