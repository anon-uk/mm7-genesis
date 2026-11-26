; ---------------------------------------------------------------------------
; unit460: Bank $C1 object routines: CODE_C16639..CODE_C17F5C
;          (projectile/effect state handlers, two dispatchers).
; D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C16639: set speed from table (A8 X8 in, A16 out) -------------------
CODE_C16639:
	addq.b	#2, $01(a5)			; INC $01 : INC $01
	move.b	#$24, d0
	move.b	d0, $14(a5)
	move.b	$1C(a5), d3
	add.b	d3, d3				; ASL $1C
	move.b	d3, $1C(a5)
	move.b	$02(a5), d0
	add.b	d0, d0				; ASL
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	DATA_80A6FE, a0
	move.b	1(a0,d1.w), d0			; REP #$20 : LDA DATA_80A6FE,x
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, $18(a5)
	move.b	3(a0,d1.w), d0			; LDA DATA_80A6FE+$02,x
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0
	STW	d0, $1A(a5)
	rts

; -- CODE_C16655: Y speed -= ($1C & $FF), move (A16 X16) ---------------------
CODE_C16655:
	LDW	$1C(a5), d0			; REP #$30 : LDA $1C
	andi.w	#$00FF, d0
	neg.w	d0				; EOR #$FFFF : INC
	LDW	$1A(a5), d3
	add.w	d3, d0				; CLC : ADC $1A
	STW	d0, $1A(a5)
	jsr	CODE_C102CD
	rts

; -- CODE_C1666A -------------------------------------------------------------
CODE_C1666A:
	move.b	$16(a5), d0
	subq.b	#1, d0				; DEC A
	bne	CODE_C1667D
	tst.b	$17(a5)				; BIT $17 : BPL
	bpl	CODE_C1667D
	addq.l	#4, sp				; PLA : PLA (drop JSR return)
	move.w	(W+$0BFA).w, d3			; DEC.w $0BFA
	ror.w	#8, d3
	subq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, (W+$0BFA).w
	jsr	CODE_C108EF
	rts

CODE_C1667D:
	move.b	$0C(a5), d0
	bne	CODE_C166AA
	addq.b	#1, $0C(a5)			; INC $0C
	jsr	CODE_C10854			; returns X (16-bit slot address), Z = ok
	bne	CODE_C166AA
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $0000,x (8-bit)
	move.b	#$02, d0
	move.b	d0, $0B(a0,d1.w)		; STA $000B,x
	move.b	#$03, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	clr.b	$01(a0,d1.w)			; STZ $0001,x
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)		; STA $0014,x
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
CODE_C166AA:
	rts

; -- CODE_C166AB -------------------------------------------------------------
CODE_C166AB:
	move.b	#$1E, d0
	move.b	d0, $02(a5)
	addq.b	#2, $01(a5)			; INC $01 : INC $01
	move.w	#$0300, d0			; REP #$20
	STW	d0, $1A(a5)
	move.w	#$0100, d0
	btst	#6, $14(a5)			; BIT $13 (A16): V = bit 6 of $14
	bne	CODE_C166C5			; BVS
	neg.w	d0				; EOR #$FFFF : INC
CODE_C166C5:
	STW	d0, $18(a5)
	rts

CODE_C166C8:
	subq.b	#1, $02(a5)			; DEC $02
	bne	CODE_C16655
	addq.l	#4, sp				; PLA : PLA (drop JSR return)
	move.w	(W+$0BFA).w, d3			; DEC.w $0BFA
	ror.w	#8, d3
	subq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, (W+$0BFA).w
	jsr	CODE_C108EF
	rts

; -- CODE_C166D6 (X16) -------------------------------------------------------
CODE_C166D6:
	LDW	$1A(a5), d1			; REP #$10 : LDX $1A
	lea	(W).w, a0
	move.b	$01(a0,d1.w), d0		; LDA $0001,x
	cmpi.b	#$04, d0
	beq	CODE_C1671F
	move.b	$01(a5), d0
	bne	CODE_C16703
	subq.b	#1, $02(a5)			; DEC $02
	bne	CODE_C16702
	addq.b	#1, $01(a5)			; INC $01
	clr.b	$03(a5)
	move.b	#$20, d0
	move.b	d0, $15(a5)
	move.b	#$41, d0
	move.b	d0, $12(a5)
	move.b	#$02, d0
	move.b	d0, $0F(a5)
	LDWB	$0B(a5), $0C(a5), d1		; LDX $0B (X16, odd)
	lea	DATA_80A70E, a0
	move.b	(a0,d1.w), d0			; LDA DATA_80A70E,x
	jsr	CODE_C03C3C
CODE_C16702:
	rts

CODE_C16703:
	jsr	CODE_C10257
	move.b	$0B(a5), d0
	cmpi.b	#$04, d0
	bhs	CODE_C16711			; BCS
	jsr	CODE_C15C33
CODE_C16711:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc	CODE_C16726			; carry-return convention
CODE_C1671F:
	move.w	(W+$0BFA).w, d3			; DEC.w $0BFA
	ror.w	#8, d3
	subq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, (W+$0BFA).w
	jsr	CODE_C108EF
CODE_C16726:
	rts

; -- CODE_C167AC -------------------------------------------------------------
CODE_C167AC:
	move.b	$01(a5), d0
	bne	CODE_C167C2
	addq.b	#1, $01(a5)			; INC $01
	move.b	#$20, d0
	move.b	d0, $15(a5)
	move.b	#$3A, d0
	move.b	d0, $12(a5)
	move.b	#$16, d0
	jsr	CODE_C03C3C
	clr.b	$02(a5)
CODE_C167C2:
	jsr	CODE_C03C9E
	move.b	$02(a5), d0
	add.b	d0, d0				; ASL
	move.b	d0, $0F(a5)
	addq.b	#1, $02(a5)			; INC $02
	move.b	$02(a5), d0
	cmpi.b	#$04, d0
	bne	CODE_C167D7
	jsr	CODE_C108EF
CODE_C167D7:
	rts

; -- CODE_C16855 -------------------------------------------------------------
CODE_C16855:
	jsr	CODE_C3944C
	rts

; -- CODE_C1685A -------------------------------------------------------------
CODE_C1685A:
	move.b	$01(a5), d0
	bne	CODE_C1687F
	move.w	(W+$0BFA).w, d3			; INC.w $0BFA
	ror.w	#8, d3
	addq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, (W+$0BFA).w
	move.b	#$5C, d0
	move.b	d0, $12(a5)
	move.b	#$20, d0
	move.b	d0, $15(a5)
	move.b	(W+$0C14).w, d0
	andi.b	#$F0, d0
	ori.b	#$04, d0
	move.b	d0, $14(a5)
	move.b	#$02, d0
	move.b	d0, $0F(a5)
	move.b	d0, $01(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	rts

CODE_C1687F:
	move.b	$17(a5), d0
	bpl	CODE_C16890
	move.b	$16(a5), d0
	subq.b	#1, d0				; DEC A
	bne	CODE_C16890
	move.w	(W+$0BFA).w, d3			; DEC.w $0BFA
	ror.w	#8, d3
	subq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, (W+$0BFA).w
	jsr	CODE_C108EF
	rts

CODE_C16890:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

; -- CODE_C169F0 / CODE_C169F6 -----------------------------------------------
CODE_C169F0:
	jsr	CODE_C102A9
	jmp	CODE_C169E2

CODE_C169F6:
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	LDW	$02(a5), d1			; REP #$30 : LDX $02
	lea	(W).w, a0
	move.b	6(a0,d1.w), d0			; LDA $0005,x
	lsl.w	#8, d0
	move.b	5(a0,d1.w), d0
	STWB	d0, $05(a5), $06(a5)		; STA $05
	move.b	9(a0,d1.w), d0			; LDA $0008,x
	lsl.w	#8, d0
	move.b	8(a0,d1.w), d0
	STW	d0, $08(a5)			; STA $08
	jsr	CODE_C03C9E
	rts

; -- CODE_C16A0D -------------------------------------------------------------
CODE_C16A0D:
	move.b	$01(a5), d0
	bne	CODE_C16A28
	move.w	(W+$0BFA).w, d3			; INC.w $0BFA
	ror.w	#8, d3
	addq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, (W+$0BFA).w
	addq.b	#1, $01(a5)			; INC $01
	move.b	#$28, d0
	move.b	d0, $15(a5)
	move.b	#$00, d0
	move.b	d0, $0F(a5)
	move.b	#$64, d0
	move.b	d0, $12(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
CODE_C16A28:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	move.b	$17(a5), d0
	bpl	CODE_C16A3B
	move.w	(W+$0BFA).w, d3			; DEC.w $0BFA
	ror.w	#8, d3
	subq.w	#1, d3
	ror.w	#8, d3
	move.w	d3, (W+$0BFA).w
	jsr	CODE_C108EF
CODE_C16A3B:
	rts

; -- CODE_C16E63: hitbox segment corners (A16 X16, X8 not restored here) ------
CODE_C16E63:
	LDW	$36(a5), d2			; LDY $36
	lea	(W).w, a0
	LDW	(W+$0008).w, d0
	LDW	(W+$0004).w, d3
	add.w	d3, d0				; CLC : ADC $0004
	move.b	d0, $05(a0,d2.w)		; STA $0005,y
	ror.w	#8, d0
	move.b	d0, $06(a0,d2.w)
	ror.w	#8, d0
	LDW	(W+$000E).w, d0
	LDW	(W+$0006).w, d3
	sub.w	d3, d0				; SEC : SBC $0006
	move.b	d0, $08(a0,d2.w)		; STA $0008,y
	ror.w	#8, d0
	move.b	d0, $09(a0,d2.w)
	ror.w	#8, d0
	LDW	$38(a5), d2			; LDY $38
	LDW	(W+$000A).w, d0
	LDW	(W+$0004).w, d3
	sub.w	d3, d0				; SEC : SBC $0004
	move.b	d0, $05(a0,d2.w)		; STA $0005,y
	ror.w	#8, d0
	move.b	d0, $06(a0,d2.w)
	ror.w	#8, d0
	LDW	(W+$000C).w, d0
	LDW	(W+$0006).w, d3
	add.w	d3, d0				; CLC : ADC $0006
	move.b	d0, $08(a0,d2.w)		; STA $0008,y
	ror.w	#8, d0
	move.b	d0, $09(a0,d2.w)
	ror.w	#8, d0
	rts

; -- CODE_C16EEB: dispatch on $0B (10 entries) -------------------------------
CODE_C16EEB:
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C16EF0_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C16EF0_68k:
	dc.l	CODE_C16F04
	dc.l	CODE_C170E0
	dc.l	CODE_C17130
	dc.l	CODE_C171B3
	dc.l	CODE_C1723D
	dc.l	CODE_C17881
	dc.l	CODE_C17938
	dc.l	CODE_C179CF
	dc.l	CODE_C17B15
	dc.l	CODE_C17C29

; -- CODE_C17CB3: dispatch on $0B (7 entries) --------------------------------
CODE_C17CB3:
	moveq	#0, d1
	move.b	$0B(a5), d1			; LDX $0B
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C17CB8_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C17CB8_68k:
	dc.l	CODE_C17CC6
	dc.l	CODE_C17CC6
	dc.l	CODE_C17CC6
	dc.l	CODE_C17CC6
	dc.l	CODE_C17D3E
	dc.l	CODE_C17E44
	dc.l	CODE_C17E44

; -- CODE_C17F46 / CODE_C17F4A / CODE_C17F5C ---------------------------------
CODE_C17F46:
	jsr	CODE_C17F4A
	rts

CODE_C17F4A:
	move.w	#$F801, d0			; REP #$20 : LDA #$F801
	LDW	$1A(a5), d3
	cmp.w	d3, d0				; CMP $1A : BMI
	bmi	CODE_C17F59
	STW	d0, $1A(a5)
	clr.b	$1C(a5)				; SEP #$20 : STZ $1C
CODE_C17F59:
	rts

CODE_C17F5C:
	jsr	CODE_C16727
	rts
