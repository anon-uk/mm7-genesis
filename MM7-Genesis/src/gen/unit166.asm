; ---------------------------------------------------------------------------
; unit166: SNES NMI handler (CODE_C001AD..CODE_C00403).
; On Genesis, VBlank is handled by src/nmi.asm; these labels are translated
; faithfully for RAM effects with direct SNES PPU/DMA/HDMA register writes
; skipped (see unit166.notes.md).
; ---------------------------------------------------------------------------

; -- CODE_C001AD: SNES NMI entry --------------------------------------------
; Entry: A8/16 X8/16 DB=?? D=???? -> sets D=$0000, DB=$80, A8 X8.
CODE_C001AD:
	move.w	d0, -(sp)			; REP #$38 : PHA
	move.w	d1, -(sp)			; PHX
	move.w	d2, -(sp)			; PHY
	move.l	a5, -(sp)			; PHD (PHB skipped, DB tracked statically)
	lea	(W).w, a5			; LDA #$0000 : TCD
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	addq.b	#1, (W+$D3).w			; INC $D3
	; LDA #$80 : STA $2100 (!REGISTER_ScreenDisplayRegister) skipped
	; STZ $420C (!REGISTER_HDMAEnable) skipped
	moveq	#0, d1
	move.b	(W+$D6).w, d1			; LDX $D6
	lea	(DATA_808075).l, a0
	; LDA DATA_808075,x : STA $4207 (!REGISTER_HCountTimerLo) skipped
	; LDA DATA_808075+2,x : STA $4209 (!REGISTER_VCountTimerLo) skipped
	move.b	4(a0,d1.w), d0			; LDA DATA_808075+$04,x
	move.b	d0, (W+$D7).w			; STA $D7
	move.b	(W+$D4).w, d0			; LDA $D4
	or.b	(W+$D5).w, d0			; ORA $D5
	beq	CODE_C001E4			; BEQ CODE_C001E4
	jmp	CODE_C0040A			; JMP CODE_C0040A

; -- CODE_C001E4: OAM & CGRAM DMA -------------------------------------------
CODE_C001E4:
	move.b	#$FF, d0
	move.b	d0, (W+$CF).w			; STA $CF
	; REP #$10 : OAM DMA ($4300-$4306, $2102-$2104, $420B) skipped
	move.b	(W+$C9).w, d0			; LDA $C9
	beq	CODE_C0022B
	; CGRAM DMA ($2121, $4301-$4306, $420B) skipped
	clr.b	(W+$C9).w			; STZ $C9

; -- CODE_C0022B: PPU shadow registers & BG tilemap clears ($CA) ------------
CODE_C0022B:
	; PPU scroll/layer/color-math/window/BG-mode/mosaic writes ($2105-$2132) skipped
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$CA).w, d0			; LDA $CA
	beq	CODE_C0031A
	; REP #$10 : VRAM clear DMA setup ($2115, $4300-$4304) skipped
	move.b	(W+$CA).w, d3			; LSR $CA (bit 0 -> BG1 clear)
	lsr.b	#1, d3
	move.b	d3, (W+$CA).w
	bcc	CODE_C002F4
	; VRAM $5000 clear DMA ($2116, $4305, $420B) skipped
CODE_C002F4:
	move.b	(W+$CA).w, d3			; LSR $CA (bit 1 -> BG2 clear)
	lsr.b	#1, d3
	move.b	d3, (W+$CA).w
	bcc	CODE_C00306
	; VRAM $5800 clear DMA ($2116, $4305, $420B) skipped
CODE_C00306:
	move.b	(W+$CA).w, d3			; LSR $CA (bit 2 -> BG3 clear)
	lsr.b	#1, d3
	move.b	d3, (W+$CA).w
	bcc	CODE_C00318
	; VRAM $0800 clear DMA ($2116, $4305, $420B) skipped
CODE_C00318:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2

; -- CODE_C0031A: $0500 VRAM DMA queue ($CB) --------------------------------
CODE_C0031A:
	move.b	(W+$CB).w, d0			; LDA $CB
	beq	CODE_C0035D
	; DMA0 dest=$18, param=$01 skipped
	moveq	#0, d1				; LDX #$00
CODE_C0032A:
	; $0500,x..$0507,x VRAM DMA ($2115-$2117, $4302-$4306, $420B) skipped
	move.b	d1, d0				; TXA
	addq.b	#8, d0				; CLC (from REP #$21) : ADC #$08
CODE_C00354:
	bcs	CODE_C00354			; BCS CODE_C00354 (overflow hang)
	move.b	d0, d1				; TAX (d1 high byte is 0)
	cmp.b	(W+$CB).w, d1			; CPX $CB
	bne	CODE_C0032A
	clr.b	(W+$CB).w			; STZ $CB

; -- CODE_C0035D: $0600 small VRAM DMA queue ($CC) --------------------------
CODE_C0035D:
	move.b	(W+$CC).w, d0			; LDA $CC
	beq	CODE_C003AB
	; DMA0 dest=$18, param=$01 skipped
	moveq	#0, d1				; LDX #$00
	lea	(W+$05FF).w, a0
CODE_C0036D:
	; $0600,x..$0603,x VRAM DMA ($2115-$2117, $4302-$4306, $420B) skipped
	addq.b	#4, d1				; INX x4 (wrap 8-bit)
	andi.w	#$00FF, d1
	move.b	d1, d0				; TXA
	add.b	(a0,d1.w), d0			; CLC : ADC $05FF,x
CODE_C003A1:
	bcs	CODE_C003A1			; BCS CODE_C003A1 (overflow hang)
	move.b	d0, d1				; TAX
	cmp.b	(W+$CC).w, d1			; CPX $CC
	bne	CODE_C0036D
	clr.b	(W+$00CC).w			; STZ $00CC

; -- CODE_C003AB: HDMA channel table ($0920) & HDMA buffer copy -------------
CODE_C003AB:
	moveq	#0, d1				; LDX #$00
	moveq	#0, d2				; LDY #$00
	clr.b	(W+$C7).w			; STZ $C7
	lea	(W+$0920).w, a0
CODE_C003B1:
	move.b	(a0,d1.w), d0			; LDA $0920,x
	beq	CODE_C003DC
	bmi	CODE_C003D9
	; HDMA[$01..$06] register writes ($4310-$4367) skipped
	move.b	#$80, d0
	move.b	d0, (a0,d1.w)			; STA $0920,x
CODE_C003D9:
	ori	#$11, ccr			; SEC (C=1, X=1 for roxr)
	bra	CODE_C003DD

CODE_C003DC:
	andi	#$EE, ccr			; CLC (C=0, X=0 for roxr)
CODE_C003DD:
	move.b	(W+$C7).w, d3			; ROR $C7
	roxr.b	#1, d3
	move.b	d3, (W+$C7).w
	addi.b	#$10, d2			; TYA : CLC : ADC #$10 : TAY
	addq.b	#7, d1				; TXA : CLC : ADC #$07 : TAX
	cmpi.b	#$2A, d1			; CPX #$2A : BCC
	blo	CODE_C003B1
	move.b	(W+$C7).w, d3			; LSR $C7
	lsr.b	#1, d3
	move.b	d3, (W+$C7).w
	move.b	d3, d0				; LDA $C7
	beq	CODE_C00403
	; REP #$30 : LDX #$098A : LDY #$094A : LDA #$003F : MVN $80,$80
	lea	(W+$098A).w, a1
	lea	(W+$094A).w, a2
	moveq	#$3F, d3
CODE_C003FE_mvn:
	move.b	(a1)+, (a2)+
	dbf	d3, CODE_C003FE_mvn
	move.w	#$FFFF, d0
	move.w	#$00CA, d1			; SEP #$30 -> low byte of $09CA
	move.w	#$008A, d2			; SEP #$30 -> low byte of $098A
CODE_C00403:
	jsr	CODE_C02BC8			; JSR CODE_C02BC8
	clr.b	(W+$CF).w			; STZ $CF
	clr.b	(W+$D0).w			; STZ $D0
	jmp	CODE_C0040A			; fallthrough to CODE_C0040A
