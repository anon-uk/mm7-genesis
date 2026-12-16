; ---------------------------------------------------------------------------
; Translucent water (Burst Man, Wily stage C): palette split.
;
; The SNES draws the water as BG3 (mode 1, BG3 priority on: in front of every
; layer and the sprites) and half-adds it over the subscreen (CGWSEL bit 1,
; CGADSUB $74: half + BG3). Map rows 0-31 of the 32x64 BG3 map (SNES $2109 =
; $0A; GEN_BG3SC does not follow it in these stages, so it is not checked)
; are empty, row 32 starts the surface and rows 35-63 are the solid fill
; (colour 2 of BG3 palette 4 = CGRAM 18), so the water's top is at screen line
; 256 - (BG3 V scroll + 1).
;
; The Genesis has no colour maths and no free plane in front of BG1, so the
; tint is done on the palette: below the waterline every CRAM colour is
; replaced by its average with the water colour, which is what the SNES shows
; under the solid fill (BG3 is in front of everything, sprites included).
;
; Safety (no mixed or stale colours):
; - GEN_CRAMNRM is the copy of the colours last uploaded in v-blank
;   (GenPalUpload). The tint and every restore are built from it, never from
;   GEN_CRAMBUF, which the main loop may be rewriting during a lag frame.
; - The tinted copy (GEN_CRAMWAT) is only built in v-blank, so the H-int never
;   copies a half-built table.
; - Every v-blank puts the normal colours back if the H-int tinted CRAM.
; - The H-int is shared with the sprite table split (GenSatDma); an event only
;   runs once the beam has reached its line (never early).
; ---------------------------------------------------------------------------

; Main loop, end of a game frame (GenPalPrepare): waterline and colour.
GenWaterPrep:
	moveq	#-1, d0				; no water
	cmpi.b	#6, (W+$DF).w			; stage
	bne	GenWaterPrep_st
	move.b	(W+$0B73).w, d1
	cmpi.b	#7, d1				; Burst Man
	beq.s	GenWaterPrep_stg
	cmpi.b	#$0C, d1			; Wily stage C (same water)
	bne	GenWaterPrep_st
GenWaterPrep_stg:
	btst	#2, (W+$BA).w			; BG3 on the main screen
	beq.s	GenWaterPrep_st
	moveq	#$44, d1			; CGADSUB: half + BG3
	and.b	(W+$BD).w, d1
	cmpi.b	#$44, d1
	bne.s	GenWaterPrep_st
	btst	#1, (W+$BC).w			; CGWSEL: add the subscreen
	beq.s	GenWaterPrep_st
	btst	#3, (W+$C6).w			; BG3 in front
	beq.s	GenWaterPrep_st
	moveq	#$0F, d1			; fades: no tint
	and.b	(W+$AD).w, d1
	cmpi.b	#$0F, d1
	bne.s	GenWaterPrep_st
	LDW	(W+$0324).w, d1			; CGRAM 18: the water colour
	andi.l	#$7FFF, d1
	add.l	d1, d1
	lea	SnesToGenColor, a0
	move.w	(a0,d1.l), d1
	lsr.w	#1, d1
	andi.w	#$0777, d1			; halved, ready to add
	move.w	d1, (GEN_WATC).l
	LDW	(W+$B8).w, d1			; BG3 V scroll
	addq.w	#1, d1				; the SNES shows line V+1 at the top
	andi.w	#$01FF, d1
	move.w	#256, d0
	sub.w	d1, d0				; screen line of map row 32
	cmpi.w	#224, d0
	bge.s	GenWaterPrep_none		; below the screen
	cmpi.w	#3, d0
	bge.s	GenWaterPrep_st
	moveq	#0, d0				; at the top: the whole screen
	bra.s	GenWaterPrep_st
GenWaterPrep_none:
	moveq	#-1, d0
GenWaterPrep_st:
	move.w	d0, (GEN_WATY).l
	rts

; v-blank, after GenPalUpload: keep a copy of the colours just uploaded.
GenWaterNrm:
	lea	(GEN_CRAMBUF).l, a0
	lea	(GEN_CRAMNRM).l, a1
	rept	32
	move.l	(a0)+, (a1)+
	endr
	move.w	#-1, (GEN_WATCL).l		; tinted copy is stale
	sf	(GEN_WATDIRTY).l		; CRAM holds the normal colours
	rts

; v-blank, every frame (lag frames too): build the tinted copy if needed and
; leave CRAM right for the top of the next frame.
GenWaterVbl:
	move.w	(GEN_WATY).l, d0
	bmi.s	GenWaterVbl_top
	move.w	(GEN_WATC).l, d1
	cmp.w	(GEN_WATCL).l, d1
	beq.s	GenWaterVbl_built
	lea	(GEN_CRAMNRM).l, a0
	lea	(GEN_CRAMWAT).l, a1
	move.w	#$0777, d2
	move.w	#$0EEE, d3
	moveq	#64-1, d4
GenWaterVbl_b:
	move.w	(a0)+, d5			; (c/2 + w/2) per 3-bit channel
	lsr.w	#1, d5
	and.w	d2, d5
	add.w	d1, d5
	and.w	d3, d5
	move.w	d5, (a1)+
	dbf	d4, GenWaterVbl_b
	lea	(GEN_CRAMNRM).l, a0		; the black screen borders stay black:
	lea	(GEN_CRAMWAT).l, a1		; backdrop (colour 0) and the margin
	move.w	(a0), (a1)			; colour (line 3 colour 15)
	move.w	126(a0), 126(a1)
	move.w	d1, (GEN_WATCL).l
GenWaterVbl_built:
	tst.w	d0
	bne.s	GenWaterVbl_top
	lea	(GEN_CRAMWAT).l, a0		; whole screen under water
	bsr	GenWaterCram
	st	(GEN_WATDIRTY).l
	rts
GenWaterVbl_top:				; normal colours at the top
	tst.b	(GEN_WATDIRTY).l
	beq.s	GenWaterVbl_x
	lea	(GEN_CRAMNRM).l, a0
	bsr	GenWaterCram
	sf	(GEN_WATDIRTY).l
GenWaterVbl_x:
	rts

; 64 colours at a0 -> CRAM 0-63 (CPU writes).
GenWaterCram:
	lea	(VDP_DATA).l, a1
	move.w	#$8F02, 4(a1)
	move.l	#$C0000000, 4(a1)
	rept	32
	move.l	(a0)+, (a1)
	endr
	rts

; v-blank (end of GenSatDma): program the H-int for this frame.
; In: GEN_HLEN / GEN_HLINE (sprite table split), GEN_WATY. Up to 4 fires:
; the counter is reloaded with register 10 when it fires, so a value written
; in a handler takes effect one fire later. Two events a < b therefore use two
; early fires at F and 2F that only reprogram the counter:
;   VInt: reg = F-1 -> fire F (writes a-2F-1) -> fire 2F (writes b-a-1)
;   -> fire a -> fire b.
GenHIntArm:
	lea	(VDP_CTRL).l, a6
	sf	(GEN_HSTEP).l
	lea	(GEN_HFIRE).l, a0
	moveq	#0, d2				; events: d2/d3 = line, act (first)
	moveq	#0, d4				; d4/d5 = second
	moveq	#0, d6				; count
	tst.w	(GEN_HLEN).l
	beq.s	GenHIntArm_w
	move.w	(GEN_HLINE).l, d2
	moveq	#1, d3
	moveq	#1, d6
GenHIntArm_w:
	move.w	(GEN_WATY).l, d0
	cmpi.w	#3, d0				; -1 (none) or 0 (whole screen): no event
	blt.s	GenHIntArm_go
	tst.w	d6
	bne.s	GenHIntArm_two
	move.w	d0, d2
	moveq	#2, d3
	moveq	#1, d6
	bra.s	GenHIntArm_go
GenHIntArm_two:
	move.w	d0, d1
	sub.w	d2, d1				; water - sprite line
	bpl.s	GenHIntArm_ab
	neg.w	d1
GenHIntArm_ab:
	cmpi.w	#3, d1
	bhi.s	GenHIntArm_2
	moveq	#3, d3				; close: one fire at the sprite line
	bra.s	GenHIntArm_go
GenHIntArm_2:
	move.w	d0, d4
	moveq	#2, d5
	cmp.w	d2, d4
	bhi.s	GenHIntArm_ord
	exg	d2, d4				; d2 = earlier
	exg	d3, d5
GenHIntArm_ord:
	cmpi.w	#3, d2
	blo.s	GenHIntArm_drop
	move.w	d2, d0
	subq.w	#1, d0
	lsr.w	#1, d0				; F = (a-1)/2 >= 1
	move.w	d0, d7
	move.w	d0, (a0)+			; fire F: next interval a-2F-1
	move.w	d2, d1
	sub.w	d0, d1
	sub.w	d0, d1
	subq.w	#1, d1
	move.b	d1, (a0)+
	clr.b	(a0)+
	add.w	d0, d0
	move.w	d0, (a0)+			; fire 2F: next interval b-a-1
	move.w	d4, d1
	sub.w	d2, d1
	subq.w	#1, d1
	move.b	d1, (a0)+
	clr.b	(a0)+
	move.w	d2, (a0)+			; fire a
	st	(a0)+
	move.b	d3, (a0)+
	move.w	d4, (a0)+			; fire b
	st	(a0)+
	move.b	d5, (a0)+
	move.b	#4, (GEN_HON).l
	move.w	d7, d0
	bra.s	GenHIntArm_on
GenHIntArm_drop:				; sprite split in lines 0-2: no water split
	cmpi.b	#1, d3				; this frame (keep the sprite one)
	beq.s	GenHIntArm_go1
	move.w	d4, d2
	move.w	d5, d3
GenHIntArm_go1:
	moveq	#1, d3
GenHIntArm_go:
	tst.w	d6
	beq.s	GenHIntArm_off
	move.w	d2, (a0)+			; one fire at d2
	st	(a0)+
	move.b	d3, (a0)+
	move.b	#1, (GEN_HON).l
	move.w	d2, d0
GenHIntArm_on:
	subq.w	#1, d0				; interrupt at the end of line L-1
	ori.w	#$8A00, d0
	move.w	d0, (a6)
	move.w	#$8014, (a6)			; H-int on
	rts
GenHIntArm_off:
	sf	(GEN_HON).l
	move.w	#$8004, (a6)			; H-int off
	move.w	#$8AFF, (a6)
	rts

; H-int, water event: tinted colours from this line down.
GenWaterHint:
	lea	(GEN_CRAMWAT).l, a0
	bsr	GenWaterCram
	st	(GEN_WATDIRTY).l
	rts
