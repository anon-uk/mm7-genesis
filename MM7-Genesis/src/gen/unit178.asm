; ---------------------------------------------------------------------------
; unit178: Enemy attack & boss intro/init routines (CODE_C207F7..CODE_C20A58).
; D = $19C0 (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C207F7: fire projectile + muzzle flash ----------------------------
CODE_C207F7:
	moveq	#0, d1
	move.b	$34(a5), d1			; LDX $34
	lea	(DATA_80A76C).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	moveq	#0, d1
	move.b	$34(a5), d1			; LDX $34
	lea	(DATA_80A76F).l, a0
	move.b	(a0,d1.w), d0
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq.s	CODE_C2080C
	lea	(DATA_80A772).l, a0
	move.b	(a0,d1.w), d0
CODE_C2080C:
	lsl.b	#2, d0				; ASL : ASL
	move.b	d0, (W+$0004).w
	move.b	d1, d0				; TXA : ASL : TAX
	add.b	d0, d0
	moveq	#0, d1
	move.b	d0, d1
	; REP #$20 (A16 X8)
	lea	(DATA_80A7C1).l, a0
	move.b	1(a0,d1.w), d0			; LDA DATA_80A7C1,x (16-bit LE)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, (W+$0000).w
	lea	(DATA_80A7B5).l, a0
	move.b	1(a0,d1.w), d0			; LDA DATA_80A7B5,x
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	btst	#6, $14(a5)			; V still from BIT $14 : BVC
	beq.s	CODE_C20824
	lea	(DATA_80A7BB).l, a0
	move.b	1(a0,d1.w), d0			; LDA DATA_80A7BB,x
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
CODE_C20824:
	STW	d0, (W+$0002).w
	; SEP #$20 (A8 X8)
	jsr	CODE_C108C5			; returns X16, Z=1 on success
	bne.w	CODE_C208AC
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)			; STA $0000,x
	move.b	#$02, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	move.b	d0, $0B(a0,d1.w)		; STA $000B,x
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)		; STA $0014,x
	move.b	(W+$0004).w, d0
	move.b	d0, $33(a0,d1.w)		; STA $0033,x
	; REP #$21 (A16 X16, CLC)
	LDWB	$05(a5), $06(a5), d0
	LDW	(W+$0002).w, d3
	add.w	d3, d0				; ADC $0002
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	LDW	(W+$0000).w, d3
	add.w	d3, d0				; CLC : ADC $0000
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$28, d0
	jsr	CODE_C031DA
	move.b	$34(a5), d0
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	; BIT $14 : REP #$20 (A16 X8)
	lea	(DATA_80A7D3).l, a0
	move.b	1(a0,d1.w), d0			; LDA DATA_80A7D3,x
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, (W+$0000).w
	lea	(DATA_80A7C7).l, a0
	move.b	1(a0,d1.w), d0			; LDA DATA_80A7C7,x
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	btst	#6, $14(a5)			; BVC
	beq.s	CODE_C2087A
	lea	(DATA_80A7CD).l, a0
	move.b	1(a0,d1.w), d0			; LDA DATA_80A7CD,x
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
CODE_C2087A:
	STW	d0, (W+$0002).w
	; SEP #$20 (A8 X8)
	jsr	CODE_C1083B			; returns X16, Z=1 on success
	bne.s	CODE_C208AC
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)			; STA $0000,x
	move.b	#$03, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	move.b	#$02, d0
	move.b	d0, $0B(a0,d1.w)		; STA $000B,x
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)		; STA $0014,x
	; REP #$21 (A16 X16, CLC)
	LDWB	$05(a5), $06(a5), d0
	LDW	(W+$0002).w, d3
	add.w	d3, d0				; ADC $0002
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	LDW	(W+$0000).w, d3
	add.w	d3, d0				; CLC : ADC $0000
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
CODE_C208AC:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$10, d0
	move.b	d0, $32(a5)
	rts

; -- CODE_C208B7: post-shot cooldown ----------------------------------------
CODE_C208B7:
	subq.b	#1, $32(a5)			; DEC $32
	bne.s	CODE_C208F5
	move.b	#$0C, d0
	jsr	CODE_C03C3C
	move.b	$3B(a5), d0
	cmpi.b	#$02, d0
	beq.s	CODE_C208EB
	addq.b	#1, $3B(a5)			; INC $3B
	; REP #$20 (A16 X8)
	LDWB	$05(a5), $06(a5), d0
	LDWB	(W+$0C05).w, (W+$0C06).w, d3
	sub.w	d3, d0				; SEC : SBC $0C05
	bpl.s	CODE_C208D7
	neg.w	d0				; EOR #$FFFF : INC
CODE_C208D7:
	cmpi.w	#$0018, d0			; CMP #$0018 : SEP #$20 : BCS
	bhs.s	CODE_C208E8
	clr.b	$3B(a5)
	move.b	#$60, d0
	move.b	d0, $33(a5)
	move.b	#$04, d0
	move.b	d0, $02(a5)
CODE_C208E8:
	clr.b	$03(a5)
	rts

CODE_C208EB:
	clr.b	$3B(a5)
	move.b	#$60, d0
	move.b	d0, $33(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
CODE_C208F5:
	rts

; -- CODE_C208F6: bomb-drop attack state dispatch ---------------------------
CODE_C208F6:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C208FB_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C208FB,x)

DATA_C208FB_68k:
	dc.l	CODE_C20905
	dc.l	CODE_C2091A
	dc.l	CODE_C2095B
	dc.l	CODE_C2099E
	dc.l	CODE_C209B1

CODE_C20905:
	move.b	$38(a5), d0
	beq.s	CODE_C2090C
	clr.b	$02(a5)
	rts

CODE_C2090C:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$04, d0
	jsr	CODE_C03C3C
	move.b	#$18, d0
	move.b	d0, $32(a5)
CODE_C2091A:
	subq.b	#1, $32(a5)			; DEC $32
	bne.w	CODE_C2095A
	move.b	#$04, d0
	move.b	d0, $03(a5)
	jsr	CODE_C108C5			; returns X16, Z=1 on success
	bne.s	CODE_C20954
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)			; STA $0000,x
	move.b	#$02, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	clr.b	$0B(a0,d1.w)			; STZ $000B,x
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)		; STA $0014,x
	; BIT $14 : REP #$21
	move.w	#$000A, d0
	btst	#6, $14(a5)			; BVC
	beq.s	CODE_C20946
	move.w	#$FFF6, d0
CODE_C20946:
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; ADC $05
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	addi.w	#$0012, d0			; CLC : ADC #$0012
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
CODE_C20954:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$08, d0
	move.b	d0, $32(a5)
CODE_C2095A:
	rts

CODE_C2095B:
	subq.b	#1, $32(a5)			; DEC $32
	bne.w	CODE_C2099D
	move.b	#$06, d0
	move.b	d0, $03(a5)
	jsr	CODE_C108C5			; returns X16, Z=1 on success
	bne.s	CODE_C20997
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)			; STA $0000,x
	move.b	#$02, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	move.b	#$80, d0
	move.b	d0, $0B(a0,d1.w)		; STA $000B,x
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)		; STA $0014,x
	; BIT $14 : REP #$21
	move.w	#$000C, d0
	btst	#6, $14(a5)			; BVS
	bne.s	CODE_C20989
	move.w	#$FFF4, d0
CODE_C20989:
	LDWB	$05(a5), $06(a5), d3
	add.w	d3, d0				; ADC $05
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	addi.w	#$000A, d0			; CLC : ADC #$000A
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
CODE_C20997:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$14, d0
	move.b	d0, $32(a5)
CODE_C2099D:
	rts

CODE_C2099E:
	subq.b	#1, $32(a5)			; DEC $32
	bne.s	CODE_C209B0
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	#$0D, d0
	jsr	CODE_C03C3C
	move.b	#$14, d0
	move.b	d0, $32(a5)
CODE_C209B0:
	rts

CODE_C209B1:
	subq.b	#1, $32(a5)			; DEC $32
	bne.s	CODE_C209C3
	clr.b	$02(a5)
	clr.b	$03(a5)
	move.b	#$20, d0
	move.b	d0, $38(a5)
	move.b	#$0C, d0
	jsr	CODE_C03C3C
CODE_C209C3:
	rts

; -- CODE_C209C4: Boss (Bass / Intro boss) main dispatch --------------------
CODE_C209C4:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C209C9_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C209C9,x)

DATA_C209C9_68k:
	dc.l	CODE_C209D1
	dc.l	CODE_C20A59
	dc.l	CODE_C20AB5
	dc.l	CODE_C20F14

CODE_C209D1:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C209D6_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C209D6,x)

DATA_C209D6_68k:
	dc.l	CODE_C209DC
	dc.l	CODE_C209F9
	dc.l	CODE_C20A02

CODE_C209DC:
	move.b	#$F6, d0
	moveq	#$03, d2			; LDY #$03
	jsr	CODE_C031B7
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$40, d0
	move.b	d0, $34(a5)
	jsr	CODE_C30353
	bcs.s	CODE_C209F8
	move.b	#$F0, d0
	jsr	CODE_C30EB0
CODE_C209F8:
	rts

CODE_C209F9:
	subq.b	#1, $34(a5)			; DEC $34
	bne.s	CODE_C20A01
	move.b	#$04, d0
	move.b	d0, $02(a5)
CODE_C20A01:
	rts

CODE_C20A02:
	jsr	CODE_C302EB
	bcs.w	CODE_C20A58
	clr.b	$02(a5)
	move.b	#$40, d0
	move.b	d0, $15(a5)
	move.b	#$0A, d0
	move.b	d0, $38(a5)
	ori.b	#$20, d0
	move.b	d0, $14(a5)
	move.b	#$08, d0
	move.b	d0, $0F(a5)
	move.b	#$0C, d0
	move.b	d0, $12(a5)
	move.b	#$1C, d0
	move.b	d0, $2E(a5)
	move.b	#$04, d0
	move.b	d0, $31(a5)
	move.b	#$0A, d0
	move.b	d0, $30(a5)
	clr.b	$32(a5)
	clr.b	$35(a5)
	clr.b	$36(a5)
	clr.b	$2F(a5)
	clr.b	$37(a5)
	clr.b	$29(a5)
	clr.b	$3C(a5)
	clr.b	$3D(a5)
	move.b	#$18, d0			; LDA #DATA_81C318 (lo)
	move.b	d0, $2C(a5)
	move.b	#$C3, d0			; LDA #DATA_81C318>>8 (hi)
	move.b	d0, $2D(a5)
	move.b	#$14, d0
	moveq	#$50, d1			; LDX #$50
	jsr	CODE_C008F4
	move.b	#$0B, d0
	jsr	CODE_C03C3C
	jsr	CODE_C03A99
	move.b	#$02, d0
	move.b	d0, $01(a5)
CODE_C20A58:
	rts
