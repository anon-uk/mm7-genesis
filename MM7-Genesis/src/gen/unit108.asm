; ---------------------------------------------------------------------------
; unit108: bank C0 tilemap/metatile writers (CODE_C02B00 .. CODE_C02E19).
; Translated from build/work/unit108.txt.
; C02B00..C02C20 run with DB=$7E, D=0: the 16-bit pointers at $10/$18/$1C/$20
; point into bank $7E and are mapped with CODE_C02B47_map.
; C02D96.. run with DB=$81, D=0 (reads DATA_81ADBA).
; ---------------------------------------------------------------------------

; -- local helpers (Genesis-only) ---------------------------------------------
; CODE_C02B47_map: d3.w = SNES $7E:xxxx -> a0 = Genesis address. Clobbers d4.
CODE_C02B47_map:
	moveq	#0, d4
	move.w	d3, d4
	eori.w	#$8000, d4			; $7E:0000-7FFF -> $FF8000, $8000-FFFF -> $FF0000
	addi.l	#WRAM7E, d4
	movea.l	d4, a0
	rts

; CODE_C02B47_ptr: a2 = Genesis address of a 16-bit SNES pointer (bank $7E)
; -> a0 = Genesis address it points to. Clobbers d3, d4.
CODE_C02B47_ptr:
	move.b	1(a2), d3
	lsl.w	#8, d3
	move.b	(a2), d3
	bra	CODE_C02B47_map

; CODE_C02B47_stw: STA.w (ptr) with a2 = pointer variable, d0.w = value.
; Clobbers d3, d4, a0. Keeps d0.
CODE_C02B47_stw:
	bsr	CODE_C02B47_ptr
	move.b	d0, (a0)
	ror.w	#8, d0
	move.b	d0, 1(a0)
	ror.w	#8, d0
	rts

; CODE_C02B47_inc: 16-bit pointer variable at (a2) (even) += d3.w. Clobbers d4.
CODE_C02B47_inc:
	LDW	(a2), d4
	add.w	d3, d4
	STW	d4, (a2)
	rts

; -- CODE_C02B00 / C02B0A ------------------------------------------------------
CODE_C02B00:					; D = struct (a5)
	move.b	$0B(a5), d0			; LDA $0A (16)
	lsl.w	#8, d0
	move.b	$0A(a5), d0
	STW	d0, (W+$10).w			; STA.w $0010
	move.b	$0D(a5), d0			; LDA $0C (16)
	lsl.w	#8, d0
	move.b	$0C(a5), d0
	STW	d0, (W+$14).w			; STA.w $0014
CODE_C02B0A:
	move.l	a5, -(sp)			; PHD
	clr.w	d0				; LDA #$0000
	lea	(W).w, a5			; TCD
	move.b	#$7E, d0			; SEP : PHB : LDA #$7E : PHA : PLB (DB=$7E)
CODE_C02B16:
	LDW	(W+$00).w, d0			; REP #$21 : LDA $00
	addi.w	#$0100, d0			; ADC #$0100 (carry clear)
	andi.w	#$FF00, d0
	STW	d0, (W+$0E).w
	LDW	(W+$00).w, d3
	sub.w	d3, d0				; SEC : SBC $00
	lsr.w	#4, d0
	LDW	(W+$04).w, d3
	cmp.w	d3, d0				; CMP $04 : BCS
	bhs	CODE_C02B41
	STW	d0, (W+$0E).w
	LDW	(W+$04).w, d0
	LDW	(W+$0E).w, d3
	sub.w	d3, d0				; LDA $04 : SEC : SBC $0E
	move.w	d0, -(sp)			; PHA
	LDW	(W+$0E).w, d0
	STW	d0, (W+$04).w
	bsr	CODE_C02B47
	move.w	(sp)+, d0			; PLA
	STW	d0, (W+$04).w
	bra	CODE_C02B16

CODE_C02B41:
	bsr	CODE_C02B47
	movea.l	(sp)+, a5			; PLB : PLD
	rts

; -- CODE_C02B47: write one column of metatiles --------------------------------
CODE_C02B47:
	move.b	(W+$CE).w, d0			; LDA $CD (16, odd)
	lsl.w	#8, d0
	move.b	(W+$CD).w, d0
	addi.w	#$E000, d0			; CLC : ADC #$E000
	STW	d0, (W+$18).w
	LDW	(W+$04).w, d0
	move.w	d0, d1				; TAX
	lsl.w	#2, d0				; ASL : ASL (X = carry)
	moveq	#4, d3
	addx.w	d3, d0				; ADC #$0004
	LDW	(W+$18).w, d3			; (move/ror keep X)
	addx.w	d3, d0				; ADC $18
	STW	d0, (W+$1C).w
	move.w	#$0080, d0
	lea	(W+$18).w, a2
	bsr	CODE_C02B47_stw			; STA ($18)
	lea	(W+$1C).w, a2
	bsr	CODE_C02B47_stw			; STA ($1C)
	moveq	#1, d3
	lea	(W+$18).w, a2
	bsr	CODE_C02B47_inc			; INC $18
	lea	(W+$1C).w, a2
	bsr	CODE_C02B47_inc			; INC $1C
	move.w	#$0020, d0
	move.w	#$2000, (W+$06).w		; STA.w $0006 ($20,$00)
	bsr	CODE_C02C20
CODE_C02B6F:
	LDW	(W+$00).w, d0
	andi.w	#$00FF, d0
	lsr.w	#4, d0
	STW	d0, (W+$0E).w
	LDW	(W+$02).w, d0
	andi.w	#$00F0, d0
	LDW	(W+$0E).w, d3
	add.w	d3, d0				; CLC : ADC $0E
	add.w	d0, d0				; ASL
	move.w	d0, d2				; TAY
	LDW	(W+$20).w, d3			; LDA ($20),y (DB=$7E)
	add.w	d2, d3
	bsr	CODE_C02B47_map
	move.b	1(a0), d0
	lsl.w	#8, d0
	move.b	(a0), d0
	lsl.w	#3, d0				; ASL x3
	move.w	d0, d2				; TAY
	moveq	#0, d0				; [$E7] 24-bit pointer + Y
	move.b	(W+$E9).w, d0
	swap	d0
	move.b	(W+$E8).w, d0
	lsl.w	#8, d0
	move.b	(W+$E7).w, d0
	moveq	#0, d3
	move.w	d2, d3
	add.l	d3, d0
	jsr	GenSnesPtr
	movea.l	a0, a1				; a1 = [$E7],y
	move.b	1(a1), d0			; LDA [$E7],y
	lsl.w	#8, d0
	move.b	(a1), d0
	lea	(W+$18).w, a2
	bsr	CODE_C02B47_stw			; STA ($18)
	moveq	#2, d3
	bsr	CODE_C02B47_inc			; INC $18 : INC $18
	move.b	3(a1), d0			; INY : INY : LDA [$E7],y
	lsl.w	#8, d0
	move.b	2(a1), d0
	bsr	CODE_C02B47_stw			; STA ($18)
	moveq	#2, d3
	bsr	CODE_C02B47_inc
	move.b	5(a1), d0
	lsl.w	#8, d0
	move.b	4(a1), d0
	lea	(W+$1C).w, a2
	bsr	CODE_C02B47_stw			; STA ($1C)
	moveq	#2, d3
	bsr	CODE_C02B47_inc
	move.b	7(a1), d0
	lsl.w	#8, d0
	move.b	6(a1), d0
	bsr	CODE_C02B47_stw			; STA ($1C)
	moveq	#2, d3
	bsr	CODE_C02B47_inc
	addq.w	#6, d2				; Y as after the six INYs
	LDW	(W+$00).w, d0
	addi.w	#$0010, d0			; CLC : ADC #$0010
	STW	d0, (W+$00).w
	subq.w	#1, d1				; DEX : BNE
	bne	CODE_C02B6F
	move.b	(W+$CE).w, d3			; ($CD read early: lsl would clobber X)
	lsl.w	#8, d3
	move.b	(W+$CD).w, d3
	LDW	(W+$04).w, d0
	lsl.w	#3, d0				; ASL x3 (X = carry)
	addx.w	d3, d0				; ADC $CD
	moveq	#8, d3
	addx.w	d3, d0				; ADC #$0008
	move.b	d0, (W+$CD).w			; STA $CD (odd)
	ror.w	#8, d0
	move.b	d0, (W+$CE).w
	ror.w	#8, d0
	rts

; -- CODE_C02C20: column header + attribute pointer ----------------------------
CODE_C02C20:
	LDW	(W+$02).w, d0
	andi.w	#$00F8, d0
	lsl.w	#2, d0
	STW	d0, (W+$0E).w
	LDW	(W+$00).w, d0
	andi.w	#$0100, d0
	lsl.w	#2, d0				; ASL : ASL (X = carry)
	LDW	(W+$0E).w, d3
	addx.w	d3, d0				; ADC $0E
	STW	d0, (W+$0E).w
	LDW	(W+$00).w, d0
	andi.w	#$00F0, d0
	lsr.w	#3, d0				; LSR x3 (X = carry)
	LDW	(W+$0E).w, d3
	addx.w	d3, d0				; ADC $0E
	LDW	(W+$14).w, d3
	addx.w	d3, d0				; ADC $14
	lea	(W+$18).w, a2
	bsr	CODE_C02B47_stw			; STA ($18)
	LDW	(W+$06).w, d3
	add.w	d3, d0				; CLC : ADC $06
	lea	(W+$1C).w, a2
	bsr	CODE_C02B47_stw			; STA ($1C)
	moveq	#2, d3
	lea	(W+$18).w, a2
	bsr	CODE_C02B47_inc			; INC $18 x2
	lea	(W+$1C).w, a2
	bsr	CODE_C02B47_inc			; INC $1C x2
	move.b	(W+$04).w, d0			; SEP : LDA $04 : ASL : ASL
	lsl.b	#2, d0
	lea	(W+$18).w, a2
	bsr	CODE_C02B47_ptr
	move.b	d0, (a0)			; STA ($18) (8-bit)
	lea	(W+$1C).w, a2
	bsr	CODE_C02B47_ptr
	move.b	d0, (a0)			; STA ($1C) (8-bit)
	moveq	#1, d3
	lea	(W+$18).w, a2
	bsr	CODE_C02B47_inc			; REP : INC $18
	lea	(W+$1C).w, a2
	bsr	CODE_C02B47_inc			; INC $1C
	LDW	(W+$00).w, d0
	ror.w	#8, d0				; XBA
	andi.w	#$001F, d0
	STW	d0, (W+$0E).w
	LDW	(W+$02).w, d0
	ror.w	#8, d0				; XBA
	andi.w	#$001F, d0
	lsl.w	#5, d0				; ASL x5 (X = carry)
	LDW	(W+$0E).w, d3
	addx.w	d3, d0				; ADC $0E
	move.w	d0, d2				; TAY
	LDW	(W+$10).w, d3			; LDA ($10),y (DB=$7E)
	add.w	d2, d3
	bsr	CODE_C02B47_map
	move.b	1(a0), d0
	lsl.w	#8, d0
	move.b	(a0), d0
	andi.w	#$00FF, d0
	ror.w	#8, d0				; XBA
	add.w	d0, d0				; ASL
	addi.w	#$2800, d0			; CLC : ADC #$2800
	STW	d0, (W+$20).w
	rts

; -- CODE_C02D96 / C02DA6: draw a block-layout entry from DATA_81ADBA ----------
; A8 = entry index. DB=$81 inside. JSL entry: PLP may return to X8.
CODE_C02D96:
	move.l	a5, -(sp)			; PHP : PHD : PEA/PLB (DB=$81)
	clr.w	(W+$08).w			; STZ.w $0008
	clr.w	(W+$0A).w			; STZ.w $000A
	bra	CODE_C02DAE

CODE_C02DA6:
	move.l	a5, -(sp)			; PHP : PHD : PEA/PLB (DB=$81)
CODE_C02DAE:
	andi.w	#$00FF, d0
	add.w	d0, d0				; ASL
	STW	d0, (W+$00).w			; STA.w $0000
	clr.w	d0				; LDA #$0000
	lea	(W).w, a5			; TCD
	move.b	(W+$0B74).w, d0			; LDA.w $0B73 (odd)
	lsl.w	#8, d0
	move.b	(W+$0B73).w, d0
	andi.w	#$00FF, d0
	add.w	d0, d0
	move.w	d0, d1				; TAX
	moveq	#0, d3
	move.w	d1, d3
	lea	(DATA_81ADBA).l, a0
	adda.l	d3, a0
	move.b	2(a0), d0			; LDA.w DATA_81ADBA+$01,x
	lsl.w	#8, d0
	move.b	1(a0), d0
	LDW	(W+$00).w, d3
	add.w	d3, d0				; CLC : ADC $00
	move.w	d0, d1				; TAX
	moveq	#0, d3
	move.w	d1, d3
	lea	(DATA_81ADBA).l, a0
	adda.l	d3, a0
	move.b	2(a0), d0			; LDA.w DATA_81ADBA+$01,x
	lsl.w	#8, d0
	move.b	1(a0), d0
	move.w	d0, d1				; TAX
	STW	d1, (W+$2C).w			; STX $2C
	move.w	#$007E, d0
	move.w	#$7E00, (W+$12).w		; STA $12 ($7E,$00)
	bsr	CODE_C02DDF
	LDW	(W+$2C).w, d1			; LDX $2C
	jsr	CODE_C02F29
	movea.l	(sp)+, a5			; PLB : PLD
	andi.w	#$00FF, d1			; PLP: X8 callers get X/Y high bytes cleared
	andi.w	#$00FF, d2
	rts					; RTL

; -- CODE_C02DDF ---------------------------------------------------------------
CODE_C02DDF:
	moveq	#0, d3
	move.w	d1, d3
	lea	(DATA_81ADBA).l, a0
	adda.l	d3, a0
	move.b	1(a0), d0			; LDA.w DATA_81ADBA,x
	lsl.w	#8, d0
	move.b	(a0), d0
	addq.w	#1, d1				; INX
	andi.w	#$0800, d0
	lsr.w	#1, d0
	addi.w	#$2000, d0			; CLC : ADC #$2000
	STW	d0, (W+$10).w
CODE_C02DED:
	clr.w	(W+$04).w			; STZ $04
	clr.w	(W+$0C).w			; STZ $0C
	clr.w	(W+$0E).w			; STZ $0E
	moveq	#0, d3
	move.w	d1, d3
	lea	(DATA_81ADBA).l, a0
	adda.l	d3, a0
	move.b	3(a0), d0			; LDA.w DATA_81ADBA+$02,x
	lsl.w	#8, d0
	move.b	2(a0), d0
	LDW	(W+$08).w, d3
	add.w	d3, d0				; CLC : ADC $08
	andi.w	#$1FF0, d0
	STW	d0, (W+$00).w
	move.b	5(a0), d0			; LDA.w DATA_81ADBA+$04,x
	lsl.w	#8, d0
	move.b	4(a0), d0
	LDW	(W+$0A).w, d3
	add.w	d3, d0				; CLC : ADC $0A
	andi.w	#$1FF0, d0
	STW	d0, (W+$02).w
	move.b	2(a0), d0			; LDA.w DATA_81ADBA+$01,x
	lsl.w	#8, d0
	move.b	1(a0), d0
	addq.w	#5, d1				; INX x5
	andi.w	#$007F, d0
	lsr.w	#1, d0				; LSR (C = carry)
	move	sr, d7
	STW	d0, (W+$04).w			; STA $04
	move	d7, ccr
	bcc.s	CODE_C02DED_nc			; BCS CODE_C02E54
	jmp	CODE_C02E54
CODE_C02DED_nc:
CODE_C02E19:
	move.b	(W+$00).w, d0			; SEP : LDA $00 (8-bit)
	lsr.b	#4, d0
	move.b	d0, (W+$0E).w
	move.b	#$10, d0
	sub.b	(W+$0E).w, d0			; SEC : SBC $0E
	move.b	d0, (W+$0E).w
	sub.b	(W+$04).w, d0			; SEC : SBC $04
	bcs.s	CODE_C02E19_borrow		; REP : BCS CODE_C02E46 (no borrow)
	jmp	CODE_C02E46
CODE_C02E19_borrow:
	LDW	(W+$04).w, d0			; LDA $04 (16)
	LDW	(W+$0E).w, d3
	sub.w	d3, d0				; SEC : SBC $0E
	move.w	d0, -(sp)			; PHA
	LDW	(W+$0E).w, d0
	andi.w	#$00FF, d0
	STW	d0, (W+$04).w
	jsr	CODE_C02E91
	move.w	(sp)+, d0			; PLA
	STW	d0, (W+$04).w
	bra	CODE_C02E19
