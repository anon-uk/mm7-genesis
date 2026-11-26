; ---------------------------------------------------------------------------
; unit611: Bank $C2 routines CODE_C2F856 .. CODE_C2FA50 (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit611.notes.md.
; ---------------------------------------------------------------------------

CODE_C2F856:
	jsr	CODE_C3024A			; JSL.l CODE_C3024A
	; LDA.b $14
	move.b	$14(a5), d0
	; STA.b $33
	move.b	d0, $33(a5)
	; LDX.b $0B
	move.b	$0B(a5), d1
	clr.b	$32(a5)			; STZ.b $32
	clr.b	$3A(a5)			; STZ.b $3A
	clr.b	$3B(a5)			; STZ.b $3B
	addq.b	#1, $29(a5)			; INC.b $29
	jsr	CODE_C30163			; JSL.l CODE_C30163
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $1C
	move.b	d0, $1C(a5)
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; STA.b $35
	move.b	d0, $35(a5)
	ror.w	#8, d0
	move.b	d0, $36(a5)
	ror.w	#8, d0
	; SEP.b #$20
	; LDA.b $0B
	move.b	$0B(a5), d0
	bne	CODE_C2F888
	; LDA.w $0BEF
	move.b	(W+$0BEF).w, d0
	bne	CODE_C2F888
	move.b	#$30, d0			; LDA.b #$30
	; STA.b $2E
	move.b	d0, $2E(a5)
	jmp	CODE_C2FB97
CODE_C2F888:
	; REP.b #$20
	move.w	#$0100, d0			; LDA.w #$0100
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; STA.b $38
	ror.w	#8, d0
	move.w	d0, $38(a5)
	ror.w	#8, d0
	clr.w	$1A(a5)			; STZ.b $1A
	move.w	#$BBF0, d0			; LDA.w #DATA_80BBF0
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; SEP.b #$20
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $1C
	move.b	d0, $1C(a5)
	jsr	CODE_C2FD3A			; JSR.w CODE_C2FD3A
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$00, d0			; LDA.b #$00
	; STA.b $02
	move.b	d0, $02(a5)
	bra	CODE_C2F90E
CODE_C2F8AD:
	; LDX.b $02
	move.b	$02(a5), d1
	move.w	d1, d3			; JMP.w (DATA_C2F8B2,x)
	add.w	d3, d3
	lea	DATA_C2F8B2_68k, a1
	movea.l	(a1,d3.w), a1
	jmp	(a1)
CODE_C2F8C6:
	jsr	CODE_C10301			; JSL.l CODE_C10301
	jsr	CODE_C30450			; JSL.l CODE_C30450
	beq	CODE_C2F8F2
	bcs	CODE_C2F8F2
	bpl	CODE_C2F8EE
	move.b	#$04, d0			; LDA.b #$04
	; LDY.b $02
	move.w	$02(a5), d2
	ror.w	#8, d2
	cmpi.b	#$0C, d2			; CPY.b #$0C
	blo	CODE_C2F8DE
	move.b	#$02, d0			; LDA.b #$02
CODE_C2F8DE:
	jsr	CODE_C107BF			; JSL.l CODE_C107BF
	jsr	CODE_C10165			; JSL.l CODE_C10165
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $34
	move.b	d0, $34(a5)
	move.b	#$04, d0			; LDA.b #$04
	bra	CODE_C2F901
CODE_C2F8EE:
	move.b	#$0E, d0			; LDA.b #$0E
	; TRB.b $14
	move.b	d0, d5
	not.b	d5
	and.b	d5, $14(a5)
CODE_C2F8F2:
	jsr	CODE_C3054F			; JSL.l CODE_C3054F
CODE_C2F8F6:
	jsr	CODE_C03C9E			; JSL.l CODE_C03C9E
	jsr	CODE_C2FDC3			; JSR.w CODE_C2FDC3
	bcc	CODE_C2F903
	move.b	#$06, d0			; LDA.b #$06
CODE_C2F901:
	; STA.b $01
	move.b	d0, $01(a5)
CODE_C2F903:
	rts			; RTS
CODE_C2F904:
	addq.b	#1, $01(a5)			; INC.b $01
	addq.b	#1, $01(a5)			; INC.b $01
	rts			; RTS
CODE_C2F909:
	jsr	CODE_C108DE			; JSL.l CODE_C108DE
	rts			; RTS
CODE_C2F90E:
	; LDA.b $3A
	move.b	$3A(a5), d0
	beq	CODE_C2F939
	; LDA.b $25
	move.b	$25(a5), d0
	move.b	d0, d3			; BIT.b #$0C
	andi.b	#$0C, d3
	beq	CODE_C2F91B
	jmp	CODE_C2FAF9
CODE_C2F91B:
	btst	#6, $14(a5)			; BIT.b $14
	bne	CODE_C2F92B
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; CMP.b $35
	move.b	$36(a5), d3
	lsl.w	#8, d3
	move.b	$35(a5), d3
	cmp.w	d3, d0
	; SEP.b #$20
	bhs	CODE_C2F956
	bra	CODE_C2F935
CODE_C2F92B:
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; CMP.b $35
	move.b	$36(a5), d3
	lsl.w	#8, d3
	move.b	$35(a5), d3
	cmp.w	d3, d0
	; SEP.b #$20
	blo	CODE_C2F956
CODE_C2F935:
	clr.b	$3A(a5)			; STZ.b $3A
	bra	CODE_C2F956
CODE_C2F939:
	jsr	CODE_C2FD55			; JSR.w CODE_C2FD55
	beq	CODE_C2F940
	bra	CODE_C2F9B5
CODE_C2F940:
	move.b	#$00, d1		; LDX #$00 (bytes A2 00; disasm shows LDX.w #$2000)
	jsr	CODE_C2FD87		; JSR $FD87 (bytes 20 87 FD; disasm shows STA.b [$FD])
	bcc	CODE_C2F94A		; BCC (carry returned by CODE_C2FD87)
	jsr	CODE_C2FDAE			; JSR.w CODE_C2FDAE
CODE_C2F94A:
	; LDA.b $25
	move.b	$25(a5), d0
	move.b	d0, d3			; BIT.b #$0C
	andi.b	#$0C, d3
	beq	CODE_C2F956
	; LDA.b $14
	move.b	$14(a5), d0
	eori.b	#$40, d0			; EOR.b #$40
	; STA.b $14
	move.b	d0, $14(a5)
CODE_C2F956:
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	beq	CODE_C2F96C
	; LDA.b $29
	move.b	$29(a5), d0
	beq	CODE_C2F97A
	clr.b	$1A(a5)			; STZ.b $1A
	clr.b	$1B(a5)			; STZ.b $1B
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $1C
	move.b	d0, $1C(a5)
	clr.b	$29(a5)			; STZ.b $29
	bra	CODE_C2F97A
CODE_C2F96C:
	; LDA.b $29
	move.b	$29(a5), d0
	bne	CODE_C2F97A
	addq.b	#1, $29(a5)			; INC.b $29
	clr.b	$1A(a5)			; STZ.b $1A
	clr.b	$1B(a5)			; STZ.b $1B
	move.b	#$40, d0			; LDA.b #$40
	; STA.b $1C
	move.b	d0, $1C(a5)
CODE_C2F97A:
	jsr	CODE_C2FD3A			; JSR.w CODE_C2FD3A
	jsr	CODE_C22BDD			; JSL.l CODE_C22BDD
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
CODE_C2F985:
	; LDA.b $0B
	move.b	$0B(a5), d0
	bne	CODE_C2F992
	; LDA.w $0BEF
	move.b	(W+$0BEF).w, d0
	bne	CODE_C2F992
	; LDA.b $29
	move.b	$29(a5), d0
	beq	CODE_C2F995
CODE_C2F992:
	bra	CODE_C2F8C6
CODE_C2F995:
	; REP.b #$20
	clr.w	$1A(a5)			; STZ.b $1A
	clr.w	$18(a5)			; STZ.b $18
	move.w	#$BBF9, d0			; LDA.w #DATA_80BBF9
	; STA.b $23
	move.b	d0, $23(a5)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	; SEP.b #$20
	jsr	CODE_C30163			; JSL.l CODE_C30163
	move.b	#$0A, d0			; LDA.b #$0A
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
	move.b	#$05, d0			; LDA.b #$05
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	bra	CODE_C2F8C6
CODE_C2F9B5:
	; LDA.b $3B
	move.b	$3B(a5), d0
	bne	CODE_C2F9DB
	addq.b	#1, $3B(a5)			; INC.b $3B
	move.b	#$01, d0			; LDA.b #$01
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $32
	move.b	d0, $32(a5)
	move.b	#$02, d0			; LDA.b #$02
	; STA.b $02
	move.b	d0, $02(a5)
	bra	CODE_C2F985
CODE_C2F9CB:
	subq.b	#1, $32(a5)			; DEC.b $32
	beq	CODE_C2F9D5
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	bra	CODE_C2F985
CODE_C2F9D5:
	move.b	#$62, d0			; LDA.b #$62
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
CODE_C2F9DB:
	jsr	CODE_C30163			; JSL.l CODE_C30163
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $37
	move.b	d0, $37(a5)
	; REP.b #$20
	move.w	#$0180, d0			; LDA.w #$0180
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
	; STA.b $38
	ror.w	#8, d0
	move.w	d0, $38(a5)
	ror.w	#8, d0
	; SEP.b #$20
	jsr	CODE_C2FD3A			; JSR.w CODE_C2FD3A
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $02
	move.b	d0, $02(a5)
	bra	CODE_C2F985
CODE_C2F9FE:
	; LDA.b $25
	move.b	$25(a5), d0
	move.b	d0, d3			; BIT.b #$0C
	andi.b	#$0C, d3
	beq	CODE_C2FA19
	clr.b	$37(a5)			; STZ.b $37
	; LDA.b $14
	move.b	$14(a5), d0
	; STA.w $0000
	move.b	d0, (W+$0000).w
	jsr	CODE_C30163			; JSL.l CODE_C30163
	; LDA.w $0000
	move.b	(W+$0000).w, d0
	; CMP.b $14
	cmp.b	$14(a5), d0
	bne	CODE_C2FA46
	jmp	CODE_C2FAF9
CODE_C2FA19:
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	bne	CODE_C2FA2D
	; LDA.b $29
	move.b	$29(a5), d0
	bne	CODE_C2FA35
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $29
	move.b	d0, $29(a5)
	clr.b	$1A(a5)			; STZ.b $1A
	clr.b	$1B(a5)			; STZ.b $1B
	bra	CODE_C2FA35
CODE_C2FA2D:
	; LDA.b $29
	move.b	$29(a5), d0
	beq	CODE_C2FA35
	move.b	#$01, d0			; LDA.b #$01
	; STA.b $29
	move.b	d0, $29(a5)
CODE_C2FA35:
	move.b	#$22, d0			; LDA.b #$22
	; STA.b $28
	move.b	d0, $28(a5)
	move.b	#$D5, d0			; LDA.b #$D5
	jsr	CODE_C106AD			; JSL.l CODE_C106AD
	andi.b	#$FF, d0			; AND.b #$FF
	bne	CODE_C2FA46
	jmp	CODE_C2FAF9
CODE_C2FA46:
	move.b	#$04, d0			; LDA.b #$04
	jsr	CODE_C2FD87			; JSR.w CODE_C2FD87
	bcc	CODE_C2FA50
	jmp	CODE_C2FAEF
CODE_C2FA50:
	; LDA.b $14
	move.b	$14(a5), d0
	; STA.w $0000
	move.b	d0, (W+$0000).w
	jsr	CODE_C30163			; JSL.l CODE_C30163
	; LDA.b $14
	move.b	$14(a5), d0
	; CMP.w $0000
	cmp.b	(W+$0000).w, d0
	bne.s	CODE_C2FA5E_sk
	jmp	CODE_C2FA6B
CODE_C2FA5E_sk:
	move.b	#$20, d0			; LDA.b #$20
	; STA.b $37
	move.b	d0, $37(a5)
	; LDA.w $0000
	move.b	(W+$0000).w, d0
	; STA.b $14
	move.b	d0, $14(a5)
	jmp	CODE_C2FA8C
	even
DATA_C2F8B2_68k:
	dc.l	CODE_C2F90E
	dc.l	CODE_C2F9CB
	dc.l	CODE_C2F9FE
	dc.l	CODE_C2FAB8
	dc.l	CODE_C2FB08
	dc.l	CODE_C2FB86
	dc.l	CODE_C2FBB8
	dc.l	CODE_C2FC3A
	dc.l	CODE_C2FCF8
	dc.l	CODE_C2FD2C
