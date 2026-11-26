; ---------------------------------------------------------------------------
; Runtime helpers for translated code (see docs/TRANSLATION_GUIDE.md)
; ---------------------------------------------------------------------------

; GenCodePtr: d0.l = SNES code address (24-bit, bank $C0-$FF or $80-$BF form)
; -> a0 = 68k routine. Binary search of GenCodeMap. Unknown -> trap.
; Preserves everything except a0 and the flags.
GenCodePtr:
	movem.l	d1-d4/a1, -(sp)
	move.l	d0, d4
	andi.l	#$00FFFFFF, d4
	cmpi.l	#$00C00000, d4			; normalise $80-$BF banks to $C0-$FF
	bhs.s	GenCodePtr_norm
	addi.l	#$00400000, d4
GenCodePtr_norm:
	lea	GenCodeMap, a1
	moveq	#0, d1				; lo
	move.l	#(GenCodeMapEnd-GenCodeMap)/8, d2	; hi (exclusive)
GenCodePtr_loop:
	cmp.l	d2, d1
	bhs.s	GenCodePtr_miss
	move.l	d1, d3
	add.l	d2, d3
	lsr.l	#1, d3
	move.l	d3, d0
	lsl.l	#3, d0
	cmp.l	(a1,d0.l), d4
	beq.s	GenCodePtr_hit
	blo.s	GenCodePtr_lower
	addq.l	#1, d3
	move.l	d3, d1
	bra.s	GenCodePtr_loop
GenCodePtr_lower:
	move.l	d3, d2
	bra.s	GenCodePtr_loop
GenCodePtr_hit:
	movea.l	4(a1,d0.l), a0
	move.l	d4, d0
	movem.l	(sp)+, d1-d4/a1
	rts
GenCodePtr_miss:
	move.l	d4, (TRAP_ADDR).l
	ori.l	#$80000000, (TRAP_ADDR).l	; bit 31: unknown code pointer
	jmp	Trap

; GenSnesPtr: d0.l = SNES address (bank:addr, 24-bit) -> a0 = Genesis address
; of that byte. Preserves d0.
GenSnesPtr:
	cmpi.l	#$00C00000, d0			; fast path: ROM banks $C0-$FF
	blo.s	GenSnesPtr_full
	movea.l	d0, a0
	adda.l	#SNESROM-$C00000, a0
	rts
GenSnesPtr_full:
	cmpi.l	#$007E0000, d0			; banks $00-$7D
	blo.s	GenSnesPtr_lo
	cmpi.l	#$007F0000, d0			; bank $7E: rotated WRAM ($FF0000-$FFFFFF)
	blo.s	GenSnesPtr_7e
	cmpi.l	#$00800000, d0			; bank $7F: SRAM ($200000-$20FFFF)
	blo.s	GenSnesPtr_7f
	; banks $80-$BF: low RAM below $2000, HiROM from $8000
	cmpi.w	#$2000, d0
	blo.s	GenSnesPtr_7e
	movea.l	d0, a0
	adda.l	#SNESROM-$800000, a0
	rts
GenSnesPtr_lo:
	cmpi.w	#$2000, d0
	blo.s	GenSnesPtr_7e
	movea.l	d0, a0
	adda.l	#SNESROM, a0
	rts
GenSnesPtr_7e:
	movea.w	d0, a0				; 24-bit bus: (sext(d0.w) - $8000) & $FFFFFF = $FF0000 + ((d0+$8000)&$FFFF)
	lea	-$8000(a0), a0
	rts
GenSnesPtr_7f:
	movea.l	d0, a0
	adda.l	#SRAM7F-$7F0000, a0
	rts

; --- SNES multiply/divide unit ($4202-$4206 -> $4214/$4216) -----------------
; Translated code calls these where the SNES writes the trigger register.
; HwMul: d0.b written to $4203 (WRMPYB). Product of HW_4202 * d0.b -> HW_4216.
HwMul:
	movem.l	d1-d2, -(sp)
	moveq	#0, d1
	move.b	(HW_4202).l, d1
	moveq	#0, d2
	move.b	d0, d2
	mulu.w	d2, d1
	move.w	d1, (HW_4216).l
	movem.l	(sp)+, d1-d2
	rts
; HwDiv: d0.b written to $4206 (WRDIVB). HW_4204 / d0.b -> quotient HW_4214,
; remainder HW_4216. Division by 0 gives $FFFF quotient, dividend remainder.
HwDiv:
	movem.l	d1-d2, -(sp)
	moveq	#0, d1
	move.w	(HW_4204).l, d1
	moveq	#0, d2
	move.b	d0, d2
	bne.s	HwDiv_ok
	move.w	#$FFFF, (HW_4214).l
	move.w	d1, (HW_4216).l
	bra.s	HwDiv_done
HwDiv_ok:
	divu.w	d2, d1
	move.w	d1, (HW_4214).l
	swap	d1
	move.w	d1, (HW_4216).l
HwDiv_done:
	movem.l	(sp)+, d1-d2
	rts
; Hw211B: d0.b written to $211B (M7A; written twice: low, then high)
Hw211B:
	tst.b	(HW_211B_LATCH).l
	bne.s	Hw211B_hi
	move.b	d0, (HW_211B+1).l
	st.b	(HW_211B_LATCH).l
	rts
Hw211B_hi:
	move.b	d0, (HW_211B).l
	clr.b	(HW_211B_LATCH).l
	rts
; Hw211C: d0.b written to $211C (M7B). Signed M7A * signed M7B -> HW_2134 (24-bit)
Hw211C:
	movem.l	d1-d2, -(sp)
	move.w	(HW_211B).l, d1
	ext.l	d1
	move.b	d0, d2
	ext.w	d2
	muls.w	d2, d1
	move.l	d1, (HW_2134).l
	movem.l	(sp)+, d1-d2
	rts
