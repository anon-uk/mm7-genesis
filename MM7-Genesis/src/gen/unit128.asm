; ---------------------------------------------------------------------------
; unit128: bank C1 small object-state setters (D = object, $0C00) and the
; per-stage sprite/row table builder CODE_C13348 (fills $7E:F000-$7E:F4FF,
; with an insertion/bubble sort in CODE_C13464).
; Translated from build/work/unit128.txt.
; ---------------------------------------------------------------------------

; -- CODE_C132A5 .. CODE_C132C9: set $02/$03/$29 of the object at D ----------
CODE_C132A5:
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	$29(a5)
	rts

CODE_C132AE:
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	d0, $03(a5)
	clr.b	$29(a5)
	rts

CODE_C132B7:
	move.b	#$06, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	d0, $29(a5)
	rts

CODE_C132C0:
	move.b	#$08, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	d0, $29(a5)
	rts

CODE_C132C9:
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	clr.b	$29(a5)
	rts

; -- CODE_C132FE: call CODE_C134AC for $1DC5 = old+$140, old+$120, ... -------
; ($1DC5/$1DDF are odd addresses: byte moves.)
CODE_C132FE:
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; REP #$31 : LDA $1DC5
	move.w	d0, -(sp)			; PHA
	addi.w	#$0160, d0			; ADC #$0160 (carry clear)
	STWB	d0, (W+$1DDF).w, (W+$1DE0).w
	subi.w	#$0020, d0			; SEC : SBC #$0020
	move.w	#$000B, d1			; LDX #$000B
CODE_C13312:
	STWB	d0, (W+$1DC5).w, (W+$1DC6).w
	move.w	d0, -(sp)			; PHA
	move.w	d1, -(sp)			; PHX
	jsr	CODE_C134AC
	move.w	(sp)+, d1			; PLX
	move.w	(sp)+, d0			; PLA
	subq.w	#1, d1				; DEX
	beq.s	CODE_C13326
	subi.w	#$0020, d0			; SEC : SBC #$0020
	bcc	CODE_C13312			; BCS (no borrow)
CODE_C13326:
	move.w	(sp)+, d0			; PLA
	STWB	d0, (W+$1DC5).w, (W+$1DC6).w
	STWB	d0, (W+$1DDF).w, (W+$1DE0).w
	andi.w	#$00FF, d1			; PLP back to X8
	andi.w	#$00FF, d2
	rts

; -- CODE_C1332F: clear $7E:F000-$7E:F4FF through the WRAM port --------------
; ($2181-$2183 = $00F000, then $0500 x STZ $2180) -- done directly.
CODE_C1332F:
	move.w	#$F000, d0			; LDA #$F000 (A keeps it)
	lea	(WRAM7E+$7000).l, a0		; SNES $7E:F000
	move.w	#$0500, d1			; LDX #$0500
CODE_C13340:
	clr.b	(a0)+				; STZ $2180
	subq.w	#1, d1				; DEX
	bne.s	CODE_C13340
	rts					; PLP (X = 0 already)

; -- CODE_C13348: build the $7E:F500 entry list for stage $0B73 --------------
; Entry format read from the $81 table pointed by DATA_81D2F5[$0B73]:
; 7 bytes each (b0 b1 b2 w3 w5), terminated by a negative byte.
; a3 = Genesis address of $81:($10), a4 = $7E:F500.
CODE_C13348:
	move.l	a5, -(sp)			; PHD (PHB: no code)
	bsr	CODE_C1332F
	lea	(W).w, a5			; PEA $0000 : PLD
	move.b	(W+$0B73).w, d0			; DB=$81 : LDA $0B73
	add.b	d0, d0				; ASL
	move.b	d0, d1				; TAX (X8: high byte stays 0)
	lea	DATA_81D2F5, a0			; REP #$30 : LDA DATA_81D2F5,x
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, (W+$10).w			; STA $10
	clr.w	(W+$00).w			; STZ $00
	moveq	#0, d1				; LDX #$0000
	move.w	d1, d2				; TXY
	move.l	d0, d3				; resolve ($10) = $81:ptr once
	andi.l	#$0000FFFF, d0
	ori.l	#$00810000, d0
	jsr	GenSnesPtr
	move.l	d3, d0
	movea.l	a0, a3
	lea	(WRAM7E+$7500).l, a4		; SNES $7E:F500
CODE_C13367:
	move.b	(a3,d2.w), d0			; SEP #$20 : LDA ($10),y
	bmi	CODE_C133A2
	addq.w	#1, d2				; INY
	move.b	d0, 1(a4,d1.w)			; STA $7EF501,x
	move.b	#$00, d0			; LDA #$00
	move.b	d0, 0(a4,d1.w)			; STA $7EF500,x
	move.b	(a3,d2.w), d0
	move.b	d0, 2(a4,d1.w)			; STA $7EF502,x
	addq.w	#1, d2
	move.b	(a3,d2.w), d0
	move.b	d0, 3(a4,d1.w)			; STA $7EF503,x
	addq.w	#1, d2
	move.b	1(a3,d2.w), d0			; REP #$31 : LDA ($10),y (16)
	lsl.w	#8, d0
	move.b	(a3,d2.w), d0
	move.b	d0, 4(a4,d1.w)			; STA $7EF504,x
	ror.w	#8, d0
	move.b	d0, 5(a4,d1.w)
	ror.w	#8, d0
	bsr	CODE_C133C2			; returns with carry clear (CPY/BCC taken)
	addq.w	#2, d2				; INY : INY
	move.b	1(a3,d2.w), d0			; LDA ($10),y (16)
	lsl.w	#8, d0
	move.b	(a3,d2.w), d0
	move.b	d0, 6(a4,d1.w)			; STA $7EF506,x
	ror.w	#8, d0
	move.b	d0, 7(a4,d1.w)
	ror.w	#8, d0
	addq.w	#2, d2				; INY : INY
	move.w	d1, d0				; TXA
	addq.w	#8, d0				; ADC #$0008 (carry clear from C133C2)
	move.w	d0, d1				; TAX
	bra	CODE_C13367

CODE_C133A2:
	STW	d1, (W+$18).w			; REP #$30 : STX $18
	LDW	(W+$00).w, d0			; LDA $00
	lsl.w	#1, d0				; ASL (X = carry)
	move.w	d0, d2				; TAY
	move.w	d1, d0				; TXA
	move.w	#$F500, d3
	addx.w	d3, d0				; ADC #$F500 with carry from ASL
	move.w	d2, d1				; TYX
	lea	(WRAM7E+$7000).l, a0		; SNES $7E:F000
CODE_C133AF:
	STWB	d0, (a0,d1.w), 1(a0,d1.w)	; STA $7EF000,x
	addq.w	#2, d1				; INX : INX
	cmpi.w	#$0200, d1
	bne.s	CODE_C133AF
	bsr	CODE_C133E5
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	movea.l	(sp)+, a5			; PLB : PLD
	rts

; -- CODE_C133C2: row table $7EF000[2*$00 .. 2*(A>>5)] = $F500 + X -----------
CODE_C133C2:
	move.w	d2, -(sp)			; PHY
	STW	d1, (W+$02).w			; STX $02
	lsr.w	#5, d0				; LSR x5
	move.w	d0, d2				; TAY
	lea	(WRAM7E+$7000).l, a0		; SNES $7E:F000
CODE_C133CB:
	LDW	(W+$00).w, d3
	cmp.w	d3, d2				; CPY $00
	blo.s	CODE_C133E1			; BCC
	LDW	(W+$00).w, d0			; LDA $00
	add.w	d0, d0				; ASL
	move.w	d0, d1				; TAX
	; bytes A9 00 F5 18 65 02 run as LDA #$F500 : CLC : ADC $02
	; (the disassembly shows LDA.b #$00 / SBC $18,x, which never executes)
	LDW	(W+$02).w, d0
	addi.w	#$F500, d0
	STWB	d0, (a0,d1.w), 1(a0,d1.w)	; STA $7EF000,x
	LDW	(W+$00).w, d3			; INC $00
	addq.w	#1, d3
	STW	d3, (W+$00).w
	bra.s	CODE_C133CB

CODE_C133E1:
	LDW	(W+$02).w, d1			; LDX $02
	move.w	(sp)+, d2			; PLY
	andi	#$EE, ccr			; carry clear, as after the taken BCC
	rts

; -- CODE_C133E5: group the $F500 entries by row ($00 = 0..$FE) ---------------
; ($14) = $7E:F500 (DB=$7E), used through a4.
CODE_C133E5:
	move.w	#$F500, d0			; DB=$7E : LDA #$F500
	STW	d0, (W+$14).w			; STA $14
	clr.w	(W+$00).w			; STZ $00
	clr.w	(W+$04).w			; STZ $04
	moveq	#0, d1				; LDX #$0000
	lea	(WRAM7E+$7500).l, a4		; ($14) base
CODE_C133F6:
	clr.w	(W+$06).w			; STZ $06
	clr.w	(W+$02).w			; STZ $02
	move.w	#$0006, d2			; LDY #$0006
	LDW	(W+$18).w, d0			; LDA $18
	beq	CODE_C13439
CODE_C13401:
	move.b	1(a4,d2.w), d0			; LDA ($14),y
	lsl.w	#8, d0
	move.b	(a4,d2.w), d0
	andi.w	#$7FFF, d0
	lsr.w	#5, d0				; LSR x5
	LDW	(W+$00).w, d3
	cmp.w	d3, d0				; CMP $00
	beq.s	CODE_C1341B
	LDW	(W+$02).w, d0			; LDA $02
	cmpi.w	#$0002, d0
	blo.s	CODE_C13429			; BCC
	bsr	CODE_C13464
	bra.s	CODE_C13429

CODE_C1341B:
	LDW	(W+$02).w, d3			; INC $02
	addq.w	#1, d3
	STW	d3, (W+$02).w
	LDW	(W+$04).w, d3			; INC $04
	addq.w	#1, d3
	STW	d3, (W+$04).w
	LDW	(W+$06).w, d0			; LDA $06
	lsl.w	#3, d0				; ASL x3
	lea	(WRAM7E+$7200).l, a0		; STA $7EF200,x
	STWB	d0, (a0,d1.w), 1(a0,d1.w)
	addq.w	#2, d1				; INX : INX
CODE_C13429:
	addq.w	#2, d2				; INY : INY
	LDW	(W+$18).w, d3
	cmp.w	d3, d2				; CPY $18
	beq.s	CODE_C13439
	move.w	d2, d0				; TYA
	addq.w	#6, d0				; CLC : ADC #$0006
	move.w	d0, d2				; TAY
	LDW	(W+$06).w, d3			; INC $06
	addq.w	#1, d3
	STW	d3, (W+$06).w
	bra	CODE_C13401

CODE_C13439:
	LDW	(W+$02).w, d0			; LDA $02
	cmpi.w	#$0002, d0
	blo.s	CODE_C13443			; BCC
	bsr	CODE_C13464
CODE_C13443:
	move.w	d1, d2				; TXY
	LDW	(W+$00).w, d1			; LDX $00
	cmpi.w	#$00FF, d1
	beq.s	CODE_C13463
	lea	(WRAM7E+$7300).l, a0		; SNES $7E:F300
	move.b	(W+$02).w, d0			; SEP #$20 : LDA $02
	bne.s	CODE_C13456
	move.b	(a0,d1.w), d0			; LDA $7EF300,x
	bra.s	CODE_C13458

CODE_C13456:
	move.b	(W+$04).w, d0			; LDA $04
CODE_C13458:
	move.b	d0, 1(a0,d1.w)			; STA $7EF301,x
	move.w	d2, d1				; TYX
	LDW	(W+$00).w, d3			; REP #$20 : INC $00
	addq.w	#1, d3
	STW	d3, (W+$00).w
	bra	CODE_C133F6

CODE_C13463:
	rts

; -- CODE_C13464: sort the last A entries of $7EF200 by ($14)+4 key -----------
; Bubble sort: for each pass, walk X downward, swap $7EF1FE,x / $7EF200,x
; when key(lower slot) >= key(upper slot).
CODE_C13464:
	move.w	d1, -(sp)			; PHX
	move.w	d2, -(sp)			; PHY
	subq.w	#1, d0				; DEC
	STW	d0, (W+$08).w			; STA $08
	STW	d0, (W+$0E).w			; STA $0E
	subq.w	#2, d1				; DEX : DEX
	STW	d1, (W+$0C).w			; STX $0C
	lea	(WRAM7E+$7200).l, a1		; SNES $7E:F200
CODE_C1346F:
	move.b	1(a1,d1.w), d0			; LDA $7EF200,x
	lsl.w	#8, d0
	move.b	(a1,d1.w), d0
	STW	d0, (W+$28).w			; STA $28
	addq.w	#4, d0				; CLC : ADC #$0004
	move.w	d0, d2				; TAY
	move.b	1(a4,d2.w), d0			; LDA ($14),y
	lsl.w	#8, d0
	move.b	(a4,d2.w), d0
	STW	d0, (W+$0A).w			; STA $0A
	move.b	-1(a1,d1.w), d0			; LDA $7EF1FE,x
	lsl.w	#8, d0
	move.b	-2(a1,d1.w), d0
	STW	d0, (W+$2A).w			; STA $2A
	addq.w	#4, d0				; CLC : ADC #$0004
	move.w	d0, d2				; TAY
	move.b	1(a4,d2.w), d0			; LDA ($14),y
	lsl.w	#8, d0
	move.b	(a4,d2.w), d0
	LDW	(W+$0A).w, d3
	cmp.w	d3, d0				; CMP $0A
	blo.s	CODE_C13497			; BCC
	LDW	(W+$28).w, d0			; LDA $28
	STWB	d0, (a1,d1.w), 1(a1,d1.w)	; STA $7EF200,x
	LDW	(W+$2A).w, d0			; LDA $2A
	STWB	d0, -2(a1,d1.w), -1(a1,d1.w)	; STA $7EF1FE,x
CODE_C13497:
	subq.w	#2, d1				; DEX : DEX
	LDW	(W+$0E).w, d3			; DEC $0E
	subq.w	#1, d3
	STW	d3, (W+$0E).w
	bne	CODE_C1346F
	LDW	(W+$08).w, d3			; DEC $08
	subq.w	#1, d3
	STW	d3, (W+$08).w
	beq.s	CODE_C134A9
	LDW	(W+$08).w, d0			; LDA $08
	STW	d0, (W+$0E).w			; STA $0E
	LDW	(W+$0C).w, d1			; LDX $0C
	bra	CODE_C1346F

CODE_C134A9:
	move.w	(sp)+, d2			; PLY
	move.w	(sp)+, d1			; PLX
	rts
