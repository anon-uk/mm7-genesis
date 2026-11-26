; ---------------------------------------------------------------------------
; unit613: Bank $C2 routines CODE_C2FC86 .. CODE_C2FDC3 (shard c2b). D = current object (a5), DB = $80.
; A8 X8 entry unless noted; widths follow the shard annotations / REP-SEP flow. See unit613.notes.md.
; ---------------------------------------------------------------------------

CODE_C2FC86:
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $03
	move.b	d0, $03(a5)
	bra	CODE_C2FCD6
CODE_C2FC8C:
	move.b	#$42, d0			; LDA.b #$42
	; STA.b $28
	move.b	d0, $28(a5)
	move.b	#$00, d0			; LDA.b #$00
	jsr	CODE_C106AD			; JSL.l CODE_C106AD
	andi.b	#$FF, d0			; AND.b #$FF
	beq	CODE_C2FCA2
	move.b	#$14, d0			; LDA.b #$14
	; STA.b $13
	move.b	d0, $13(a5)
	move.b	#$06, d0			; LDA.b #$06
	; STA.b $03
	move.b	d0, $03(a5)
CODE_C2FCA2:
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#1, d0			; BIT.b #$02
	beq	CODE_C2FCD6
	move.b	#$4E, d0			; LDA.b #$4E
	jsr	CODE_C031DA			; JSL.l CODE_C031DA
	move.b	#$07, d0			; LDA.b #$07
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$08, d0			; LDA.b #$08
	; STA.b $03
	move.b	d0, $03(a5)
	jmp	CODE_C2F8C6
CODE_C2FCBB:
	; LDA.b $17
	move.b	$17(a5), d0
	bpl	CODE_C2FCCB
	addq.b	#1, $3C(a5)			; INC.b $3C
	; LDA.b $3D
	move.b	$3D(a5), d0
	bne	CODE_C2FCC8
	jmp	CODE_C2FBD7
CODE_C2FCC8:
	jmp	CODE_C2FBEE
CODE_C2FCCB:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jmp	CODE_C2F8C6
CODE_C2FCD2:
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
CODE_C2FCD6:
	; LDA.b $14
	move.b	$14(a5), d0
	btst	#6, $1B(a5)		; BVS: V assumed = bit 6 of $1B (BIT $1B at C2FC76 on the main paths)
	bne	CODE_C2FCE2
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#2, d0			; BIT.b #$04
	beq	CODE_C2FCF1
	bra	CODE_C2FCE8
CODE_C2FCE2:
	; LDA.b $25
	move.b	$25(a5), d0
	btst	#3, d0			; BIT.b #$08
	beq	CODE_C2FCF1
CODE_C2FCE8:
	; LDA.b $14
	move.b	$14(a5), d0
	eori.b	#$40, d0			; EOR.b #$40
	; STA.b $14
	move.b	d0, $14(a5)
	jsr	CODE_C2FD3A			; JSR.w CODE_C2FD3A
CODE_C2FCF1:
	jsr	CODE_C22BDD			; JSL.l CODE_C22BDD
	jmp	CODE_C2F8C6
CODE_C2FCF8:
	subq.b	#1, $32(a5)			; DEC.b $32
	beq	CODE_C2FCFF
	bra	CODE_C2FD14
CODE_C2FCFF:
	jsr	CODE_C30163			; JSL.l CODE_C30163
	jsr	CODE_C1023D			; JSL.l CODE_C1023D
	andi.b	#$01, d0			; AND.b #$01
	bne	CODE_C2FD0E
	jmp	CODE_C2FB97
CODE_C2FD0E:
	jmp	CODE_C2FBEA
CODE_C2FD11:
	bra	CODE_C2FD14
CODE_C2FD14:
	; LDA.w $0BEF
	move.b	(W+$0BEF).w, d0
	beq	CODE_C2FD29
	move.b	#$12, d0			; LDA.b #$12
	; STA.b $02
	move.b	d0, $02(a5)
	clr.b	$03(a5)			; STZ.b $03
	move.b	#$09, d0			; LDA.b #$09
	jsr	CODE_C03C3C			; JSL.l CODE_C03C3C
	move.b	#$04, d0			; LDA.b #$04
	; STA.b $2E
	move.b	d0, $2E(a5)
CODE_C2FD29:
	jmp	CODE_C2F8C6
CODE_C2FD2C:
	; LDA.b $17
	move.b	$17(a5), d0
	bmi	CODE_C2FD37
	jsr	CODE_C03C17			; JSL.l CODE_C03C17
	jmp	CODE_C2F8F6
CODE_C2FD37:
	jmp	CODE_C2FAEF
CODE_C2FD3A:
	; REP.b #$20
	tst.b	$19(a5)			; BIT.b $18
	bmi	CODE_C2FD46
	btst	#6, $14(a5)			; BIT.b $13
	bne	CODE_C2FD52
	bra	CODE_C2FD4A
CODE_C2FD46:
	btst	#6, $14(a5)			; BIT.b $13
	beq	CODE_C2FD52
CODE_C2FD4A:
	; LDA.b $18
	move.w	$18(a5), d0
	ror.w	#8, d0
	eori.w	#$FFFF, d0			; EOR.w #$FFFF
	addq.w	#1, d0			; INC
	; STA.b $18
	ror.w	#8, d0
	move.w	d0, $18(a5)
	ror.w	#8, d0
CODE_C2FD52:
	; SEP.b #$20
	rts			; RTS
CODE_C2FD55:
	; REP.b #$30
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
	btst	#6, $14(a5)			; BIT.b $13
	bne	CODE_C2FD68
	cmpi.w	#$FF80, d0			; CMP.w #$FF80
	bhs	CODE_C2FD6D
	bra	CODE_C2FD82
CODE_C2FD68:
	cmpi.w	#$0080, d0			; CMP.w #$0080
	bhs	CODE_C2FD82
CODE_C2FD6D:
	; LDA.w $0C08
	move.w	(W+$0C08).w, d0
	ror.w	#8, d0
	; SEC
	; SBC.b $08
	move.w	$08(a5), d3
	ror.w	#8, d3
	sub.w	d3, d0
	cmpi.w	#$FFC0, d0			; CMP.w #$FFC0
	bhs	CODE_C2FD7D
	cmpi.w	#$0040, d0			; CMP.w #$0040
	bhs	CODE_C2FD82
CODE_C2FD7D:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.b	#$01, d0			; LDA.b #$01
	rts			; RTS
CODE_C2FD82:
	; SEP.b #$30
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.b	#$00, d0			; LDA.b #$00
	rts			; RTS
CODE_C2FD87:
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; SEC
	; SBC.b $35
	move.b	$36(a5), d3
	lsl.w	#8, d3
	move.b	$35(a5), d3
	sub.w	d3, d0
	beq	CODE_C2FDA6
	bmi	CODE_C2FD9D
	btst	#6, $14(a5)			; BIT.b $13
	beq	CODE_C2FDA6
	; CMP.w DATA_80BBE8,x
	lea	DATA_80BBE8, a1
	move.b	1(a1,d1.w), d3
	lsl.w	#8, d3
	move.b	(a1,d1.w), d3
	cmp.w	d3, d0
	blo	CODE_C2FDA6
	bra	CODE_C2FDAB
CODE_C2FD9D:
	btst	#6, $14(a5)			; BIT.b $13
	bne	CODE_C2FDA6
	; CMP.w DATA_80BBE8+$02,x
	lea	DATA_80BBE8+2, a1
	move.b	1(a1,d1.w), d3
	lsl.w	#8, d3
	move.b	(a1,d1.w), d3
	cmp.w	d3, d0
	blo	CODE_C2FDAB
CODE_C2FDA6:
	; SEP.b #$20
	andi	#$EA, ccr		; REP #$03: C=0, Z=0
	andi	#$EA, ccr		; REP #$03: C=0, Z=0
	rts			; RTS
CODE_C2FDAB:
	ori	#$15, ccr		; SEP #$23: C=1, Z=1
	ori	#$15, ccr		; SEP #$23: C=1, Z=1
	rts			; RTS
CODE_C2FDAE:
	; REP.b #$20
	; LDA.b $05
	move.b	$06(a5), d0
	lsl.w	#8, d0
	move.b	$05(a5), d0
	; SEC
	; SBC.b $35
	move.b	$36(a5), d3
	lsl.w	#8, d3
	move.b	$35(a5), d3
	sub.w	d3, d0
	; SEP.b #$20
	bmi	CODE_C2FDBE
	move.b	#$40, d0			; LDA.b #$40
	; TRB.b $14
	move.b	d0, d5
	not.b	d5
	and.b	d5, $14(a5)
	rts			; RTS
CODE_C2FDBE:
	move.b	#$40, d0			; LDA.b #$40
	; TSB.b $14
	or.b	d0, $14(a5)
	rts			; RTS
CODE_C2FDC3:
	; REP.b #$20
	; LDA.b $08
	move.w	$08(a5), d0
	ror.w	#8, d0
	; SEC
	; SBC.w $1DC8
	move.w	(W+$1DC8).w, d3
	ror.w	#8, d3
	sub.w	d3, d0
	; CLC
	addi.w	#$0048, d0			; ADC.w #$0048
	cmpi.w	#$0190, d0			; CMP.w #$0190
	; SEP.b #$20
	rts			; RTS
