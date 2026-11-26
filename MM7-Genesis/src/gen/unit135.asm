; ---------------------------------------------------------------------------
; unit135: bank C2 object state routines (CODE_C299C4 .. CODE_C29C2D).
; Translated from build/work/unit135.txt. D = $19C0 (an object slot) in the
; reference run; direct-page accesses go through a5 like the rest of the
; object code. 16-bit direct-page stores are written byte-wise.
; ---------------------------------------------------------------------------

CODE_C299C4:
	move.b	$03(a5), d0			; LDA $03
	bne	CODE_C299D4
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$80, d0
	move.b	d0, $32(a5)
	addq.b	#1, $03(a5)			; INC $03
CODE_C299D4:
	subq.b	#1, $32(a5)			; DEC $32 : BNE
	bne	CODE_C299E9
	move.b	#$04, d0
	move.b	d0, $01(a5)
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	jsr	CODE_C30EE7
	clr.b	(W+$1DFC).w			; STZ.w $1DFC
CODE_C299E9:
	jsr	CODE_C03C72
	rts

CODE_C299EE:
	clr.b	(W+$BD).w			; STZ.w $00BD
	jsr	CODE_C10301
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02 (X8)
	move.w	d1, d3				; JSR (DATA_C29A06,x)
	add.w	d3, d3
	lea	DATA_C29A06_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C29F64
	jsr	CODE_C3054F
	jsr	CODE_C03C72
	rts

DATA_C29A06_68k:
	dc.l	CODE_C29A18
	dc.l	CODE_C29A52
	dc.l	CODE_C29A8C
	dc.l	CODE_C29AAC
	dc.l	CODE_C29ABE
	dc.l	CODE_C29AD9
	dc.l	CODE_C29B0F
	dc.l	CODE_C29B30
	dc.l	CODE_C29B5C

CODE_C29A18:
	jsr	CODE_C2A03A
	move.b	$03(a5), d0
	bne	CODE_C29A3A
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$50, d0
	move.b	d0, $32(a5)
	move.w	#$FE80, d0			; REP : LDA #$FE80 : STA $18
	move.b	d0, $18(a5)
	move.b	#$FE, $19(a5)
	move.b	#$2B, d0			; SEP : LDA #$2B (B stays $FE)
	jsr	CODE_C031DA
	addq.b	#1, $03(a5)
CODE_C29A3A:
	jsr	CODE_C102CD
	subq.b	#1, $32(a5)
	bne	CODE_C29A4D
	addq.b	#1, $32(a5)
	jsr	CODE_C2A043
	move.b	#$2C, d0
	jsr	CODE_C031DA
CODE_C29A4D:
	jsr	CODE_C03C17
	rts

CODE_C29A52:
	jsr	CODE_C2A03A
	move.b	$03(a5), d0
	bne	CODE_C29A74
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$50, d0
	move.b	d0, $32(a5)
	move.w	#$0180, d0			; REP : LDA #$0180 : STA $18
	move.b	d0, $18(a5)
	move.b	#$01, $19(a5)
	move.b	#$2B, d0			; SEP : LDA #$2B
	jsr	CODE_C031DA
	addq.b	#1, $03(a5)
CODE_C29A74:
	jsr	CODE_C102CD
	subq.b	#1, $32(a5)
	bne	CODE_C29A87
	addq.b	#1, $32(a5)
	move.b	#$2C, d0
	jsr	CODE_C031DA
	jsr	CODE_C2A043
CODE_C29A87:
	jsr	CODE_C03C17
	rts

CODE_C29A8C:
	move.b	$03(a5), d0
	bne	CODE_C29AA0
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$40, d0
	move.b	d0, $32(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	addq.b	#1, $03(a5)
CODE_C29AA0:
	subq.b	#1, $32(a5)
	bne	CODE_C29AA7
	jsr	CODE_C2A043
CODE_C29AA7:
	jsr	CODE_C03C17
	rts

CODE_C29AAC:
	move.b	$03(a5), d0
	bne	CODE_C29AB6
	move.b	#$80, d0
	move.b	d0, $33(a5)
	addq.b	#1, $03(a5)
CODE_C29AB6:
	move.b	$33(a5), d0			; LDA $33 : BMI
	bmi	CODE_C29ABD
	jsr	CODE_C2A043
CODE_C29ABD:
	rts

CODE_C29ABE:
	move.b	$03(a5), d0
	bne	CODE_C29ACA
	move.b	#$01, d0
	jsr	CODE_C03C3C
	addq.b	#1, $03(a5)
CODE_C29ACA:
	jsr	CODE_C03C17
	tst.b	$17(a5)				; BIT $17 : BPL
	bpl	CODE_C29AD8
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C29AD8:
	rts

CODE_C29AD9:
	move.b	$03(a5), d0
	bne	CODE_C29AFC
	move.b	#$03, d0
	jsr	CODE_C03C3C
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	addq.b	#1, $29(a5)			; INC $29
	move.w	#$0500, d0			; REP : LDA #$0500 : STA $1A
	move.b	d0, $1A(a5)
	move.b	#$05, $1B(a5)
	clr.b	$18(a5)				; STZ $18 (16-bit)
	clr.b	$19(a5)
	move.b	#$32, d0			; SEP : LDA #$32
	jsr	CODE_C031DA
	addq.b	#1, $03(a5)
CODE_C29AFC:
	jsr	CODE_C03C17
	jsr	CODE_C102A9
	tst.b	$1B(a5)				; BIT $1B : BPL
	bpl	CODE_C29B0E
	move.b	#$0C, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C29B0E:
	rts

CODE_C29B0F:
	move.b	$03(a5), d0
	bne	CODE_C29B21
	move.b	#$04, d0
	jsr	CODE_C03C3C
	clr.b	$1C(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	addq.b	#1, $03(a5)
CODE_C29B21:
	jsr	CODE_C03C17
	tst.b	$17(a5)				; BIT $17 : BPL
	bpl	CODE_C29B2F
	move.b	#$0E, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C29B2F:
	rts

CODE_C29B30:
	move.b	$03(a5), d0
	bne	CODE_C29B44
	move.b	#$05, d0
	jsr	CODE_C03C3C
	move.b	#$40, d0
	move.b	d0, $1C(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	addq.b	#1, $03(a5)
CODE_C29B44:
	move.b	$25(a5), d0
	andi.b	#$02, d0
	beq	CODE_C29B57
	move.b	#$31, d0
	jsr	CODE_C031DA
	move.b	#$10, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	rts

CODE_C29B57:
	jsr	CODE_C102A9
	rts

CODE_C29B5C:
	move.b	$03(a5), d0
	bne	CODE_C29B84
	move.b	#$06, d0
	jsr	CODE_C03C3C
	clr.b	$17(a5)
	clr.b	$1C(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	clr.b	$29(a5)
	move.b	#$30, d0
	move.b	d0, $32(a5)
	move.b	#$2B, d0
	jsr	CODE_C031DA
	move.b	#$30, d0
	moveq	#$04, d1			; LDX #$04 (X8)
	jsr	CODE_C0265B
	addq.b	#1, $03(a5)
CODE_C29B84:
	move.b	(W+$0C25).w, d0			; LDA.w $0C25
	andi.b	#$02, d0
	beq	CODE_C29B98
	LDW	(W+$0C08).w, d0			; REP : LDA.w $0C08
	subi.w	#$0008, d0			; SBC #$0008 (no SEC: carry assumed set, see notes)
	STW	d0, (W+$0C08).w
CODE_C29B98:
	subq.b	#1, $32(a5)
	bne	CODE_C29BAA
	move.b	#$08, d0
	move.b	d0, $02(a5)
	move.b	#$2C, d0
	jsr	CODE_C031DA
	jsr	CODE_C2A043
	rts

CODE_C29BAA:
	move.b	$17(a5), d0			; LDA $17 : BMI
	bmi	CODE_C29BB2
	jsr	CODE_C03C17
CODE_C29BB2:
	rts

CODE_C29BB3:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02 (X8)
	move.w	d1, d3				; JSR (DATA_C29BB9,x)
	add.w	d3, d3
	lea	DATA_C29BB9_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	rts

DATA_C29BB9_68k:
	dc.l	CODE_C29BBD
	dc.l	CODE_C29C41

CODE_C29BBD:
	move.b	$03(a5), d0
	bne	CODE_C29BDF
	move.b	#$00, d0
	jsr	CODE_C03C3C
	move.b	#$E0, d0
	move.b	d0, $32(a5)
	clr.b	$1A(a5)
	clr.b	$1B(a5)
	move.b	#$2C, d0
	jsr	CODE_C031DA
	move.b	#$F0, d0
	moveq	#$02, d1			; LDX #$02 (X8)
	jsr	CODE_C0265B
	addq.b	#1, $03(a5)
CODE_C29BDF:
	jsr	CODE_C10301
	move.b	$25(a5), d0
	andi.b	#$02, d0
	bne	CODE_C29BFC
	move.w	#$0010, d0			; REP : LDA #$0010 : STA $29 (not run)
	move.b	d0, $29(a5)
	clr.b	$2A(a5)
	move.b	$09(a5), d0			; LDA $08 (16)
	lsl.w	#8, d0
	move.b	$08(a5), d0
	addq.w	#2, d0				; CLC : ADC #$0002
	move.b	d0, $08(a5)			; STA $08
	ror.w	#8, d0
	move.b	d0, $09(a5)
	ror.w	#8, d0
	bra	CODE_C29BFE

CODE_C29BFC:
	clr.b	$29(a5)
CODE_C29BFE:
	move.b	(W+$D2).w, d0			; LDA.w $00D2
	andi.b	#$03, d0
	bne	CODE_C29C16
	move.w	#$003E, d0			; REP : LDA #$003E : STA $000C / $000E
	move.b	d0, (W+$0C).w
	clr.b	(W+$0D).w
	move.b	d0, (W+$0E).w
	clr.b	(W+$0F).w
	jsr	CODE_C10111
CODE_C29C16:
	subq.b	#1, $32(a5)
	bne	CODE_C29C20
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C29C20:
	move.b	$32(a5), d0
	cmpi.b	#$80, d0			; CMP #$80 : BCS
	bhs	CODE_C29C2D
	move.b	(W+$D2).w, d0
	andi.b	#$01, d0
	beq.s	CODE_C29C20_no			; BNE CODE_C29C39 (unit136)
	jmp	CODE_C29C39
CODE_C29C20_no:
CODE_C29C2D:
	move.b	#$17, d0
	move.b	d0, (W+$BA).w			; STA.w $00BA
	move.b	d0, $38(a5)
	jsr	CODE_C03C72
	rts
