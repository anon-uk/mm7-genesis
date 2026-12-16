; ---------------------------------------------------------------------------
; unit117: bank C1 object spawning, position helpers, map tile lookup
; (CODE_C10165 .. CODE_C107BC). Translated from build/work/unit117.txt.
; D=???? routines use a5 as the direct page. Indexed object accesses use
; a4 = W (SNES $0000) with d1.w as the index.
; ---------------------------------------------------------------------------

; -- CODE_C10165: spawn a child object at this object's position, sound $1B ----
; Returns carry clear (C = X = 0) on success with X = new object, carry set
; when no free slot. PLP restores the caller's index width: callers in X8
; get X/Y high bytes cleared. CODE_C10165_X16 is the same routine for
; callers that are in X16 when they JSL (CODE_C10111 at $C10116).
CODE_C10165:
	bsr	CODE_C10165_X16
	move.w	sr, d3				; keep the returned carry
	andi.w	#$00FF, d1			; PLP back to X8
	andi.w	#$00FF, d2
	move.w	d3, ccr
	rts

CODE_C10165_X16:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	clr.b	(W+$00).w			; STZ $0000
	move.b	#$01, d0
	move.b	d0, (W+$01).w
	clr.b	(W+$02).w
	move.b	#$1B, d0
	jsr	CODE_C031DA
CODE_C10179:
	clr.b	(W+$04).w
	clr.b	(W+$05).w
	clr.b	(W+$06).w
	clr.b	(W+$07).w
CODE_C10185:
	jsr	CODE_C1083B			; returns Z (68k Z = SNES Z), X16 = object
	bne	CODE_C101B9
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

CODE_C101B9:
	ori	#$11, ccr			; PLP : SEC
	rts

; -- CODE_C10222: spawn a child object at ($32, $34) ----------------------------
; Callers are X8 (PLP clears the X/Y high bytes).
CODE_C10222:
	jsr	CODE_C1083B			; returns Z, X16 = object
	bne	CODE_C1023B
	lea	(W).w, a4
	addq.b	#1, (a4,d1.w)			; INC.w $0000,x
	clr.b	$0A(a4,d1.w)			; STZ.w $000A,x
	move.b	$33(a5), d0			; LDA $32 (16)
	lsl.w	#8, d0
	move.b	$32(a5), d0
	move.b	d0, $05(a4,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a4,d1.w)
	ror.w	#8, d0
	move.b	$35(a5), d0			; LDA $34 (16)
	lsl.w	#8, d0
	move.b	$34(a5), d0
	move.b	d0, $08(a4,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a4,d1.w)
	ror.w	#8, d0
CODE_C1023B:
	andi.w	#$00FF, d1			; PLP back to X8
	andi.w	#$00FF, d2
	rts

; -- CODE_C1023D: pseudo-random step on $00FA/$00FB ------------------------------
; A16 = $FA*3, XBA, $FB = low byte, $FA += new A low byte.
CODE_C1023D:
	LDW	(W+$FA).w, d0			; LDA $00FA (16)
	move.w	d0, d3
	add.w	d0, d0				; ASL
	add.w	d3, d0				; CLC : ADC $00FA
	ror.w	#8, d0				; XBA
	move.b	d0, (W+$FB).w			; SEP : STA $00FB
	add.b	(W+$FA).w, d0			; CLC : ADC $00FA
	move.b	d0, (W+$FA).w
	rts

; -- CODE_C10257: X position ($04-$06) += sign-extended $18 (D = object) ---------
CODE_C10257:
	move.b	$19(a5), d0			; LDA $18 (16)
	lsl.w	#8, d0
	move.b	$18(a5), d0
	move.b	$05(a5), d3
	lsl.w	#8, d3
	move.b	$04(a5), d3
	add.w	d3, d0				; CLC : ADC $04; X = carry
	move.b	d0, $04(a5)			; (move.b / ror keep X)
	ror.w	#8, d0
	move.b	d0, $05(a5)
	ror.w	#8, d0
	move.b	#$00, d0			; SEP : LDA #$00
	tst.b	$19(a5)				; BIT $19 : BPL
	bpl.s	CODE_C1026A
	move.b	#$FF, d0			; DEC (keeps X)
CODE_C1026A:
	move.b	$06(a5), d3
	addx.b	d3, d0				; ADC $06 with carry from the low word
	move.b	d0, $06(a5)
	rts

; -- CODE_C10270: Y position ($07-$09) -= sign-extended $1A (D = object) ---------
CODE_C10270:
	move.b	$08(a5), d0			; LDA $07 (16)
	lsl.w	#8, d0
	move.b	$07(a5), d0
	move.b	$1B(a5), d3
	lsl.w	#8, d3
	move.b	$1A(a5), d3
	sub.w	d3, d0				; SEC : SBC $1A; X = borrow
	move.b	d0, $07(a5)
	ror.w	#8, d0
	move.b	d0, $08(a5)
	ror.w	#8, d0
	clr.b	(W+$00).w			; STZ.w $0000 (clr keeps X)
	tst.b	$1B(a5)				; BIT $1B : BPL
	bpl.s	CODE_C10286
	move.b	#$FF, (W+$00).w			; DEC.w $0000 (of a known 0)
CODE_C10286:
	move.b	(W+$00).w, d3
	move.b	$09(a5), d0
	subx.b	d3, d0				; SBC.w $0000 with borrow from the low word
	move.b	d0, $09(a5)
	rts

; -- CODE_C1028F: $18 += $1D, $1A -= $1C (byte), then move (CODE_C102D0) --------
CODE_C1028F:
	move.b	$19(a5), d0			; REP #$21 : LDA $18 (16)
	lsl.w	#8, d0
	move.b	$18(a5), d0
	move.b	$1E(a5), d3
	lsl.w	#8, d3
	move.b	$1D(a5), d3
	add.w	d3, d0				; ADC $1D (carry clear)
	move.b	d0, $18(a5)
	ror.w	#8, d0
	move.b	d0, $19(a5)
	ror.w	#8, d0
	moveq	#0, d3
	move.b	$1C(a5), d3			; LDA $1C : AND #$FF : EOR #$FFFF : INC
	neg.w	d3
	move.b	$1B(a5), d0
	lsl.w	#8, d0
	move.b	$1A(a5), d0
	add.w	d3, d0				; CLC : ADC $1A
	move.b	d0, $1A(a5)
	ror.w	#8, d0
	move.b	d0, $1B(a5)
	ror.w	#8, d0
	andi	#$EE, ccr			; CLC (C = X = 0: ror left C set, add left X)
	jmp	CODE_C102D0			; BRA

; -- CODE_C105C5 / CODE_C1068B: tile handler "no hit" (A = 0, Z set) -----------
CODE_C105C5:
	move.b	#$00, d0
	rts

; -- CODE_C105F0: probe the tile at ($27,x , $28,x), second handler table -------
CODE_C105F0:
	STW	d1, (W+$2C).w			; STX $2C
	jsr	CODE_C106CE
	LDW	(W+$2C).w, d1			; LDX $2C
	lea	(W).w, a4
	move.b	d0, $2A(a4,d1.w)		; STA $2A,x
	andi.b	#$3F, d0
	add.b	d0, d0				; ASL
	move.b	d0, (W+$10).w
	clr.b	(W+$11).w
	moveq	#0, d1				; LDX $10 (16)
	move.b	(W+$10).w, d1
	move.w	d1, d3				; JSR (DATA_C1060B,x)
	add.w	d3, d3
	lea	DATA_C1060B_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.w	sr, -(sp)			; PHP
	LDW	(W+$2C).w, d1			; LDX $2C
	move.w	(sp)+, ccr			; PLP
	rts

CODE_C1068B:
	move.b	#$00, d0
	rts

; -- CODE_C1068E: slope/push tile: adjust X ($05,x) by the tile offset $0C ------
CODE_C1068E:
	LDW	(W+$2C).w, d1			; REP #$30 : LDX $2C
	tst.b	(W+$08).w			; LDA $07 (16) : BMI
	bmi.s	CODE_C106A1
	move.w	#$0011, d0
	LDW	(W+$0C).w, d3
	sub.w	d3, d0				; SEC : SBC $0C
	lea	(W).w, a4
	move.b	$06(a4,d1.w), d3		; CLC : ADC $05,x
	lsl.w	#8, d3
	move.b	$05(a4,d1.w), d3
	add.w	d3, d0
	bra.s	CODE_C106A6

CODE_C106A1:
	lea	(W).w, a4
	move.b	$06(a4,d1.w), d0		; LDA $05,x (16)
	lsl.w	#8, d0
	move.b	$05(a4,d1.w), d0
	LDW	(W+$0C).w, d3
	sub.w	d3, d0				; SEC : SBC $0C
CODE_C106A6:
	move.b	d0, $05(a4,d1.w)		; STA $05,x
	ror.w	#8, d0
	move.b	d0, $06(a4,d1.w)
	ror.w	#8, d0
	move.b	#$01, d0			; SEP : LDA #$01 (Z clear)
	rts

; -- CODE_C106AD .. CODE_C1075B: map tile lookup --------------------------------
; Entries push a5 (PHD) and a word mask (PHP): $00FF for X8 callers, $FFFF for
; X16 callers. The common exit applies it to X/Y (what PLP's width restore does)
; and pops a5. Returns A16 = tile type byte (high byte 0).
CODE_C106AD:					; D = object; X offset = +/-A by facing
	move.l	a5, -(sp)			; PHD
	move.w	#$00FF, -(sp)			; PHP (caller X8)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	btst	#6, $14(a5)			; BIT $14 : BVC
	beq.s	CODE_C106B8
	neg.b	d0				; EOR #$FF : INC
CODE_C106B8:
	move.b	d0, $27(a5)
	move.w	a5, d1				; TDC : TAX
	subi.w	#$8000, d1
	move.w	#$0000, d0			; LDA #$0000
	lea	(W).w, a5			; TCD
	bra	CODE_C106DE

CODE_C106C4:					; tile at the position already in $00/$02
	move.l	a5, -(sp)
	move.w	#$00FF, -(sp)			; caller X8
	move.w	#$0000, d0			; REP #$30 : LDA #$0000
	lea	(W).w, a5			; TCD
	bra	CODE_C1070E

CODE_C106CE:					; D = 0, X16 = object
	move.l	a5, -(sp)
	move.w	#$FFFF, -(sp)			; caller X16
	bra	CODE_C106DE

CODE_C106D4:					; D = object
	move.l	a5, -(sp)
	move.w	#$00FF, -(sp)			; caller X8
	move.w	a5, d1				; TDC : TAX
	subi.w	#$8000, d1
	move.w	#$0000, d0
	lea	(W).w, a5			; TCD
CODE_C106DE:
	lea	(W).w, a4
	; Genesis fast path (same RAM and registers as C106EB..C1070E below): the
	; position words are built bytewise with ADDX, no byte-swapping rotates.
	move.b	$27(a4,d1.w), d0		; X = $05,x + (signed) $27,x
	smi	d2
	move.b	$05(a4,d1.w), d3
	add.b	d0, d3				; X low, carry -> X
	move.b	$06(a4,d1.w), d0
	addx.b	d2, d0				; X high
	move.b	d3, (W+$00).w			; $00 (LE)
	move.b	d0, (W+$01).w
	moveq	#$0F, d2
	and.b	d3, d2
	addq.b	#1, d2
	move.b	d2, (W+$0C).w			; $0C = (X & $F) + 1
	clr.b	(W+$0D).w
	andi.w	#$1F, d0			; X_hi & $1F
	andi.w	#$F0, d3
	lsr.w	#3, d3
	movea.w	d3, a0				; (X_lo & $F0) >> 3
	move.b	$28(a4,d1.w), d2		; Y = $08,x + (signed) $28,x
	smi	d3
	add.b	$08(a4,d1.w), d2		; Y low, carry -> X
	move.b	$09(a4,d1.w), d1		; (MOVE keeps X)
	addx.b	d3, d1				; Y high
	move.b	d2, (W+$02).w
	move.b	d1, (W+$03).w
	moveq	#$0F, d3
	and.b	d2, d3
	addq.b	#1, d3
	move.b	d3, (W+$0E).w			; $0E = (Y & $F) + 1
	clr.b	(W+$0F).w
	andi.w	#$1F, d1			; ((Y_hi & $1F) << 5) | (X_hi & $1F)
	lsl.w	#5, d1
	or.w	d0, d1
	lea	(W+$2000).w, a4
	moveq	#0, d0
	move.b	(a4,d1.w), d0			; room
	add.b	d0, d0
	move.b	d0, (W+$05).w			; $04 = (room << 9) + ((X_lo & $F0) >> 3)
	move.w	a0, d3
	move.b	d3, (W+$04).w
	lsl.w	#8, d0
	add.w	d3, d0
	andi.w	#$00F0, d2
	add.w	d2, d2
	add.w	d0, d2				; X = $04 + ((Y_lo & $F0) << 1)
	move.w	d2, d1
	bra	CODE_C1070E_map
CODE_C106EB:					; direct entry: d0 = X offset (word)
	move.b	$06(a4,d1.w), d3		; CLC : ADC $05,x
	lsl.w	#8, d3
	move.b	$05(a4,d1.w), d3
	add.w	d3, d0
	move.w	d0, d3
	ror.w	#8, d3
	move.w	d3, (W+$00).w			; STA $00 (LE)
	andi.w	#$000F, d0
	addq.w	#1, d0
	move.b	d0, (W+$0C).w			; STA $0C (1..16, high byte 0)
	clr.b	(W+$0D).w
	move.b	$28(a4,d1.w), d0		; LDA $28,x : AND #$FF : sign-extend
	ext.w	d0
CODE_C10703:
	move.b	$09(a4,d1.w), d3		; CLC : ADC $08,x
	lsl.w	#8, d3
	move.b	$08(a4,d1.w), d3
	add.w	d3, d0
	move.w	d0, d3
	ror.w	#8, d3
	move.w	d3, (W+$02).w			; STA $02 (LE)
	andi.w	#$000F, d0
	addq.w	#1, d0
	move.b	d0, (W+$0E).w			; STA $0E (1..16, high byte 0)
	clr.b	(W+$0F).w
CODE_C1070E:
	moveq	#$1F, d1			; ((Y_hi & $1F) << 5) | (X_hi & $1F)
	and.b	(W+$03).w, d1
	lsl.w	#5, d1
	moveq	#$1F, d0
	and.b	(W+$01).w, d0
	or.w	d0, d1
	lea	(W+$2000).w, a0			; LDA.l $7E2000,x (X <= $3FF)
	moveq	#0, d3
	move.b	(a0,d1.w), d3			; room index
	lsl.w	#8, d3
	add.w	d3, d3				; room << 9
	moveq	#0, d0
	move.b	(W+$00).w, d0			; (X_lo & $F0) >> 3
	andi.w	#$00F0, d0
	lsr.w	#3, d0
	add.w	d0, d3				; $04 = (room<<9) + ((X_lo&$F0)>>3)
	move.w	d3, d1
	ror.w	#8, d3
	move.w	d3, (W+$04).w			; STA $04 (LE)
	moveq	#0, d0
	move.b	(W+$02).w, d0			; (Y_lo & $F0) << 1
	andi.w	#$00F0, d0
	add.w	d0, d0
	add.w	d0, d1				; X = $04 + ((Y_lo&$F0)<<1), always even
CODE_C1070E_map:
	move.w	d1, d0				; LDA.l $7E2800,x (16-bit LE, even)
	addi.w	#$2800, d0
	bcs.s	CODE_C1070E_7f
	movea.w	d0, a0
	lea	-$8000(a0), a0
	move.w	(a0), d2
	bra.s	CODE_C1070E_got
CODE_C1070E_7f:
	moveq	#0, d3
	move.w	d0, d3
	lea	(SRAM7F).l, a0
	move.w	(a0,d3.l), d2
CODE_C1070E_got:
	ror.w	#8, d2				; TAY
	moveq	#0, d0				; LDA [$EA],y ($EA is even)
	move.b	(W+$EC).w, d0
	cmpi.b	#$C0, d0			; HiROM fast path ($C0-$FF)
	blo.s	CODE_C1070E_slow
	swap	d0
	move.w	(W+$EA).w, d0
	ror.w	#8, d0
	moveq	#0, d3
	move.w	d2, d3
	add.l	d3, d0
	movea.l	d0, a0
	adda.l	#SNESROM-$C00000, a0
	bra.s	CODE_C1070E_rd
CODE_C1070E_slow:
	swap	d0
	move.w	(W+$EA).w, d0
	ror.w	#8, d0
	moveq	#0, d3
	move.w	d2, d3
	add.l	d3, d0
	andi.l	#$00FFFFFF, d0
	jsr	GenSnesPtr
CODE_C1070E_rd:
	moveq	#0, d0
	move.b	(a0), d0			; AND #$00FF
	cmpi.w	#$003C, d0
	bne.s	CODE_C1075B
	moveq	#0, d1
	move.b	(W+$0E).w, d1			; LDX $0E (1..16)
	cmpi.w	#$0009, d1			; CPX #$0009 : BCC
	blo.s	CODE_C1075B
	moveq	#0, d0				; LDA #$0000
CODE_C1075B:
	move.w	(sp)+, d3			; PLP: restore index width
	and.w	d3, d1
	and.w	d3, d2
	movea.l	(sp)+, a5			; PLD
	rts

; -- CODE_C1077E: spawn object type A (param X) at this object's position -------
; Returns carry set on success (X = new object) and carry clear when full.
; Callers are X8 (PLP clears the X/Y high bytes).
CODE_C1077E:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	d0, (W+$00).w			; STA $0000
	move.b	d1, (W+$01).w			; STX $0001
	jsr	CODE_C108C5			; returns Z, X16 = object
	bne	CODE_C107BC
	lea	(W).w, a4
	addq.b	#1, (a4,d1.w)			; INC.w $0000,x
	move.b	#$04, d0
	move.b	d0, $0A(a4,d1.w)
	clr.b	$01(a4,d1.w)
	clr.b	$14(a4,d1.w)
	move.b	(W+$00).w, d0
	move.b	d0, $0B(a4,d1.w)
	move.b	(W+$01).w, d0
	move.b	d0, $38(a4,d1.w)
	clr.b	$39(a4,d1.w)
	move.b	$06(a5), d0			; REP #$30 : LDA $05 (16)
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	d0, $05(a4,d1.w)
	ror.w	#8, d0
	move.b	d0, $06(a4,d1.w)
	ror.w	#8, d0
	move.b	$09(a5), d0			; LDA $08 (16)
	lsl.w	#8, d0
	move.b	$08(a5), d0
	move.b	d0, $08(a4,d1.w)
	ror.w	#8, d0
	move.b	d0, $09(a4,d1.w)
	ror.w	#8, d0
	STW	d1, (W+$00).w			; STX $0000
	andi.w	#$00FF, d1			; PLP back to X8
	andi.w	#$00FF, d2
	ori	#$11, ccr			; SEC
	rts

; CODE_C107BC is in unit118

DATA_C1060B_68k:
	dc.l	CODE_C1068B, CODE_C104F3, CODE_C104F3, CODE_C104F3	; 00-03
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F3	; 04-07
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C1068B	; 08-0B
	dc.l	CODE_C1068B, CODE_C1068B, CODE_C1068B, CODE_C1068B	; 0C-0F
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F3	; 10-13
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F3
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F3
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F3
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F3	; 20-23
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F3
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F3
	dc.l	CODE_C104F3, CODE_C104F3, CODE_C104F3, CODE_C104F3
	dc.l	CODE_C104F3, CODE_C1068E, CODE_C1068E, CODE_C1068E	; 30-33
	dc.l	CODE_C1068E, CODE_C1068E, CODE_C1068E, CODE_C1068E
	dc.l	CODE_C1068E, CODE_C1068E, CODE_C1068E, CODE_C1068E
	dc.l	CODE_C1068E, CODE_C1068E, CODE_C1068E, CODE_C1068E	; 3C-3F
