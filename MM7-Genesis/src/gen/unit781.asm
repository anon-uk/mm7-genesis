; ---------------------------------------------------------------------------
; unit781: Bank $C3 upper routines (CODE_C3C17A..CODE_C3C56A).
; Skips already-ported labels in unit218 (CODE_C3C2D1..C3C37A, C3C3D3,
; C3C411..C3C493, C3C4D4..C3C4FB, C3C50A..C3C531).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C3C17A:
	jsr	CODE_C1083B			; returns X16 slot offset in d1, Z=1 if found
	bne.s	CODE_C3C19F
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)			; STA $0000,x
	move.b	#$2D, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	clr.b	$0B(a0,d1.w)			; STZ $000B,x
	move.b	(W+$0000).w, d0
	move.b	d0, $14(a0,d1.w)		; STA $0014,x
	move.b	$05(a5), 5(a0,d1.w)		; REP #$20 : LDA $05 : STA $0005,x
	move.b	$06(a5), 6(a0,d1.w)
	move.b	$08(a5), 8(a0,d1.w)		; LDA $08 : STA $0008,x
	move.b	$09(a5), 9(a0,d1.w)
CODE_C3C19F:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C3C1A2:
	move.b	(W+$00D2).w, d0
	andi.b	#$03, d0
	bne.s	CODE_C3C1AF
	subq.b	#1, $1F(a5)
	bpl.s	CODE_C3C1AF
	clr.b	$1F(a5)
CODE_C3C1AF:
	jsr	CODE_C1075E
	add.b	$1F(a5), d0			; CLC : ADC $1F
	move.b	d0, $1F(a5)
	cmpi.b	#$12, d0			; CMP #$12 : BCC
	blo.s	CODE_C3C1BE
	andi	#$EE, ccr			; CLC
	rts

CODE_C3C1BE:
	ori	#$11, ccr			; SEC
	rts

CODE_C3C1C0:
	bsr.s	CODE_C3C1A2
	bcc.s	CODE_C3C1F3
	tst.b	(W+$0BEF).w
	bne.s	CODE_C3C1F3
	tst.b	(W+$0C30).w
	bne.s	CODE_C3C1F3
	ori.b	#$08, (W+$0C4F).w		; TSB $0C4F
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; REP #$20 : LDA $0C05 : STA $05
	STWB	d0, $05(a5), $06(a5)
	LDW	(W+$0C08).w, d0			; LDA $0C08 : STA $08
	STWB	d0, $08(a5), $09(a5)
	andi.b	#$BF, $14(a5)			; SEP #$20 : LDA #$40 : TRB $14
	move.b	(W+$0C14).w, d0
	andi.b	#$40, d0
	or.b	d0, $14(a5)			; TSB $14
	jsr	CODE_C03C17
	andi	#$EE, ccr			; CLC
	rts

CODE_C3C1F3:
	move.b	(W+$0C5E).w, d0
	moveq	#$10, d1
	jsr	CODE_C008F4
	move.b	#$05, d0
	move.b	d0, (W+$0000).w
CODE_C3C201:
	bsr	CODE_C3C17A
	subq.b	#1, (W+$0000).w
	bne.s	CODE_C3C201
	jsr	CODE_C108EF
	ori	#$11, ccr			; SEC
	rts

CODE_C3C20F:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3C214_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3C214_68k:
	dc.l	CODE_C3C218
	dc.l	CODE_C3C25C

CODE_C3C218:
	move.b	#$02, d0
	move.b	d0, $01(a5)
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	(WRAM7E+$7D2C).l, d0		; LDA.l $7EFD2C
	move.b	d0, $15(a5)
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, (W+$0000).w
	move.b	(WRAM7E+$7E2C).l, d0		; LDA.l $7EFE2C
	andi.b	#$BF, d0
	ori.b	#$20, d0
	or.b	(W+$0000).w, d0
	move.b	d0, $14(a5)
	move.b	#$1E, d0
	move.b	d0, $12(a5)
	move.b	#$03, d0
	moveq	#0, d1
	move.b	$1F(a5), d1			; LDX $1F : BEQ
	beq.s	CODE_C3C246
	move.b	#$02, d0
CODE_C3C246:
	jsr	CODE_C03C3C
	move.w	#$0020, d0			; BIT $14 : REP #$20 : LDA #$0020 : BVS
	btst	#6, $14(a5)
	bne.s	CODE_C3C256
	move.w	#$FFE0, d0
CODE_C3C256:
	LDWB	$05(a5), $06(a5), d3		; ADC $05 (C=0 after CODE_C03C3C)
	add.w	d3, d0
	STWB	d0, $05(a5), $06(a5)
CODE_C3C25C:
	LDWB	$0C(a5), $0D(a5), d1		; REP #$10 : LDX $0C
	lea	(W).w, a0
	move.b	2(a0,d1.w), d0			; LDA $0002,x
	cmpi.b	#$04, d0			; CMP #$04 : SEP #$10 : BEQ
	move	sr, d7				; preserve Z across andi.w
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move	d7, ccr
	beq.s	CODE_C3C26E
	jsr	CODE_C108EF
	rts

CODE_C3C26E:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

CODE_C3C277:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3C27C_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3C27C_68k:
	dc.l	CODE_C3C282
	dc.l	CODE_C3C29B
	dc.l	CODE_C3C2C5

CODE_C3C282:
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$02, d0
	move.b	d0, $01(a5)
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	move.b	#$32, d0
	jsr	CODE_C031DA
	rts

CODE_C3C29B:
	LDWB	$0C(a5), $0D(a5), d1		; REP #$30 : LDX $0C
	lea	(W).w, a0
	move.b	5(a0,d1.w), $05(a5)		; LDA $0005,x : STA $05
	move.b	6(a0,d1.w), $06(a5)
	move.b	8(a0,d1.w), $08(a5)		; LDA $0008,x : STA $08
	move.b	9(a0,d1.w), $09(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	LDWB	$0C(a5), $0D(a5), d1		; REP #$10 : LDX $0C
	lea	(W).w, a0
	move.b	1(a0,d1.w), d0			; LDA $0001,x
	cmpi.b	#$04, d0			; CMP #$04 : SEP #$10 : BNE
	move	sr, d7
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move	d7, ccr
	bne.s	CODE_C3C2C4
	move.b	#$04, d0
	move.b	d0, $01(a5)
CODE_C3C2C4:
	rts

CODE_C3C2C5:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C108EF
	rts

CODE_C3C2CC:
	jsr	CODE_C17F5C
	rts

; CODE_C3C2D1..CODE_C3C37A already ported in unit218.asm

CODE_C3C37D:
	subq.b	#1, $18(a5)
	bne.s	CODE_C3C386
	ori.b	#$08, (W+$0BE8).w		; TSB $0BE8
CODE_C3C386:
	rts

CODE_C3C387:
	rts

CODE_C3C388:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3C38D_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3C38D_68k:
	dc.l	CODE_C3C391
	dc.l	CODE_C3C3A3

CODE_C3C391:
	jsr	CODE_C3C3D3			; in unit218.asm
	move.b	$18(a5), d0
	jsr	CODE_C03C3C
	move.w	#$0058, d0			; REP #$20 : LDA #$0058 : STA $08
	STWB	d0, $08(a5), $09(a5)
CODE_C3C3A3:
	LDW	(W+$0BEA).w, d0			; REP #$21 : LDA $0BEA
	LDWB	$1A(a5), $1B(a5), d3
	add.w	d3, d0				; ADC $1A (C=0)
	LDW	(W+$0BEC).w, d3
	cmp.w	d3, d0				; CMP $0BEC : BCC
	blo.s	CODE_C3C3B3
	sub.w	d3, d0				; SEC : SBC $0BEC
CODE_C3C3B3:
	addi.w	#$001C, d0			; CLC : ADC #$001C
	bcs.s	CODE_C3C3B3_c1			; SBC $05 uses live carry from ADC #$001C
	STWB	d0, $05(a5), $06(a5)
	move.w	#$00DF, d3			; C=0 -> $00E0 - $05 - 1
	bra.s	CODE_C3C3B3_sub
CODE_C3C3B3_c1:
	STWB	d0, $05(a5), $06(a5)
	move.w	#$00E0, d3			; C=1 -> $00E0 - $05
CODE_C3C3B3_sub:
	sub.w	d0, d3
	move.w	d3, d0
	cmpi.w	#$00C0, d0			; CMP #$00C0 : SEP #$20 : BCS
	bhs.s	CODE_C3C3CE
	tst.b	(W+$0BE8).w			; LDA $0BE8 : BMI
	bmi.s	CODE_C3C3CE
	jsr	CODE_C03C9E
CODE_C3C3CE:
	jsr	CODE_C03C17
	rts

; CODE_C3C3D3 already ported in unit218.asm

CODE_C3C3E6:
	moveq	#0, d1
	move.b	$02(a5), d1
	bne.s	CODE_C3C403
	jsr	CODE_C3C3D3
	clr.b	$0F(a5)
	move.b	#$0A, d0
	jsr	CODE_C03C3C
	move.w	#$007C, d0			; REP #$20
	STWB	d0, $05(a5), $06(a5)
	move.w	#$005E, d0
	STWB	d0, $08(a5), $09(a5)
CODE_C3C403:
	jsr	CODE_C03C17
	tst.b	(W+$0BE8).w
	bmi.s	CODE_C3C410
	jsr	CODE_C03C9E
CODE_C3C410:
	rts

; CODE_C3C411..CODE_C3C493 already ported in unit218.asm

CODE_C3C494:
	move.b	$08(a5), d0
	subq.b	#4, d0				; SEC : SBC #$04
	move.b	d0, $08(a5)
	andi.b	#$0F, d0
	bne.s	CODE_C3C4B3
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	#$65, d0
	jsr	CODE_C03205
	move.b	$08(a5), d0
	addi.b	#$10, d0			; CLC : ADC #$10
	move.b	d0, $08(a5)
	jmp	CODE_C3C69E			; in unit218.asm

CODE_C3C4B3:
	rts

CODE_C3C4B4:
	move.b	$08(a5), d0
	addq.b	#4, d0				; CLC : ADC #$04
	move.b	d0, $08(a5)
	andi.b	#$0F, d0
	bne.s	CODE_C3C4D3
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	#$65, d0
	jsr	CODE_C03205
	move.b	$08(a5), d0
	subi.b	#$10, d0			; SEC : SBC #$10
	move.b	d0, $08(a5)
	jmp	CODE_C3C69E			; in unit218.asm

CODE_C3C4D3:
	rts

; CODE_C3C4D4..CODE_C3C4FB already ported in unit218.asm

CODE_C3C509:
	rts

; CODE_C3C50A..CODE_C3C531 already ported in unit218.asm

CODE_C3C53B:
	rts

CODE_C3C53C:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3C546_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C9E
	rts

DATA_C3C546_68k:
	dc.l	CODE_C3C54E
	dc.l	CODE_C3C589
	dc.l	CODE_C3C5BE
	dc.l	CODE_C3C5EB

CODE_C3C54E:
	jsr	CODE_C3C3D3			; in unit218.asm
	move.b	#$5D, d0
	jsr	CODE_C03205
	move.w	#$0046, d1			; REP #$10 : LDX #$0046
	move.b	(W+$0BEE).w, d0
	btst	#1, d0				; BIT #$02 : BNE
	bne.s	CODE_C3C56A
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.w	#$0090, d1
CODE_C3C56A:
	STWB	d1, $05(a5), $06(a5)
	move.w	#$FFF0, d1
	STWB	d1, $08(a5), $09(a5)
	moveq	#0, d1
	STWB	d1, $18(a5), $19(a5)
	STWB	d1, $1A(a5), $1B(a5)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	clr.b	$0F(a5)
	move.b	$0B(a5), d0
	andi.b	#$3F, d0
	jsr	CODE_C03C3C
	rts
