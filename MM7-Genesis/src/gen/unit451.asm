; ---------------------------------------------------------------------------
; unit451: Solid-object pushout entry, player mode-restore/Super Adapter init,
; weapon energy tick, Rush/Super Adapter player states
; (CODE_C10BC5..CODE_C11942). Hand-translated from Routine_Macros_MM7.asm.
; D = $0C00 (a5) for player routines, DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C10BC5: Solid-object pushout entry (A16 X16) -----------------------
CODE_C10BC5:
	clr.w	(W+$0016).w			; STZ $0016
	LDW	(W+$0010).w, d0			; LDA $0010
	LDW	(W+$0012).w, d3
	or.w	d3, d0				; ORA $0012 : BEQ CODE_C10BC4
	bne.s	CODE_C10BC5_go
	jmp	CODE_C10BC4			; (in unit156)
CODE_C10BC5_go:
	jmp	CODE_C10BE4			; (in unit170)

; -- CODE_C10D2B: Restore normal Mega Man sprite table & animation -----------
CODE_C10D2B:
	move.b	#$9B, $2C(a5)			; LDA #DATA_81B89B : STA $2C
	move.b	#$B8, $2D(a5)			; LDA #DATA_81B89B>>8 : STA $2D
	clr.b	$0A(a5)				; STZ $0A
	clr.b	$12(a5)				; STZ $12
	move.b	#$02, $01(a5)			; LDA #$02 : STA $01
	clr.b	(W+$0BC9).w			; STZ $0BC9
	clr.b	$76(a5)				; STZ $76
	clr.b	$5F(a5)				; STZ $5F
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02 : JSR (DATA_C10D50,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C10D50_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	moveq	#$0F, d1			; LDX #$0F
	lea	(W+$0C70).w, a0
CODE_C10D49:
	clr.b	(a0,d1.w)			; STZ $0C70,x
	subq.b	#1, d1				; DEX : BPL (X8 keeps high byte 0)
	bpl.s	CODE_C10D49
	rts

DATA_C10D50_68k:
	dc.l	CODE_C10D96, CODE_C10D9F, CODE_C10DAF, CODE_C10DBF
	dc.l	CODE_C10DCF, CODE_C10DE1, CODE_C10DF1, CODE_C10D96
	dc.l	CODE_C10E0C, CODE_C10E15, CODE_C10E24, CODE_C10E3A
	dc.l	CODE_C10DFC, CODE_C10E07, CODE_C10E41, CODE_C10E07
	dc.l	CODE_C10E33, CODE_C10D96, CODE_C10DBF, CODE_C10E48
	dc.l	CODE_C10E4F, CODE_C10E56, CODE_C10E5D, CODE_C10E68
	dc.l	CODE_C10D96, CODE_C10E6F, CODE_C10E76, CODE_C10D96
	dc.l	CODE_C10E81, CODE_C10D96, CODE_C10D96, CODE_C10D96
	dc.l	CODE_C10E88, CODE_C10D96, CODE_C10D96

CODE_C10D96:
	clr.b	$03(a5)				; STZ $03
	move.b	#$00, d0
	jsr	CODE_C03C3C
	rts

CODE_C10D9F:
	move.b	$03(a5), d0
	beq.s	CODE_C10DA8
	moveq	#$1E, d1
	jmp	CODE_C130CD

CODE_C10DA8:
	move.b	#$1E, d0
	jsr	CODE_C03C3C
	rts

CODE_C10DAF:
	move.b	$03(a5), d0
	beq.s	CODE_C10DB8
	moveq	#$09, d1
	jmp	CODE_C130CD

CODE_C10DB8:
	move.b	#$09, d0
	jsr	CODE_C03C3C
	rts

CODE_C10DBF:
	move.b	$03(a5), d0
	beq.s	CODE_C10DC8
	moveq	#$0B, d1
	jmp	CODE_C130CD

CODE_C10DC8:
	move.b	#$0B, d0
	jsr	CODE_C03C3C
	rts

CODE_C10DCF:
	move.b	$03(a5), d0
	cmpi.b	#$02, d0
	bne.s	CODE_C10DDA
	moveq	#$11, d1
	jmp	CODE_C130CD

CODE_C10DDA:
	move.b	#$11, d0
	jsr	CODE_C03C3C
	rts

CODE_C10DE1:
	move.b	$03(a5), d0
	beq.s	CODE_C10DEA
	moveq	#$13, d1
	jmp	CODE_C130CD

CODE_C10DEA:
	move.b	#$13, d0
	jsr	CODE_C03C3C
	rts

CODE_C10DF1:
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	d0, $29(a5)
	bra.s	CODE_C10DCF

CODE_C10DFC:
	move.b	#$00, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	$29(a5)
	bra.w	CODE_C10D96

CODE_C10E07:
	moveq	#0, d1
	move.b	$4A(a5), d1			; LDX $4A : JMP (DATA_C10D50,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C10D50_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

CODE_C10E0C:
	clr.b	$03(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	rts

CODE_C10E15:
	move.b	#$18, d0
	moveq	#0, d1
	move.b	$03(a5), d1
	cmpi.b	#$02, d1
	bne.s	CODE_C10E1F
	move.b	#$03, d0
CODE_C10E1F:
	jsr	CODE_C03C3C
	rts

CODE_C10E24:
	move.b	#$03, d0
	moveq	#0, d1
	move.b	$03(a5), d1
	cmpi.b	#$02, d1
	bne.s	CODE_C10E2E
	move.b	#$18, d0
CODE_C10E2E:
	jsr	CODE_C03C3C
	rts

CODE_C10E33:
	move.b	#$1C, d0
	jsr	CODE_C03C3C
	rts

CODE_C10E3A:
	move.b	#$1B, d0
	jsr	CODE_C03C3C
	rts

CODE_C10E41:
	move.b	#$07, d0
	jsr	CODE_C03C3C
	rts

CODE_C10E48:
	move.b	#$1B, d0
	jsr	CODE_C03C3C
	rts

CODE_C10E4F:
	move.b	#$3A, d0
	jsr	CODE_C03C3C
	rts

CODE_C10E56:
	move.b	#$00, d0
	jsr	CODE_C03C3C
	rts

CODE_C10E5D:
	move.b	$03(a5), d0
	beq.s	CODE_C10E67
	move.b	#$27, d0
	jsr	CODE_C03C3C
CODE_C10E67:
	rts

CODE_C10E68:
	move.b	#$27, d0
	jsr	CODE_C03C3C
	rts

CODE_C10E6F:
	move.b	#$27, d0
	jsr	CODE_C03C3C
	rts

CODE_C10E76:
	move.b	$03(a5), d0
	beq.s	CODE_C10E80
	move.b	#$4C, d0
	jsr	CODE_C03C3C
CODE_C10E80:
	rts

CODE_C10E81:
	move.b	#$27, d0
	jsr	CODE_C03C3C
	rts

CODE_C10E88:
	move.b	#$27, d0
	jsr	CODE_C03C3C
	rts

; -- CODE_C10E8F: Switch Mega Man into Super Adapter form --------------------
CODE_C10E8F:
	move.b	#$6A, $2C(a5)			; LDA #DATA_81BD6A : STA $2C
	move.b	#$BD, $2D(a5)			; LDA #DATA_81BD6A>>8 : STA $2D
	move.b	#$01, d0
	move.b	d0, $12(a5)			; STA $12
	move.b	d0, $0A(a5)			; STA $0A
	move.b	#$02, $01(a5)			; LDA #$02 : STA $01
	move.b	$02(a5), d0
	cmpi.b	#$10, d0
	beq.s	CODE_C10EAB
	move.b	#$18, d0
	move.b	d0, $02(a5)
CODE_C10EAB:
	clr.b	$03(a5)
	clr.b	$29(a5)
	clr.b	(W+$0BC9).w
	clr.b	$76(a5)
	clr.b	$5F(a5)
	clr.b	$61(a5)
	clr.b	$62(a5)
	moveq	#0, d2				; LDY #$00
	jsr	CODE_C03C3C
	move.b	#$0A, d0
	move.b	d0, $5E(a5)
	moveq	#$10, d1			; LDX #$10
	jsr	CODE_C008F4
	moveq	#$0F, d1			; LDX #$0F
	lea	(W+$0C70).w, a0
CODE_C10ECC:
	clr.b	(a0,d1.w)			; STZ $0C70,x
	subq.b	#1, d1				; DEX : BPL (X8 keeps high byte 0)
	bpl.s	CODE_C10ECC
	jmp	CODE_C1106D

; -- CODE_C10ED5: Decrement weapon-status / cooldown counters ----------------
CODE_C10ED5:
	subq.b	#1, (W+$0BCA).w
	subq.b	#1, (W+$0BBF).w
	subq.b	#1, (W+$0BC0).w
	subq.b	#1, (W+$0BC1).w
	subq.b	#1, (W+$0BC2).w
	subq.b	#1, (W+$0BC3).w
	subq.b	#1, (W+$0BC5).w
	subq.b	#1, (W+$0BC4).w
	subq.b	#1, (W+$0BC6).w
	rts

; -- CODE_C11852: Player state (riding Rush / waiting on Rush slot $0C80) ----
CODE_C11852:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03 : JMP (DATA_C11857,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C11857_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C11857_68k:
	dc.l	CODE_C1185B
	dc.l	CODE_C11868

CODE_C1185B:
	move.b	#$02, $03(a5)
	move.b	#$05, d0
	jsr	CODE_C03C3C
	bra.s	CODE_C1186C

CODE_C11868:
	jsr	CODE_C03C17
CODE_C1186C:
	tst.b	(W+$0C80).w			; LDA $0C80 : BEQ
	beq.s	CODE_C11877
	move.b	(W+$0C8A).w, d0
	subq.b	#1, d0				; DEC : BEQ
	beq.s	CODE_C1187C
CODE_C11877:
	clr.b	$53(a5)				; STZ $53
	jmp	CODE_C13293

CODE_C1187C:
	rts

; -- CODE_C118F5: Player airborne / knockback or special transition ----------
CODE_C118F5:
	moveq	#$33, d1
	jsr	CODE_C125F0
	bcs.s	CODE_C11908			; carry return
	moveq	#$2D, d1
	jsr	CODE_C12603
	bcs.s	CODE_C11908			; carry return
	move.b	#$1C, d0
	jsr	CODE_C13115
CODE_C11908:
	moveq	#$33, d1
	jsr	CODE_C1265D
	bcs.s	CODE_C11920			; carry return
	moveq	#$2D, d1
	jsr	CODE_C126BC
	bcs.s	CODE_C11920			; carry return
	moveq	#$1D, d1
	jsr	CODE_C1307B
	moveq	#$1C, d1
	jsr	CODE_C1311F
CODE_C11920:
	ori.b	#$20, $63(a5)			; LDA #$20 : TSB $63
	jsr	CODE_C13063			; returns Z + direction bits in d0.b
	beq.s	CODE_C11942
	clr.w	$4C(a5)				; REP #$30 : STZ $4C
	clr.w	$58(a5)				; STZ $58
	move.w	#$FE80, d1			; LDX #$FE80
	btst	#1, d0				; BIT #$0002 : BNE
	bne.s	CODE_C1193A
	move.w	#$0180, d1			; LDX #$0180
CODE_C1193A:
	STW	d1, $18(a5)			; STX $18
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C10257
CODE_C11942:
	jsr	CODE_C1119A
	jmp	CODE_C132C0
