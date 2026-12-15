; ---------------------------------------------------------------------------
; Baked sprite tiles (owner's request 2026-12-15: one predefined colour set that
; sprites pull from, baked in rather than worked out on the fly).
; A stage plan's fixed line 1 (objfix.asm) holds 15 colours per section. For
; every enemy / boss / item tile content seen in the SNES recordings,
; tools/objbake.py stores which line-1 slot each of its colour indices becomes
; in each section (build/plans/objbake<N>.asm). When such a tile is uploaded
; (GenObjWantKey from GenObjTileUp / GenObjStageTile / GenPrepObjSingle) it is
; remapped once and marked OBJ_TILESTATE = $80: the runtime recolour (pool,
; queue, tile pass) never touches it again until it is uploaded anew. Tiles not
; in the table keep the runtime path.
; Table: dc.w sections; dc.l section tables...; dc.l remaps
;   section table: 257 word offsets (bucket b = (hash>>24 ^ hash) & $FF), then
;   entries hash.l, remap byte offset.w, sorted by bucket.
;   remaps: 16 bytes each, colour index -> line-1 slot (GenRecolor format).
; Hash of the 32 packed bytes: h = 0; for each long L: h = rol(h, 5) ^ L.
; ---------------------------------------------------------------------------

; A baked tile's OBJ_TILESTATE is $80 | the section it was remapped for. When the
; section changes (new line-1 colours) GenTilePass queues the baked tiles it sees
; and GenRecolorQueue converts them in VRAM through the plan's section-to-section
; table (each old slot colour -> nearest new slot), GenObjBakeTrans.
; Table header: dc.w sections; dc.l section tables...; dc.l remaps; dc.l transitions
;   transitions: sections * sections * 16 bytes, [from][to].

; d0 = current section index for GEN_OBJBAKE table a1 (clamped as objfix). Uses d0.
GenObjBakeSecA1:
	moveq	#0, d0
	move.b	(W+$0B7E).w, d0
	cmp.w	(a1), d0
	blo.s	GenObjBakeSecA1_x
	moveq	#0, d0				; section past the table: the first (as objfix)
GenObjBakeSecA1_x:
	rts

; d1 = tile, a0 = 32-byte source. Out: ne, a2 = remap and d0.b = $80 | section when
; the plan bakes this content in the current section, else eq. Uses d0/d2/a2.
GenObjBakeFind:
	move.l	(GEN_OBJBAKE).l, d0
	beq	GenObjBakeFind_r
	movem.l	d3-d5/a0-a1, -(sp)
	movea.l	d0, a1				; plan table
	bsr	GenObjBakeSecA1
	move.w	d0, d5
	add.w	d0, d0
	add.w	d0, d0
	movea.l	2(a1,d0.w), a2			; section table
	moveq	#0, d2
	rept	8
	move.l	(a0)+, d3
	rol.l	#5, d2
	eor.l	d3, d2
	endr
	move.l	d2, d0
	rol.l	#8, d0
	eor.b	d2, d0
	andi.w	#$FF, d0
	add.w	d0, d0
	move.w	(a2,d0.w), d3			; bucket start
	move.w	2(a2,d0.w), d4			; bucket end
GenObjBakeFind_l:
	cmp.w	d4, d3
	bhs.s	GenObjBakeFind_no
	cmp.l	(a2,d3.w), d2
	beq.s	GenObjBakeFind_hit
	addq.w	#6, d3
	bra.s	GenObjBakeFind_l
GenObjBakeFind_hit:
	move.w	4(a2,d3.w), d3			; remap offset
	move.w	(a1), d0
	add.w	d0, d0
	add.w	d0, d0
	movea.l	2(a1,d0.w), a2			; remaps
	adda.w	d3, a2
	moveq	#0, d0
	move.b	d5, d0
	ori.b	#$80, d0			; ne
	movem.l	(sp)+, d3-d5/a0-a1
	rts
GenObjBakeFind_no:
	moveq	#0, d0				; eq
	movem.l	(sp)+, d3-d5/a0-a1
GenObjBakeFind_r:
	rts

; d2.b = baked tile state ($80 | section). Out: ne, a2 = 16-byte slot table and
; d2.b = new state when the current section differs, else eq. Uses d0/d2/a2.
GenObjBakeTrans:
	move.l	(GEN_OBJBAKE).l, d0
	beq.s	GenObjBakeTrans_r
	move.l	a1, -(sp)
	movea.l	d0, a1
	bsr	GenObjBakeSecA1			; d0 = to
	andi.w	#$7F, d2			; from
	cmp.w	d0, d2
	beq.s	GenObjBakeTrans_no
	mulu.w	(a1), d2
	add.w	d0, d2
	lsl.w	#4, d2				; ((from * n) + to) * 16
	ori.b	#$80, d0
	move.w	d0, -(sp)
	move.w	(a1), d0
	add.w	d0, d0
	add.w	d0, d0
	movea.l	6(a1,d0.w), a2			; transitions (after the remaps pointer)
	adda.w	d2, a2
	move.w	(sp)+, d2			; new state, ne
	movea.l	(sp)+, a1
	rts
GenObjBakeTrans_no:
	moveq	#0, d0				; eq
	movea.l	(sp)+, a1
GenObjBakeTrans_r:
	rts

; GenTilePass helper: d2.b = baked state of a drawn tile. ne when it was baked for
; another section (queue it). Uses d0/d2.
GenObjBakeStale:
	move.l	(GEN_OBJBAKE).l, d0
	beq.s	GenObjBakeStale_r
	move.l	a1, -(sp)
	movea.l	d0, a1
	bsr	GenObjBakeSecA1
	movea.l	(sp)+, a1
	andi.w	#$7F, d2
	cmp.w	d0, d2				; ne = stale
GenObjBakeStale_r:
	rts

; GenTilePass: OBJ_BAKECUR = $80 | current section, or 0 without a bake table. Uses d0.
GenObjBakeCur:
	move.l	(GEN_OBJBAKE).l, d0
	beq.s	GenObjBakeCur_w
	move.l	a1, -(sp)
	movea.l	d0, a1
	bsr	GenObjBakeSecA1
	movea.l	(sp)+, a1
	ori.b	#$80, d0
GenObjBakeCur_w:
	move.b	d0, (OBJ_BAKECUR).l
	rts
