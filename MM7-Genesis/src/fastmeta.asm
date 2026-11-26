; ---------------------------------------------------------------------------
; GenMetaWalk: fast version of MM7's four sprite-map walkers (CODE_C03F36 no
; flip, CODE_C03FA4 X flip, CODE_C04018 Y flip, CODE_C0408C X+Y flip) with the
; per-piece OAM writer CODE_C04106 inlined. Same RAM results as the translated
; SNES code (checked by tools/syncdiff.py): OAM at $0700 + 4*$DC, high table
; bytes at $0900, $04-$07, $10/$11, $15, $19, $1A, $1B, $DC, and X/Y (d1/d2).
; In: d7 = mode (bit 0 X flip, bit 1 Y flip), d1 = X (from CODE_C03EE0).
; Map ($12:$11$10): count byte, then 4-byte pieces (dx, dy, tile, attr).
; ---------------------------------------------------------------------------
GenMetaWalk:
	movem.l	d3-d7/a2-a5, -(sp)
	move.w	d1, -(sp)			; 2(sp) after push below: final X reg
	moveq	#0, d0
	move.b	(W+$12).w, d0
	cmpi.b	#$C0, d0			; fast path: HiROM banks $C0-$FF
	blo.s	GenMetaWalk_ptrslow
	swap	d0
	move.w	(W+$10).w, d0
	ror.w	#8, d0
	movea.l	d0, a1
	adda.l	#SNESROM-$C00000, a1
	bra.s	GenMetaWalk_ptrok
GenMetaWalk_ptrslow:
	swap	d0
	move.w	(W+$10).w, d0
	ror.w	#8, d0
	jsr	GenSnesPtr
	movea.l	a0, a1
GenMetaWalk_ptrok:
	addq.w	#1, d0				; INC $10
	move.w	d0, -(sp)			; 0(sp) = base ($10+1), 2(sp) = final X reg
	moveq	#0, d6
	move.b	(a1)+, d6			; count ($19); 0 = 256
	movea.l	a1, a4				; a4 = piece array start (for $10/$11 delta)
	subq.w	#1, d6
	andi.w	#$FF, d6			; dbf counter
	LDW	(W+$00).w, d3			; base X
	LDW	(W+$02).w, d4			; base Y
	LDW	(W+$06).w, d2			; d2 = last computed Y ($06/$07)
	moveq	#0, d5
	move.b	(W+$15).w, d5			; high-table accumulator
	moveq	#0, d0
	move.b	(W+$DC).w, d0
	movea.w	d0, a3				; a3 = $DC
	lsl.w	#2, d0
	lea	(W+$0700).w, a2
	adda.w	d0, a2				; OAM write pointer
	lea	(W+$0900).w, a0			; high-table base (hoisted)

	tst.b	d7
	beq.s	GenMetaWalk_chk0
	cmpi.b	#1, d7
	beq	GenMetaWalk_chk1
	bra	GenMetaWalk_gen

GenMetaWalk_chk0:
	tst.b	(W+$16).w
	bne	GenMetaWalk_gen

	; ---- Mode 0: unflipped, $16 == 0 (most common) ----
	; O(1) off-screen X fast-reject: dx in [-128,+127], visible X in [-16,+254]
	move.w	d3, d0
	addi.w	#143, d0
	cmpi.w	#526, d0
	blo.s	GenMetaWalk_m0go
	move.w	d6, d0
	lsl.w	#2, d0
	adda.w	d0, a1				; jump to last piece
	move.b	(a1), d1
	ext.w	d1
	add.w	d3, d1				; last X (guaranteed clipped)
	addq.l	#4, a1
	clr.b	(W+$19).w
	bra	GenMetaWalk_done

GenMetaWalk_m0go:
	move.w	a3, d0
	lsr.w	#2, d0
	adda.w	d0, a0				; a0 = direct high-table write ptr
	movea.l	a0, a3				; a3 = start a0 (to detect if high table was written)
	move.b	(W+$18).w, d7			; d7.b = tile offset ($18)
GenMetaWalk_m0:
	move.b	(a1), d1			; dx
	ext.w	d1
	add.w	d3, d1
	move.w	d1, d0
	addi.w	#16, d0
	cmpi.w	#$010F, d0
	bhs.s	GenMetaWalk_m0n
	move.b	1(a1), d2			; dy
	ext.w	d2
	add.w	d4, d2
	move.w	d2, d0
	addi.w	#16, d0
	cmpi.w	#$00EF, d0
	bhs.s	GenMetaWalk_m0n
	; ---- OAM write (Mode 0) ----
	move.b	d1, (a2)+			; X low
	move.b	d2, (a2)+			; Y low
	move.b	2(a1), d0
	add.b	d7, d0				; tile + $18
	move.b	d0, (a2)+
	move.b	3(a1), d0
	movea.w	d0, a5				; save raw attr for bit 0 ($1A)
	andi.b	#$C0, d0
	or.b	(W+$17).w, d0
	move.b	d0, (a2)+
	move.w	d1, d0				; X bit 8 == bit 15 for [-16,+254]
	add.w	d0, d0
	roxr.b	#1, d5
	move.w	a5, d0
	lsr.b	#1, d0
	roxr.b	#1, d5
	cmpa.w	#W+$0900, a2			; OAM full ($DC == $80)?
	bhs.s	GenMetaWalk_m0full
	move.w	a2, d0
	andi.w	#$000F, d0			; 4-entry boundary?
	bne.s	GenMetaWalk_m0n
	move.b	d5, (a0)+
GenMetaWalk_m0n:
	addq.l	#4, a1
	dbf	d6, GenMetaWalk_m0
	clr.b	(W+$19).w
GenMetaWalk_m0exit:
	cmpa.l	a3, a0				; did we flush any high-table byte?
	beq.s	GenMetaWalk_m0x
	move.w	a0, d0
	subi.w	#W+$0901, d0			; final X reg = (a0 - (W+$0900)) - 1
	move.w	d0, 2(sp)
GenMetaWalk_m0x:
	move.w	a2, d0
	subi.w	#W+$0700, d0
	lsr.w	#2, d0
	movea.w	d0, a3				; restore a3 = $DC
	bra	GenMetaWalk_done
GenMetaWalk_m0full:
	cmpa.l	a3, a0
	beq.s	GenMetaWalk_m0fx
	move.w	a0, d0
	subi.w	#W+$0901, d0
	move.w	d0, 2(sp)
GenMetaWalk_m0fx:
	movea.w	#$80, a3
	bra	GenMetaWalk_full

	; ---- Mode 1: X-flip only, $16 == $40 (facing left) ----
GenMetaWalk_chk1:
	cmpi.b	#$40, (W+$16).w
	bne	GenMetaWalk_gen
	moveq	#0, d0
	move.b	(W+$1C).w, d0
	lsl.w	#8, d0
	sub.w	d0, d3				; d3 = base X - ($1C << 8)
	; O(1) off-screen X fast-reject: x = d3 + ~dx - $1B, ~dx in [-128,+127], $1B in [0,15]
	; visible X in [-16,+254] => d3 in [-143, +397] => (uint16)(d3 + 143) < 541
	move.w	d3, d0
	addi.w	#143, d0
	cmpi.w	#541, d0
	blo.s	GenMetaWalk_m1go
	move.w	d6, d0
	lsl.w	#2, d0
	adda.w	d0, a1
	moveq	#$1F, d0
	and.b	3(a1), d0
	lsr.w	#1, d0				; $1B
	move.b	(a1), d1
	not.b	d1
	ext.w	d1
	add.w	d3, d1
	sub.w	d0, d1				; last X (guaranteed clipped)
	addq.l	#4, a1
	clr.b	(W+$19).w
	bra	GenMetaWalk_done

GenMetaWalk_m1go:
	move.w	a3, d0
	lsr.w	#2, d0
	adda.w	d0, a0				; a0 = direct high-table write ptr
	movea.l	a0, a3				; a3 = start a0
	move.b	(W+$18).w, d7			; d7.b = tile offset ($18)
GenMetaWalk_m1:
	moveq	#0, d0
	move.b	3(a1), d0			; read raw attr ONCE
	movea.w	d0, a5
	andi.w	#$1F, d0
	lsr.w	#1, d0				; $1B
	move.b	(a1), d1
	not.b	d1
	ext.w	d1
	add.w	d3, d1
	sub.w	d0, d1				; X
	move.w	d1, d0
	addi.w	#16, d0
	cmpi.w	#$010F, d0
	bhs.s	GenMetaWalk_m1n
	move.b	1(a1), d2
	ext.w	d2
	add.w	d4, d2				; Y
	move.w	d2, d0
	addi.w	#16, d0
	cmpi.w	#$00EF, d0
	bhs.s	GenMetaWalk_m1n
	; ---- OAM write (Mode 1) ----
	move.b	d1, (a2)+			; X low
	move.b	d2, (a2)+			; Y low
	move.b	2(a1), d0
	add.b	d7, d0				; tile + $18
	move.b	d0, (a2)+
	move.w	a5, d0				; reuse saved raw attr (no 2nd 3(a1) read)
	andi.b	#$C0, d0
	eori.b	#$40, d0			; $16 == $40
	or.b	(W+$17).w, d0
	move.b	d0, (a2)+
	move.w	d1, d0
	add.w	d0, d0
	roxr.b	#1, d5
	move.w	a5, d0
	lsr.b	#1, d0
	roxr.b	#1, d5
	cmpa.w	#W+$0900, a2			; OAM full ($DC == $80)?
	bhs	GenMetaWalk_m0full
	move.w	a2, d0
	andi.w	#$000F, d0			; 4-entry boundary?
	bne.s	GenMetaWalk_m1n
	move.b	d5, (a0)+
GenMetaWalk_m1n:
	addq.l	#4, a1
	dbf	d6, GenMetaWalk_m1
	clr.b	(W+$19).w
	bra	GenMetaWalk_m0exit

	; ---- General path: Mode 2/3 (Y / XY flip) or non-standard $16 ----
GenMetaWalk_gen:
	moveq	#0, d0
	move.b	(W+$1C).w, d0
	lsl.w	#8, d0
	btst	#0, d7
	beq.s	GenMetaWalk_gny
	sub.w	d0, d3				; pre-subtract $1C<<8 from X
GenMetaWalk_gny:
	btst	#1, d7
	beq.s	GenMetaWalk_gp
	sub.w	d0, d4				; pre-subtract $1C<<8 from Y
GenMetaWalk_gp:
	moveq	#$1F, d0
	and.b	3(a1), d0
	lsr.w	#1, d0
	movea.w	d0, a5				; a5 = $1B
	move.b	(a1), d1
	btst	#0, d7
	beq.s	GenMetaWalk_gxn
	not.b	d1
	ext.w	d1
	add.w	d3, d1
	sub.w	a5, d1
	bra.s	GenMetaWalk_gxs
GenMetaWalk_gxn:
	ext.w	d1
	add.w	d3, d1
GenMetaWalk_gxs:
	move.w	d1, d0
	addi.w	#16, d0
	cmpi.w	#$010F, d0
	bhs.s	GenMetaWalk_gn
	move.b	1(a1), d2
	btst	#1, d7
	beq.s	GenMetaWalk_gyn
	not.b	d2
	ext.w	d2
	add.w	d4, d2
	sub.w	a5, d2
	bra.s	GenMetaWalk_gys
GenMetaWalk_gyn:
	ext.w	d2
	add.w	d4, d2
GenMetaWalk_gys:
	move.w	d2, d0
	addi.w	#16, d0
	cmpi.w	#$00EF, d0
	bhs.s	GenMetaWalk_gn
	; ---- OAM write (General) ----
	move.b	d1, (a2)+
	move.b	d2, (a2)+
	move.b	2(a1), d0
	add.b	(W+$18).w, d0
	move.b	d0, (a2)+
	move.b	3(a1), d0
	movea.w	d0, a5
	andi.b	#$C0, d0
	move.w	d2, -(sp)
	move.b	(W+$16).w, d2
	eor.b	d2, d0
	move.w	(sp)+, d2
	or.b	(W+$17).w, d0
	move.b	d0, (a2)+
	move.w	d1, d0
	add.w	d0, d0
	roxr.b	#1, d5
	move.w	a5, d0
	lsr.b	#1, d0
	roxr.b	#1, d5
	addq.w	#1, a3				; INC $DC
	move.w	a3, d0
	cmpi.w	#$80, d0
	bhs.s	GenMetaWalk_full
	andi.w	#3, d0
	bne.s	GenMetaWalk_gn
	move.w	a3, d0
	lsr.w	#2, d0
	subq.w	#1, d0
	move.w	d0, 2(sp)			; final X reg
	move.b	d5, (a0,d0.w)
GenMetaWalk_gn:
	addq.l	#4, a1
	dbf	d6, GenMetaWalk_gp
	clr.b	(W+$19).w
	bra.s	GenMetaWalk_done

GenMetaWalk_full:				; CODE_C0414B: OAM full (a1 at last piece)
	move.b	d5, (W+$091F).w
	addq.w	#1, d6				; $19 = pieces left including this one
	move.b	d6, (W+$19).w
	move.b	3(a1), d4			; last piece attr (drawn = 1)
	moveq	#1, d6				; drawn = 1
	moveq	#3, d7				; final Y reg = 3
	bsr.s	GenMetaWalk_save
	moveq	#$40, d0			; A = $40
	movem.l	(sp)+, d3-d7/a2-a5
	rts

GenMetaWalk_done:				; Normal exit (a1 = 4 past last piece)
	move.b	-1(a1), d4			; last piece attr
	; Derive (drawn, final Y reg) from last piece's (d1, d2)
	moveq	#0, d6				; drawn = 0
	moveq	#3, d7				; final Y reg = 3 if X clipped
	move.w	d1, d0
	addi.w	#16, d0
	cmpi.w	#$010F, d0
	bhs.s	GenMetaWalk_dsave
	moveq	#1, d7				; final Y reg = 1 if Y clipped
	move.w	d2, d0
	addi.w	#16, d0
	cmpi.w	#$00EF, d0
	bhs.s	GenMetaWalk_dsave
	moveq	#1, d6				; drawn = 1
	moveq	#3, d7				; final Y reg = 3
GenMetaWalk_dsave:
	bsr.s	GenMetaWalk_save
	movem.l	(sp)+, d3-d7/a2-a5
	rts

; In: d1 = last X, d2 = last Y, d4 = last raw attr, d5 = $15, d6 = drawn (0/1),
;     d7 = final Y reg, a1 = current ptr, a3 = $DC, a4 = start ptr.
; Stack at entry: 0(sp) = ret, 4(sp) = base($10+1).w, 6(sp) = final X reg.w
GenMetaWalk_save:
	move.b	d5, (W+$15).w
	move.w	a3, d0
	move.b	d0, (W+$DC).w
	; $10/$11 = base($10+1) + (a1 - a4)
	suba.l	a4, a1
	move.w	a1, d0
	add.w	4(sp), d0
	move.b	d0, (W+$10).w
	lsr.w	#8, d0
	move.b	d0, (W+$11).w
	; $04/$05 = last X ($05 >>= 1 if drawn)
	move.b	d1, (W+$04).w
	lsr.w	#8, d1
	tst.b	d6
	beq.s	GenMetaWalk_s5
	lsr.b	#1, d1
GenMetaWalk_s5:
	move.b	d1, (W+$05).w
	; $06/$07 = last Y
	move.b	d2, (W+$06).w
	lsr.w	#8, d2
	move.b	d2, (W+$07).w
	; $1B, $1A (0 if drawn)
	andi.w	#$1F, d4
	move.w	d4, d0
	lsr.b	#1, d0
	move.b	d0, (W+$1B).w
	andi.b	#1, d4
	tst.b	d6
	beq.s	GenMetaWalk_s1a
	moveq	#0, d4
GenMetaWalk_s1a:
	move.b	d4, (W+$1A).w
	move.l	d7, d2				; final Y reg (d7 was moveq #1/#3)
	moveq	#0, d1
	move.b	7(sp), d1			; final X reg (low byte of 6(sp).w)
	move.l	(sp)+, a0			; return address
	addq.l	#4, sp				; pop base($10+1).w + final X reg.w
	jmp	(a0)
