; ---------------------------------------------------------------------------
; unit473: Bank $C1 state machine (dispatched from CODE_C17271, DATA_C17277_68k):
;          state CODE_C1775E, sub-states C17771 .. C17873 (DATA_C17763_68k).
; D = object (a5), DB = $80, A8 X8 at entry. JSL helpers -> jsr.
; ---------------------------------------------------------------------------

CODE_C1775E:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX.b $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C17763_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP.w (DATA_C17763,x)

	even
DATA_C17763_68k:
	dc.l	CODE_C17771
	dc.l	CODE_C17789
	dc.l	CODE_C177B3
	dc.l	CODE_C177CC
	dc.l	CODE_C177F2
	dc.l	CODE_C17838
	dc.l	CODE_C17873

CODE_C17771:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$40, d0
	move.b	d0, $32(a5)
	moveq	#1, d1				; LDX.b #$01 (A = $40 passed to the call)
	jsr	CODE_C0265B
	move.b	#$2B, d0
	jsr	CODE_C031DA
	jsr	CODE_C3090B
CODE_C17789:
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C177B2
	move.b	#$04, d0
	move.b	d0, $03(a5)
	jsr	CODE_C10893			; returns A8 X16, Z = slot found
	bne	CODE_C177A6
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)			; STA.w $0000,x
	move.b	#$5B, d0
	move.b	d0, $0A(a0,d1.w)
	move.b	#$12, d0
	move.b	d0, $0B(a0,d1.w)
CODE_C177A6:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	#$80, d0
	move.b	d0, $32(a5)
	moveq	#2, d1				; LDX.b #$02
	jsr	CODE_C0265B
CODE_C177B2:
	rts

CODE_C177B3:
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C177CB
	move.b	#$06, d0
	move.b	d0, $03(a5)
	jsr	CODE_C30941
	move.b	#$01, d0
	move.b	d0, $32(a5)
	move.b	#$FF, d0
	moveq	#3, d1				; LDX.b #$03
	jsr	CODE_C0265B
CODE_C177CB:
	rts

CODE_C177CC:
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C177F1
	; REP #$21 (C=0)
	LDW	(W+$1DFC).w, d0
	addi.w	#$0080, d0
	STWB	d0, $05(a5), $06(a5)		; STA.b $05
	LDW	(W+$1E00).w, d0			; CLC
	addi.w	#$0070, d0
	STW	d0, $08(a5)
	move.b	#$08, d0			; SEP #$20
	move.b	d0, $03(a5)
	move.b	#$40, d0
	move.b	d0, $32(a5)
CODE_C177ED:
	move.b	#$08, d0
	move.b	d0, $33(a5)
CODE_C177F1:
	rts

CODE_C177F2:
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C17819
	move.b	#$0A, d0
	move.b	d0, $03(a5)
	move.b	#$FF, d0
	moveq	#4, d1				; LDX.b #$04
	jsr	CODE_C0265B
	clr.b	(W+$00BC).w
	move.b	#$3F, d0
	move.b	d0, (W+$00BD).w
	clr.b	(W+$00BE).w
	clr.b	(W+$00BF).w
	clr.b	(W+$00C0).w
	clr.b	$35(a5)
	move.b	#$10, d0
	move.b	d0, $32(a5)
CODE_C17819:
	subq.b	#1, $33(a5)			; DEC.b $33 : BNE
	bne	CODE_C17837
	move.w	#$007F, d0			; REP #$20
	STW	d0, (W+$000C).w
	STW	d0, (W+$000E).w
	jsr	CODE_C10148			; SEP #$20
	jsr	CODE_D8E082
	bra	CODE_C177ED

CODE_C17837:
	rts

CODE_C17838:
	move.b	#$FF, d0
	moveq	#4, d1				; LDX.b #$04
	jsr	CODE_C0265B
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C17819			; (BNE C17868 : BRA C17819)
	move.b	$35(a5), d0
	cmpi.b	#$1F, d0
	beq	CODE_C1786A
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
	move.b	d0, (W+$0BEC).w
	cmp.b	(W+$00BE).w, d0			; CMP.w $00BE : BCC
	blo	CODE_C1785B
	move.b	d0, (W+$00BE).w
CODE_C1785B:
	addq.b	#1, d0				; INC
	cmpi.b	#$1F, d0
	blo	CODE_C17862
	move.b	#$1F, d0
CODE_C17862:
	move.b	d0, $35(a5)
	move.b	#$10, d0
	move.b	d0, $32(a5)
	bra	CODE_C17819

CODE_C1786A:
	move.b	#$0C, d0
	move.b	d0, $03(a5)
	move.b	#$60, d0
	move.b	d0, $32(a5)
	rts

CODE_C17873:
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C17819
	move.b	#$80, d0
	move.b	d0, (W+$0BDB).w
	jsr	CODE_C108EF
	rts
