; ---------------------------------------------------------------------------
; unit545: Bank $C2 enemy/boss routines (CODE_C25047..CODE_C2526F).
; D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C25047 ------------------------------------------------------------
CODE_C25047:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	moveq	#0, d1
	move.b	$33(a5), d1			; LDX $33
	tst.b	$34(a5)
	beq.s	CODE_C2505B
	; REP #$20
	LDWB	$05(a5), $06(a5), d0
	lea	(DATA_80AD6C).l, a0
	move.b	1(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	add.w	d3, d0				; CLC : ADC DATA_80AD6C,x
	STWB	d0, $05(a5), $06(a5)
	bra.s	CODE_C25065

CODE_C2505B:
	; REP #$20
	LDWB	$05(a5), $06(a5), d0
	lea	(DATA_80AD6C).l, a0
	move.b	1(a0,d1.w), d3
	lsl.w	#8, d3
	move.b	(a0,d1.w), d3
	sub.w	d3, d0				; SEC : SBC DATA_80AD6C,x
	STWB	d0, $05(a5), $06(a5)
CODE_C25065:
	; SEP #$20
	subq.b	#2, $33(a5)			; DEC $33 : DEC $33
	andi.b	#$06, $33(a5)			; LDA $33 : AND #$06 : STA $33
	rts

; -- CODE_C25072 ------------------------------------------------------------
CODE_C25072:
	; REP #$20
	LDWB	$05(a5), $06(a5), d0
	LDW	$36(a5), d3
	sub.w	d3, d0				; SEC : SBC $36
	bpl.s	CODE_C2507F
	neg.w	d0				; EOR #$FFFF : INC
CODE_C2507F:
	LDW	$3A(a5), d3
	cmp.w	d3, d0				; CMP $3A
	; SEP #$20
	bpl.s	CODE_C25088
	move.b	#$00, d0
	rts

CODE_C25088:
	move.b	#$01, d0
	rts

; -- CODE_C2508B ------------------------------------------------------------
CODE_C2508B:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	clr.b	$02(a5)
	clr.b	$35(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$01, d0
	rts

; -- CODE_C2509C ------------------------------------------------------------
CODE_C2509C:
	; REP #$10 : LDX #$0C00
	LDWB	(W+$0C05).w, (W+$0C06).w, d0	; LDA $0005,x
	LDWB	$05(a5), $06(a5), d3
	btst	#6, $14(a5)			; LDA $14 : BIT #$40 : BEQ
	beq.s	CODE_C250B2
	cmp.w	d3, d0				; CMP $05 : BPL
	bpl.s	CODE_C250C0
	bra.s	CODE_C250B9

CODE_C250B2:
	cmp.w	d3, d0				; CMP $05 : BMI
	bmi.s	CODE_C250C0
CODE_C250B9:
	moveq	#0, d1				; SEP #$30 (X was $0C00 -> $00)
	andi.w	#$00FF, d2
	move.b	#$01, d0
	move.b	d0, $1A(a5)
	rts

CODE_C250C0:
	moveq	#0, d1				; SEP #$30
	andi.w	#$00FF, d2
	clr.b	$1A(a5)
	rts

; -- CODE_C250C5 ------------------------------------------------------------
CODE_C250C5:
	move.b	#$0C, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$0A, d0
	jsr	CODE_C03C3C
	rts

; -- CODE_C250D2 ------------------------------------------------------------
CODE_C250D2:
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	move.b	#$09, d0
	jsr	CODE_C03C3C
	rts

; -- CODE_C250DD ------------------------------------------------------------
CODE_C250DD:
	move.b	#$08, d0
	move.b	d0, $33(a5)
	move.b	#$08, d0
	move.b	d0, $02(a5)
	move.b	#$01, d0
	move.b	d0, $38(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	rts

; -- CODE_C250F0 ------------------------------------------------------------
CODE_C250F0:
	; REP #$10
	jsr	CODE_C108C5
	bne.s	CODE_C25128
	lea	(W).w, a0
	addq.b	#1, $3D(a5)
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)			; STA $0000,x
	move.b	#$06, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)		; STA $0014,x
	; REP #$20
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $36(a0,d1.w)		; STA $0036,x
	ror.w	#8, d0
	move.b	d0, $37(a0,d1.w)
	ror.w	#8, d0
	LDWB	$05(a5), $06(a5), d0
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	; SEP #$20
	tst.b	$34(a5)
	bne.s	CODE_C25123
	move.b	#$1C, d0
	bra.s	CODE_C25125

CODE_C25123:
	move.b	#$04, d0
CODE_C25125:
	move.b	d0, $0B(a0,d1.w)		; STA $000B,x
CODE_C25128:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

; -- CODE_C2512B ------------------------------------------------------------
CODE_C2512B:
	; REP #$10
	jsr	CODE_C108C5
	bne.s	CODE_C25167
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)			; STA $0000,x
	move.b	#$06, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	move.b	$14(a5), d0
	move.b	d0, $14(a0,d1.w)		; STA $0014,x
	; REP #$20
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $36(a0,d1.w)		; STA $0036,x
	ror.w	#8, d0
	move.b	d0, $37(a0,d1.w)
	ror.w	#8, d0
	LDWB	$05(a5), $06(a5), d0
	move.b	d0, $05(a0,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0
	move.b	d0, $08(a0,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
	; SEP #$20
	tst.b	$34(a5)
	bne.s	CODE_C2515E
	move.b	$39(a5), d0
	ori.b	#$C0, d0
	bra.s	CODE_C25162

CODE_C2515E:
	move.b	$39(a5), d0
	ori.b	#$80, d0
CODE_C25162:
	move.b	d0, $0B(a0,d1.w)		; STA $000B,x
	addq.b	#1, $39(a5)
CODE_C25167:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

; -- CODE_C2516A ------------------------------------------------------------
CODE_C2516A:
	move.b	$33(a5), d0
	cmpi.b	#$28, d0
	bpl.s	CODE_C25192
	addq.b	#1, $33(a5)
	andi.b	#$03, d0
	bne.s	CODE_C25187
	; REP #$20
	move.w	#$001F, d0
	STW	d0, (W+$000C).w
	STW	d0, (W+$000E).w
	; SEP #$20
	jsr	CODE_C10111
CODE_C25187:
	move.b	$33(a5), d0
	andi.b	#$01, d0
	bne.s	CODE_C25191
	jsr	CODE_C03C72
CODE_C25191:
	rts

CODE_C25192:
	jsr	CODE_C108DE
	rts

; -- CODE_C25197 ------------------------------------------------------------
CODE_C25197:
	rts

; -- CODE_C25198 ------------------------------------------------------------
CODE_C25198:
	; REP #$10
	LDW	$1C(a5), d1			; LDX $1C
	lea	(W).w, a0
	move.b	$14(a0,d1.w), d0		; LDA $0014,x
	or.b	$32(a5), d0
	move.b	d0, $14(a5)
	clr.b	$0E(a5)
	tst.b	$35(a0,d1.w)			; LDA $0035,x : BMI
	bmi.s	CODE_C251B6
	move.b	$02(a0,d1.w), d0		; LDA $0002,x (kept in d0.b!)
	moveq	#0, d1				; LDX #$0000 : SEP #$10 : TAX
	andi.w	#$00FF, d2
	move.b	d0, d1
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C251BD_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C251B6:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	jsr	CODE_C108EF
	rts

DATA_C251BD_68k:
	dc.l	CODE_C251CD
	dc.l	CODE_C25278
	dc.l	CODE_C25218
	dc.l	CODE_C25261
	dc.l	CODE_C25278
	dc.l	CODE_C25278
	dc.l	CODE_C25278
	dc.l	CODE_C25278

; -- CODE_C251CD ------------------------------------------------------------
CODE_C251CD:
	cmp.b	$35(a5), d0
	beq.s	CODE_C251E2
	move.b	d0, $35(a5)
	clr.b	$03(a5)
	move.b	#$06, d0
	jsr	CODE_C03C3C
	moveq	#$00, d2			; LDY #$00
	jsr	CODE_C25332
	bra.s	CODE_C2520F

CODE_C251E2:
	tst.b	$03(a5)
	bne.s	CODE_C251F2
	tst.b	$17(a5)
	bpl.s	CODE_C2520F
	addq.b	#1, $03(a5)
	move.b	#$18, d0
	move.b	d0, $33(a5)
	bra.s	CODE_C2520F

CODE_C251F2:
	tst.b	$33(a5)
	beq.s	CODE_C251FF
	subq.b	#1, $33(a5)
	beq.s	CODE_C251FF
	jsr	CODE_C25279
	bra.s	CODE_C25213

CODE_C251FF:
	; REP #$10
	LDW	$1C(a5), d1			; LDX $1C
	lea	(W).w, a0
	ori.b	#$01, $35(a0,d1.w)		; LDA $0035,x : ORA #$01 : STA $0035,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	bra.s	CODE_C25213

CODE_C2520F:
	jsr	CODE_C03C17
CODE_C25213:
	jsr	CODE_C03C72
	rts

; -- CODE_C25218 ------------------------------------------------------------
CODE_C25218:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	cmp.b	$35(a5), d0
	beq.s	CODE_C25233
	move.b	d0, $35(a5)
	clr.b	$03(a5)
	move.b	#$05, d0
	jsr	CODE_C03C3C
	moveq	#$00, d2			; LDY #$00
	jsr	CODE_C25332
	move.b	#$18, d0
	move.b	d0, $33(a5)
	bra.s	CODE_C25258

CODE_C25233:
	tst.b	$03(a5)
	bne.s	CODE_C25244
	subq.b	#1, $33(a5)
	beq.s	CODE_C25240
	jsr	CODE_C25287
	bra.s	CODE_C25244

CODE_C25240:
	addq.b	#1, $03(a5)
	bra.s	CODE_C25258

CODE_C25244:
	tst.b	$17(a5)
	bpl.s	CODE_C25258
	; REP #$10
	LDW	$1C(a5), d1			; LDX $1C
	lea	(W).w, a0
	ori.b	#$01, $35(a0,d1.w)		; LDA $0035,x : ORA #$01 : STA $0035,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	bra.s	CODE_C2525C

CODE_C25258:
	jsr	CODE_C03C17
CODE_C2525C:
	jsr	CODE_C03C72
	rts

; -- CODE_C25261 ------------------------------------------------------------
CODE_C25261:
	cmp.b	$35(a5), d0
	beq.s	CODE_C2526F
	move.b	d0, $35(a5)
	clr.b	$03(a5)
	move.b	#$03, d0
	jsr	CODE_C03C3C
CODE_C2526F:
	jsr	CODE_C03C17
	jsr	CODE_C03C72
	rts
