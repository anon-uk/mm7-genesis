; ---------------------------------------------------------------------------
; unit843: Bank $D8 state tables D8DD76 / D8DDAF / D8DE78 with their targets
;          (CODE_D8DD7F..CODE_D8DFCB) and the spawn helpers D8DFE4, D8E02A,
;          D8E055 they call.
; D = object slot (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_D8DD76:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8DD7B_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_D8DD7B,x)

DATA_D8DD7B_68k:
	dc.l	CODE_D8DD7F
	dc.l	CODE_D8DD9E

CODE_D8DD7F:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	move.b	#$27, d0
	jsr	CODE_C031DA
	move.b	#$03, d0
	move.b	d0, $32(a5)
CODE_D8DD93:
	jsr	CODE_D8E02A
	subq.b	#1, $32(a5)
	bpl	CODE_D8DD93
	move.b	#$20, d0
	move.b	d0, $32(a5)
CODE_D8DD9E:
	subq.b	#1, $32(a5)
	bne	CODE_D8DDAE
	move.b	#$04, d0
	moveq	#0, d1
	move.b	$38(a5), d1			; LDX $38 : BEQ
	beq	CODE_D8DDAA
	move.b	#$0A, d0
CODE_D8DDAA:
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_D8DDAE:
	rts

; ---------------------------------------------------------------------------
CODE_D8DDAF:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8DDB4_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_D8DDB4,x)

DATA_D8DDB4_68k:
	dc.l	CODE_D8DDC4
	dc.l	CODE_D8DDD6
	dc.l	CODE_D8DDF6
	dc.l	CODE_D8DE09
	dc.l	CODE_D8DE1B
	dc.l	CODE_D8DE2E
	dc.l	CODE_D8DE4C
	dc.l	CODE_D8DE64

CODE_D8DDC4:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$01, d0
	move.b	d0, $35(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
	move.b	#$20, d0
	move.b	d0, $32(a5)
CODE_D8DDD6:
	subq.b	#1, $32(a5)
	bne	CODE_D8DDF5
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$35, d0
	jsr	CODE_C031DA
	move.b	#$01, d0
	move.b	d0, $32(a5)
CODE_D8DDE8:
	move.b	#$02, d0
	jsr	CODE_D8E055
	subq.b	#1, $32(a5)
	bpl	CODE_D8DDE8
	move.b	#$0D, d0
	move.b	d0, $32(a5)
CODE_D8DDF5:
	rts

CODE_D8DDF6:
	subq.b	#1, $32(a5)
	bne	CODE_D8DE08
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$01, d0
	move.b	d0, $32(a5)
CODE_D8DE08:
	rts

CODE_D8DE09:
	subq.b	#1, $32(a5)
	bne	CODE_D8DE1A
CODE_D8DE0D:
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	#$00, d0
	jsr	CODE_D8DFE4
	move.b	#$0A, d0
	move.b	d0, $32(a5)
CODE_D8DE1A:
	rts

CODE_D8DE1B:
	subq.b	#1, $32(a5)
	bne	CODE_D8DE2D
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	move.b	#$05, d0
	jsr	CODE_C03C3C
	move.b	#$20, d0
	move.b	d0, $32(a5)
CODE_D8DE2D:
	rts

CODE_D8DE2E:
	subq.b	#1, $32(a5)
	bne	CODE_D8DE4B
	move.b	#$0C, d0
	move.b	d0, $03(a5)
	move.b	#$06, d0
	jsr	CODE_C03C3C
	move.b	#$09, d0
	move.b	d0, $32(a5)
	move.b	#$3A, d0
	jsr	CODE_C031DA
	move.b	#$01, d0
	jsr	CODE_D8DFE4
CODE_D8DE4B:
	rts

CODE_D8DE4C:
	subq.b	#1, $32(a5)
	bne	CODE_D8DE63
	move.b	#$0E, d0
	move.b	d0, $03(a5)
	move.b	#$20, d0
	move.b	d0, $32(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	move.b	#$04, d0
	jsr	CODE_D8E055
CODE_D8DE63:
	rts

CODE_D8DE64:
	subq.b	#1, $32(a5)
	bne	CODE_D8DE6E
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_D8DE6E:
	rts

; ---------------------------------------------------------------------------
CODE_D8DE78:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8DE7D_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_D8DE7D,x)

DATA_D8DE7D_68k:
	dc.l	CODE_D8DE83
	dc.l	CODE_D8DEBE
	dc.l	CODE_D8DF86

CODE_D8DE83:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$08, d0
	jsr	CODE_C03C3C
	LDW	(W+$1DFC).w, d0			; REP #$21 : LDA $1DFC (C=0)
	addi.w	#$0060, d0			; ADC #$0060
	STW	d0, (W+$0C50).w
	move.b	#$60, d0			; SEP #$20
	jsr	CODE_C30E73
	move.b	#$0C, d0
	move.b	d0, $32(a5)
	move.b	#$60, d0
	move.b	d0, $33(a5)
	clr.b	(W+$00BC).w
	move.b	#$3F, d0
	move.b	d0, (W+$00BD).w
	clr.b	(W+$00BE).w
	clr.b	(W+$00BF).w
	clr.b	(W+$00C0).w
	clr.b	(W+$0BE8).w
	clr.b	$1D(a5)
CODE_D8DEBE:
	move.b	(W+$0BE8).w, d0
	beq	CODE_D8DEEF
	move.b	(W+$0C63).w, d0
	andi.b	#$40, d0
	beq	CODE_D8DEEF
	move.b	#$B4, d0
	jsr	CODE_C30EB0
	subq.b	#1, $33(a5)
	beq	CODE_D8DED7
	jmp	CODE_D8DF70
CODE_D8DED7:
	move.b	#$04, d0
	move.b	d0, $03(a5)
	clr.b	$33(a5)
	move.b	#$08, d0
	move.b	d0, $32(a5)
	move.b	$14(a5), d0
	andi.b	#$0E, d0
	move.b	d0, (W+$0000).w
	jsr	CODE_C2108C
	jmp	CODE_D8DF87

CODE_D8DEEF:
	LDW	(W+$1DFC).w, d0			; REP #$21 : LDA $1DFC (C=0)
	addi.w	#$00D4, d0			; ADC #$00D4
	LDWB	$05(a5), $06(a5), d3
	sub.w	d3, d0				; SEC : SBC $05
	cmpi.w	#$0008, d0
	bhs	CODE_D8DF17			; BCS
	LDW	(W+$1E00).w, d0			; CLC : LDA $1E00 : ADC #$0048
	addi.w	#$0048, d0
	LDW	$08(a5), d3
	sub.w	d3, d0				; SEC : SBC $08
	cmpi.w	#$0010, d0
	bhs	CODE_D8DF17			; BCS
	move.b	#$01, d0			; SEP #$20
	move.b	d0, (W+$0BE8).w
	bra	CODE_D8DF51

CODE_D8DF17:
	LDW	(W+$1DFC).w, d0			; REP #$21 : LDA $1DFC (C=0)
	addi.w	#$00D0, d0			; ADC #$00D0
	STW	d0, (W+$0004).w
	LDW	(W+$1E00).w, d0			; CLC : LDA $1E00 : ADC #$0040
	addi.w	#$0040, d0
	STW	d0, (W+$0006).w
	LDWB	$05(a5), $06(a5), d0		; LDA $05 : STA.w $0000
	STW	d0, (W+$0000).w
	LDW	$08(a5), d0			; LDA $08 : STA.w $0002
	STW	d0, (W+$0002).w
	jsr	CODE_C30020			; SEP #$20
	add.b	d0, d0				; ASL
	add.b	d0, d0				; ASL
	moveq	#0, d1				; TAX
	move.b	d0, d1
	lea	DATA_80E813, a0			; REP #$20 : LDA.w DATA_80E813,x (LE)
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, $18(a5)
	move.b	3(a0,d1.w), d0			; LDA.w DATA_80E813+2,x
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0
	STW	d0, $1A(a5)
	jsr	CODE_C102CD			; SEP #$20
CODE_D8DF51:
	subq.b	#1, $32(a5)
	bne	CODE_D8DF70
	move.w	#$003F, d0			; REP #$20
	STW	d0, (W+$000C).w
	move.w	#$003F, d0
	STW	d0, (W+$000E).w
	jsr	CODE_C10148			; SEP #$20
	jsr	CODE_D8E086
	move.b	#$0C, d0
	move.b	d0, $32(a5)
CODE_D8DF70:
	move.b	(W+$00D2).w, d0
	andi.b	#$04, d0
	beq	CODE_D8DF7B
	addq.b	#1, $08(a5)
	bra	CODE_D8DF7D
CODE_D8DF7B:
	subq.b	#1, $08(a5)
CODE_D8DF7D:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_D8DF86:
	rts

CODE_D8DF87:
	jsr	CODE_C10893			; slot in d1 (X16), Z flag
	bne	CODE_D8DFB1
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)			; STA.w $0000,x
	move.b	#$5B, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$08, d0
	move.b	d0, $0B(a0,d1.w)
	LDW	(W+$1DFC).w, d0			; REP #$21 : LDA $1DFC (C=0)
	addi.w	#$00D0, d0			; ADC #$00D0
	move.b	d0, $05(a0,d1.w)		; STA.w $0005,x (odd)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	(W+$1E00).w, d0			; CLC : LDA $1E00 : ADC #$0040
	addi.w	#$0040, d0
	STW	d0, $08(a0,d1.w)
CODE_D8DFB1:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C10893
	bne	CODE_D8DFC8
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$5B, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$0A, d0
	move.b	d0, $0B(a0,d1.w)
CODE_D8DFC8:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_D8DFCB:
	move.b	#$01, d0
	move.b	d0, $36(a5)
	move.b	#$01, d0
	move.b	d0, $35(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	jmp	CODE_D8DE0D

CODE_D8DFE4:
	move.b	d0, (W+$0000).w			; STA.w $0000
	add.b	d0, d0				; ASL
	moveq	#0, d1				; TAX
	move.b	d0, d1
	lea	DATA_80C19A, a0			; REP #$21 : LDA.w DATA_80C19A,x (LE)
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; ADC $05 (C=0)
	STW	d0, (W+$0002).w
	lea	DATA_80C19E, a0			; CLC : LDA.w DATA_80C19E,x
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	LDW	$08(a5), d3
	add.w	d3, d0				; ADC $08
	STW	d0, (W+$0004).w
	jsr	CODE_C1083B			; SEP #$20 : slot in d1, Z flag
	bne	CODE_D8E027
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$36, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$00, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	(W+$0000).w, d0
	move.b	d0, $1F(a0,d1.w)
	LDW	(W+$0002).w, d0			; REP #$20
	move.b	d0, $05(a0,d1.w)		; STA.w $0005,x (odd)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	(W+$0004).w, d0
	STW	d0, $08(a0,d1.w)
CODE_D8E027:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_D8E02A:
	jsr	CODE_C10893			; slot in d1 (X16), Z flag
	bne	CODE_D8E04E
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$5B, d0
	move.b	d0, $0A(a0,d1.w)
	clr.b	$0B(a0,d1.w)
	move.b	$32(a5), d0
	move.b	d0, $34(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05 : STA.w $0005,x
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	STW	d0, $08(a0,d1.w)
CODE_D8E04E:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_D8E055:
	move.b	d0, (W+$0000).w			; STA.w $0000
	jsr	CODE_C10893			; slot in d1 (X16), Z flag
	bne	CODE_D8E07F
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$5B, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	(W+$0000).w, d0
	move.b	d0, $0B(a0,d1.w)
	move.b	$32(a5), d0
	move.b	d0, $34(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20
	move.b	d0, $05(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	STW	d0, $08(a0,d1.w)
CODE_D8E07F:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts
