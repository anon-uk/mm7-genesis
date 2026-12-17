; ---------------------------------------------------------------------------
; Fused sprite path (2026-12-13, Phase 1 of the speed work).
; CODE_C03D7B rebuilds the SNES OAM every game frame: HUD slots 0-$17 through
; the HUD writers, then the objects from slot $18 through GenMetaWalk (and
; CODE_C04106). In a fused build the object pass writes finished Genesis sprite
; entries straight into GEN_SPRLIST instead of OAM; GenSprites then only decodes
; the 24 HUD slots and appends them. Game state (the walker's RAM: $04-$07,
; $10/$11, $15, $19-$1B, $DC and its returned X/Y) is unchanged; SNES OAM is only
; rendering input (tools/oamcheck.py) and is in syncdiff's ignore list.
; List layout: [object entries | HUD entries]. The partition reads it as a ring
; (GEN_FRING) that starts at the entry of OAM slot GEN_FLICK (GEN_FMARK), so the
; order, the overflow flicker and the 112-entry cap are those of the SNES-order
; decode. The list is kept until the next build: a tick without a build reuses it
; (re-tallying the area), as the SNES order re-decoded the unchanged OAM.
; GenObjDyn reads the previous tick's area (GEN_OBJAREAP), as it ran before the
; decode. Slot $7F is never drawn (CODE_C03DF4 hides it after every build).
; Each entry carries its SNES OBJ palette in x bits 9-11 (the VDP ignores them)
; for GenTilePass, GenObjSharedL1 and GenFuseRemap.
; ---------------------------------------------------------------------------
FUSE		equ	1			; 0 = old path (walker writes OAM)
FUSE_CAP	equ	SPRLIST_MAX-16		; object-pass entries (the SNES-order decode stopped at 112 too)
GEN_FRING	equ	GENRAM+$11D2		; word: ring start index for the partition
GEN_FCOUNT	equ	GENRAM+$11D4		; word: entries in GEN_SPRLIST (GenObjSharedL1)
GEN_FSCR	equ	GENRAM+$11D6		; 4 bytes: CODE_C04106's OAM bytes in a fused build

; CODE_C03D7B, when $DC becomes $18: start the list. Keeps all registers.
GenFuseBegin:
	if FUSE
	movem.l	d0-d7/a0, -(sp)
	move.l	#GEN_SPRLIST, (GEN_FPTR).l
	st	(GEN_FBUILD).l
	clr.b	(GEN_FDROP).l
	sf	(GEN_FMPEND).l			; flicker start in the object slots:
	cmpi.b	#$18, (GEN_FLICK).l		; mark the list where slot GEN_FLICK lands
	blo.s	GenFuseBegin_m
	st	(GEN_FMPEND).l
GenFuseBegin_m:	moveq	#0, d0
	moveq	#0, d1
	moveq	#0, d2
	moveq	#0, d3
	moveq	#0, d4
	moveq	#0, d5
	moveq	#0, d6
	moveq	#0, d7
	lea	(GEN_SPRHIST+128).l, a0		; band histogram (64 words)
	movem.l	d0-d7, -(a0)
	movem.l	d0-d7, -(a0)
	movem.l	d0-d7, -(a0)
	movem.l	d0-d7, -(a0)
	bsr	GenFuseArea			; last tick's tally -> GEN_OBJAREAP
	lea	(GEN_OBJAREA+16).l, a0		; area tally (8 words)
	movem.l	d0-d3, -(a0)
	move.l	(GEN_LINEMAP+16).l, (GEN_FLMAP).l
	move.l	(GEN_LINEMAP+20).l, (GEN_FLMAP+4).l
	jsr	GenRcBegin			; reuse cache: last build's records -> lookup
	movem.l	(sp)+, d0-d7/a0
	endif
	rts

; GEN_OBJAREAP = the area the previous tick's pass tallied (0 if the OBJ layer was
; off: the SNES-order GenSprites skipped its tally then). GenObjDyn reads it, as it
; ran before the OAM decode in the SNES order. Keeps all registers.
GenFuseArea:
	move.l	a0, -(sp)
	lea	(GEN_OBJAREAP).l, a0
	tst.b	(GEN_FTMOFF).l
	bne.s	GenFuseArea_z
	move.l	(GEN_OBJAREA).l, (a0)+
	move.l	(GEN_OBJAREA+4).l, (a0)+
	move.l	(GEN_OBJAREA+8).l, (a0)+
	move.l	(GEN_OBJAREA+12).l, (a0)+
	movea.l	(sp)+, a0
	rts
GenFuseArea_z:	clr.l	(a0)+
	clr.l	(a0)+
	clr.l	(a0)+
	clr.l	(a0)+
	movea.l	(sp)+, a0
	rts

; Tick without a build: GEN_OBJAREA = tally of the kept list (the SNES-order
; GenSprites decoded the unchanged OAM again). d7 = entries. Keeps all registers.
GenFuseRetally:
	movem.l	d0-d1/d7/a0-a1, -(sp)
	lea	(GEN_OBJAREA).l, a1
	clr.l	(a1)
	clr.l	4(a1)
	clr.l	8(a1)
	clr.l	12(a1)
	lea	(GEN_SPRLIST).l, a0
	subq.w	#1, d7
	bmi.s	GenFuseRetally_x
GenFuseRetally_l:
	moveq	#$0E, d0
	and.b	6(a0), d0			; palette * 2 (x bits 9-11)
	moveq	#1, d1
	tst.b	2(a0)				; 16x16: 4 cells
	beq.s	GenFuseRetally_s
	moveq	#4, d1
	btst	#3, 2(a0)			; 32x16 (GenSprMerge): 8 cells
	beq.s	GenFuseRetally_s
	moveq	#8, d1
GenFuseRetally_s:
	add.w	d1, (a1,d0.w)
	addq.l	#8, a0
	dbf	d7, GenFuseRetally_l
GenFuseRetally_x:
	movem.l	(sp)+, d0-d1/d7/a0-a1
	rts

; One sprite in SNES OAM form -> GEN_SPRLIST at GEN_FPTR, with GenSprites'
; rules (hidden y band, x <= -16 dropped, 16x16 split at odd rows / column 15).
; In: d0.b = x low, d1.b = y, d2.w = tile (9 bits), d3.b = attr (vhoopppN),
; d4.b = bit 0 x bit 8, bit 1 big. Keeps all registers.
GenFuseOamEntry:
	movem.l	d0-d7/a0-a6, -(sp)
	movea.l	(GEN_FPTR).l, a1
	tst.b	(GEN_FMPEND).l			; first entry at or after slot GEN_FLICK:
	beq.s	GenFuseOamEntry_m		; the ring starts here
	move.b	(GEN_FSLOT+1).l, d5		; OAM slot of this entry ($DC)
	cmp.b	(GEN_FLICK).l, d5
	blo.s	GenFuseOamEntry_m
	move.l	a1, (GEN_FMARK).l
	sf	(GEN_FMPEND).l
GenFuseOamEntry_m:
	cmpi.b	#$7F, (GEN_FSLOT+1).l		; slot $7F: CODE_C03DF4 hides it (Y = $E0);
	bhs	GenFuseOamEntry_x		; $80+: the SNES writes the high table
	lea	(GEN_SPRHIST).l, a5
	lea	GenSprBandTab, a6
	moveq	#0, d5
	move.b	d1, d5
	addi.b	#16, d5				; 240..255 = hidden band
	cmpi.b	#240, d5
	bhs	GenFuseOamEntry_x
	moveq	#0, d6
	move.b	d0, d6
	btst	#0, d4
	beq.s	GenFuseOamEntry_xok
	subi.w	#256, d6
	cmpi.w	#-16, d6
	ble	GenFuseOamEntry_x
GenFuseOamEntry_xok:
	cmpa.l	#GEN_SPRLIST+FUSE_CAP*8, a1
	blo.s	GenFuseOamEntry_room
	st	(GEN_FDROP).l
	bra	GenFuseOamEntry_x
GenFuseOamEntry_room:
	moveq	#0, d1
	move.b	d3, d1
	andi.w	#$FE, d1
	lea	(GEN_OBJATTR).l, a4
	move.w	(a4,d1.w), d7			; Genesis attr bits
	andi.w	#$0E, d1			; palette * 2
	move.w	d1, d3
	lsl.w	#8, d3
	add.w	d3, d6				; x + palette << 9
	lea	GenObjPermTab, a3
	move.w	d5, d0
	lsl.w	#4, d0
	lea	(a6,d0.w), a0			; band row
	btst	#1, d4
	bne.s	GenFuseOamEntry_big
	addq.w	#1, -48(a5,d1.w)		; GEN_OBJAREA
	move.w	d2, d0
	andi.w	#$1FF, d0
	add.w	d0, d0
	move.w	(a3,d0.w), d0
	or.w	d7, d0
	move.l	6(a0), (a1)+			; Genesis y, size | y1+64
	move.w	d0, (a1)+
	addi.w	#128+32, d6
	move.w	d6, (a1)+
	move.w	(a0), d0
	addq.w	#1, (a5,d0.w)
	move.w	2(a0), d0
	addq.w	#1, 64(a5,d0.w)
	bra.s	GenFuseOamEntry_w
GenFuseOamEntry_big:
	addq.w	#4, -48(a5,d1.w)
	btst	#4, d2				; odd row -> split
	bne.s	GenFuseOamEntry_sp
	moveq	#$0F, d0
	and.w	d2, d0
	cmpi.w	#$0F, d0			; column 15 -> split
	beq.s	GenFuseOamEntry_sp
	move.w	d2, d0
	andi.w	#$1FF, d0
	add.w	d0, d0
	move.w	(a3,d0.w), d0
	or.w	d7, d0
	move.l	10(a0), (a1)+			; Genesis y, 16x16 size | y1+64
	move.w	d0, (a1)+
	addi.w	#128+32, d6
	move.w	d6, (a1)+
	move.w	(a0), d0
	addq.w	#1, (a5,d0.w)
	move.w	4(a0), d0
	addq.w	#1, 64(a5,d0.w)
	bra.s	GenFuseOamEntry_w
GenFuseOamEntry_sp:
	cmpa.l	#GEN_SPRLIST+(FUSE_CAP-3)*8, a1
	blo.s	GenFuseOamEntry_sp2
	st	(GEN_FDROP).l
	bra.s	GenFuseOamEntry_x
GenFuseOamEntry_sp2:
	move.w	d2, d0				; SNES tile
	move.w	d6, d2				; x + palette << 9
	move.w	d5, d3
	subi.w	#16, d3				; signed screen y
	movea.w	d7, a5				; attr bits
	bsr	GenSpritesSplit
GenFuseOamEntry_w:
	move.l	a1, (GEN_FPTR).l
GenFuseOamEntry_x:
	movem.l	(sp)+, d0-d7/a0-a6
	rts

; GenMetaWalk general path in a fused build: piece a1, X d1.w, Y d2.w. Keeps all registers.
GenFuseGen:
	movem.l	d0-d4, -(sp)
	moveq	#0, d4
	btst	#8, d1				; X bit 8
	beq.s	GenFuseGen_x
	moveq	#1, d4
GenFuseGen_x:	move.b	3(a1), d3
	btst	#0, d3				; size bit
	beq.s	GenFuseGen_s
	addq.b	#2, d4
GenFuseGen_s:	andi.b	#$C0, d3
	move.b	(W+$16).w, d0
	eor.b	d0, d3
	or.b	(W+$17).w, d3			; OAM attr byte
	move.b	2(a1), d0
	add.b	(W+$18).w, d0
	moveq	#0, d2
	move.b	d0, d2
	btst	#0, d3
	beq.s	GenFuseGen_t
	ori.w	#$100, d2
GenFuseGen_t:	move.b	d1, d0
	move.w	2*4+2(sp), d1			; Y (saved d2.w)
	move.w	a3, (GEN_FSLOT).l		; the walker keeps $DC in a3
	bsr	GenFuseOamEntry
	movem.l	(sp)+, d0-d4
	rts

; CODE_C04106 in a fused build: $04/$05 = X, $06 = Y, d0.b = attr byte, a0 = piece.
; Keeps all registers.
GenFuse04106:
	movem.l	d0-d4, -(sp)
	move.b	d0, d3
	moveq	#0, d4
	btst	#0, (W+$05).w
	beq.s	GenFuse04106_x
	moveq	#1, d4
GenFuse04106_x:	btst	#0, (W+$1A).w
	beq.s	GenFuse04106_s
	addq.b	#2, d4
GenFuse04106_s:	move.b	2(a0), d0
	add.b	(W+$18).w, d0
	moveq	#0, d2
	move.b	d0, d2
	btst	#0, d3
	beq.s	GenFuse04106_t
	ori.w	#$100, d2
GenFuse04106_t:	move.b	(W+$04).w, d0
	move.b	(W+$06).w, d1
	move.b	(W+$DC).w, (GEN_FSLOT+1).l
	bsr	GenFuseOamEntry
	movem.l	(sp)+, d0-d4
	rts

; After GenObjDyn: if the OBJ palette -> line map changed since the list was
; started, rewrite the line bits of every entry (palette in x bits 9-11).
; d7 = entries. Keeps all registers.
GenFuseRemap:
	movem.l	d0-d2/d7/a0-a1, -(sp)
	move.l	(GEN_LINEMAP+16).l, d0
	cmp.l	(GEN_FLMAP).l, d0
	bne.s	GenFuseRemap_go
	move.l	(GEN_LINEMAP+20).l, d0
	cmp.l	(GEN_FLMAP+4).l, d0
	beq.s	GenFuseRemap_x
GenFuseRemap_go:
	lea	(GEN_SPRLIST).l, a0
	lea	(GEN_LINEMAP+16).l, a1
	subq.w	#1, d7
	bmi.s	GenFuseRemap_x
GenFuseRemap_l:	move.w	6(a0), d0
	lsr.w	#8, d0
	lsr.w	#1, d0
	andi.w	#7, d0				; SNES palette
	moveq	#3, d1
	and.b	(a1,d0.w), d1
	ror.w	#3, d1				; line -> bits 13-14
	move.w	4(a0), d2
	andi.w	#$9FFF, d2
	or.w	d1, d2
	move.w	d2, 4(a0)
	addq.l	#8, a0
	dbf	d7, GenFuseRemap_l
GenFuseRemap_x:	movem.l	(sp)+, d0-d2/d7/a0-a1
	rts

	include	"fusetabs.asm"

; Sprite frameskip (owner's choice, 2026-12-17). End of a game tick: GenSprites
; converts the SNES OAM / fused list into the Genesis sprite table. When the beam
; is already past SPRSKIP_LINE, that work would push the tick past its frame
; (the next tick then starts a frame late), so the conversion is skipped and the
; last table stays on screen; never two ticks in a row. Render only: game state
; is not touched (the list built this tick is still converted next tick if
; that tick builds none).
GenSprTick:
	bclr	#7, (GEN_FLAGS).l		; skipped last tick: run now
	bne.s	GenSprTick_run
	move.w	d0, -(sp)
	move.b	(VDP_HV).l, d0			; beam line (v-blank lines read >= 224)
	cmpi.b	#SPRSKIP_LINE, d0
	blo.s	GenSprTick_r0
	cmpi.b	#224, d0
	bhs.s	GenSprTick_r0
	move.w	(sp)+, d0
	bset	#7, (GEN_FLAGS).l
	rts
GenSprTick_r0:	move.w	(sp)+, d0
GenSprTick_run:	jmp	GenSprites
