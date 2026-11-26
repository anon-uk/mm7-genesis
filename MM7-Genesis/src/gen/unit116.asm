; ---------------------------------------------------------------------------
; unit116: bank C0 title/menu state task at D=$1DC0 (CODE_C06739 .. CODE_C06A99),
; bank C0 reset/NMI/IRQ trampolines (CODE_80FF90/98/A8), and bank C1 helpers
; CODE_C100F0 (on-screen range check) and CODE_C10111 (random spawn offset).
; Translated from build/work/unit116.txt.
; ---------------------------------------------------------------------------

; -- CODE_C06739: state machine loop, D = $1DC0, state index in $01 ----------
CODE_C06739:
	move.l	a5, -(sp)			; PHD
	lea	(W+$1DC0).w, a5			; PEA $1DC0 : PLD
	clr.b	$01(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
CODE_C06746:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01 (X8)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C06770_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_C06770,x)
	move.l	a5, -(sp)			; PHD
	jsr	CODE_C30740
	movea.l	(sp)+, a5			; PLD
	jsr	CODE_C03D7B
	clr.b	(W+$09CA).w			; STZ.w $09CA (A16)
	clr.b	(W+$09CB).w
	clr.b	(W+$09CC).w			; STZ.w $09CC/$09CD/$09CE (A16)
	clr.b	(W+$09CD).w
	clr.b	(W+$09CE).w
	clr.b	(W+$09CF).w
	jsr	CODE_C007B5
	move.b	$45(a5), d0
	bne	CODE_C0676E
	jsr	CODE_C00114
	bra	CODE_C06746

CODE_C0676E:
	movea.l	(sp)+, a5			; PLD
	rts

DATA_C06770_68k:
	dc.l	CODE_C06778
	dc.l	CODE_C06821
	dc.l	CODE_C0682D
	dc.l	CODE_C06845

CODE_C06778:
	bsr	CODE_C06782
	bsr	CODE_C069CF
	bsr	CODE_C06A11
	rts

; -- CODE_C06782: state 0 init ----------------------------------------------
CODE_C06782:
	moveq	#PLAN_PASSWORD, d0		; Genesis: Password palette plan (Title & Post-Stage-Clear)
	jsr	GenSetPlan
	move.b	#$2F, d0
	jsr	CODE_C030B7
	lea	(W).w, a5			; PEA $0000 : PLD
	jsr	CODE_C039EB
	jsr	CODE_C03A25
	jsr	CODE_C03D68
	jsr	CODE_C0079D
	move.b	#$07, d0
	or.b	d0, (W+$00CA).w			; TSB.w $00CA
	move.b	#$40, d2
	jsr	CODE_C016D4
	jsr	CODE_C00114
	move.b	#$42, d2
	jsr	CODE_C016D4
	move.b	#$AE, d0
	jsr	CODE_C008E8
	jsr	CODE_C00114
	move.b	#$AB, d0
	move.b	d0, (W+$98).w
	move.b	#$60, d1
	move.w	#$1637, d0			; REP #$30 : LDA #$1637
	STW	d0, (W+$002C).w
	jsr	CODE_C0015B
CODE_C067C5:
	jsr	CODE_C00114
	LDW	(W+$0090).w, d0
	bne	CODE_C067C5
	move.l	a5, -(sp)			; PHD
	clr.w	d0				; LDA #$0000 : TCD
	lea	(W).w, a5
	move.w	#$6000, d0
	move.b	d0, (W+$EF).w			; STA.b $EF (16, odd address)
	ror.w	#8, d0
	move.b	d0, (W+$F0).w
	ror.w	#8, d0
	jsr	CODE_C017E3
	movea.l	(sp)+, a5			; PLD
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$D9, d0
	jsr	CODE_C008E8
	move.b	#$02, d1
	move.b	#$01, d2
	jsr	CODE_C0394E
	lea	(W+$1DC0).w, a5			; PEA $1DC0 : PLD
	move.b	#$02, d0
	move.b	d0, $01(a5)
	clr.b	$45(a5)
	move.b	(W+$0B73).w, d0
	move.b	d0, $46(a5)
	move.b	#$0E, d0
	move.b	d0, (W+$0B73).w
	clr.b	(W+$0B80).w
	jsr	CODE_C00876
	clr.w	(W+$00D8).w			; STZ.w $00D8 (A16)
	clr.w	(W+$00DA).w			; STZ.w $00DA (A16)
	clr.b	(W+$09CA).w
	clr.b	(W+$09CC).w
	clr.b	(W+$09CD).w
	clr.b	(W+$09CE).w
	move.b	(W+$0B79).w, d0
	move.b	d0, $4C(a5)
	rts

; -- CODE_C06821: state 1 ---------------------------------------------------
CODE_C06821:
	move.b	(W+$00AD).w, d0
	cmpi.b	#$0F, d0
	bne	CODE_C0682C
	move.b	#$04, d0
	move.b	d0, $01(a5)
CODE_C0682C:
	rts

; -- CODE_C0682D: state 2 ---------------------------------------------------
CODE_C0682D:
	move.b	(W+$00A6).w, d0
	andi.b	#$50, d0
	beq	CODE_C06844
	move.b	#$06, d0
	move.b	d0, $01(a5)
	move.b	#$02, d1
	move.b	#$01, d2
	jsr	CODE_C03969
	move.b	#$08, d2
	jsr	CODE_C031AB
CODE_C06844:
	rts

; -- CODE_C069AC: clear $32-$41 (D page) ------------------------------------
CODE_C069AC:
	move.b	#$0F, d1
	move.b	#$00, d0
CODE_C069B0:
	move.b	d0, $32(a5,d1.w)
	subq.b	#1, d1
	bpl	CODE_C069B0
	rts

; -- CODE_C069CF -------------------------------------------------------------
CODE_C069CF:
	move.b	$4D(a5), d0
	bne	CODE_C069EB
	move.b	#$00, d0
	move.b	#$C0, d2
	bsr	CODE_C06A40
	move.b	#$0F, d1
	lea	DATA_80A245, a1
	lea	(SRAM7F+$FFE0).l, a2
CODE_C069DC:
	move.b	$32(a5,d1.w), d0
	move.b	(a1,d1.w), d3
	eor.b	d3, d0				; EOR.w DATA_80A245,x
	move.b	d0, $32(a5,d1.w)
	move.b	d0, (a2,d1.w)			; STA.l $7FFFE0,x
	subq.b	#1, d1
	bpl	CODE_C069DC
	rts

CODE_C069EB:
	move.b	#$0F, d1
	lea	DATA_80A255, a1
	lea	(SRAM7F+$FFE0).l, a2
CODE_C069ED:
	move.b	(a1,d1.w), d0
	move.b	d0, (a2,d1.w)
	subq.b	#1, d1
	bpl	CODE_C069ED
	rts

; -- CODE_C06A04 / CODE_C06A11 ---------------------------------------------
CODE_C06A04:
	addq.b	#1, (W+$14E0).w
	move.b	#$35, d0
	move.b	d0, (W+$14EA).w
	move.b	#$C0, d0
	move.b	d0, (W+$14EB).w
CODE_C06A11:
	move.b	#$1F, d2
CODE_C06A13:
	move.w	d2, d0				; REP #$30 : TYA
	andi.w	#$001F, d0
	lsl.w	#5, d0				; ASL x5
	move.w	d0, d1				; TAX
	lea	(W+$10C0).w, a0
	addq.b	#1, (a0,d1.w)			; INC.w $10C0,x
	move.b	#$35, d0
	move.b	d0, $0A(a0,d1.w)		; STA.w $10CA,x
	move.b	d2, d0				; TYA (A8)
	move.b	d0, $0B(a0,d1.w)		; STA.w $10CB,x
	subq.w	#1, d2				; DEY (X16)
	bpl	CODE_C06A13
	addq.b	#1, (W+$14C0).w
	move.b	#$35, d0
	move.b	d0, (W+$14CA).w
	move.b	#$80, d0
	move.b	d0, (W+$14CB).w
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	rts

; -- CODE_C06A40: A = start, Y = end offset into DATA_80A275 (4-byte records) -
; Rebuilds the bit set at $32-$41 from flag bytes; counts set flags in $49.
CODE_C06A40:
	move.b	d0, (W+$0000).w
	move.b	d2, (W+$0002).w
	clr.b	(W+$0001).w
	clr.b	(W+$0003).w
	clr.b	$49(a5)
	bsr	CODE_C069AC
	LDW	(W+$0000).w, d2			; REP #$30 : LDY.w $0000
	lea	DATA_80A275, a0
	lea	(W).w, a1
CODE_C06A56:
	move.b	3(a0,d2.w), d0			; LDA DATA_80A275+2,y (16)
	lsl.w	#8, d0
	move.b	2(a0,d2.w), d0
	move.w	d0, d1				; TAX
	clr.w	d0
	move.b	(a1,d1.w), d0			; LDA.w $0000,x : AND tbl+1,y : AND #$FF
	and.b	1(a0,d2.w), d0
	beq	CODE_C06A8E
	clr.w	d0
	move.b	(a0,d2.w), d0			; LDA DATA_80A275,y : AND #$0003
	andi.w	#$0003, d0
	move.w	d0, d1				; TAX
	lea	DATA_80A23D, a2
	clr.w	d0
	move.b	(a2,d1.w), d0			; LDA DATA_80A23D,x : AND #$00FF
	move.b	d0, (W+$0004).w			; STA.w $0004 (16)
	clr.b	(W+$0005).w
	clr.w	d0
	move.b	(a0,d2.w), d0			; LDA DATA_80A275,y : AND #$00F0
	andi.w	#$00F0, d0
	lsr.w	#4, d0
	move.w	d0, d1				; TAX
	move.b	$33(a5,d1.w), d0		; LDA.b $32,x (16)
	lsl.w	#8, d0
	move.b	$32(a5,d1.w), d0
	LDW	(W+$0004).w, d3
	or.w	d3, d0				; ORA.w $0004
	move.b	d0, $32(a5,d1.w)		; STA.b $32,x (16)
	ror.w	#8, d0
	move.b	d0, $33(a5,d1.w)
	ror.w	#8, d0
	cmpi.w	#$00B8, d2			; CPY #$00B8 : BCS
	bhs	CODE_C06A8E
	move.b	$4A(a5), d3			; INC.b $49 (A16)
	lsl.w	#8, d3
	move.b	$49(a5), d3
	addq.w	#1, d3
	move.b	d3, $49(a5)
	ror.w	#8, d3
	move.b	d3, $4A(a5)
CODE_C06A8E:
	addq.w	#4, d2				; INY x4
	LDW	(W+$0002).w, d3
	cmp.w	d3, d2				; CPY.w $0002 : BCC
	blo	CODE_C06A56
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- Bank $80 vector trampolines -------------------------------------------
CODE_80FF90:
	jmp	CODE_C0045F

CODE_80FF98:
	move	#$2700, sr			; SEI
	; CLC : XCE / STZ $4200, $420C, $420B: native mode, NMI/HDMA/DMA off.
	; No Genesis equivalent needed here; CODE_C00000 reinitialises video.
	jmp	CODE_C00000

CODE_80FFA8:
	jmp	CODE_C001AD

; -- CODE_C100F0: is the object at D within ($1DC5,$1DC8) +/- range? ---------
; Returns SNES carry (68k C and X): set = out of range.
CODE_C100F0:
	move.b	$06(a5), d0			; LDA.b $05 (16)
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	(W+$1DC6).w, d3
	lsl.w	#8, d3
	move.b	(W+$1DC5).w, d3
	sub.w	d3, d0				; SEC : SBC.w $1DC5
	addi.w	#$0048, d0			; CLC : ADC #$0048
	cmpi.w	#$0190, d0
CODE_C100FF:					; entered with 68k compare flags
	bhs	CODE_C1010E			; BCS
	move.b	$09(a5), d0			; LDA.b $08 (16)
	lsl.w	#8, d0
	move.b	$08(a5), d0
	move.b	(W+$1DC9).w, d3
	lsl.w	#8, d3
	move.b	(W+$1DC8).w, d3
	sub.w	d3, d0
	addi.w	#$0048, d0
	cmpi.w	#$0190, d0
CODE_C1010E:
	bhs.s	CODE_C1010E_sec			; SNES carry = no borrow
	andi	#$EE, ccr			; carry clear (keeps N/Z)
	rts
CODE_C1010E_sec:
	ori	#$11, ccr			; carry set (keeps N/Z)
	rts

; -- CODE_C10111: spawn helper; on success randomises the new object's position
; ($05/$08 of the caller +/- random within masks $000C/$000E) -------------
CODE_C10111:
	bsr	CODE_C10111_C10165		; JSL CODE_C10165 from X16: d1.w = new object
	bcs	CODE_C10146
CODE_C1011C:
	jsr	CODE_C1023D			; A16 random
	LDW	(W+$000C).w, d3
	and.w	d3, d0				; AND.w $000C
	move.b	$06(a5), d3			; CLC : ADC.b $05 (16)
	lsl.w	#8, d3
	move.b	$05(a5), d3
	add.w	d3, d0
	LDW	(W+$000C).w, d3			; LSR.w $000C
	lsr.w	#1, d3
	STW	d3, (W+$000C).w
	sub.w	d3, d0				; SEC : SBC.w $000C
	lea	(W).w, a0
	move.b	d0, $05(a0,d1.w)		; STA.w $0005,x (16)
	ror.w	#8, d0
	move.b	d0, $06(a0,d1.w)
	ror.w	#8, d0
	jsr	CODE_C1023D
	LDW	(W+$000E).w, d3
	and.w	d3, d0				; AND.w $000E
	move.b	$09(a5), d3			; CLC : ADC.b $08 (16)
	lsl.w	#8, d3
	move.b	$08(a5), d3
	add.w	d3, d0
	LDW	(W+$000E).w, d3			; LSR.w $000E
	lsr.w	#1, d3
	STW	d3, (W+$000E).w
	sub.w	d3, d0				; SEC : SBC.w $000E
	lea	(W).w, a0
	move.b	d0, $08(a0,d1.w)		; STA.w $0008,x (16)
	ror.w	#8, d0
	move.b	d0, $09(a0,d1.w)
	ror.w	#8, d0
CODE_C10146:
	andi.w	#$00FF, d1			; PLP back to X8
	andi.w	#$00FF, d2
	rts

; -- Local copy of CODE_C10165 (unit117) for the X16 call at $C10116 ----------
; The shared CODE_C10165 entry assumes an X8 caller and clears d1/d2 high bytes
; on return (its PLP), which would truncate the 16-bit new-object pointer
; that CODE_C1011C indexes with. Same code as unit117's CODE_C10165_X16, kept
; here so this unit assembles without unit117. Carry return: C = X = SNES carry.
CODE_C10111_C10165:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	clr.b	(W+$00).w			; STZ $0000
	move.b	#$01, d0
	move.b	d0, (W+$01).w
	clr.b	(W+$02).w
	move.b	#$1B, d0
	jsr	CODE_C031DA
CODE_C10111_C10179:
	clr.b	(W+$04).w
	clr.b	(W+$05).w
	clr.b	(W+$06).w
	clr.b	(W+$07).w
CODE_C10111_C10185:
	jsr	CODE_C1083B			; returns Z (68k Z = SNES Z), X16 = object
	bne	CODE_C10111_C101B9
	lea	(W).w, a4
	addq.b	#1, (a4,d1.w)			; INC.w $0000,x
	move.b	(W+$01).w, d0
	move.b	d0, $0A(a4,d1.w)
	move.b	(W+$00).w, d0
	move.b	d0, $0B(a4,d1.w)
	move.b	(W+$02).w, d0
	move.b	d0, $14(a4,d1.w)
	move.b	$06(a5), d0			; REP #$21 : LDA $05 (16)
	lsl.w	#8, d0
	move.b	$05(a5), d0
	LDW	(W+$04).w, d3
	add.w	d3, d0				; ADC $0004 (carry clear)
	move.b	d0, $05(a4,d1.w)		; STA $0005,x
	ror.w	#8, d0
	move.b	d0, $06(a4,d1.w)
	ror.w	#8, d0
	move.b	$09(a5), d0			; LDA $08 (16)
	lsl.w	#8, d0
	move.b	$08(a5), d0
	LDW	(W+$06).w, d3
	add.w	d3, d0				; CLC : ADC $0006
	move.b	d0, $08(a4,d1.w)		; STA $0008,x
	ror.w	#8, d0
	move.b	d0, $09(a4,d1.w)
	ror.w	#8, d0
	STW	d1, (W+$10).w			; STX $0010
	andi	#$EE, ccr			; PLP : CLC
	rts

CODE_C10111_C101B9:
	ori	#$11, ccr			; PLP : SEC
	rts
