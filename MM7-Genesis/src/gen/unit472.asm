; ---------------------------------------------------------------------------
; unit472: Bank $C1 state machine (dispatched from CODE_C17271, DATA_C17277_68k):
;          state CODE_C175DB (sub-states C175EA..C17697) and
;          state CODE_C176B4 (sub-states C176C3..C17739).
; D = object (a5), DB = $80, A8 X8 at entry. JSL helpers -> jsr.
; ---------------------------------------------------------------------------

; -- CODE_C175DB -------------------------------------------------------------
CODE_C175DB:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX.b $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C175E0_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP.w (DATA_C175E0,x)

	even
DATA_C175E0_68k:
	dc.l	CODE_C175EA
	dc.l	CODE_C1760C
	dc.l	CODE_C1763E
	dc.l	CODE_C17664
	dc.l	CODE_C17697

CODE_C175EA:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$4A, d0
	move.b	d0, $12(a5)
	move.w	#$C77F, d0			; REP #$20 : LDA.w #DATA_81C77F
	STW	d0, $2C(a5)			; STA.b $2C
	move.w	#$C1F8, d0			; LDA.w #DATA_80C1F8
	STWB	d0, $23(a5), $24(a5)		; STA.b $23 (odd offset: byte stores)
	move.b	#$68, d0			; SEP #$20
	moveq	#$40, d1			; LDX.b #$40
	jsr	CODE_C008F4
	move.b	#$40, d0
	move.b	d0, $32(a5)
CODE_C1760C:
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C1763D
	move.b	#$04, d0
	move.b	d0, $03(a5)
	; REP #$21 (C=0)
	LDW	(W+$1DFC).w, d0
	addi.w	#$0050, d0
	STW	d0, (W+$0C50).w
	LDW	(W+$1DFC).w, d0			; CLC
	addi.w	#$0090, d0
	STWB	d0, $05(a5), $06(a5)		; STA.b $05
	LDW	(W+$1E00).w, d0			; SEC
	subi.w	#$0020, d0
	STW	d0, $08(a5)
	move.b	#$60, d0			; SEP #$20
	jsr	CODE_C30E73
	move.b	#$20, d0
	move.b	d0, $32(a5)
CODE_C1763D:
	rts

CODE_C1763E:
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C17663
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	d0, $29(a5)
	move.b	#$0D, d0
	jsr	CODE_C03C3C
	jsr	CODE_C03A99
	move.b	#$3E, d0
	jsr	CODE_C031DA
	move.w	#$F810, d0			; REP #$20 : LDA.w #$F810
	STW	d0, $1A(a5)
	clr.b	$25(a5)				; SEP #$20 : STZ.b $25
CODE_C17663:
	rts

CODE_C17664:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C17682
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	#$0E, d0
	jsr	CODE_C03C3C
	move.b	#$18, d0
	move.b	d0, $32(a5)
	jsr	CODE_C30A2F
	move.b	#$B4, d0
	jsr	CODE_C30EA6
CODE_C17682:
	jsr	CODE_C10270
	jsr	CODE_C10301
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

CODE_C17697:
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C176A7
	move.b	#$0E, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$05, d0
	jsr	CODE_C03C3C
CODE_C176A7:
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

; -- CODE_C176B4 -------------------------------------------------------------
CODE_C176B4:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX.b $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C176B9_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP.w (DATA_C176B9,x)

	even
DATA_C176B9_68k:
	dc.l	CODE_C176C3
	dc.l	CODE_C176D0
	dc.l	CODE_C176EF
	dc.l	CODE_C17715
	dc.l	CODE_C17739

CODE_C176C3:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$9E, d0
	jsr	CODE_C2CE03
	clr.b	(W+$00F2).w
CODE_C176D0:
	move.b	(W+$00F2).w, d0			; LDA.w $00F2 : BEQ
	beq	CODE_C176E2
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$9F, d0
	jsr	CODE_C2CE03
	clr.b	(W+$00F2).w
CODE_C176E2:
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

CODE_C176EF:
	move.b	(W+$00F2).w, d0			; LDA.w $00F2 : BEQ
	beq	CODE_C17708
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$0F, d0
	jsr	CODE_C03C3C
	move.b	#$0C, d0
	move.b	d0, $32(a5)
	move.b	#$3F, d0
	jsr	CODE_C031DA
CODE_C17708:
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

CODE_C17715:
	subq.b	#1, $32(a5)			; DEC.b $32 : BNE
	bne	CODE_C1772C
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	#$0D, d0
	jsr	CODE_C03C3C
	move.w	#$07F0, d0			; REP #$20 : LDA.w #$07F0
	STW	d0, $1A(a5)
CODE_C1772C:
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

CODE_C17739:
	; REP #$20 : LDA.w $1E00 : SBC.w #$0020 (no SEC: carry assumed set) : CMP.b $08
	LDW	(W+$1E00).w, d0
	subi.w	#$0020, d0
	LDW	$08(a5), d3
	cmp.w	d3, d0
	blo	CODE_C1774D			; SEP #$20 : BCC
	move.b	#$10, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C1774D:
	jsr	CODE_C10270
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts
