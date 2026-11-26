; ---------------------------------------------------------------------------
; unit192: Boss state machine routines in bank $C2 (CODE_C27E87..CODE_C280C8).
; D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C27E87 ------------------------------------------------------------
CODE_C27E87:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C27E8C_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C27E8C_68k:
	dc.l	CODE_C27E94
	dc.l	CODE_C27EA0
	dc.l	CODE_C27EE9
	dc.l	CODE_C27EF9

; -- CODE_C27E94 ------------------------------------------------------------
CODE_C27E94:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$08, d0
	move.b	d0, $33(a5)
	move.b	#$20, d0
	move.b	d0, $32(a5)
CODE_C27EA0:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C27EE5
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$40, d0
	move.b	d0, $32(a5)
	clr.b	$3B(a5)
	jsr	CODE_C10893			; returns X16 in d1.w, Z=0 if found
	bne	CODE_C27EE3
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$2C, d0
	move.b	d0, $000A(a0,d1.w)
	move.b	#$02, d0
	move.b	d0, $000B(a0,d1.w)
	move.w	#$002C, d0			; BIT $14 : REP #$21 : LDA #$002C
	btst	#6, $14(a5)			; BVS
	bne	CODE_C27ECF
	move.w	#$FFD4, d0
CODE_C27ECF:
	LDWB	$05(a5), $06(a5), d3		; ADC $05 (C=0 from REP #$21)
	add.w	d3, d0
	move.b	d0, $0005(a0,d1.w)		; STA.w $0005,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $0006(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0			; SEC : LDA $08
	subq.w	#8, d0				; SBC #$0008
	move.b	d0, $0008(a0,d1.w)		; STA.w $0008,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $0009(a0,d1.w)
	ror.w	#8, d0
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $000C(a0,d1.w)		; STA.w $000C,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $000D(a0,d1.w)
	ror.w	#8, d0
	STWB	d1, $3D(a5), $3E(a5)		; STX $3D (odd, X16)
CODE_C27EE3:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
CODE_C27EE5:
	jsr	CODE_C28563
	rts

; -- CODE_C27EE9 ------------------------------------------------------------
CODE_C27EE9:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C27EF5
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$40, d0
	move.b	d0, $32(a5)
CODE_C27EF5:
	jsr	CODE_C28563
	rts

; -- CODE_C27EF9 ------------------------------------------------------------
CODE_C27EF9:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C27F05
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	$3A(a5)
CODE_C27F05:
	rts

; -- CODE_C27F06 ------------------------------------------------------------
CODE_C27F06:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C27F0B_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C27F0B_68k:
	dc.l	CODE_C27F13
	dc.l	CODE_C27F21
	dc.l	CODE_C27F34
	dc.l	CODE_C27F49

; -- CODE_C27F13 ------------------------------------------------------------
CODE_C27F13:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$0A, d0
	jsr	CODE_C03C3C
	move.b	#$20, d0
	move.b	d0, $32(a5)
CODE_C27F21:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C27F33
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$0B, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $32(a5)
CODE_C27F33:
	rts

; -- CODE_C27F34 ------------------------------------------------------------
CODE_C27F34:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C27F48
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	d0, $3B(a5)
	move.b	#$36, d0
	jsr	CODE_C031DA
	move.b	#$40, d0
	move.b	d0, $32(a5)
CODE_C27F48:
	rts

; -- CODE_C27F49 ------------------------------------------------------------
CODE_C27F49:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C27F55
	move.b	#$0C, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	$35(a5)
CODE_C27F55:
	rts

; -- CODE_C27F56 ------------------------------------------------------------
CODE_C27F56:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C27F5C_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

DATA_C27F5C_68k:
	dc.l	CODE_C27F6C
	dc.l	CODE_C27F7C
	dc.l	CODE_C27FA2
	dc.l	CODE_C27FD8
	dc.l	CODE_C27FE5
	dc.l	CODE_C28008
	dc.l	CODE_C28017
	dc.l	CODE_C2804F

; -- CODE_C27F6C ------------------------------------------------------------
CODE_C27F6C:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	d0, $29(a5)
	move.b	#$07, d0
	jsr	CODE_C03C3C
	move.b	#$20, d0
	move.b	d0, $32(a5)
CODE_C27F7C:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C27FA1
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$0C, d0
	jsr	CODE_C03C3C
	move.w	#$07FF, d0			; REP #$20 : LDA #$07FF
	STW	d0, $1A(a5)			; STA $1A (even)
	clr.w	$18(a5)				; STZ $18
	move.b	#$40, d0			; SEP #$20 : LDA #$40
	move.b	d0, $1C(a5)
	move.b	#$20, d0
	move.b	d0, $32(a5)
CODE_C27F9D:
	move.b	#$04, d0
	move.b	d0, $33(a5)
CODE_C27FA1:
	rts

; -- CODE_C27FA2 ------------------------------------------------------------
CODE_C27FA2:
	LDW	$08(a5), d0			; REP #$21 : LDA $08
	addi.w	#$0020, d0			; ADC #$0020 (C=0 from REP #$21)
	LDW	(W+$1E00).w, d3			; CMP $1E00 : SEP #$20
	cmp.w	d3, d0
	bhs	CODE_C27FCA			; BCS
	move.b	#$06, d0
	move.b	d0, $03(a5)
	LDWB	$3D(a5), $3E(a5), d1		; REP #$30 : LDX $3D (odd)
	tst.w	d1
	bpl	CODE_C27FBF
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; LDA $0C05 (odd)
	bra	CODE_C27FC2

CODE_C27FBF:
	lea	(W).w, a0
	move.b	$0006(a0,d1.w), d0		; LDA.w $0005,x (16-bit LE)
	lsl.w	#8, d0
	move.b	$0005(a0,d1.w), d0
CODE_C27FC2:
	STWB	d0, $05(a5), $06(a5)		; STA $05 (odd)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$20, d0
	move.b	d0, $32(a5)
CODE_C27FCA:
	jsr	CODE_C102BD
	subq.b	#1, $33(a5)			; DEC $33
	bne	CODE_C27FD7
	jsr	CODE_C28623
	bra	CODE_C27F9D

CODE_C27FD7:
	rts

; -- CODE_C27FD8 ------------------------------------------------------------
CODE_C27FD8:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C27FE4
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	#$40, d0
	move.b	d0, $32(a5)
CODE_C27FE4:
	rts

; -- CODE_C27FE5 ------------------------------------------------------------
CODE_C27FE5:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C27FFC
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	move.w	#$F801, d0			; REP #$20 : LDA #$F801
	STW	d0, $1A(a5)			; STA $1A (even)
	clr.w	$18(a5)				; STZ $18
	move.b	#$10, d0			; SEP #$20 : LDA #$10
	move.b	d0, $32(a5)
CODE_C27FFC:
	subq.b	#1, $33(a5)			; DEC $33
	bne	CODE_C28007
	jsr	CODE_C28623
	move.b	#$10, d0
	move.b	d0, $33(a5)
CODE_C28007:
	rts

; -- CODE_C28008 ------------------------------------------------------------
CODE_C28008:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C28012
	move.b	#$0C, d0
	move.b	d0, $03(a5)
	clr.b	$25(a5)
CODE_C28012:
	jsr	CODE_C10270
	rts

; -- CODE_C28017 ------------------------------------------------------------
CODE_C28017:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C28046
	move.b	#$0E, d0
	move.b	d0, $03(a5)
	move.b	#$09, d0
	jsr	CODE_C03C3C
	clr.b	$29(a5)
	move.b	#$18, d0
	move.b	d0, $32(a5)
	tst.b	$3E(a5)				; BIT $3E : BMI
	bmi	CODE_C28046
	LDWB	$3D(a5), $3E(a5), d1		; REP #$10 : LDX $3D (odd)
	lea	(W).w, a0
	move.b	#$04, d0
	move.b	d0, $0001(a0,d1.w)		; STA.w $0001,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	#$C0, d0
	move.b	d0, $3E(a5)
	move.b	#$38, d0
	jsr	CODE_C031DA
CODE_C28046:
	jsr	CODE_C10270
	jsr	CODE_C10301
	rts

; -- CODE_C2804F ------------------------------------------------------------
CODE_C2804F:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C28063
	btst	#6, $3E(a5)			; BIT $3E : BVS
	bne	CODE_C2805D
	tst.b	$3E(a5)				; BPL
	bpl	CODE_C2805D
	move.b	#$14, d0
	bra	CODE_C2805F

CODE_C2805D:
	move.b	#$0E, d0
CODE_C2805F:
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C28063:
	rts

; -- CODE_C28064 ------------------------------------------------------------
CODE_C28064:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2806A_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

DATA_C2806A_68k:
	dc.l	CODE_C2806E
	dc.l	CODE_C280BE

; -- CODE_C2806E ------------------------------------------------------------
CODE_C2806E:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	d0, $32(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
CODE_C2807C:
	jsr	CODE_C10893			; returns X16 in d1.w, Z=0 if found
	bne	CODE_C280AD
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$2C, d0
	move.b	d0, $000A(a0,d1.w)
	move.b	#$04, d0
	move.b	d0, $000B(a0,d1.w)
	move.b	$32(a5), d0
	move.b	d0, $003D(a0,d1.w)
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, $0014(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05
	move.b	d0, $0005(a0,d1.w)		; STA.w $0005,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $0006(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0			; LDA $08
	move.b	d0, $0008(a0,d1.w)		; STA.w $0008,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $0009(a0,d1.w)
	ror.w	#8, d0
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $000C(a0,d1.w)		; STA.w $000C,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $000D(a0,d1.w)
	ror.w	#8, d0
CODE_C280AD:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	subq.b	#1, $32(a5)			; DEC $32
	bpl	CODE_C2807C
	move.b	#$18, d0
	move.b	d0, $3F(a5)
	clr.b	$38(a5)
	move.b	#$40, d0
	move.b	d0, $32(a5)
	rts

; -- CODE_C280BE ------------------------------------------------------------
CODE_C280BE:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C280C8
	move.b	#$10, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C280C8:
	rts
