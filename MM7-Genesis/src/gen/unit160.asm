; ---------------------------------------------------------------------------
; unit160: Stage Select post-confirm delay and Boss Intro sequence
; (CODE_C03526..CODE_C038B6). D = $1DC0 (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C03526: Stage Select state $0A (confirm delay & transition) -------
CODE_C03526:
	move.b	$02(a5), d0
	bne.s	CODE_C03530
	addq.b	#1, $02(a5)
	move.b	#$3C, d0
	move.b	d0, $34(a5)
CODE_C03530:
	subq.b	#1, $34(a5)
	bne.w	CODE_C035A7
	move.b	(W+$0B73).w, d0
	cmpi.b	#$09, d0			; CMP #$09 : BCS
	bhs.s	CODE_C03552
	move.b	(W+$0B7C).w, d0
	bne.s	CODE_C03552
	move.b	(W+$0B73).w, d0
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(W+$0B83).w, a0
	move.b	(a0,d1.w), d0
	bmi.s	CODE_C03552
	move.b	#$0C, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	bra.w	CODE_C035A7

CODE_C03552:
	lea	(W).w, a5			; PEA $0000 : PLD
	jsr	CODE_C039A0
	lea	(W+$1DC0).w, a5			; PEA $1DC0 : PLD
	jsr	CODE_C00114
	clr.b	(W+$09CA).w
	move.b	#$59, d0
	; STA $2108 (!REGISTER_BG2AddressAndSize): skipped on Genesis (see unit160.notes.md)
	bclr	#6, (GEN_FLAGS).l		; Genesis: BG2 map 64x32 again
	move.b	(W+$0B73).w, d0
	cmpi.b	#$09, d0			; CMP #$09 : BCS
	bhs.s	CODE_C03572
	addq.b	#1, $32(a5)
	rts

CODE_C03572:
	move.b	#$0E, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	moveq	#PLAN_STAGE, d0			; Genesis: Auto's Shop uses dynamic OBJ palettes + bottom text box
	jsr	GenSetPlan
	lea	(W).w, a5			; PEA $0000 : PLD
	move.b	#$07, d0
	or.b	d0, (W+$00CA).w			; TSB $00CA
	moveq	#$44, d2
	jsr	CODE_C016D4
	jsr	CODE_C00114
	moveq	#$46, d2
	jsr	CODE_C016D4
	jsr	CODE_C00114
	moveq	#$48, d2
	jsr	CODE_C016D4
	lea	(W+$1DC0).w, a5			; PEA $1DC0 : PLD
	move.b	#$B0, d0
	jsr	CODE_C008E8
	move.b	#$DA, d0
	jsr	CODE_C008E8
	rts

CODE_C035A7:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

; -- CODE_C035B0: Stage Select state $0C (Boss Intro dispatcher) ------------
CODE_C035B0:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02 : JSR (DATA_C035BE,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C035BE_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.l	a5, -(sp)			; PHP : PHD
	jsr	CODE_C30740
	movea.l	(sp)+, a5			; PLD : PLP
	rts

DATA_C035BE_68k:
	dc.l	CODE_C035CA
	dc.l	CODE_C03631
	dc.l	CODE_C03696
	dc.l	CODE_C036ED
	dc.l	CODE_C03717
	dc.l	CODE_C03730

; -- CODE_C035CA: Boss Intro substate 0 (music & HDMA wipe setup) -----------
CODE_C035CA:
	jsr	GenBandNavy			; Genesis: the grid keeps PLAN_STAGESEL during the wipe
	move.b	(W+$0B73).w, d0			; (the plan changes at the flash, CODE_C036A9);
	cmpi.b	#$06, d0			; the band's navy now (video.asm)
	bne.s	CODE_C035DF
	move.b	(W+$00A2).w, d0
	andi.b	#$80, d0
	beq.s	CODE_C035DF
	addq.b	#1, (W+$0BB0).w
	move.b	#$35, d0
	bra.s	CODE_C035E1

CODE_C035DF:
	move.b	#$26, d0
CODE_C035E1:
	jsr	CODE_C030B7
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$13, d0
	move.b	d0, (W+$00BA).w
	clr.b	(W+$00BB).w
	clr.b	(W+$00BC).w
	clr.b	(W+$00BD).w
	move.b	(W+$0B7B).w, d0			; LDA $0B7B : REP #$20 : BEQ
	beq.s	CODE_C03605
	move.w	#$0000, d0
	bra.s	CODE_C03608

CODE_C03605:
	move.w	#$0100, d0
CODE_C03608:
	STWB	d0, (W+$098B).w, (W+$098C).w	; STA $098B (odd, 16-bit LE)
	STWB	d0, (W+$0991).w, (W+$0992).w	; STA $0991 (odd, 16-bit LE)
	clr.w	(W+$098E).w			; STZ $098E (even, 16-bit)
	move.b	#$47, d0			; SEP #$20
	move.b	d0, (W+$098A).w
	move.b	d0, (W+$0990).w
	move.b	#$50, d0
	move.b	d0, (W+$098D).w
	clr.b	(W+$0993).w
	clr.b	$36(a5)
	moveq	#$38, d2
	jsr	CODE_C0076F
	move.b	#$01, d0
	or.b	d0, (W+$00BA).w			; TSB $00BA
	rts

; -- CODE_C03631: Boss Intro substate 2 (wipe open & init boss sprite) ------
CODE_C03631:
	move.b	$36(a5), d0
	addq.b	#8, d0				; CLC : ADC #$08
	move.b	d0, $36(a5)
	move.b	d0, (W+$098E).w
	bne.w	CODE_C03695
	move.b	#$01, d0
	move.b	d0, (W+$098F).w
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	(W+$0B73).w, d0
	subq.b	#1, d0				; DEC
	add.b	d0, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX
	move.w	d1, -(sp)			; PHX (word for X8 invariant)
	lea	(DATA_80932D).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $12(a5)
	move.b	1(a0,d1.w), d0
	jsr	CODE_C03C3C
	move.w	(sp)+, d1			; PLX
	lea	(DATA_809345).l, a0		; REP #$20
	move.b	1(a0,d1.w), d0			; LDA DATA_809345,x (16-bit LE)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, $2C(a5)			; $1DEC (even)
	lea	(DATA_809355).l, a0
	move.b	1(a0,d1.w), d0			; LDA DATA_809355,x (16-bit LE)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, $08(a5)			; $1DC8 (even)
	move.w	#$FFE0, d0
	STWB	d0, $05(a5), $06(a5)		; $1DC5 (odd)
	move.w	#$0800, d0
	STW	d0, $18(a5)			; $1DD8 (even)
	move.b	(W+$0B73).w, d0			; SEP #$20
	subq.b	#1, d0				; DEC
	moveq	#0, d1
	move.b	d0, d1				; TAX
	lea	(DATA_80933D).l, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C008E8
	clr.b	$15(a5)
	move.b	#$30, d0
	move.b	d0, $14(a5)
	clr.b	$0F(a5)
	jsr	CODE_C03A99
	move.b	(W+$0B73).w, d0
	cmpi.b	#$04, d0
	bne.s	CODE_C03695
	move.b	#$40, d0
	or.b	d0, $14(a5)			; TSB $14
CODE_C03695:
	rts

; -- CODE_C03696: Boss Intro substate 4 (slide boss in, flash, spawn stars) -
CODE_C03696:
	jsr	CODE_C10257
	jsr	CODE_C03C9E
	move.b	$06(a5), d0
	bmi.s	CODE_C036A8
	move.b	$05(a5), d0
	cmpi.b	#$C0, d0			; CMP #$C0 : BCS
	bhs.s	CODE_C036A9
CODE_C036A8:
	rts

CODE_C036A9:
	moveq	#PLAN_STAGE, d0			; Genesis: stars from here on: exit PLAN_STAGESEL for the
	jsr	GenSetPlan			; boss sprites, starfield into plane B columns 0-31,
	jsr	GenStarMirror			; band/star colours (video.asm)
	move.b	#$06, d0
	move.b	d0, $02(a5)
	moveq	#$38, d2
	jsr	CODE_C00791
	move.b	#$1F, d0
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
	move.b	#$22, d0
	move.b	d0, (W+$00BD).w
	move.w	#$0100, d0			; REP #$20
	STW	d0, (W+$00AE).w
	STW	d0, (W+$00B4).w
	moveq	#$3F, d2			; SEP #$20
	jsr	CODE_C0076F
	bsr.w	CODE_C03895
	jsr	CODE_C1083B			; returns X16 in d1, Z=1 if slot found
	bne.s	CODE_C036EA
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$28, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	clr.b	$0B(a0,d1.w)			; STZ $000B,x
CODE_C036EA:
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

; -- CODE_C036ED: Boss Intro substate 6 (fade white flash out) --------------
CODE_C036ED:
	move.b	(W+$00BE).w, d0
	subq.b	#1, d0
	move.b	d0, (W+$00BE).w
	move.b	d0, (W+$00BF).w
	move.b	d0, (W+$00C0).w
	bne.s	CODE_C03710
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	(W+$00BD).w
	move.b	#$40, d0
	andi.b	#$BF, $14(a5)			; TRB $14
	move.w	#$0168, d0			; REP #$20
	STW	d0, $34(a5)			; $1DF4 (even)
CODE_C03710:
	jsr	CODE_C03C9E
	bra.s	CODE_C03895

; -- CODE_C03717: Boss Intro substate 8 (hold pose timer) -------------------
CODE_C03717:
	LDW	$34(a5), d3			; REP #$20 : DEC $34 (even)
	subq.w	#1, d3
	STW	d3, $34(a5)			; ror.w #8 sets Z = (d3.w == 0)
	bne.s	CODE_C0372A			; SEP #$20 : BNE
	moveq	#$02, d1
	moveq	#$01, d2
	jsr	CODE_C03969
	move.b	#$0A, d0
	move.b	d0, $02(a5)
CODE_C0372A:
	bsr.s	CODE_C03880
	bra.s	CODE_C03895

; -- CODE_C03730: Boss Intro substate $0A (wait for fadeout, finish) --------
CODE_C03730:
	move.b	(W+$00AD).w, d0
	bpl.s	CODE_C03745
	jsr	CODE_C00114
	moveq	#$3F, d2
	jsr	CODE_C00791
	addq.b	#1, $32(a5)
	move.b	#$59, d0
	; STA $2108 (!REGISTER_BG2AddressAndSize): skipped on Genesis (see unit160.notes.md)
	bclr	#6, (GEN_FLAGS).l		; Genesis: BG2 map 64x32 again
CODE_C03745:
	bsr.s	CODE_C03880
	bra.s	CODE_C03895

; -- CODE_C03880: animate & draw boss sprite during intro -------------------
CODE_C03880:
	move.b	$17(a5), d0
	bmi.s	CODE_C03890
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	move.b	$17(a5), d0			; BPL CODE_C03890 (falls through)
CODE_C03890:
	jsr	CODE_C03C9E
	rts

; -- CODE_C03895: update parallax HDMA scroll offsets in $098A-$0991 --------
CODE_C03895:
	addq.b	#1, $36(a5)			; INC $36
	moveq	#0, d0
	move.b	$36(a5), d0			; LDA $36 : REP #$20 : AND #$00FF
	add.w	d0, d0				; ASL
	STW	d0, (W+$0990).w
	add.w	d0, d0				; ASL
	STW	d0, (W+$098E).w
	LDW	(W+$0990).w, d3
	add.w	d3, d0				; CLC : ADC $0990
	STW	d0, (W+$098C).w
	LDW	(W+$098E).w, d0
	add.w	d0, d0				; ASL
	STW	d0, (W+$098A).w
	rts
