; ---------------------------------------------------------------------------
; unit471: Bank $C1 state machine (dispatched from CODE_C17271, DATA_C17277_68k):
;          state CODE_C17484 (sub-states C17493..C1751C) and
;          state CODE_C1753A (sub-states C17547..C175C2).
; D = object (a5), DB = $80, A8 X8 at entry. JSL helpers -> jsr.
; ---------------------------------------------------------------------------

; -- CODE_C17484 -------------------------------------------------------------
CODE_C17484:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX.b $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C17489_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP.w (DATA_C17489,x)

	even
DATA_C17489_68k:
	dc.l	CODE_C17493
	dc.l	CODE_C174B3
	dc.l	CODE_C174E2
	dc.l	CODE_C174FE
	dc.l	CODE_C1751C

CODE_C17493:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$61, d0
	moveq	#1, d1				; LDX.b #$01
	jsr	CODE_C0265B
	move.b	#$2B, d0
	jsr	CODE_C03205
	move.b	#$04, d0
	jsr	CODE_C03C3C
	jsr	CODE_C3090B
	move.b	#$20, d0
	move.b	d0, $32(a5)
CODE_C174B3:
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C174D5
	move.b	#$04, d0
	move.b	d0, $03(a5)
	jsr	CODE_C10893			; returns A8 X16, Z = slot found
	bne	CODE_C174D0
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)			; STA.w $0000,x
	move.b	#$5B, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$0E, d0
	move.b	d0, $0B(a0,d1.w)
CODE_C174D0:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	clr.b	(W+$0BE9).w
CODE_C174D5:
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

CODE_C174E2:
	move.b	(W+$0BE9).w, d0			; LDA.w $0BE9 : BEQ
	beq	CODE_C174F1
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$05, d0
	jsr	CODE_C03C3C
CODE_C174F1:
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

CODE_C174FE:
	move.b	(W+$0BE9).w, d0
	cmpi.b	#$03, d0
	bne	CODE_C1750F
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	#$06, d0
	jsr	CODE_C03C3C
CODE_C1750F:
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

CODE_C1751C:
	move.b	(W+$0BE9).w, d0
	bne	CODE_C1752D
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$07, d0
	jsr	CODE_C03C3C
CODE_C1752D:
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

; -- CODE_C1753A -------------------------------------------------------------
CODE_C1753A:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX.b $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C1753F_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP.w (DATA_C1753F,x)

	even
DATA_C1753F_68k:
	dc.l	CODE_C17547
	dc.l	CODE_C17553
	dc.l	CODE_C1757F
	dc.l	CODE_C175C2

CODE_C17547:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$08, d0
	move.b	d0, $32(a5)
	move.b	#$20, d0
	move.b	d0, $33(a5)
CODE_C17553:
	subq.b	#1, $33(a5)			; DEC.b $33 : BNE
	bne	CODE_C17572
	move.b	#$04, d0
	move.b	d0, $03(a5)
	; REP #$21 (C=0): LDA.w $0C05 / ADC.w #$0004 / STA.w $0C50
	move.b	(W+$0C06).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	addq.w	#4, d0
	STW	d0, (W+$0C50).w
	move.b	#$34, d0			; SEP #$20
	jsr	CODE_C30E73
	move.b	#$03, d0
	move.b	d0, $33(a5)
CODE_C17572:
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

CODE_C1757F:
	subq.b	#1, $33(a5)			; DEC.b $33 : BNE
	bne	CODE_C175B5
	move.b	#$34, d0
	jsr	CODE_C30EB0
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C175AD
	jsr	CODE_C10893			; returns A8 X16, Z = slot found
	bne	CODE_C175A2
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)			; STA.w $0000,x
	move.b	#$5B, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$10, d0
	move.b	d0, $0B(a0,d1.w)
CODE_C175A2:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	clr.b	(W+$0BEA).w
	move.b	#$06, d0
	move.b	d0, $03(a5)
	bra	CODE_C17572

CODE_C175AD:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$20, d0
	move.b	d0, $33(a5)
CODE_C175B5:
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

CODE_C175C2:
	move.b	(W+$0BEA).w, d0			; LDA.w $0BEA : BEQ
	beq	CODE_C175CE
	move.b	#$0C, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts

CODE_C175CE:
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts
