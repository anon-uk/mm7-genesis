; ---------------------------------------------------------------------------
; unit450: Bank $C1 object search helpers, spawn helpers, and pool clear loops
; (CODE_C10000..CODE_C10A45). Hand-translated from Routine_Macros_MM7.asm.
; D = object slot (a5) unless noted, DB = $80, A8 X8 at entry unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C10000: Find duplicate object IDs (A = target ID) in $1E60..$1F50 --
CODE_C10000:
	andi.w	#$00FF, d0			; PHP : REP #$30 : AND #$00FF
	STW	d0, (W+$0002).w			; STA $0002
	move.l	a5, d0				; TDC
	subi.w	#$8000, d0
	STW	d0, (W+$0000).w			; STA $0000
	jmp	CODE_C1001E			; BRA CODE_C1001E (in unit170)

; -- CODE_C10050: Find duplicate object IDs (A = target ID) in $19C0..$1D80 --
CODE_C10050:
	andi.w	#$00FF, d0			; PHP : REP #$30 : AND #$00FF
	STW	d0, (W+$0002).w			; STA $0002
	move.l	a5, d0				; TDC
	subi.w	#$8000, d0
	STW	d0, (W+$0000).w			; STA $0000
	jmp	CODE_C1006E			; BRA CODE_C1006E (in unit170)

; -- CODE_C100A0 / CODE_C100AF: Find duplicate object IDs in $10C0..$15A0 ----
CODE_C100A0:
	andi.w	#$00FF, d0			; PHP : REP #$30 : AND #$00FF
	STW	d0, (W+$0002).w			; STA $0002
	move.l	a5, d0				; TDC
	subi.w	#$8000, d0
	STW	d0, (W+$0000).w			; STA $0000
	bra.s	CODE_C100BE

CODE_C100AF:
	move.l	a5, d0				; PHP : REP #$30 : TDC
	subi.w	#$8000, d0
	STW	d0, (W+$0000).w			; STA $0000
	moveq	#0, d0
	move.b	$0A(a5), d0			; LDA $0A : AND #$00FF
	STW	d0, (W+$0002).w			; STA $0002
CODE_C100BE:
	moveq	#0, d1				; LDX #$0000
	move.w	#$10C0, d2			; LDY #$10C0
	lea	(W).w, a0
	lea	(SRAM7F+$8000).l, a1
CODE_C100C4:
	move.b	(a0,d2.w), d0			; SEP #$20 : LDA $0000,y
	beq.s	CODE_C100E1
	move.b	$0A(a0,d2.w), d0		; LDA $000A,y
	cmp.b	(W+$0002).w, d0			; CMP $0002
	bne.s	CODE_C100E1
	LDW	(W+$0000).w, d3
	cmp.w	d3, d2				; CPY $0000
	beq.s	CODE_C100E1
	move.w	d2, d0				; REP #$20 : TYA
	STWB	d0, (a1,d1.w), 1(a1,d1.w)	; STA $7F8000,x
	addq.w	#2, d1				; INX : INX
CODE_C100E1:
	move.w	d2, d0				; REP #$20 : TYA
	addi.w	#$0020, d0			; CLC : ADC #$0020
	move.w	d0, d2				; TAY
	cmpi.w	#$15C0, d0			; CMP #$15C0 : BCC
	blo.s	CODE_C100C4
	andi.w	#$00FF, d1			; PLP (restore X8)
	andi.w	#$00FF, d2
	rts

; -- CODE_C10148: Spawn child object (silent) with random offset -------------
CODE_C10148:
	bsr.s	CODE_C10155			; JSL CODE_C10155 (returns X16 + carry)
	bcc.s	CODE_C10148_ok
	jmp	CODE_C10146			; BCS CODE_C10146 (in unit116)
CODE_C10148_ok:
	jmp	CODE_C1011C			; BRA CODE_C1011C (in unit116)

; -- CODE_C10155: Spawn child object at this object's position (no SFX) ------
; Returns X16 = new object slot and C=X=carry (via CODE_C10179 in unit117).
CODE_C10155:
	andi.w	#$00FF, d1			; PHP : SEP #$30
	andi.w	#$00FF, d2
	clr.b	(W+$0000).w			; STZ $0000
	move.b	#$01, d0
	move.b	d0, (W+$0001).w			; STA $0001
	clr.b	(W+$0002).w			; STZ $0002
	jmp	CODE_C10179			; BRA CODE_C10179 (in unit117)

; -- CODE_C101BC / CODE_C101F3: Spawn effect object ($10) with signed offset -
CODE_C101BC:
	andi.w	#$00FF, d1			; PHP : SEP #$30
	andi.w	#$00FF, d2
	move.b	d0, (W+$0000).w			; STA $0000
	move.b	#$10, d0
	move.b	d0, (W+$0001).w			; STA $0001
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, (W+$0002).w			; STA $0002
CODE_C101CE:
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq.s	CODE_C101DB
	move.b	(W+$0004).w, d0
	neg.b	d0				; EOR #$FF : INC
	move.b	d0, (W+$0004).w
CODE_C101DB:
	clr.b	(W+$0005).w			; STZ $0005
	tst.b	(W+$0004).w			; BIT $0004 : BPL
	bpl.s	CODE_C101E6
	subq.b	#1, (W+$0005).w			; DEC $0005
CODE_C101E6:
	clr.b	(W+$0007).w			; STZ $0007
	tst.b	(W+$0006).w			; BIT $0006 : BPL
	bpl.s	CODE_C101E6_spawn
	subq.b	#1, (W+$0007).w			; DEC $0007
CODE_C101E6_spawn:
	jsr	CODE_C10185			; BRA CODE_C10185 (X16 return in unit117)
	move.w	sr, d3				; preserve carry across PLP -> X8
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move.w	d3, ccr
	rts

CODE_C101F3:
	andi.w	#$00FF, d1			; PHP : SEP #$30
	andi.w	#$00FF, d2
	move.b	#$E4, (W+$0000).w		; LDA #$E4 : STA $0000
	move.b	#$10, (W+$0001).w		; LDA #$10 : STA $0001
	move.b	$14(a5), d0
	andi.b	#$40, d0
	move.b	d0, (W+$0002).w			; STA $0002
	LDWB	$23(a5), $24(a5), d1		; REP #$11 : LDX $23
	lea	(SNESROM).l, a0
	moveq	#0, d3
	move.w	d1, d3
	adda.l	d3, a0
	move.b	4(a0), d0			; LDA $0004,x
	add.b	6(a0), d0			; ADC $0006,x (C=0 from REP #$11)
	move.b	d0, (W+$0004).w			; STA $0004
	move.b	5(a0), d0			; LDA $0005,x
	add.b	7(a0), d0			; CLC : ADC $0007,x
	move.b	d0, (W+$0006).w			; STA $0006
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	bra.w	CODE_C101CE

; -- CODE_C108FC: Clear enemy object pool $19C0..$1D80 (step $40) ------------
CODE_C108FC:
	lea	(W).w, a0			; PHP : PHD : REP #$30 : TCD=0
	move.w	#$19C0, d1			; LDX #$19C0
CODE_C10907:
	clr.w	(a0,d1.w)			; STZ $00,x
	clr.w	2(a0,d1.w)			; STZ $02,x
	clr.w	$0E(a0,d1.w)			; STZ $0E,x
	clr.w	$0C(a0,d1.w)			; STZ $0C,x
	move.w	d1, d0				; TXA : CLC : ADC #$0040 : TAX
	addi.w	#$0040, d0
	move.w	d0, d1
	cmpi.w	#$1DC0, d0			; CMP #$1DC0 : BCC
	blo.s	CODE_C10907
	andi.w	#$00FF, d1			; PLD : PLP (X8)
	andi.w	#$00FF, d2
	rts

; -- CODE_C1091D: Clear object pool $16C0..$1990 (step $30) ------------------
CODE_C1091D:
	lea	(W).w, a0			; PHP : PHD : REP #$30 : TCD=0
	move.w	#$16C0, d1			; LDX #$16C0
CODE_C10928:
	clr.w	(a0,d1.w)			; STZ $00,x
	clr.w	2(a0,d1.w)			; STZ $02,x
	clr.w	$0E(a0,d1.w)			; STZ $0E,x
	clr.w	$0C(a0,d1.w)			; STZ $0C,x
	move.w	d1, d0				; TXA : CLC : ADC #$0030 : TAX
	addi.w	#$0030, d0
	move.w	d0, d1
	cmpi.w	#$19C0, d0			; CMP #$19C0 : BCC
	blo.s	CODE_C10928
	andi.w	#$00FF, d1			; PLD : PLP (X8)
	andi.w	#$00FF, d2
	rts

; -- CODE_C1093E: Clear object pool $10C0..$15A0 (step $20) ------------------
CODE_C1093E:
	lea	(W).w, a0			; PHP : PHD : REP #$30 : TCD=0
	move.w	#$10C0, d1			; LDX #$10C0
CODE_C10949:
	clr.w	(a0,d1.w)			; STZ $00,x
	clr.w	2(a0,d1.w)			; STZ $02,x
	clr.w	$0E(a0,d1.w)			; STZ $0E,x
	clr.w	$0C(a0,d1.w)			; STZ $0C,x
	move.w	d1, d0				; TXA : CLC : ADC #$0020 : TAX
	addi.w	#$0020, d0
	move.w	d0, d1
	cmpi.w	#$15C0, d0			; CMP #$15C0 : BCC
	blo.s	CODE_C10949
	andi.w	#$00FF, d1			; PLD : PLP (X8)
	andi.w	#$00FF, d2
	rts

; -- CODE_C1095F: Clear object pool $1E60..$1F50 (step $10) ------------------
CODE_C1095F:
	lea	(W).w, a0			; PHP : PHD : REP #$30 : TCD=0
	move.w	#$1E60, d1			; LDX #$1E60
CODE_C1096A:
	clr.w	(a0,d1.w)			; STZ $00,x
	clr.w	2(a0,d1.w)			; STZ $02,x
	clr.w	$0E(a0,d1.w)			; STZ $0E,x
	clr.w	$0C(a0,d1.w)			; STZ $0C,x
	move.w	d1, d0				; TXA : CLC : ADC #$0010 : TAX
	addi.w	#$0010, d0
	move.w	d0, d1
	cmpi.w	#$1F60, d0			; CMP #$1F60 : BCC
	blo.s	CODE_C1096A
	andi.w	#$00FF, d1			; PLD : PLP (X8)
	andi.w	#$00FF, d2
	rts

; -- CODE_C10980: Clear weapon pool $0CC0..$0E80 (step $40) + weapon counts --
CODE_C10980:
	lea	(W).w, a0			; PHP : PHD : REP #$30 : TCD=0
	move.w	#$0CC0, d1			; LDX #$0CC0
CODE_C1098B:
	clr.w	(a0,d1.w)			; STZ $00,x
	clr.w	2(a0,d1.w)			; STZ $02,x
	clr.w	$0E(a0,d1.w)			; STZ $0E,x
	clr.w	$0C(a0,d1.w)			; STZ $0C,x
	move.w	d1, d0				; TXA : CLC : ADC #$0040 : TAX
	addi.w	#$0040, d0
	move.w	d0, d1
	cmpi.w	#$0EC0, d0			; CMP #$0EC0 : BCC
	blo.s	CODE_C1098B
	clr.b	(W+$0BC8).w			; SEP #$20 : STZ $0BC8
	tst.b	(W+$0C80).w			; LDA $0C80 : BNE
	bne.s	CODE_C109AB
	clr.b	(W+$0BC9).w			; STZ $0BC9
CODE_C109AB:
	andi.w	#$00FF, d1			; PLD : PLP (X8)
	andi.w	#$00FF, d2
	rts

; -- CODE_C10A45: Solid-object contact check entry (branches to CODE_C10A53) -
CODE_C10A45:
	jmp	CODE_C10A53			; PHP : REP #$30 : BRA CODE_C10A53 (unit170)
