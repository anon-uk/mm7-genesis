; ---------------------------------------------------------------------------
; unit179: Boss state machine & combat loop (CODE_C20A59..CODE_C20CA2).
; D = $19C0 (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C20A59: Boss entrance state dispatch ------------------------------
CODE_C20A59:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C20A5E_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C20A5E,x)

DATA_C20A5E_68k:
	dc.l	CODE_C20A64
	dc.l	CODE_C20A64
	dc.l	CODE_C20A98

CODE_C20A64:
	; REP #$20 (A16 X8)
	move.w	#$A7D9, d0			; LDA #DATA_80A7D9 (low 16)
	STWB	d0, $23(a5), $24(a5)		; STA $23 (odd)
	LDW	(W+$1DFA).w, d0
	addi.w	#$00C0, d0			; CLC : ADC #$00C0
	STWB	d0, $05(a5), $06(a5)		; STA $05 (odd)
	LDW	(W+$1DFE).w, d0
	addi.w	#$0110, d0			; CLC : ADC #$0110
	STW	d0, $08(a5)
	move.w	#$0100, d0
	STW	d0, $1A(a5)
	move.w	#$FFC0, d0
	STW	d0, $18(a5)
	; SEP #$20 (A8 X8)
	move.b	#$08, d0
	move.b	d0, $1D(a5)
	clr.b	$1E(a5)
	clr.b	$1C(a5)
	clr.b	$32(a5)
	move.b	#$04, d0
	move.b	d0, $02(a5)
	rts

CODE_C20A98:
	; REP #$20 (A16 X8)
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; LDA $1DC5 (odd)
	LDW	(W+$1DFA).w, d3
	cmp.w	d3, d0
	bne.s	CODE_C20AB4
	LDW	(W+$1DC8).w, d0
	LDW	(W+$1DFE).w, d3
	cmp.w	d3, d0
	bne.s	CODE_C20AB4
	move.w	#$0004, d0
	STWB	d0, $01(a5), $02(a5)		; STA $01 (A16, odd)
	clr.b	$02(a5)				; STZ $02 (A16 -> $02 and $03)
	clr.b	$03(a5)
	jsr	CODE_C20F35
CODE_C20AB4:
	rts

; -- CODE_C20AB5: Boss active combat main handler ---------------------------
CODE_C20AB5:
	moveq	#$00, d1			; LDX #$00
	moveq	#$06, d2			; LDY #$06
	jsr	CODE_C30D14
	moveq	#$00, d1			; LDX #$00
	moveq	#$04, d2			; LDY #$04
	jsr	CODE_C30D3E
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C20BF1_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_C20BF1,x)
	move.b	$3D(a5), d0
	bne.s	CODE_C20AD6
	move.b	$14(a5), d0
	andi.b	#$F1, d0			; $C20AD0: 29 F1 (AND #$F1)
	or.b	$38(a5), d0			; $C20AD2: 05 38 (ORA $38) — mis-decoded in disasm as AND.w #$05F1 : SEC
	move.b	d0, $14(a5)
CODE_C20AD6:
	move.b	$2E(a5), d0
	move.b	d0, $39(a5)
	move.b	(W+$0C2E).w, d0
	bne.s	CODE_C20AE2
	bra.w	CODE_C20BBA

CODE_C20AE2:
	jsr	CODE_C30450
	bne.s	CODE_C20AEB
	bra.w	CODE_C20BBA

CODE_C20AEB:
	bpl.s	CODE_C20AFD
	move.b	$37(a5), d0
	beq.s	CODE_C20AF4
	bra.w	CODE_C20BBA

CODE_C20AF4:
	move.b	#$06, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	jmp	CODE_C20F14

CODE_C20AFD:
	move.b	$37(a5), d0
	beq.s	CODE_C20B04
	bra.w	CODE_C20BBA

CODE_C20B04:
	clr.b	$3B(a5)
	clr.b	$3D(a5)
	move.b	(W+$0BDE).w, d0
	cmpi.b	#$0B, d0
	beq.s	CODE_C20B1C
	cmpi.b	#$09, d0
	beq.s	CODE_C20B17
	cmpi.b	#$10, d0
	bne.s	CODE_C20B28
CODE_C20B17:
	clr.b	$37(a5)
	bra.w	CODE_C20BBA

CODE_C20B1C:
	clr.b	$37(a5)
	move.b	#$0A, d0
	move.b	d0, $0B(a5)
	jsr	CODE_C20F58
	bra.w	CODE_C20BBA

CODE_C20B28:
	cmpi.b	#$02, d0
	beq.s	CODE_C20B38
	cmpi.b	#$03, d0
	beq.s	CODE_C20B38
	cmpi.b	#$0C, d0
	beq.s	CODE_C20B38
	cmpi.b	#$06, d0
	bne.w	CODE_C20B9F
CODE_C20B38:
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	$25(a5)
	; REP #$10 (A8 X16)
	LDWB	(W+$0BDF).w, (W+$0BE0).w, d1	; LDX $0BDF (odd)
	lea	(W).w, a0
	; BIT $0014,x : REP #$20
	move.w	#$0300, d0
	STW	d0, $1A(a5)
	move.w	#$0200, d0
	btst	#6, $14(a0,d1.w)		; BVS CODE_C20B57
	bne.s	CODE_C20B57
	move.w	#$FE00, d0
CODE_C20B57:
	STW	d0, $18(a5)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	clr.b	$3B(a5)
	clr.b	$3D(a5)
	move.b	#$09, d0
	moveq	#0, d1
	move.b	(W+$0BDE).w, d1			; LDX $0BDE
	cmpi.b	#$02, d1
	beq.s	CODE_C20B80
	cmpi.b	#$03, d1
	beq.s	CODE_C20B80
	cmpi.b	#$0C, d1
	beq.s	CODE_C20B80
	move.b	#$01, d0
	move.b	d0, $3B(a5)
	move.b	#$19, d0
	jsr	CODE_C031DA
	move.b	#$08, d0
CODE_C20B80:
	jsr	CODE_C03C3C
	move.b	(W+$0BDE).w, d0
	cmpi.b	#$03, d0
	beq.s	CODE_C20B8F
	cmpi.b	#$0C, d0
	bne.s	CODE_C20B9B
CODE_C20B8F:
	move.b	#$01, d0
	move.b	d0, $3D(a5)
	move.b	$14(a5), d0
	andi.b	#$F1, d0
	ori.b	#$0C, d0
	move.b	d0, $14(a5)
CODE_C20B9B:
	move.b	#$14, d0
	move.b	d0, $32(a5)
CODE_C20B9F:
	move.b	#$3C, d0
	move.b	d0, $37(a5)
	move.b	(W+$0BDE).w, d0
	cmpi.b	#$06, d0
	beq.s	CODE_C20BE0
	move.b	#$19, d0
	jsr	CODE_C031DA
	move.b	$3D(a5), d0
	bne.s	CODE_C20BE0
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
	bra.s	CODE_C20BE0

CODE_C20BBA:
	move.b	$37(a5), d0
	beq.s	CODE_C20BE0
	move.b	$39(a5), d0
	move.b	d0, $2E(a5)
	move.b	$37(a5), d0
	andi.b	#$01, d0
	bne.s	CODE_C20BD2
	move.b	$3D(a5), d0
	bne.s	CODE_C20BDE
	move.b	$38(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	bra.s	CODE_C20BDE

CODE_C20BD2:
	move.b	$3B(a5), d0
	bne.s	CODE_C20BDE
	move.b	$3D(a5), d0
	bne.s	CODE_C20BDE
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
CODE_C20BDE:
	subq.b	#1, $37(a5)			; DEC $37
CODE_C20BE0:
	jsr	CODE_C3054F
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

DATA_C20BF1_68k:
	dc.l	CODE_C20C01
	dc.l	CODE_C20C83
	dc.l	CODE_C20D4F
	dc.l	CODE_C20E07
	dc.l	CODE_C20CA3
	dc.l	CODE_C20EB8
	dc.l	CODE_C20C61
	dc.l	CODE_C20F14

; -- CODE_C20C01: Boss intro float-up ---------------------------------------
CODE_C20C01:
	jsr	CODE_C1028F
	; REP #$30 (A16 X16)
	LDW	$18(a5), d0
	bne.s	CODE_C20C25
	; SEP #$20 (A8 X16)
	move.w	#$FF80, d1			; LDX #$FF80
	move.w	#$0002, d2			; LDY #$0002
	move.b	$32(a5), d0
	eori.b	#$01, d0
	move.b	d0, $32(a5)
	beq.s	CODE_C20C21
	move.w	#$0080, d1			; LDX #$0080
	move.w	#$FFFE, d2			; LDY #$FFFE
CODE_C20C21:
	STW	d1, $18(a5)			; STX $18
	STWB	d2, $1D(a5), $1E(a5)		; STY $1D (odd)
CODE_C20C25:
	; REP #$20 : SEP #$10 (A16 X8)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	LDW	$08(a5), d0
	LDW	(W+$1DC8).w, d3
	sub.w	d3, d0				; SEC : SBC $1DC8
	cmpi.w	#$0040, d0			; CMP #$0040 : BCS
	bhs.s	CODE_C20C5E
	clr.w	$18(a5)				; STZ $18 (A16)
	clr.w	$1A(a5)				; STZ $1A (A16)
	clr.b	$1D(a5)				; STZ $1D (A16, odd)
	clr.b	$1E(a5)
	; SEP #$20 (A8 X8)
	move.b	#$03, d0
	jsr	CODE_C03C3C
	jsr	CODE_C302C0
	move.b	#$06, d0
	move.b	d0, $02(a5)
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	d0, $33(a5)
	move.b	d0, $32(a5)
	clr.b	$1D(a5)
	move.b	#$04, d0
	move.b	d0, $3A(a5)
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	move.b	d0, $29(a5)
CODE_C20C5E:
	; SEP #$20
	rts

; -- CODE_C20C61: Boss health fill wait -------------------------------------
CODE_C20C61:
	move.b	$3C(a5), d0
	bne.s	CODE_C20C72
	move.b	$17(a5), d0
	bpl.s	CODE_C20C82
	move.b	$16(a5), d0
	subq.b	#1, d0
	bne.s	CODE_C20C82
	move.b	#$01, d0
	move.b	d0, $3C(a5)
CODE_C20C72:
	jsr	CODE_C302D0
	bcc.s	CODE_C20C82
	clr.b	$35(a5)
	move.b	#$10, d0
	move.b	d0, $34(a5)
	move.b	#$02, d0
	move.b	d0, $02(a5)
CODE_C20C82:
	rts

; -- CODE_C20C83: Boss idle / choose next action ----------------------------
CODE_C20C83:
	jsr	CODE_C30163
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, $0C(a5)
	subq.b	#1, $34(a5)			; DEC $34
	bne.s	CODE_C20CA2
	move.b	#$40, d0
	move.b	d0, $34(a5)
	move.b	#$04, d0
	moveq	#0, d1
	move.b	$36(a5), d1			; LDX $36
	beq.s	CODE_C20C9E
	move.b	d1, d0				; TXA
	move.b	d0, $3A(a5)
CODE_C20C9E:
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C20CA2:
	rts
