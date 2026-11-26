; ---------------------------------------------------------------------------
; unit133: bank C2 object routines (CODE_C2167A .. CODE_C216F3) and the
; item/pickup object family dispatched by CODE_C253F6 (CODE_C25417 .. C2563C).
; Translated from build/work/unit133.txt. D = current object (a5); A8 X8
; unless noted. X16 object pointers index from a0 = W (SNES $0000).
; ---------------------------------------------------------------------------

; -- CODE_C2167A ----------------------------------------------------------------
CODE_C2167A:
	move.b	$33(a5), d0			; LDA $33
	or.b	d0, $14(a5)			; TSB $14 (Z unused)
	jsr	CODE_C3054F
	move.b	$02(a5), d0			; LDA $02
	cmpi.b	#$00, d0			; CMP #$00 : BCS (always taken)
	bhs	CODE_C2169E
	jsr	CODE_C30450			; (not run)
	beq	CODE_C2169D
	bpl	CODE_C21699
CODE_C21690:
	move.b	#$06, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
	rts

CODE_C21699:
	move.b	#$0E, d0			; LDA #$0E : TRB $14
	move.b	d0, d3
	not.b	d3
	and.b	d3, $14(a5)
CODE_C2169D:
	rts

CODE_C2169E:
	jsr	CODE_C30450
	jsr	CODE_C15DB5			; returns SNES N/Z/V in 68k N/Z/V
	bvs	CODE_C216AE
	beq	CODE_C2169D
	bpl	CODE_C21699
	bra	CODE_C21690

CODE_C216AE:
	jsr	CODE_C108DE
	rts

; -- CODE_C216B3: spawn a child object (X16 = new slot) -------------------------
CODE_C216B3:
	jsr	CODE_C10889			; REP #$10 : JSL (X16 = slot, Z = found)
	bne	CODE_C216D0
	move.b	d1, $3E(a5)			; STX $3E (16)
	move.w	d1, d3
	lsr.w	#8, d3
	move.b	d3, $3F(a5)
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$06, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	move.b	#$80, d0
	move.b	d0, $0B(a0,d1.w)		; STA $000B,x
	move.w	a5, d0				; REP #$20 : TDC
	subi.w	#$8000, d0
	move.b	d0, $3E(a0,d1.w)		; STA $003E,x (16)
	ror.w	#8, d0
	move.b	d0, $3F(a0,d1.w)
	ror.w	#8, d0
CODE_C216D0:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C216D3: if the child at $3E is gone, $02 = 4 -------------------------
CODE_C216D3:
	move.b	$3F(a5), d1			; REP #$10 : LDX $3E (16)
	lsl.w	#8, d1
	move.b	$3E(a5), d1
	lea	(W).w, a0
	move.b	(a0,d1.w), d0			; LDA $0000,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	tst.b	d0				; (Z from the LDA)
	bne	CODE_C216E4
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C216E4:
	rts

; -- CODE_C216E5: every 32 frames, sound $62 -----------------------------------
CODE_C216E5:
	addq.b	#1, $34(a5)			; INC $34
	move.b	$34(a5), d0
	andi.b	#$1F, d0
	bne	CODE_C216F3
	move.b	#$62, d0
	jsr	CODE_C031DA
CODE_C216F3:
	rts

; -- CODE_C253F6: item object state dispatch ($01) ------------------------------
CODE_C253F6:
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3				; JMP (DATA_C253FB,x)
	add.w	d3, d3
	lea	DATA_C253FB_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C253FB_68k:
	dc.l	CODE_C25417
	dc.l	CODE_C2549D
	dc.l	CODE_C2549D
	dc.l	CODE_C25511
	dc.l	CODE_C25511
	dc.l	CODE_C255FB
	dc.l	CODE_C255FB
	dc.l	CODE_C25648
	dc.l	CODE_C25678
	dc.l	CODE_C25678
	dc.l	CODE_C25678
	dc.l	CODE_C2549D
	dc.l	CODE_C25511
	dc.l	CODE_C255FB

; -- CODE_C25417: item init -------------------------------------------------------
CODE_C25417:
	move.b	$0B(a5), d0
	andi.b	#$0F, d0
	cmpi.b	#$06, d0			; CMP #$06 : BCC
	blo	CODE_C25436
	move.b	$0D(a5), d0			; LDA $0D : BPL
	bpl	CODE_C25436
	move.b	$0B(a5), d0
	lsr.b	#4, d0				; LSR x4
	andi.b	#$07, d0
	move.b	d0, d1				; TAX
	lea	(W+$0BA8).w, a0
	move.b	(a0,d1.w), d0			; LDA $0BA8,x
	beq	CODE_C25436
	jsr	CODE_C108EF
	rts

CODE_C25436:
	move.b	$0B(a5), d0
	andi.b	#$0F, d0
	move.b	d0, d1				; TAX
	addq.b	#1, d0				; INC
	add.b	d0, d0				; ASL
	move.b	d0, $01(a5)
	lea	DATA_80ADA3, a0
	move.b	(a0,d1.w), d0			; LDA DATA_80ADA3,x
	andi.w	#$00FF, d0			; REP #$20 : AND #$00FF
	addi.w	#$ADB0, d0			; CLC : ADC #DATA_80ADB0 (SNES offset)
	move.b	d0, $23(a5)			; STA $23 (16)
	ror.w	#8, d0
	move.b	d0, $24(a5)
	ror.w	#8, d0
	clr.b	$18(a5)				; STZ $18 (16)
	clr.b	$19(a5)
	clr.b	$1A(a5)				; STZ $1A (16)
	clr.b	$1B(a5)
	clr.b	$1D(a5)				; STZ $1D (16)
	clr.b	$1E(a5)
	move.b	$0D(a5), d0			; LDA $0C (16) : BMI
	lsl.w	#8, d0
	move.b	$0C(a5), d0
	tst.w	d0
	bmi	CODE_C25460
	move.w	#$0220, d0
	move.b	d0, $1A(a5)			; STA $1A (16)
	ror.w	#8, d0
	move.b	d0, $1B(a5)
	ror.w	#8, d0
	move.b	#$02, d1			; LDX #$02 (X8)
	move.b	d1, $02(a5)			; STX $02
CODE_C25460:
	move.b	#$40, d0			; SEP #$20
	move.b	d0, $1C(a5)
	clr.b	$15(a5)
	move.b	#$26, d0
	move.b	d0, $14(a5)
	move.b	#$09, d0
	move.b	d0, $12(a5)
	move.b	$0B(a5), d0
	andi.b	#$0F, d0
	cmpi.b	#$0A, d0			; CMP #$0A : BCC
	blo	CODE_C25486
	move.b	#$56, d0
	jsr	CODE_C302A5
	move.b	$0B(a5), d0
	andi.b	#$0F, d0
	addq.b	#1, d0
	add.b	d0, d0
	move.b	d0, $01(a5)
CODE_C25486:
	move.b	#$04, d0
	move.b	d0, $0F(a5)
	move.b	$0B(a5), d0
	andi.b	#$0F, d0
	move.b	d0, d1				; TAX
	lea	DATA_80AD96, a0
	move.b	(a0,d1.w), d0			; LDA DATA_80AD96,x
	jsr	CODE_C03C3C
	move.b	#$F0, d0
	move.b	d0, $33(a5)
	clr.b	$29(a5)
	rts

; -- CODE_C2549D: substate dispatch ($02) -----------------------------------------
CODE_C2549D:
	jsr	CODE_C03C17
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JMP (DATA_C254A6,x)
	add.w	d3, d3
	lea	DATA_C254A6_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C254A6_68k:
	dc.l	CODE_C254AC
	dc.l	CODE_C254E4
	dc.l	CODE_C254E9

CODE_C254AC:
	jsr	CODE_C25780
CODE_C254AF:
	move.b	(W+$0C30).w, d0			; LDA $0C30
	bne	CODE_C254E1
	jsr	CODE_C25774			; carry return: 68k C = SNES C
	bcc	CODE_C254E1
	move.b	(W+$0C2E).w, d0
	cmpi.b	#$1C, d0			; CMP #$1C : BCC
	blo	CODE_C254C5
	jsr	CODE_C108EF
	rts

CODE_C254C5:
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	#$02, d0
	move.b	$0B(a5), d1			; LDX $0B : BEQ
	beq	CODE_C254D7
	move.b	#$08, d0
	cmpi.b	#$0A, d1			; CPX #$0A : BCC
	blo	CODE_C254D7
	move.b	#$1C, d0
CODE_C254D7:
	move.b	d0, $32(a5)
	move.b	#$08, d0
	move.b	d0, $33(a5)
	jsr	CODE_C256F6
	rts

CODE_C254E1:
	jmp	CODE_C2573A

CODE_C254E4:
	jsr	CODE_C25791
	bra	CODE_C254AF

; -- CODE_C25511: substate dispatch ($02) -----------------------------------------
CODE_C25511:
	jsr	CODE_C03C17
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JMP (DATA_C2551A,x)
	add.w	d3, d3
	lea	DATA_C2551A_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2551A_68k:
	dc.l	CODE_C25525
	dc.l	CODE_C25520
	dc.l	CODE_C255C5

CODE_C25520:
	jsr	CODE_C25791
	bra	CODE_C25528

CODE_C25525:
	jsr	CODE_C25780
CODE_C25528:
	move.b	(W+$0C30).w, d0			; LDA $0C30
	bne	CODE_C25566
	jsr	CODE_C25774			; carry return
	bcc	CODE_C25566
	move.b	(W+$0BC7).w, d0			; LDA $0BC7 : BEQ
	beq	CODE_C25569
	cmpi.b	#$0D, d0			; CMP #$0D : BCS
	bhs	CODE_C25569
	add.b	d0, d0				; ASL
	move.b	d0, d1				; TAX
	lea	(W+$0B83).w, a0
	move.b	(a0,d1.w), d0			; LDA $0B83,x : BPL
	bpl	CODE_C25569
	andi.b	#$3F, d0
	cmpi.b	#$1C, d0			; CMP #$1C : BCS
	bhs	CODE_C25569
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	#$02, d0
	move.b	$0B(a5), d1			; LDX $0B
	cmpi.b	#$02, d1			; CPX #$02 : BEQ
	beq	CODE_C2555C
	move.b	#$08, d0
	cmpi.b	#$0B, d1			; CPX #$0B : BCC
	blo	CODE_C2555C
	move.b	#$1C, d0
CODE_C2555C:
	move.b	d0, $32(a5)
	move.b	#$08, d0
	move.b	d0, $33(a5)
	jsr	CODE_C256F6
	rts

CODE_C25566:
	jmp	CODE_C2573A

CODE_C25569:
	move.b	(W+$0BA4).w, d0			; LDA $0BA4 : AND #$80 : BEQ
	andi.b	#$80, d0
	beq	CODE_C255C0
	move.b	#$18, d1			; LDX #$18
	move.b	#$16, d2			; LDY #$16
	lea	(W+$0B83).w, a0
CODE_C25574:
	move.b	(a0,d2.w), d0			; LDA $0B83,y : BPL
	bpl	CODE_C2557F
	cmp.b	(a0,d1.w), d0			; CMP $0B83,x : BPL (N of A-M)
	bpl	CODE_C2557F
	move.b	d2, d1				; TYX
CODE_C2557F:
	subq.b	#2, d2				; DEY : DEY : BPL
	bpl	CODE_C25574
	move.b	(a0,d1.w), d0			; LDA $0B83,x : BPL
	bpl	CODE_C255C0
	andi.b	#$7F, d0
	cmpi.b	#$1C, d0			; CMP #$1C : BCS
	bhs	CODE_C255C0
	move.b	#$02, d0
	move.b	$0B(a5), d2			; LDY $0B
	cmpi.b	#$02, d2			; CPY #$02 : BEQ
	beq	CODE_C2559E
	move.b	#$08, d0
	cmpi.b	#$0B, d2			; CPY #$0B : BCC
	blo	CODE_C2559E
	move.b	#$1C, d0
CODE_C2559E:
	move.b	d0, (W+$0000).w			; STA $0000
	move.b	(a0,d1.w), d0			; LDA $0B83,x
	andi.b	#$7F, d0
	add.b	(W+$0000).w, d0			; CLC : ADC $0000
	cmpi.b	#$1C, d0			; CMP #$1C : BCC
	blo	CODE_C255B5
	move.b	#$FF, d0
	move.b	d0, -1(a0,d1.w)			; STA $0B82,x
	move.b	#$1C, d0
CODE_C255B5:
	ori.b	#$80, d0
	move.b	d0, (a0,d1.w)			; STA $0B83,x
	move.b	#$22, d0
	jsr	CODE_C03205
CODE_C255C0:
	jsr	CODE_C108EF
	rts

; -- CODE_C255FB ----------------------------------------------------------------------
CODE_C255FB:
	move.b	$02(a5), d0			; LDA $02 : BEQ
	beq	CODE_C25604
	jsr	CODE_C25791
	bra	CODE_C25607

CODE_C25604:
	jsr	CODE_C25780
CODE_C25607:
	jsr	CODE_C25774			; carry return
	bcs.s	CODE_C25607_go
	jmp	CODE_C25645
CODE_C25607_go:
	move.w	#$0002, d0			; REP #$20 : LDA #$0002
	move.b	$0B(a5), d1			; LDX $0B
	cmpi.b	#$04, d1			; CPX #$04 : BEQ
	beq	CODE_C25621
	move.w	#$0008, d0
	cmpi.b	#$0C, d1			; CPX #$0C : BCC
	blo	CODE_C25621
	move.w	#$0064, d0
CODE_C25621:
	LDW	(W+$0BA6).w, d3			; CLC : ADC $0BA6 (16)
	add.w	d3, d0
	cmpi.w	#$03E7, d0			; CMP #$03E7 : BCC
	blo	CODE_C2562D
	move.w	#$03E7, d0
CODE_C2562D:
	STW	d0, (W+$0BA6).w			; STA $0BA6 (16)
	move.b	#$23, d0			; SEP #$20 : LDA #$23
	move.b	$0B(a5), d1			; LDX $0B
	cmpi.b	#$0C, d1			; CPX #$0C : BCC
	blo	CODE_C2563C
	move.b	#$13, d0
CODE_C2563C:
	jsr	CODE_C03205
	jsr	CODE_C108EF
	rts
