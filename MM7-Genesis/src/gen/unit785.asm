; ---------------------------------------------------------------------------
; unit785: Bank $C3 upper routines (CODE_C3CE89..CODE_C3D0AC, CODE_C3D218..CODE_C3D240).
; Skips already-ported labels CODE_C3D0B5..CODE_C3D217 (unit146/219).
; DB = $80, D = object slot (a5), A8 X8 unless noted.
; ---------------------------------------------------------------------------

CODE_C3CE89:
	move.b	#$02, d0
	moveq	#$04, d1
	jsr	CODE_C0266F
	bsr	CODE_C3CF6D
	tst.b	$03(a5)
	bne.s	CODE_C3CEB1
	clr.b	$18(a5)
	move.b	#$08, d0
	move.b	d0, $19(a5)
	clr.b	(W+$00BC).w
	move.b	#$3F, d0
	move.b	d0, (W+$00BD).w
	clr.b	(W+$00BE).w
	clr.b	(W+$00BF).w
	clr.b	(W+$00C0).w
	addq.b	#1, $03(a5)
CODE_C3CEB1:
	subq.b	#1, $19(a5)
	move.b	$19(a5), d0
	andi.b	#$03, d0
	bne.s	CODE_C3CEFD
	move.w	#$003F, d0			; REP #$20
	STW	d0, (W+$000C).w
	STW	d0, (W+$000E).w
	jsr	CODE_C10148			; SEP #$20
	jsr	CODE_D8E082
	tst.b	$19(a5)
	bne.s	CODE_C3CEFD
	move.b	#$08, d0
	move.b	d0, $19(a5)
	addq.b	#1, $18(a5)
	move.b	$18(a5), d0
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
	cmpi.b	#$1F, d0
	bne.s	CODE_C3CEFD
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.l	a5, -(sp)			; PHD
	moveq	#0, d0				; REP #$20 : LDA $0C : TCD
	LDWB	$0C(a5), $0D(a5), d0
	lea	(W).w, a5
	adda.l	d0, a5
	jsr	CODE_C108EF			; SEP #$20
	movea.l	(sp)+, a5			; PLD
CODE_C3CEFD:
	rts

CODE_C3CEFE:
	tst.b	$03(a5)
	bne.s	CODE_C3CF28
	move.b	#$1F, d0
	move.b	d0, $18(a5)
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
	move.b	#$40, d0
	move.b	d0, $19(a5)
	move.b	#$15, d0
	move.b	d0, (W+$00BA).w
	addq.b	#1, $03(a5)
	ori.b	#$80, (W+$0BEC).w		; TSB $0BEC
	move.b	#$09, d0
	move.b	d0, (W+$0B7D).w
	jsr	CODE_C01739
CODE_C3CF28:
	tst.b	$19(a5)
	beq.s	CODE_C3CF2E
	subq.b	#1, $19(a5)
CODE_C3CF2E:
	bne.s	CODE_C3CF55
	tst.b	(W+$0050).w
	bne.s	CODE_C3CF55
	move.b	#$04, d0
	move.b	d0, $19(a5)
	subq.b	#1, $18(a5)
	move.b	$18(a5), d0
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
	tst.b	d0				; BNE from LDA $18
	bne.s	CODE_C3CF55
	move.b	#$06, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	(W+$00BD).w
	move.b	#$40, d0
	move.b	d0, $19(a5)
CODE_C3CF55:
	rts

CODE_C3CF56:
	jsr	CODE_C10893
	bne.s	CODE_C3CF66
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)			; STA $0000,x
	move.b	#$5A, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
CODE_C3CF66:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C108EF
	rts

CODE_C3CF6D:
	LDWB	$0C(a5), $0D(a5), d1		; REP #$30 : LDX $0C
	lea	(W).w, a0
	move.b	5(a0,d1.w), $05(a5)		; LDA $0005,x : STA $05
	move.b	6(a0,d1.w), $06(a5)
	move.b	8(a0,d1.w), $08(a5)		; LDA $0008,x : STA $08
	move.b	9(a0,d1.w), $09(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

CODE_C3CF7E:
	moveq	#0, d1
	move.b	$01(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3CF8C_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

DATA_C3CF8C_68k:
	dc.l	CODE_C3CF9A
	dc.l	CODE_C3CFC4
	dc.l	CODE_C3D050
	dc.l	CODE_C3D0AC
	dc.l	CODE_C3CFBC
	dc.l	CODE_C3D03F
	dc.l	CODE_C3CFBB

CODE_C3CF9A:
	clr.b	$02(a5)
	clr.b	$15(a5)
	moveq	#0, d1
	move.b	$0B(a5), d1
	lea	(DATA_80D16C).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $14(a5)
	lea	(DATA_80D172).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $0F(a5)
	lea	(DATA_80D178).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $12(a5)
	lea	(DATA_80D184).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $01(a5)
	lea	(DATA_80D17E).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
CODE_C3CFBB:
	rts

CODE_C3CFBC:
	move.b	(W+$19C1).w, d0
	cmpi.b	#$06, d0
	beq.s	CODE_C3D038
	rts

CODE_C3CFC4:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3CFC9_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3CFC9_68k:
	dc.l	CODE_C3CFD1
	dc.l	CODE_C3CFE9
	dc.l	CODE_C3CFEE
	dc.l	CODE_C3D019

CODE_C3CFD1:
	move.b	(W+$00AD).w, d0
	andi.b	#$0F, d0
	cmpi.b	#$0F, d0
	bne.s	CODE_C3CFE8
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$FF, d0
	move.b	d0, $32(a5)
CODE_C3CFE4:
	addq.b	#2, $02(a5)			; INC $02 : INC $02
CODE_C3CFE8:
	rts

CODE_C3CFE9:
	subq.b	#1, $32(a5)
	beq.s	CODE_C3CFE4
CODE_C3CFED:
	rts

CODE_C3CFEE:
	addq.b	#2, (W+$00BE).w			; INC x2
	addq.b	#2, (W+$00BF).w
	addq.b	#2, (W+$00C0).w
	move.b	#$1F, d0
	cmp.b	(W+$00C0).w, d0			; CMP $00C0 : BCS
	bhs.s	CODE_C3CFED
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
	addq.b	#1, $09(a5)
	move.b	#$17, d0
	move.b	d0, (W+$00BA).w
	bra.s	CODE_C3CFE4

CODE_C3D019:
	move.b	(W+$00D2).w, d0
	andi.b	#$07, d0
	bne.s	CODE_C3CFED
	subq.b	#1, (W+$00BE).w
	move.b	#$06, d0
	cmp.b	(W+$00BE).w, d0			; CMP $00BE : BCC
	blo.s	CODE_C3D02D
	move.b	d0, (W+$00BE).w
CODE_C3D02D:
	subq.b	#1, (W+$00BF).w
	subq.b	#1, (W+$00C0).w
	bne.s	CODE_C3D03E
	addq.b	#1, (W+$19C1).w
CODE_C3D038:
	jsr	CODE_C108EF
	addq.l	#4, sp				; PLA : PLA (drop JSR return addr)
CODE_C3D03E:
	rts

CODE_C3D03F:
	addq.b	#1, $16(a5)
	addq.b	#1, $02(a5)
	move.b	$02(a5), d0
	cmpi.b	#$28, d0
	bne.s	CODE_C3D04F
	clr.b	$02(a5)
	move.b	#$04, d0
	move.b	d0, $01(a5)
CODE_C3D04F:
	rts

CODE_C3D050:
	moveq	#0, d1
	move.b	$02(a5), d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C3D055_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C3D055_68k:
	dc.l	CODE_C3D059
	dc.l	CODE_C3D08B

CODE_C3D059:
	move.b	#$E8, d0
	move.b	d0, $08(a5)
	addq.b	#2, $02(a5)			; INC $02 : INC $02
	move.b	$05(a5), d0
	cmpi.b	#$40, d0			; CMP #$40 : BCS
	bhs.s	CODE_C3D071
	move.b	#$18, d0
	move.b	d0, $05(a5)
	move.b	d0, $03(a5)
	moveq	#$04, d1
	bra.s	CODE_C3D079

CODE_C3D071:
	move.b	#$68, d0
	move.b	d0, $05(a5)
	move.b	d0, $03(a5)
	moveq	#$7C, d1
CODE_C3D079:
	lea	(DATA_80E813).l, a0		; REP #$21 : LDA DATA_80E813,x
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	andi	#$EE, ccr			; C=0 from REP #$21
	tst.w	d0				; BPL CODE_C3D081
	bpl.s	CODE_C3D081
	ori	#$11, ccr			; SEC
CODE_C3D081:
	roxr.w	#1, d0				; ROR (sign-preserving >> 1)
	STWB	d0, $18(a5), $19(a5)
	move.b	3(a0,d1.w), d0			; LDA DATA_80E813+$02,x
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0
	lsr.w	#1, d0				; LSR
	STWB	d0, $1A(a5), $1B(a5)
	rts

CODE_C3D08B:
	LDW	(W+$00DA).w, d0			; REP #$20 : LDA $00DA
	cmpi.w	#$FF00, d0			; CMP #$FF00 : SEP #$20 : BEQ
	beq.s	CODE_C3D038
	jsr	CODE_C102CD
	move.b	$17(a5), d0
	or.b	$16(a5), d0
	cmpi.b	#$81, d0
	bne.s	CODE_C3D0AB
	move.b	#$E8, d0
	move.b	d0, $08(a5)
	move.b	$03(a5), d0
	move.b	d0, $05(a5)
CODE_C3D0AB:
	rts

CODE_C3D0AC:
	move.b	$17(a5), d0
	or.b	$16(a5), d0
	cmpi.b	#$81, d0
	beq.s	CODE_C3D038
	rts

; CODE_C3D0B5..CODE_C3D217 already ported in unit146/219.

CODE_C3D218:
	tst.b	$02(a5)
	bne.s	CODE_C3D222
	addq.b	#1, $02(a5)
	move.b	#$78, d0
	move.b	d0, $03(a5)
CODE_C3D222:
	tst.b	$03(a5)
	beq.s	CODE_C3D229
	subq.b	#1, $03(a5)
	rts

CODE_C3D229:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	beq.s	CODE_C3D240
	bmi.s	CODE_C3D23B
	move.b	#$78, d0
	jsr	CODE_C03205
	bra.s	CODE_C3D240

CODE_C3D23B:
	ori.b	#$01, (W+$0BE8).w		; TSB $0BE8
CODE_C3D240:
	jsr	CODE_C03C9E
	rts
