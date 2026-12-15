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
	movem.l	d3-d7/a2-a6, -(sp)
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

	if FUSE
	tst.b	(GEN_FBUILD).l
	bne.s	GenMetaWalk_fz
	clr.b	(GEN_OAMCLEAN).l		; OAM slots $18+ get real entries again
GenMetaWalk_fz:
	endif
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
	if FUSE
	tst.b	(GEN_FBUILD).l
	bne	GenMetaWalkF_m0
	endif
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
	if FUSE
	tst.b	(GEN_FBUILD).l
	bne	GenMetaWalkF_m1
	endif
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
	bhs	GenMetaWalk_gn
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
	if FUSE
	tst.b	(GEN_FBUILD).l
	beq.s	GenMetaWalk_gw
	bsr	GenFuseGen			; fused build: list entry instead of OAM
	moveq	#0, d0
	move.b	3(a1), d0
	movea.w	d0, a5
	bra.s	GenMetaWalk_gs
GenMetaWalk_gw:
	endif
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
GenMetaWalk_gs:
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
	movem.l	(sp)+, d3-d7/a2-a6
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
	movem.l	(sp)+, d3-d7/a2-a6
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

	if FUSE
; ---------------------------------------------------------------------------
; Fused builds (src/fuse.asm): modes 0 and 1 write Genesis entries to GEN_SPRLIST.
; Same SNES state as above: $15 gets the same two bits per drawn piece, $DC the
; drawn count, the returned X the last 4-entry boundary (no high table writes).
; Taken only when the call cannot reach slot $7F, cannot fill the list and does not
; contain slot GEN_FLICK (the ring start); otherwise the general path (one
; GenFuseOamEntry per piece) handles it.
; Registers in the loop: d1 X, d2 Y (high word: 16x16 count), d3 base X (high
; word: 160 + palette << 9), d4 base Y, d5 $15, d6 count, a0 GEN_OBJATTR +
; ($17 & $3E), a1 piece, a2 list, a3 GEN_SPRHIST, a4 GenFusePerm row, a5 band table.
; ---------------------------------------------------------------------------
GenMetaWalkF_m1:
	moveq	#$40, d7			; attr flip xor ($16)
	bra.s	GenMetaWalkF_go
GenMetaWalkF_m0:
	moveq	#0, d7
GenMetaWalkF_go:
	move.w	a3, d0				; last slot $DC + count - 1 >= $7F: OAM fills or
	add.w	d6, d0				; slot $7F is used (CODE_C03DF4 hides it after)
	cmpi.w	#$7F, d0
	bhs.s	GenMetaWalkF_slow
	tst.b	(GEN_FMPEND).l			; flicker start slot not reached yet
	bne.s	GenMetaWalkF_mk
GenMetaWalkF_mr:	movea.l	(GEN_FPTR).l, a2
	move.w	d6, d0
	addq.w	#1, d0
	lsl.w	#3, d0
	lea	(a2,d0.w), a6
	cmpa.l	#GEN_SPRLIST+FUSE_CAP*8, a6
	bls.s	GenMetaWalkF_ok
	bra.s	GenMetaWalkF_slow
GenMetaWalkF_mk:				; d0 = last slot this call can write
	movem.l	d1, -(sp)
	moveq	#0, d1
	move.b	(GEN_FLICK).l, d1
	cmp.w	a3, d1
	bls.s	GenMetaWalkF_mt			; slot GEN_FLICK <= $DC: the ring starts here
	cmp.w	d0, d1
	movem.l	(sp)+, d1			; (keeps the flags)
	bls.s	GenMetaWalkF_slow		; inside this call: per piece (GenFuseOamEntry)
	bra.s	GenMetaWalkF_mr
GenMetaWalkF_mt:	movem.l	(sp)+, d1
	move.l	(GEN_FPTR).l, (GEN_FMARK).l
	sf	(GEN_FMPEND).l
	bra.s	GenMetaWalkF_mr
GenMetaWalkF_slow:
	tst.b	d7				; mode 1: undo the $1C << 8 pre-subtract
	beq.s	GenMetaWalkF_s0
	moveq	#0, d0
	move.b	(W+$1C).w, d0
	lsl.w	#8, d0
	add.w	d0, d3
	moveq	#1, d7
GenMetaWalkF_s0:
	bra	GenMetaWalk_gen
GenMetaWalkF_ok:
	move.l	a4, -(sp)			; piece start (for $10/$11)
	move.l	a3, -(sp)			; $DC at entry
	move.l	a2, -(sp)			; list at entry
	clr.w	(GEN_FCORR).l
	moveq	#0, d0
	move.b	(W+$17).w, d0
	andi.w	#$3F, d0			; ($16 | $17) & $3F ($16 is 0 or $40)
	lea	GenFusePerm, a4
	btst	#0, d0
	beq.s	GenMetaWalkF_n0
	lea	1024(a4), a4			; tile bit 8 set
GenMetaWalkF_n0:
	moveq	#0, d6
	move.b	(W+$18).w, d6
	add.w	d6, d6
	adda.w	d6, a4				; index = tile, entry = tile + $18
	move.w	d0, d6
	andi.w	#$3E, d6
	lea	(GEN_OBJATTR).l, a0
	adda.w	d6, a0
	andi.w	#$0E, d0
	lsl.w	#8, d0
	addi.w	#128+32-16, d0
	swap	d3
	move.w	d0, d3				; high word: x add (with palette), for X + 16
	swap	d3
	addi.w	#16, d3				; loop works on X + 16, Y + 16
	addi.w	#16, d4
	andi.l	#$FFFF, d2
	addi.w	#16, d2
	lea	(GEN_SPRHIST).l, a3
	lea	GenSprBandTab, a5
	moveq	#0, d6
	move.b	-1(a1), d6			; count byte: 0 = 256 (d6 was reused above)
	subq.w	#1, d6
	andi.w	#$FF, d6
	sf	(RC_NOSP).l
	jmp	GenMetaWalkF_rc			; reuse cache (rcache.asm): a hit continues at GenMetaWalkF_end
GenMetaWalkF_rcx:
	tst.b	d7
	bne	GenMetaWalkF_l1
GenMetaWalkF_l0:
	moveq	#0, d7
	move.b	3(a1), d7			; raw attr (size bit, flips, $1B)
	move.b	(a1), d1			; dx
	ext.w	d1
	add.w	d3, d1				; X + 16
	cmpi.w	#$010F, d1
	bhs.s	GenMetaWalkF_n0p
	move.b	1(a1), d2
	ext.w	d2
	add.w	d4, d2				; Y + 16
	cmpi.w	#$00EF, d2
	bhs.s	GenMetaWalkF_n0p
	move.w	d2, d0
	lsl.w	#4, d0
	lea	(a5,d0.w), a6			; band row of Y + 16
	move.w	d1, d0				; $15: X bit 8, then size bit
	subi.w	#16, d0
	add.w	d0, d0
	roxr.b	#1, d5
	lsr.b	#1, d7
	roxr.b	#1, d5				; N = size bit
	bmi	GenMetaWalkF_b0
	tst.w	d1				; X = -16: GenSprites drops it
	beq	GenMetaWalkF_z0
	moveq	#0, d0
	move.b	2(a1), d0
	add.w	d0, d0
	move.w	(a4,d0.w), d0			; Genesis tile (bit 9: split flag)
	andi.w	#$FDFF, d0			; 8x8: no split
	andi.w	#$60, d7
	add.w	d7, d7				; raw & $C0
	or.w	(a0,d7.w), d0
	move.l	6(a6), (a2)+			; Genesis y, size | y1+64
	move.w	d0, (a2)+
	move.l	d3, d7
	swap	d7
	add.w	d1, d7
	move.w	d7, (a2)+			; X + 160 + palette << 9
	move.w	(a6), d7
	addq.w	#1, (a3,d7.w)			; start band
	move.w	2(a6), d7
	addq.w	#1, 64(a3,d7.w)			; end band
GenMetaWalkF_n0p:
	addq.l	#4, a1
	dbf	d6, GenMetaWalkF_l0
	bra	GenMetaWalkF_end
GenMetaWalkF_z0:
	addq.w	#1, (GEN_FCORR).l		; drawn, no entry
	bra	GenMetaWalkF_n0p
GenMetaWalkF_b0:
	tst.w	d1
	beq	GenMetaWalkF_z0
	moveq	#0, d0
	move.b	2(a1), d0
	add.w	d0, d0
	move.w	(a4,d0.w), d0
	andi.w	#$60, d7
	add.w	d7, d7
	or.w	(a0,d7.w), d0
	bclr	#9, d0
	bne.s	GenMetaWalkF_q0
	move.l	10(a6), (a2)+			; Genesis y, 16x16 size | y1+64
	move.w	d0, (a2)+
	move.l	d3, d7
	swap	d7
	add.w	d1, d7
	move.w	d7, (a2)+
	move.w	(a6), d7
	addq.w	#1, (a3,d7.w)
	move.w	4(a6), d7
	addq.w	#1, 64(a3,d7.w)
	addi.l	#$10000, d2			; 16x16 count (area tally)
	addq.l	#4, a1
	dbf	d6, GenMetaWalkF_l0
	bra	GenMetaWalkF_end
GenMetaWalkF_q0:	bsr	GenMetaWalkF_sp
	bra	GenMetaWalkF_n0p

GenMetaWalkF_l1:
	moveq	#0, d7
	move.b	3(a1), d7			; raw attr (size bit, flips, $1B)
	moveq	#$1E, d0
	and.b	d7, d0
	lsr.w	#1, d0				; $1B
	move.b	(a1), d1
	not.b	d1
	ext.w	d1
	add.w	d3, d1
	sub.w	d0, d1				; X + 16
	cmpi.w	#$010F, d1
	bhs.s	GenMetaWalkF_n1p
	move.b	1(a1), d2
	ext.w	d2
	add.w	d4, d2				; Y + 16
	cmpi.w	#$00EF, d2
	bhs.s	GenMetaWalkF_n1p
	move.w	d2, d0
	lsl.w	#4, d0
	lea	(a5,d0.w), a6			; band row of Y + 16
	move.w	d1, d0				; $15: X bit 8, then size bit
	subi.w	#16, d0
	add.w	d0, d0
	roxr.b	#1, d5
	lsr.b	#1, d7
	roxr.b	#1, d5				; N = size bit
	bmi	GenMetaWalkF_b1
	tst.w	d1				; X = -16: GenSprites drops it
	beq	GenMetaWalkF_z1
	moveq	#0, d0
	move.b	2(a1), d0
	add.w	d0, d0
	move.w	(a4,d0.w), d0			; Genesis tile (bit 9: split flag)
	andi.w	#$FDFF, d0			; 8x8: no split
	andi.w	#$60, d7
	add.w	d7, d7				; raw & $C0
	eori.w	#$40, d7			; EOR $16
	or.w	(a0,d7.w), d0
	move.l	6(a6), (a2)+			; Genesis y, size | y1+64
	move.w	d0, (a2)+
	move.l	d3, d7
	swap	d7
	add.w	d1, d7
	move.w	d7, (a2)+			; X + 160 + palette << 9
	move.w	(a6), d7
	addq.w	#1, (a3,d7.w)			; start band
	move.w	2(a6), d7
	addq.w	#1, 64(a3,d7.w)			; end band
GenMetaWalkF_n1p:
	addq.l	#4, a1
	dbf	d6, GenMetaWalkF_l1
	bra	GenMetaWalkF_end
GenMetaWalkF_z1:
	addq.w	#1, (GEN_FCORR).l		; drawn, no entry
	bra	GenMetaWalkF_n1p
GenMetaWalkF_b1:
	tst.w	d1
	beq	GenMetaWalkF_z1
	moveq	#0, d0
	move.b	2(a1), d0
	add.w	d0, d0
	move.w	(a4,d0.w), d0
	andi.w	#$60, d7
	add.w	d7, d7
	eori.w	#$40, d7
	or.w	(a0,d7.w), d0
	bclr	#9, d0
	bne.s	GenMetaWalkF_q1
	move.l	10(a6), (a2)+			; Genesis y, 16x16 size | y1+64
	move.w	d0, (a2)+
	move.l	d3, d7
	swap	d7
	add.w	d1, d7
	move.w	d7, (a2)+
	move.w	(a6), d7
	addq.w	#1, (a3,d7.w)
	move.w	4(a6), d7
	addq.w	#1, 64(a3,d7.w)
	addi.l	#$10000, d2			; 16x16 count (area tally)
	addq.l	#4, a1
	dbf	d6, GenMetaWalkF_l1
	bra	GenMetaWalkF_end
GenMetaWalkF_q1:	bsr	GenMetaWalkF_sp
	bra	GenMetaWalkF_n1p

; Split 16x16 piece (odd row / column 15): four 8x8 entries (rare).
; d0 = Genesis tile | attr, d1 = X + 16, Y + 16 in d2.
GenMetaWalkF_sp:
	st	(RC_NOSP).l			; split or dropped piece: this call is not cached
	move.w	d6, d7
	lsl.w	#3, d7
	lea	32(a2,d7.w), a6			; room for these 4 and 1 per piece left?
	cmpa.l	#GEN_SPRLIST+FUSE_CAP*8, a6
	bls.s	GenMetaWalkF_sp2
	st	(GEN_FDROP).l
	addq.w	#1, (GEN_FCORR).l		; drawn, no entry
	rts
GenMetaWalkF_sp2:
	move.l	a1, -(sp)			; piece pointer (GenSpritesSplit advances a1)
	movem.l	d0-d7/a0/a3/a5, -(sp)
	move.w	d0, d7
	andi.w	#$F800, d7
	movea.w	d7, a5				; attr bits
	andi.w	#$1FF, d0
	add.w	d0, d0
	lea	GenFuseInv, a3
	move.w	(a3,d0.w), d0			; SNES tile
	lea	GenObjPermTab, a3
	move.l	d3, d7
	swap	d7
	subi.w	#128+32, d7
	add.w	d1, d7
	move.w	d7, d2				; X + palette << 9
	move.w	2*4+2(sp), d3
	subi.w	#16, d3				; signed Y
	movea.l	a2, a1
	bsr	GenSpritesSplit
	movea.l	a1, a2
	movem.l	(sp)+, d0-d7/a0/a3/a5
	movea.l	(sp)+, a1
	subq.w	#3, (GEN_FCORR).l		; one piece, four entries
	rts

GenMetaWalkF_end:
	jsr	GenFMerge			; side-by-side 16x16 pairs -> 32x16 (recorded too)
	tst.b	(RC_TRY).l
	beq.s	GenMetaWalkF_en
	jsr	GenRcStore
GenMetaWalkF_en:
	subi.w	#16, d1				; back to X, Y
	subi.w	#16, d2
	move.l	a2, (GEN_FPTR).l
	move.l	a2, d0				; area tally: entries + 3 * 16x16
	sub.l	(sp), d0
	lsr.w	#3, d0
	add.w	(GEN_FMERGE).l, d0		; entries before merging
	move.l	d2, d7
	swap	d7
	add.w	d7, d0
	add.w	d7, d7
	add.w	d7, d0
	move.l	d3, d7
	swap	d7
	subi.w	#128+32-16, d7
	lsr.w	#8, d7				; palette * 2
	lea	(GEN_OBJAREA).l, a6
	add.w	d0, (a6,d7.w)
	move.l	a2, d0				; drawn = entries + GEN_FCORR
	sub.l	(sp)+, d0
	lsr.w	#3, d0
	add.w	(GEN_FMERGE).l, d0		; entries before merging
	add.w	(GEN_FCORR).l, d0
	move.l	(sp)+, d7			; $DC at entry
	movea.w	d7, a3
	adda.w	d0, a3				; $DC at exit
	move.w	a3, d0
	lsr.w	#2, d0
	lsr.w	#2, d7
	cmp.w	d7, d0				; crossed a 4-entry boundary: X = last one
	bls.s	GenMetaWalkF_nx
	subq.w	#1, d0
	move.w	d0, 4+2(sp)			; final X reg (above the saved piece start)
GenMetaWalkF_nx:
	movea.l	(sp)+, a4
	clr.b	(W+$19).w
	bra	GenMetaWalk_done

	endif
