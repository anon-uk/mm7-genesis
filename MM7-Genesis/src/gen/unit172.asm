; ---------------------------------------------------------------------------
; unit172: Weapon projectiles (Danger Wrap / Freeze Cracker / Junk Shield /
; Scorch Wheel) (CODE_C152C4..CODE_C15671). DB = $80 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C152C4: Wait for child projectile count ($38) == 0, then free -----
; D = $0CC0 (a5), DB = $80, A8 X8.
CODE_C152C4:
	move.b	$38(a5), d0
	bne	CODE_C152CB
	jmp	CODE_C14F49

CODE_C152CB:
	rts

; -- CODE_C152DB: Child projectile dispatch ---------------------------------
; D = ????, DB = $80, A8 X8.
CODE_C152DB:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C152E6_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C15017
	bcc	CODE_C1533F
	rts

DATA_C152E6_68k:
	dc.l	CODE_C152EA
	dc.l	CODE_C15326

; -- CODE_C152EA: Child projectile init -------------------------------------
CODE_C152EA:
	move.b	#$02, $01(a5)
	move.b	#$20, $15(a5)
	clr.b	$36(a5)
	clr.b	$2F(a5)
	move.b	(W+$0C14).w, d0
	andi.b	#$F0, d0
	ori.b	#$04, d0
	move.b	d0, $14(a5)
	move.b	#$40, $12(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	moveq	#0, d1
	move.b	$0B(a5), d1
	lea	(DATA_80A5CE+1).l, a0
	move.b	(a0,d1.w), d0
	lsl.b	#2, d0				; ASL : ASL
	; REP #$30
	andi.w	#$00FF, d0
	move.w	d0, d1				; TAX
	lea	(DATA_80E913).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0	; LDA DATA_80E913,x
	STWB	d0, $18(a5), $19(a5)
	LDWB	2(a0,d1.w), 3(a0,d1.w), d0	; LDA DATA_80E913+$02,x
	STWB	d0, $1A(a5), $1B(a5)
	move.w	#$A5D5, d0			; LDA #DATA_80A5D5
	STWB	d0, $23(a5), $24(a5)
	rts

; -- CODE_C15326: Child projectile update -----------------------------------
CODE_C15326:
	move.b	#$01, d0			; LDA #$01
	btst	#7, $36(a5)			; BIT $36 : BMI
	bne	CODE_C15339
	btst	#6, $36(a5)			; BVS
	bne	CODE_C15339
	btst	#0, $36(a5)			; BNE (A=$01 & $36)
	bne	CODE_C15339
	jsr	CODE_C10257
	jsr	CODE_C10270
	rts

CODE_C15339:
	addq.l	#4, sp				; PLA : PLA (drop return addr to CODE_C152DB)
	jsr	CODE_C10222
CODE_C1533F:
	LDWB	$38(a5), $39(a5), d1		; REP #$10 : LDX $38
	lea	(W).w, a0
	subq.b	#1, $38(a0,d1.w)		; DEC $0038,x
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jmp	CODE_C14F4E

; -- CODE_C1534B: Weapon projectile dispatch 2 ------------------------------
; D = $0CC0 (a5), DB = $80, A8 X8.
CODE_C1534B:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C15366_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc	CODE_C15365
	jmp	CODE_C14F49

CODE_C15365:
	rts

DATA_C15366_68k:
	dc.l	CODE_C15370
	dc.l	CODE_C15399
	dc.l	CODE_C153CE
	dc.l	CODE_C153FB
	dc.l	CODE_C15453

; -- CODE_C15370: Weapon projectile 2 init ----------------------------------
CODE_C15370:
	move.b	#$85, d0
	moveq	#$20, d1
	jsr	CODE_C008F4
	jsr	CODE_C14FCD
	move.b	#$05, d0
	jsr	CODE_C03C3C
	jsr	CODE_C03A99
	; REP #$30
	move.w	#$9F82, d0			; LDA #DATA_809F82
	jsr	CODE_C15055
	move.w	#$0500, d0
	jsr	CODE_C1504A
	move.w	#$A5DE, d0			; LDA #DATA_80A5DE
	STWB	d0, $23(a5), $24(a5)
	rts

; -- CODE_C15399: Weapon projectile 2 state 2 (follow Mega Man) -------------
CODE_C15399:
	btst	#7, $17(a5)			; BIT $17 : BPL
	beq	CODE_C153B0
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne	CODE_C153B0
	move.b	#$04, $01(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	jsr	CODE_C03A99
CODE_C153B0:
	; REP #$30
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; LDA $0C05 (odd)
	LDWB	(W+$0C1F).w, (W+$0C20).w, d3	; SEC : SBC $0C1F (odd)
	sub.w	d3, d0
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; CLC : ADC $05
	STWB	d0, $05(a5), $06(a5)
	LDW	(W+$0C08).w, d0			; LDA $0C08 (even)
	LDWB	(W+$0C21).w, (W+$0C22).w, d3	; SEC : SBC $0C21 (odd)
	sub.w	d3, d0
	LDWB	$08(a5), $09(a5), d3
	add.w	d3, d0				; CLC : ADC $08
	STWB	d0, $08(a5), $09(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	bra	CODE_C153D2

; -- CODE_C153CE: Weapon projectile 2 state 4 (moving) ----------------------
CODE_C153CE:
	jsr	CODE_C10257
CODE_C153D2:
	move.b	#$01, d0			; LDA #$01
	btst	#7, $36(a5)			; BIT $36 : BMI
	bne	CODE_C153DC
	btst	#6, $36(a5)			; BVS
	bne	CODE_C153E2
	btst	#0, $36(a5)			; BEQ (A=$01 & $36)
	beq	CODE_C153FA
CODE_C153DC:
	moveq	#$06, d1
	move.b	#$04, d0
	bra	CODE_C153E6

CODE_C153E2:
	moveq	#$08, d1
	move.b	#$06, d0
CODE_C153E6:
	move.b	d1, $01(a5)
	jsr	CODE_C03C3C
	jsr	CODE_C03A99
	; REP #$20
	move.b	$32(a5), $05(a5)		; LDA $32 : STA $05
	move.b	$33(a5), $06(a5)
	move.b	$34(a5), $08(a5)		; LDA $34 : STA $08
	move.b	$35(a5), $09(a5)
CODE_C153FA:
	rts

; -- CODE_C154EA: Junk Shield / orbiting shield dispatch --------------------
; D = ????, DB = $80, A8 X8.
CODE_C154EA:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C154F6_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jmp	CODE_C15017

DATA_C154F6_68k:
	dc.l	CODE_C154FA
	dc.l	CODE_C155C7

; -- CODE_C154FA: Orbiting shield init --------------------------------------
CODE_C154FA:
	move.b	#$80, $00(a5)
	move.b	#$E6, $23(a5)			; LDA #DATA_80A5E6 : STA $23
	move.b	#$A5, $24(a5)			; LDA #DATA_80A5E6>>8 : STA $24
	move.b	#$05, $38(a5)
	clr.b	$3B(a5)
	clr.b	$3C(a5)
	clr.b	$3D(a5)
	jsr	CODE_C14FCD
	move.b	#$06, $2E(a5)
	move.b	#$07, d0
	move.b	d0, $3F(a5)
	jsr	CODE_C03C3C
	move.b	$0B(a5), d0
	beq	CODE_C15524
	rts

CODE_C15524:
	clr.b	(W+$0BFA).w
	move.b	#$02, d0
	jsr	CODE_C031DA
	jsr	CODE_C03A99
	clr.b	$39(a5)
	clr.b	$3A(a5)
	clr.b	(W+$0000).w
	clr.b	(W+$0001).w
	clr.b	(W+$0002).w
	clr.b	(W+$0003).w
	move.l	a5, d0				; TDC : STA $0010 : XBA : STA $0011
	subi.w	#$8000, d0
	STW	d0, (W+$0010).w
	ror.w	#8, d0
	moveq	#$02, d2			; LDY #$02
CODE_C1554B:
	jsr	CODE_C108AC
	bne	CODE_C155C6
	lea	(W).w, a0
	adda.w	d1, a0
	addq.b	#1, (a0)			; INC $0000,x
	addq.b	#1, (W+$0BC8).w			; INC $0BC8
	; REP #$30
	move.w	d2, -(sp)			; PHY
	LDW	(W+$0002).w, d2			; LDY $0002
	lea	(W+$0012).w, a1
	STWB	d1, (a1,d2.w), 1(a1,d2.w)	; TXA : STA $0012,y
	move.w	(sp)+, d2			; PLY
	LDW	(W+$0000).w, d0			; LDA $0000
	addi.w	#$0015, d0			; CLC : ADC #$0015
	STW	d0, (W+$0000).w			; STA $0000
	STWB	d0, $39(a0), $3A(a0)		; STA $0039,x (odd)
	move.w	#$0105, d0
	STWB	d0, $0A(a0), $0B(a0)		; STA $000A,x
	LDWB	$05(a5), $06(a5), d0
	STWB	d0, 5(a0), 6(a0)		; STA $0005,x
	LDWB	$08(a5), $09(a5), d0
	STWB	d0, 8(a0), 9(a0)		; STA $0008,x
	move.l	a5, d0				; TDC
	subi.w	#$8000, d0
	STWB	d0, $3B(a0), $3C(a0)		; STA $003B,x (odd)
	LDW	(W+$0002).w, d0			; INC $0002 : INC $0002
	addq.w	#2, d0
	STW	d0, (W+$0002).w
	subq.w	#1, d2				; DEY : BNE
	bne	CODE_C1554B
	move.w	#$15C0, d1			; LDX #$15C0
	lea	(W).w, a0
CODE_C1558F:
	clr.b	(a0,d1.w)			; STZ $0000,x (16-bit)
	clr.b	1(a0,d1.w)
	addi.w	#$0020, d1
	cmpi.w	#$16C0, d1
	blo	CODE_C1558F
	moveq	#$07, d2			; LDY #$0007
CODE_C155A0:
	jsr	CODE_C10854
	bne	CODE_C155C6
	lea	(W).w, a0
	adda.w	d1, a0
	addq.b	#1, (a0)			; INC $0000,x
	move.b	#$0C, $0A(a0)			; STA $000A,x
	move.b	d2, $0B(a0)			; TYA : STA $000B,x
	; REP #$20
	move.w	d2, -(sp)			; PHY
	lea	(DATA_80A5EA).l, a1
	moveq	#0, d0
	move.b	(a1,d2.w), d0			; LDA DATA_80A5EA,y : AND #$00FF
	move.w	d0, d2				; TAY
	lea	(W+$0010).w, a1
	LDWB	(a1,d2.w), 1(a1,d2.w), d0	; LDA $0010,y
	STWB	d0, 2(a0), 3(a0)		; STA $0002,x
	move.w	(sp)+, d2			; PLY
	subq.w	#1, d2				; DEY : BPL
	bpl	CODE_C155A0
CODE_C155C6:
	rts

; -- CODE_C155C7: Orbiting shield update ------------------------------------
CODE_C155C7:
	; REP #$30
	moveq	#0, d0
	move.b	$38(a5), d0			; LDA $38 : AND #$00FF
	move.w	d0, d2				; TAY
	beq	CODE_C155D3
	LDWB	$38(a5), $39(a5), d3		; DEC $38 (16-bit LE)
	subq.w	#1, d3
	STWB	d3, $38(a5), $39(a5)
CODE_C155D3:
	LDWB	$39(a5), $3A(a5), d0		; INC $39 : INC $39 (16-bit LE, odd)
	addq.w	#2, d0
	STWB	d0, $39(a5), $3A(a5)
	andi.w	#$003F, d0
	add.w	d0, d0				; ASL
	move.w	d0, d1				; TAX
	lea	(DATA_80A5F2).l, a0
	move.b	(a0,d1.w), d0			; sign-extend byte
	ext.w	d0
CODE_C155EC:
	jsr	CODE_C156AF
	LDWB	(W+$0C05).w, (W+$0C06).w, d3
	add.w	d3, d0				; CLC : ADC $0C05
	STWB	d0, $05(a5), $06(a5)
	lea	(DATA_80A5F2+1).l, a0
	move.b	(a0,d1.w), d0			; sign-extend byte
	ext.w	d0
CODE_C15603:
	jsr	CODE_C156AF
	LDW	(W+$0C08).w, d3
	add.w	d3, d0				; CLC : ADC $0C08
	STWB	d0, $08(a5), $09(a5)
	moveq	#0, d0
	move.b	$3F(a5), d0			; LDA $3F : AND #$00FF
	cmpi.w	#$0006, d0
	bne	CODE_C15644
	LDWB	(W+$0C45).w, (W+$0C46).w, d0
	andi.w	#$0040, d0
	beq	CODE_C15644
	move.b	(W+$0C53).w, d0			; LDA $0C53 : AND #$00FF
	bne	CODE_C15644
	LDWB	$39(a5), $3A(a5), d0
	andi.w	#$003E, d0
	add.w	d0, d0				; ASL
	move.w	d0, d1				; TAX
	lea	(DATA_80E913).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0
	STWB	d0, $18(a5), $19(a5)
	LDWB	2(a0,d1.w), 3(a0,d1.w), d0
	STWB	d0, $1A(a5), $1B(a5)
	move.w	#$000E, d0
	STWB	d0, $0A(a5), $0B(a5)
	; SEP #$20
	move.b	#$4A, d0
	jsr	CODE_C031DA
CODE_C15644:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$07, d0
	moveq	#0, d1
	move.b	$3D(a5), d1
	beq	CODE_C1564D
	subq.b	#1, d0
CODE_C1564D:
	cmp.b	$3F(a5), d0
	beq	CODE_C15657
	move.b	d0, $3F(a5)
	jsr	CODE_C03C3C
CODE_C15657:
	move.b	(W+$0C01).w, d0
	cmpi.b	#$08, d0
	beq	CODE_C15657_to89
	move.b	(W+$0C02).w, d0
	cmpi.b	#$42, d0
	beq	CODE_C15657_to89
	move.b	(W+$0C2E).w, d0
	beq	CODE_C15657_to89
	move.b	(W+$0C67).w, d0
	andi.b	#$01, d0
	bne	CODE_C15657_to89
	jmp	CODE_C1567B
CODE_C15657_to89:
	jmp	CODE_C15689
