; ---------------------------------------------------------------------------
; unit134: bank C2 object routines (CODE_C25645 .. CODE_C257BD) and an
; object state machine with jump tables (CODE_C297DD .. CODE_C299BB).
; Translated from build/work/unit134.txt. D = current object -> a5 throughout.
; 16-bit direct-page accesses use byte moves (a5 alignment not known).
; ---------------------------------------------------------------------------

CODE_C25645:
	bra	CODE_C2573A			; JMP.w

CODE_C2573A:
	move.b	$0D(a5), d0
	bmi	CODE_C25761
	move.b	$0B(a5), d0
	cmpi.b	#$0A, d0
	bhs	CODE_C25761			; BCS
	move.b	$33(a5), d0
	subq.b	#1, d0				; DEC
	move.b	d0, $33(a5)
	beq	CODE_C2575C
	cmpi.b	#$3C, d0
	bhs	CODE_C25752			; BCS
	lsr.b	#1, d0
	bcc	CODE_C25756
CODE_C25752:
	jsr	CODE_C03C9E
CODE_C25756:
	jsr	CODE_C100F0
	bcc	CODE_C25760			; carry returned (C = SNES carry)
CODE_C2575C:
	jsr	CODE_C108EF
CODE_C25760:
	rts

CODE_C25761:
	jsr	CODE_C03C9E
	jsr	CODE_C100F0
	bcc	CODE_C25773
	move.b	$0D(a5), d0
	bpl	CODE_C2575C
	jsr	CODE_C108DE
CODE_C25773:
	rts

CODE_C25774:
	move.w	#$0C00, d1			; REP #$10 : LDX #$0C00
	jsr	CODE_C30371
	move.w	sr, -(sp)			; SEP #$10 leaves flags alone: keep the
	andi.w	#$00FF, d1			; touch result (carry) of CODE_C30371 for
	andi.w	#$00FF, d2			; the item pickup callers (bcc/bcs)
	move.w	(sp)+, ccr
	rts

CODE_C25780:
	jsr	CODE_C10301
	move.b	$25(a5), d0
	andi.b	#$02, d0
	bne	CODE_C25790
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	d0, $29(a5)
CODE_C25790:
	rts

CODE_C25791:
	jsr	CODE_C102A9
	move.b	$1B(a5), d0			; REP #$20 : LDA $1A
	lsl.w	#8, d0
	move.b	$1A(a5), d0
	move.w	d0, d3				; CMP.w #$FA00 : BPL (N of A-$FA00)
	subi.w	#$FA00, d3
	bpl	CODE_C257A1
	move.w	#$FA00, d0
CODE_C257A1:
	move.b	d0, $1A(a5)			; STA $1A (16)
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, $1B(a5)
	jsr	CODE_C10301
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C257BD
	clr.b	$02(a5)
	clr.b	$29(a5)
	clr.b	$1A(a5)				; STZ $1A/$18/$1D (16)
	clr.b	$1B(a5)
	clr.b	$18(a5)
	clr.b	$19(a5)
	clr.b	$1D(a5)
	clr.b	$1E(a5)
CODE_C257BD:
	rts

; -- CODE_C297DD: state dispatch on $01 ----------------------------------------
CODE_C297DD:
	move.b	$01(a5), d1			; LDX $01 (X8: high byte already 0)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C297E2_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C297E2,x)

DATA_C297E2_68k:
	dc.l	CODE_C297F2
	dc.l	CODE_C298F7
	dc.l	CODE_C299EE
	dc.l	CODE_C29BB3
	dc.l	CODE_C29CE5
	dc.l	CODE_C29C96
	dc.l	CODE_C29D5F
	dc.l	CODE_C29EDE

CODE_C297F2:
	jsr	CODE_C3024A
	move.b	#$10, d0
	ori.b	#$10, (W+$0C14).w		; TSB.w $0C14
	ori.b	#$10, $14(a5)			; TSB $14
	move.b	$0B(a5), d1			; LDX $0B
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C29802_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C29802,x)

DATA_C29802_68k:
	dc.l	CODE_C29814
	dc.l	CODE_C29882
	dc.l	CODE_C298A0
	dc.l	CODE_C298DD
	dc.l	CODE_C298BF
	dc.l	CODE_C298CA
	dc.l	CODE_C298CA
	dc.l	CODE_C298CA
	dc.l	CODE_C298CA

CODE_C29814:
	move.b	#$08, d0
	move.b	d0, $0F(a5)
	clr.b	$33(a5)
	move.b	$2E(a5), d0
	move.b	d0, $34(a5)
	move.b	#$05, d0
	move.b	d0, $35(a5)
	move.b	d0, $38(a5)
	clr.b	$39(a5)
	move.w	#$B277, d0			; LDA.w #DATA_80B277
	move.b	#$77, $23(a5)
	move.b	#$B2, $24(a5)
	move.w	#$0FD0, d0
	move.b	#$D0, $05(a5)			; STA $05
	move.b	#$0F, $06(a5)
	move.b	#$D0, $1D(a5)			; STA $1D
	move.b	#$0F, $1E(a5)
	move.b	#$D0, $18(a5)			; STA $18
	move.b	#$0F, $19(a5)
	move.w	#$0267, d0
	move.b	#$67, $08(a5)			; STA $08
	move.b	#$02, $09(a5)
	move.b	#$04, d0
	move.b	d0, $3B(a5)
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$0F, d0
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
	clr.b	(W+$00BD).w
	move.b	#$02, d0
	jsr	CODE_C29F9C
	move.b	#$04, d0
	jsr	CODE_C29F9C
	move.b	#$06, d0
	jsr	CODE_C29F9C
	move.b	#$08, d0
	jsr	CODE_C29F9C
	move.b	#$0A, d0
	jsr	CODE_C29F9C
	move.b	#$17, d0
	move.b	d0, $28(a5)
	clr.b	$27(a5)
	jsr	CODE_C29FCA
	addq.b	#1, $27(a5)
	jsr	CODE_C29FCA
	addq.b	#1, $27(a5)
	jsr	CODE_C29FCA
	rts

CODE_C29882:
	move.b	#$08, d0
	move.b	d0, $01(a5)
	clr.b	$0B(a5)
	clr.b	$30(a5)
	move.b	#$1E, d0
	move.b	d0, $3A(a5)
	jsr	CODE_C03C3C
	move.w	#$B280, d0			; LDA.w #DATA_80B280
	move.b	#$80, $23(a5)
	move.b	#$B2, $24(a5)
	move.b	$06(a5), d0			; LDA $05 (16)
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	$05(a5), $1D(a5)		; STA $1D (16)
	move.b	$06(a5), $1E(a5)
	rts

CODE_C298A0:
	move.b	#$08, d0
	move.b	d0, $01(a5)
	move.b	#$31, d0
	move.b	d0, $3A(a5)
	jsr	CODE_C03C3C
	move.b	#$0A, d0
	move.b	d0, $0F(a5)
	move.b	#$04, d0
	move.b	d0, $0B(a5)
	clr.b	$30(a5)
	move.b	$06(a5), d0			; LDA $05 (16)
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	$05(a5), $1D(a5)		; STA $1D (16)
	move.b	$06(a5), $1E(a5)
	rts

CODE_C298BF:
	move.b	#$0A, d0
	move.b	d0, $01(a5)
	move.b	#$14, d0
	jsr	CODE_C03C3C
	rts

CODE_C298CA:
	move.b	#$0E, d0
	move.b	d0, $01(a5)
	move.b	$0B(a5), d0
	lsr.b	#1, d0
	subq.b	#5, d0				; SEC : SBC #$05
	moveq	#0, d1				; TAX (X8)
	move.b	d0, d1
	lea	DATA_80B288, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	rts

CODE_C298DD:
	move.b	#$0C, d0
	move.b	d0, $01(a5)
	clr.b	$30(a5)
	move.b	#$04, d0
	move.b	d0, $31(a5)
	move.w	#$B284, d0			; LDA.w #DATA_80B284
	move.b	#$84, $23(a5)
	move.b	#$B2, $24(a5)
	move.b	#$0D, d0
	jsr	CODE_C03C3C
	rts

; -- CODE_C298F7: sub-state dispatch on $02 -------------------------------------
CODE_C298F7:
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C298FD_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_C298FD,x)
	rts

DATA_C298FD_68k:
	dc.l	CODE_C29905
	dc.l	CODE_C29989
	dc.l	CODE_C299C4
	dc.l	CODE_C299EE

CODE_C29905:
	move.b	$03(a5), d0
	bne	CODE_C2992C
	move.b	(W+$0C06).w, d0			; REP #$20 : LDA.w $0C05
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	cmpi.w	#$0E70, d0
	blo	CODE_C2992B			; BCC
	addq.b	#1, $03(a5)
	move.b	#$80, d0
	move.b	d0, $32(a5)
	move.b	#$A8, d0
	move.b	d0, (W+$0C50).w
	move.b	#$0E, d0
	move.b	d0, (W+$0C51).w
	move.b	#$F0, d0
	jsr	CODE_C30E73
CODE_C2992B:
	rts

CODE_C2992C:
	move.b	(W+$0C64).w, d0			; REP #$20 : LDA.w $0C63
	lsl.w	#8, d0
	move.b	(W+$0C63).w, d0
	andi.w	#$0040, d0
	beq	CODE_C2997B
	move.b	$03(a5), d0
	cmpi.b	#$02, d0
	beq	CODE_C2997B
	move.w	#$0E80, d0
	move.w	#$800E, (W+$1DFA).w		; STA.w $1DFA = $0E80 (LE)
	move.w	#$800E, (W+$1DFC).w		; STA.w $1DFC = $0E80
	move.w	#$0200, d0
	move.w	#$0002, (W+$1DFE).w		; STA.w $1DFE = $0200
	move.w	#$0002, (W+$1E00).w		; STA.w $1E00
	move.w	#$057F, d0
	move.b	#$7F, (W+$1E37).w		; STA.w $1E37 (odd)
	move.b	#$05, (W+$1E38).w
	move.w	#$0567, d0
	move.b	#$67, (W+$1E39).w		; STA.w $1E39 (odd)
	move.b	#$05, (W+$1E3A).w
	move.w	a5, d0				; TDC: A = D = a5.w - $8000
	subi.w	#$8000, d0
	move.b	d0, (W+$1E43).w			; STA.w $1E43 (odd)
	move.w	d0, d3
	lsr.w	#8, d3
	move.b	d3, (W+$1E44).w
	move.b	#$0A, d0
	move.b	d0, (W+$1E11).w
	clr.b	(W+$1E12).w
	jsr	CODE_C025C2
	move.b	#$2B, d0
	jsr	CODE_C031DA
	addq.b	#1, $03(a5)
CODE_C2997B:
	jsr	CODE_C2A03A
	subq.b	#1, $32(a5)
	bne	CODE_C29988
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C29988:
	rts

CODE_C29989:
	move.b	$03(a5), d0
	bne	CODE_C299A2
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$90, d0
	move.b	d0, $32(a5)
	move.w	#$FF00, d0			; LDA.w #$FF00 : STA $18
	move.b	#$00, $18(a5)
	move.b	#$FF, $19(a5)
	addq.b	#1, $03(a5)
CODE_C299A2:
	jsr	CODE_C2A03A
	jsr	CODE_C102CD
	subq.b	#1, $32(a5)
	bne	CODE_C299BB
	addq.b	#1, $32(a5)
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$2C, d0
	jsr	CODE_C031DA
CODE_C299BB:
	jsr	CODE_C03C17
	jsr	CODE_C03C72
	rts
