; ---------------------------------------------------------------------------
; unit174: Effect/debris objects, Noise Crush / Junk Shield sub-objects,
; and multi-segment boss/enemy init (CODE_C16566..CODE_C16A84).
; DB = $80 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C16566: Effect object velocity init from DATA_80A6DC --------------
; D = ????, DB = $80, A8 X8.
CODE_C16566:
	lsl.b	#2, d0				; ASL : ASL
	add.b	$0B(a5), d0			; CLC : ADC $0B
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80A6DC).l, a0
	move.b	1(a0,d1.w), $18(a5)
	move.b	2(a0,d1.w), $19(a5)
	move.b	3(a0,d1.w), $1A(a5)
	move.b	4(a0,d1.w), $1B(a5)
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
CODE_C16587:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	; REP #$20
	moveq	#0, d0
	move.b	$1C(a5), d0			; LDA $1C : AND #$00FF
	neg.w	d0				; EOR #$FFFF : INC
	LDWB	$1A(a5), $1B(a5), d3
	add.w	d3, d0				; CLC : ADC $1A
	STWB	d0, $1A(a5), $1B(a5)
	; SEP #$20
	jsr	CODE_C10270
	move.b	$0B(a5), d0
	bne	CODE_C165BA
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne	CODE_C165B9
	btst	#7, $17(a5)			; BIT $17 : BPL
	beq	CODE_C165B9
CODE_C165B2:
	subq.b	#1, (W+$0BFA).w
	jsr	CODE_C108EF
CODE_C165B9:
	rts

CODE_C165BA:
	jsr	CODE_C10257
	move.b	$0E(a5), d0
	beq	CODE_C165B2
	rts

; -- CODE_C167D8: Trailing effect object ------------------------------------
; D = $15C0 (a5), DB = $80, A8 X8.
CODE_C167D8:
	move.b	$01(a5), d0
	bne	CODE_C167FC
	move.b	#$20, $15(a5)
	move.b	(W+$0C14).w, d0
	andi.b	#$F0, d0
	ori.b	#$04, d0
	move.b	d0, $14(a5)
	move.b	#$02, d0
	move.b	d0, $0F(a5)
	move.b	d0, $01(a5)
	move.b	#$42, $12(a5)
	move.b	#$03, d0
	move.b	d0, $1C(a5)
	jsr	CODE_C03C3C
	rts

CODE_C167FC:
	; REP #$30
	LDW	(W+$00D2).w, d0			; LDA $00D2
	andi.w	#$001C, d0
	lsr.w	#2, d0
	move.w	d0, d1				; TAX
	lea	(DATA_80A715).l, a0
	move.b	1(a0,d1.w), d0			; sign-extend DATA_80A715+$01,x
	ext.w	d0
	STW	d0, (W+$0000).w			; STA $0000
CODE_C1681B:
	LDWB	$02(a5), $03(a5), d1		; LDX $02
	lea	(W).w, a0
	adda.w	d1, a0
	LDWB	5(a0), 6(a0), d0		; LDA $0005,x
	LDW	(W+$0000).w, d3
	add.w	d3, d0				; CLC : ADC $0000
	STWB	d0, $05(a5), $06(a5)
	LDWB	8(a0), 9(a0), d0		; LDA $0008,x
	STWB	d0, $08(a5), $09(a5)
	; SEP #$20
	LDWB	$18(a5), $19(a5), d1		; LDX $18
	lea	(W).w, a0
	btst	#6, $17(a0,d1.w)		; BIT $0017,x : BVS
	bne	CODE_C16854
	moveq	#3, d2				; LDY #$0003
	move.b	$3C(a0,d1.w), d0		; LDA $003C,x
	cmpi.b	#$3C, d0
	bhs	CODE_C16841
	moveq	#4, d2				; LDY #$0004
CODE_C16841:
	LDWB	$1C(a5), $1D(a5), d3
	cmp.w	d3, d2				; CPY $1C
	beq	CODE_C1684C
	STWB	d2, $1C(a5), $1D(a5)		; STY $1C
	move.b	d2, d0				; TYA (A8)
	jsr	CODE_C03C3C
CODE_C1684C:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
CODE_C16854:
	rts

; -- CODE_C16899: Orbiting shield debris sub-object dispatch ----------------
; D = ????, DB = $80, A8 X8.
CODE_C16899:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C168A3_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C15013
	rts

DATA_C168A3_68k:
	dc.l	CODE_C168AD
	dc.l	CODE_C168E4
	dc.l	CODE_C16924
	dc.l	CODE_C169C8
	dc.l	CODE_C169F0

; -- CODE_C168AD: Debris sub-object state 0 (init) --------------------------
CODE_C168AD:
	addq.b	#1, (W+$0BFA).w
	move.b	#$20, $15(a5)
	move.b	(W+$0C14).w, d0
	andi.b	#$F0, d0
	ori.b	#$04, d0
	move.b	d0, $14(a5)
	addq.b	#2, $01(a5)			; INC $01 : INC $01
	move.b	#$04, $0F(a5)
	move.b	#$43, $12(a5)
	moveq	#0, d1
	move.b	$0B(a5), d1
	lea	(DATA_80A736).l, a0
	move.b	(a0,d1.w), $18(a5)
	lea	(DATA_80A726).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	; REP #$30
	move.w	#$0500, d0
	STWB	d0, $1D(a5), $1E(a5)		; odd
	move.w	#$4000, d0
	STWB	d0, $1A(a5), $1B(a5)
	rts

; -- CODE_C168E4: Debris sub-object state 2 (pull-in) -----------------------
CODE_C168E4:
	; REP #$30
	LDWB	$1A(a5), $1B(a5), d0
	subi.w	#$0220, d0			; SEC : SBC #$0220
	bmi	CODE_C168F3
	cmpi.w	#$0400, d0
	bhs	CODE_C168F6
CODE_C168F3:
	move.w	#$0400, d0
CODE_C168F6:
	STWB	d0, $1A(a5), $1B(a5)
	moveq	#0, d0
	move.b	$1B(a5), d0			; LDA $1B : AND #$00FF
	neg.w	d0				; EOR #$FFFF : INC
	LDWB	$1D(a5), $1E(a5), d3
	add.w	d3, d0				; CLC : ADC $1D
	cmpi.w	#$0100, d0
	bhs	CODE_C16922
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	addq.b	#2, $01(a5)			; INC $01 : INC $01
	moveq	#0, d1
	move.b	$0B(a5), d1
	lea	(DATA_80A72E).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	; REP #$30
	LDWB	$02(a5), $03(a5), d1		; LDX $02
	lea	(W).w, a0
	adda.w	d1, a0
	LDWB	$3D(a0), $3E(a0), d3		; INC $003D,x (16-bit LE, odd)
	addq.w	#1, d3
	STWB	d3, $3D(a0), $3E(a0)
	move.w	#$0100, d0
CODE_C16922:
	STWB	d0, $1D(a5), $1E(a5)
; -- CODE_C16924: Debris sub-object state 4 (orbit) -------------------------
CODE_C16924:
	; REP #$30
	LDWB	$18(a5), $19(a5), d0		; INC $18 : INC $18
	addq.w	#2, d0
	STWB	d0, $18(a5), $19(a5)
	andi.w	#$003F, d0
	add.w	d0, d0				; ASL
	move.w	d0, d1				; TAX
	lea	(DATA_80A5F2).l, a0
	move.b	(a0,d1.w), d0			; sign-extend byte
	ext.w	d0
CODE_C1693F:
	STW	d0, (W+$0000).w
	LDWB	$1D(a5), $1E(a5), d0
	jsr	CODE_D88F29
	LDWB	(W+$0C05).w, (W+$0C06).w, d3
	add.w	d3, d0				; CLC : ADC $0C05
	STWB	d0, $05(a5), $06(a5)
	lea	(DATA_80A5F2+1).l, a0
	move.b	(a0,d1.w), d0			; sign-extend byte
	ext.w	d0
CODE_C1695C:
	STW	d0, (W+$0000).w
	LDWB	$1D(a5), $1E(a5), d0
	jsr	CODE_D88F29
	LDW	(W+$0C08).w, d3
	add.w	d3, d0				; CLC : ADC $0C08
	STWB	d0, $08(a5), $09(a5)
	LDWB	$02(a5), $03(a5), d1		; LDX $02
	lea	(W).w, a0
	adda.w	d1, a0
	LDWB	$0A(a0), $0B(a0), d0		; LDA $000A,x
	cmpi.w	#$000E, d0
	bne	CODE_C169A2
	move.b	5(a0), $05(a5)			; LDA $0005,x : STA $05
	move.b	6(a0), $06(a5)
	move.b	8(a0), $08(a5)			; LDA $0008,x : STA $08
	move.b	9(a0), $09(a5)
	move.b	$18(a0), $18(a5)		; LDA $0018,x : STA $18
	move.b	$19(a0), $19(a5)
	move.b	$1A(a0), $1A(a5)		; LDA $001A,x : STA $1A
	move.b	$1B(a0), $1B(a5)
	; SEP #$20
	addq.b	#2, $01(a5)			; INC $01 : INC $01
	LDWB	$0B(a5), $0C(a5), d1		; LDX $0B (X16)
	lea	(DATA_80A73E).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $0B(a5)
	bne	CODE_C169A2
	addq.l	#4, sp				; PLA : PLA (drop return addr to CODE_C16899)
	subq.b	#1, (W+$0BFA).w
	jsr	CODE_C108EF
	rts

CODE_C169A2:
	; REP #$30
	LDWB	$02(a5), $03(a5), d1		; LDX $02
	lea	(W).w, a0
	moveq	#0, d0
	move.b	(a0,d1.w), d0			; LDA $0000,x : AND #$00FF
	bne	CODE_C169C7
	jsr	CODE_C1023D
	andi.w	#$01FF, d0
	addi.w	#$0200, d0			; CLC : ADC #$0200
	STWB	d0, $1A(a5), $1B(a5)
	clr.w	$18(a5)
	; SEP #$20
	move.b	#$40, $1C(a5)
	move.b	#$08, $01(a5)
CODE_C169C7:
	rts

; -- CODE_C169C8: Debris sub-object state 6 (launched) ----------------------
CODE_C169C8:
	LDWB	$02(a5), $03(a5), d1		; REP #$10 : LDX $02
	lea	(W).w, a0
	move.b	(a0,d1.w), d0			; LDA $0000,x
	beq	CODE_C169E6
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$0B(a5), d0
	beq	CODE_C169DA
	subq.b	#1, $0B(a5)
	rts

CODE_C169DA:
	jsr	CODE_C10257
	jsr	CODE_C10270
CODE_C169E2:
	move.b	$0E(a5), d0
	bne	CODE_C169EF
CODE_C169E6:
	addq.l	#4, sp				; PLA : PLA (drop return addr to CODE_C16899)
	subq.b	#1, (W+$0BFA).w
	jsr	CODE_C108EF
CODE_C169EF:
	rts

; -- CODE_C16A3C: Multi-segment projectile/enemy dispatch -------------------
; D = ????, DB = $80, A8 X8.
CODE_C16A3C:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C16A42_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts					; RTL

DATA_C16A42_68k:
	dc.l	CODE_C16A48
	dc.l	CODE_C16B19
	dc.l	CODE_C16C6C

; -- CODE_C16A48: Multi-segment object init ---------------------------------
CODE_C16A48:
	move.b	(WRAM7E+$7E6D).l, d0		; LDA $7EFE6D
	ori.b	#$20, d0
	or.b	$14(a5), d0
	move.b	d0, $14(a5)
	move.b	(WRAM7E+$7D6D).l, d0		; LDA $7EFD6D
	move.b	d0, $15(a5)
	move.b	#$6F, $12(a5)
	move.b	#$03, $31(a5)
	move.b	#$01, $2E(a5)
	move.b	#$05, d0
	jsr	CODE_C03C3C
	jsr	CODE_C03C9E
	move.b	#$02, $01(a5)
	move.b	$0B(a5), d0
	beq	CODE_C16A48_z0b
	jmp	CODE_C16ACB
CODE_C16A48_z0b:
	move.b	$0C(a5), d0
	cmpi.b	#$02, d0
	bne	CODE_C16A48_ne2
	jmp	CODE_C16A86
CODE_C16A48_ne2:
	cmpi.b	#$01, d0
	bne	CODE_C16A48_ne1
	jmp	CODE_C16ABF
CODE_C16A48_ne1:
	move.b	#$02, $0B(a5)
	jmp	CODE_C16ACB
