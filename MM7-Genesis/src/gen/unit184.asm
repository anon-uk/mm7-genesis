; ---------------------------------------------------------------------------
; unit184: Enemy sub-objects, collision check, screen bounds check, and
; turret/mini-boss handler (CODE_C228A0..CODE_C23F47).
; D = object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C228A0: continuation of CODE_C22864 (A16 X8) ----------------------
CODE_C228A0:
	andi.w	#$001F, d0
	lsl.w	#2, d0				; ASL : ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX (X8)
	lea	(DATA_80E893).l, a0
	move.b	1(a0,d1.w), d0			; LDA.l DATA_80E893,x (16-bit LE)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, $18(a5)
	move.b	3(a0,d1.w), d0			; LDA.l DATA_80E893+2,x (16-bit LE)
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0
	STW	d0, $1A(a5)
CODE_C228B2:
	; PLP
	rts

; -- CODE_C228B4: spawn 3 linked sub-objects of type $08 --------------------
; Returns C=0 on success, C=1 on failure.
CODE_C228B4:
	; PHP : REP #$30 (A16 X16)
	jsr	CODE_C1083B			; returns X16, Z=1 on success
	bne.w	CODE_C22919
	; REP #$20 (A16 X16)
	lea	(W).w, a0
	move.w	a5, d0				; PHD : PLA (D = a5 - W)
	subi.w	#$8000, d0
	STW	d0, $34(a5)
	move.b	d0, $1C(a0,d1.w)		; STA $001C,x
	ror.w	#8, d0
	move.b	d0, $1D(a0,d1.w)
	ror.w	#8, d0
	move.w	#$0002, d0
	move.b	d0, $1E(a0,d1.w)		; STA $001E,x
	ror.w	#8, d0
	move.b	d0, $1F(a0,d1.w)
	ror.w	#8, d0
	move.w	#$0001, d0
	move.b	d0, (a0,d1.w)			; STA $0000,x
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	#$0008, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	ror.w	#8, d0
	move.b	d0, $0B(a0,d1.w)
	ror.w	#8, d0
	jsr	CODE_C1083B
	bne.w	CODE_C22919
	; REP #$20
	lea	(W).w, a0
	LDW	$34(a5), d0
	move.b	d0, $1C(a0,d1.w)		; STA $001C,x
	ror.w	#8, d0
	move.b	d0, $1D(a0,d1.w)
	ror.w	#8, d0
	move.w	#$0001, d0
	move.b	d0, $1E(a0,d1.w)		; STA $001E,x
	ror.w	#8, d0
	move.b	d0, $1F(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, (a0,d1.w)			; STA $0000,x
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	#$0008, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	ror.w	#8, d0
	move.b	d0, $0B(a0,d1.w)
	ror.w	#8, d0
	jsr	CODE_C1083B
	bne.s	CODE_C22919
	; REP #$20
	lea	(W).w, a0
	LDW	$34(a5), d0
	move.b	d0, $1C(a0,d1.w)		; STA $001C,x
	ror.w	#8, d0
	move.b	d0, $1D(a0,d1.w)
	ror.w	#8, d0
	move.w	#$0004, d0
	move.b	d0, $1E(a0,d1.w)		; STA $001E,x
	ror.w	#8, d0
	move.b	d0, $1F(a0,d1.w)
	ror.w	#8, d0
	move.w	#$0001, d0
	move.b	d0, (a0,d1.w)			; STA $0000,x
	ror.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	ror.w	#8, d0
	move.w	#$0008, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	ror.w	#8, d0
	move.b	d0, $0B(a0,d1.w)
	ror.w	#8, d0
	andi.w	#$00FF, d1			; PLP (restores X8)
	andi.w	#$00FF, d2
	andi	#$EE, ccr			; CLC
	rts

CODE_C22919:
	andi.w	#$00FF, d1			; PLP (restores X8)
	andi.w	#$00FF, d2
	ori	#$11, ccr			; SEC
	rts

; -- CODE_C22967: enemy state 1 dispatch ------------------------------------
CODE_C22967:
	; PHP
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2296F_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_C2296F,x)
	; PLP
	rts

DATA_C2296F_68k:
	dc.l	CODE_C22986
	dc.l	CODE_C22A11
	dc.l	CODE_C22A31
	dc.l	CODE_C22A36
	dc.l	CODE_C22979

; -- CODE_C22986: enemy patrol/oscillate update -----------------------------
CODE_C22986:
	move.b	$33(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	jsr	CODE_C10257
	jsr	CODE_C10270
CODE_C22992:
	; REP #$20 (A16 X8)
	LDW	(W+$0BE2).w, d0
	LDW	$08(a5), d3
	cmp.w	d3, d0				; CMP $08 : BMI
	bmi.s	CODE_C229A5
	STW	d0, $08(a5)
	; SEP #$20
	move.b	#$08, d0
	move.b	d0, $02(a5)
	bra.s	CODE_C229C5

CODE_C229A5:
	; SEP #$20
	subq.b	#1, $3A(a5)			; DEC $3A
	bne.s	CODE_C229C5
	move.b	#$20, d0
	move.b	d0, $3A(a5)
	; REP #$20
	LDW	$36(a5), d0
	neg.w	d0				; EOR #$FFFF : INC
	STW	d0, $18(a5)
	STW	d0, $36(a5)
	LDW	$38(a5), d0
	neg.w	d0				; EOR #$FFFF : INC
	STW	d0, $1A(a5)
	STW	d0, $38(a5)
CODE_C229C5:
	jsr	CODE_C03C17
	; SEP #$20
	bsr.w	CODE_C22A60
	bcs.s	CODE_C229DA
	jsr	CODE_C30450
	beq.s	CODE_C229E6
	bcs.s	CODE_C229E6
	bpl.s	CODE_C229E2
CODE_C229DA:
	jsr	CODE_C2291C
	move.b	#$FF, d0
	move.b	d0, $32(a5)
	rts

CODE_C229E2:
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
CODE_C229E6:
	jsr	CODE_C3054F
	beq.s	CODE_C229FE
	move.b	#$01, d0
	move.b	d0, $32(a5)
	move.b	#$10, d0
	move.b	d0, $3A(a5)
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
CODE_C229FE:
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc.s	CODE_C22A10
	move.b	#$FF, d0
	move.b	d0, $32(a5)
	move.b	#$04, d0
	move.b	d0, $01(a5)
CODE_C22A10:
	rts

CODE_C22A54:
	addq.b	#2, $01(a5)			; INC $01 : INC $01
	clr.b	$02(a5)
	rts

CODE_C22A5B:
	jsr	CODE_C108DE
	rts

; -- CODE_C22A60: check collision against type-$0F objects in $7F:8000 ------
; Returns C=1 on hit, C=0 otherwise.
CODE_C22A60:
	; PHP : REP #$30 (A16 X16)
	move.w	#$000F, d0
	jsr	CODE_C1005F
	move.w	d1, d0				; TXA
	beq.s	CODE_C22A96
	lsr.w	#1, d0				; LSR
	STW	d0, (W+$0004).w
	moveq	#0, d1				; LDX #$0000
CODE_C22A74:
	lea	(SRAM7F+$8000).l, a0
	move.b	1(a0,d1.w), d0			; LDA.l $7F8000,x (16-bit LE)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	move.w	d0, d2				; TAY
	lea	(W).w, a0
	moveq	#0, d0
	move.b	$02(a0,d2.w), d0		; LDA $0002,y : AND #$00FF
	beq.s	CODE_C22A8F			; CMP #$0000 : BEQ
	move.w	d1, -(sp)			; PHX (X16)
	move.w	d2, d1				; TYX
	jsr	CODE_C30371
	move	sr, d7				; preserve carry across PLX
	move.w	(sp)+, d1			; PLX
	move	d7, ccr
	bcs.s	CODE_C22A99
CODE_C22A8F:
	addq.w	#2, d1				; INX : INX
	LDW	(W+$0004).w, d3			; DEC $0004 (A16)
	subq.w	#1, d3
	STW	d3, (W+$0004).w
	bne.s	CODE_C22A74
CODE_C22A96:
	andi.w	#$00FF, d1			; PLP (restores X8)
	andi.w	#$00FF, d2
	andi	#$EE, ccr			; CLC
	rts

CODE_C22A99:
	andi.w	#$00FF, d1			; PLP (restores X8)
	andi.w	#$00FF, d2
	ori	#$11, ccr			; SEC
	rts

; -- CODE_C22D68: attached/linked object handler ----------------------------
CODE_C22D68:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C22D86_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_C22D86,x)
	jsr	CODE_C03C17
	; REP #$30 (A16 X16)
	LDW	$32(a5), d1			; LDX $32
	beq.s	CODE_C22D81
	lea	(W).w, a0
	move.b	$06(a0,d1.w), d0		; LDA $0005,x
	lsl.w	#8, d0
	move.b	$05(a0,d1.w), d0
	STWB	d0, $05(a5), $06(a5)
	move.b	$09(a0,d1.w), d0		; LDA $0008,x
	lsl.w	#8, d0
	move.b	$08(a0,d1.w), d0
	STW	d0, $08(a5)
CODE_C22D81:
	jsr	CODE_C03C9E
	rts

DATA_C22D86_68k:
	dc.l	CODE_C22D8E
	dc.l	CODE_C22DB6
	dc.l	CODE_C22E0E
	dc.l	CODE_C22E62

CODE_C22D8E:
	jsr	CODE_C3024A
	move.b	#$02, d0
	move.b	d0, $01(a5)
	clr.b	$0F(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	(W+$0BE9).w, d0
	cmpi.b	#$01, d0
	bne.s	CODE_C22DAC
	move.b	$14(a5), d0
	addq.b	#2, d0				; CLC : ADC #$02
	move.b	d0, $14(a5)
CODE_C22DAC:
	; REP #$30 (A16 X16)
	clr.w	$34(a5)				; STZ $34 (A16)
	move.w	#$AABD, d0			; LDA #DATA_80AABD (low 16)
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	rts

CODE_C22DB6:
	move.b	#$7F, d0
	move.b	d0, $2E(a5)
	move.b	(W+$0BC7).w, d0
	beq.s	CODE_C22E0D
	cmpi.b	#$03, d0			; CMP #$03 : BCS
	bhs.s	CODE_C22E0D
	jsr	CODE_C30450
	beq.s	CODE_C22E0D
	move.b	(W+$0BC7).w, d0
	moveq	#0, d1
	move.b	d0, d1				; TAX
	addq.b	#1, d0				; INC
	add.b	d0, d0				; ASL
	move.b	d0, $01(a5)
	lea	(DATA_80AAC0).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	; REP #$10 (A8 X16)
	move.b	(W+$0BC7).w, d0
	cmpi.b	#$02, d0
	bne.s	CODE_C22DF4
	move.b	(W+$0BE9).w, d0
	cmpi.b	#$01, d0
	beq.s	CODE_C22DEF
	move.b	$14(a5), d0
	addq.b	#2, d0				; CLC : ADC #$02
	move.b	d0, $14(a5)
CODE_C22DEF:
	move.w	#$012C, d1			; LDX #$012C
	bra.s	CODE_C22E0B

CODE_C22DF4:
	move.b	#$6A, d0
	jsr	CODE_C031DA
	move.b	(W+$0BE9).w, d0
	cmpi.b	#$01, d0
	bne.s	CODE_C22E08
	move.b	$14(a5), d0
	subq.b	#2, d0				; SEC : SBC #$02
	move.b	d0, $14(a5)
CODE_C22E08:
	move.w	#$00B4, d1			; LDX #$00B4
CODE_C22E0B:
	STW	d1, $34(a5)			; STX $34 (X16)
CODE_C22E0D:
	rts

; -- CODE_C23033: screen-relative bounding box check (table DATA_80AB01,x) --
; Returns C=1 if outside box, C=0 if inside.
CODE_C23033:
	; REP #$21 (A16 X8, CLC)
	lea	(DATA_80AB01).l, a0
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0
	move.b	1(a0,d1.w), d3			; DATA_80AB01,x (16-bit LE)
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	add.w	d3, d0				; ADC DATA_80AB01,x
	LDWB	$05(a5), $06(a5), d3
	sub.w	d3, d0				; SEC : SBC $05
	move.b	3(a0,d1.w), d3			; DATA_80AB01+2,x (16-bit LE)
	lsl.w	#8, d3
	move.b	2(a0,d1.w), d3
	cmp.w	d3, d0				; CMP DATA_80AB01+2,x : BCS
	bhs.s	CODE_C2304F_sec
	LDW	(W+$1DC8).w, d0
	move.b	5(a0,d1.w), d3			; DATA_80AB01+4,x (16-bit LE)
	lsl.w	#8, d3
	move.b	4(a0,d1.w), d3
	add.w	d3, d0				; ADC DATA_80AB01+4,x (C=0)
	LDW	$08(a5), d3
	sub.w	d3, d0				; SEC : SBC $08
	move.b	7(a0,d1.w), d3			; DATA_80AB01+6,x (16-bit LE)
	lsl.w	#8, d3
	move.b	6(a0,d1.w), d3
	cmp.w	d3, d0				; CMP DATA_80AB01+6,x
	bhs.s	CODE_C2304F_sec
	; SEP #$20
	andi	#$EE, ccr			; return C=0
	rts

CODE_C2304F_sec:
	; SEP #$20
	ori	#$11, ccr			; return C=1
CODE_C2304F:
	rts

; -- CODE_C23F14: sub-enemy variant 2 handler -------------------------------
CODE_C23F14:
	; REP #$10 (A8 X16)
	LDW	$34(a5), d1			; LDX $34
	beq.s	CODE_C23F24
	lea	(W).w, a0
	move.b	$33(a0,d1.w), d0		; LDA $0033,x
	beq.s	CODE_C23F24
	moveq	#0, d1				; LDX #$0000
	STW	d1, $34(a5)
CODE_C23F24:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	$32(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C24066_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_C24066,x)
	jsr	CODE_C30450
	jsr	CODE_C15DB5
	bvc.s	CODE_C23F14_nov
	jmp	CODE_C23F5A			; BVS CODE_C23F5A (unit185)
CODE_C23F14_nov:
	bne.s	CODE_C23F14_nz
	jmp	CODE_C23F4C			; BEQ CODE_C23F4C (unit185)
CODE_C23F14_nz:
	bmi.s	CODE_C23F14_mi
	jmp	CODE_C23F48			; BPL CODE_C23F48 (unit185)
CODE_C23F14_mi:
	jsr	CODE_C24473
	jsr	CODE_C24431
	jsr	CODE_C108EF
	rts

DATA_C24066_68k:
	dc.l	CODE_C243DE
	dc.l	CODE_C24411
	dc.l	CODE_C2442D
