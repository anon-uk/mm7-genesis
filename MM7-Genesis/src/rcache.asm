; Sprite reuse cache: see the header below. Included at the end of main.asm (FUSE builds only).
	if FUSE
; ---------------------------------------------------------------------------
; Reuse cache (2026-12-13). Most objects draw the same pieces at the same place as
; in the previous build, so their Genesis entries are the same. Each cacheable
; call of the loop above is recorded (key + results + entries) in the current
; region; the next build looks its calls up in the previous region, in call order
; (the record at the cursor, or the one after it), and on a hit copies the entries
; instead of running the loop. Key: piece list (a1, ROM only), d3 (base X + 16 and
; the x add with the palette), a4 (tile row: $18 and tile bit 8), base Y + 16 and
; ($17 & $3E) | mode. Results: final d1, d2 (high word: 16x16 count), the $15
; bits. Not cached: calls with a piece at X = -16, a split or dropped piece, or no
; entry. Invalid after GenObjAttrBuild (the attr table changed).
; Record: +0 key (4 longs), +16 N, +18 d1, +20 d2, +22 16x16 count, +24 $15 bits,
; +25 shift (2N, 8 if N >= 4), +26 pairs merged (GenFMerge), +28 N entries (8 bytes).
; ---------------------------------------------------------------------------
GenMetaWalkF_rc:
	sf	(RC_TRY).l
	cmpa.l	#$400000, a1			; map in RAM: may change under the same pointer
	bhs	GenRcMiss
	move.w	d4, d1
	swap	d1
	move.w	a0, d1
	subi.w	#(GEN_OBJATTR)&$FFFF, d1	; $17 & $3E
	or.b	d7, d1				; | mode ($40 = X flip)
	move.l	d1, (RC_KEY3).l
	move.b	d5, (RC_D5).l
	st	(RC_TRY).l
	move.l	a1, (RC_KEY0).l
	movea.l	(RC_P).l, a6
	cmpa.l	(RC_PE).l, a6
	bhs	GenRcMiss		; no records left from the last build
	bsr	GenRcMatch
	beq.s	GenMetaWalkF_hit
	move.w	16(a6), d1			; not the record at the cursor: try the next one
	lsl.w	#3, d1
	lea	28(a6,d1.w), a6
	bsr	GenRcMatch
	bne	GenRcMiss
GenMetaWalkF_hit:				; a6 = record
	move.w	16(a6), d6			; N
	move.w	d6, d1
	lsl.w	#3, d1
	movea.l	(RC_W).l, a0			; room to copy it to the current region?
	lea	28(a0,d1.w), a0
	cmpa.l	(RC_WE).l, a0
	bhi	GenRcMiss		; no: run the loop (its store fails too)
	movea.l	(RC_W).l, a4			; (a4 = tile row is restored at the end)
	move.l	a0, (RC_W).l
	lea	28(a6,d1.w), a0
	move.l	a0, (RC_P).l			; cursor after it
	sf	(RC_TRY).l
	move.l	(a6)+, (a4)+
	move.l	(a6)+, (a4)+
	move.l	(a6)+, (a4)+
	move.l	(a6)+, (a4)+
	move.w	(a6)+, (a4)+			; N
	move.w	(a6)+, d1			; final X + 16
	move.w	d1, (a4)+
	move.w	(a6)+, d0			; final Y + 16
	move.w	d0, (a4)+
	move.w	(a6)+, d2			; 16x16 count
	move.w	d2, (a4)+
	swap	d2
	move.w	d0, d2
	move.b	(a6)+, d0			; $15 bits
	move.b	d0, (a4)+
	move.b	(a6)+, d7			; shift
	move.b	d7, (a4)+
	lsr.b	d7, d5
	or.b	d0, d5
	move.w	(a6), (GEN_FMERGE).l		; pairs merged (GenFMerge)
	move.w	(a6)+, (a4)+
	moveq	#0, d0
	move.b	-1(a1), d0			; a1 past the pieces (count 0 = 256)
	subq.b	#1, d0
	addq.w	#1, d0
	lsl.w	#2, d0
	adda.w	d0, a1
	subq.w	#1, d6
	lea	-112*16(a5), a0			; band rows by Genesis y (= Y + 16 + 112)
GenMetaWalkF_hl:
	move.l	(a6)+, d0			; Genesis y | size word
	move.l	d0, (a2)+
	move.l	d0, (a4)+
	move.l	(a6)+, d7			; tile | attr, x
	move.l	d7, (a2)+
	move.l	d7, (a4)+
	move.w	d0, d7				; size word
	swap	d0
	lsl.w	#4, d0
	cmpi.w	#$0100, d7
	bhs.s	GenMetaWalkF_h16
	move.w	2(a0,d0.w), d7
	addq.w	#1, 64(a3,d7.w)			; end band (8x8)
	move.w	(a0,d0.w), d7
	addq.w	#1, (a3,d7.w)			; start band
	dbf	d6, GenMetaWalkF_hl
	jmp	GenMetaWalkF_en
GenMetaWalkF_h16:
	move.w	4(a0,d0.w), d7
	addq.w	#1, 64(a3,d7.w)			; end band (16x16)
	move.w	(a0,d0.w), d7
	addq.w	#1, (a3,d7.w)			; start band
	dbf	d6, GenMetaWalkF_hl
	jmp	GenMetaWalkF_en

GenRcMiss:	jmp	GenMetaWalkF_rcx

; Z set if the record at a6 (before RC_PE) has this call's key. Keeps d1-d7/a0-a5.
GenRcMatch:
	cmpa.l	(RC_PE).l, a6
	bhs.s	GenRcMatch_n
	cmpa.l	(a6), a1
	bne.s	GenRcMatch_r
	cmp.l	4(a6), d3
	bne.s	GenRcMatch_r
	cmpa.l	8(a6), a4
	bne.s	GenRcMatch_r
	move.l	12(a6), d0
	cmp.l	(RC_KEY3).l, d0
GenRcMatch_r:	rts
GenRcMatch_n:	moveq	#1, d0			; Z clear
	rts

; End of a missed call: record it. Stack: 4(sp) list at entry.
; Keeps all registers.
GenRcStore:
	sf	(RC_TRY).l
	tst.w	(GEN_FCORR).l			; a piece without an entry
	bne.s	GenRcStore_r
	tst.b	(RC_NOSP).l
	bne.s	GenRcStore_r
	movem.l	d0/d6-d7/a0/a6, -(sp)
	move.l	a2, d0
	sub.l	20+4(sp), d0			; entry bytes
	beq.s	GenRcStore_x
	movea.l	(RC_W).l, a6
	lea	28(a6,d0.w), a0
	cmpa.l	(RC_WE).l, a0
	bhi.s	GenRcStore_x
	move.l	a0, (RC_W).l
	move.l	(RC_KEY0).l, (a6)+		; key
	move.l	d3, (a6)+
	move.l	a4, (a6)+
	move.l	(RC_KEY3).l, (a6)+
	lsr.w	#3, d0
	move.w	d0, (a6)+			; N
	move.w	d1, (a6)+
	move.w	d2, (a6)+
	swap	d2
	move.w	d2, (a6)+
	swap	d2
	moveq	#8, d6				; $15 = (in >> 2N) | bits
	cmpi.w	#4, d0
	bhs.s	GenRcStore_s
	move.w	d0, d6
	add.w	d6, d6
GenRcStore_s:	move.w	#$FF00, d7
	lsr.w	d6, d7				; low byte: top 2N bits
	and.b	d5, d7
	move.b	d7, (a6)+
	move.b	d6, (a6)+
	move.w	(GEN_FMERGE).l, (a6)+		; pairs merged
	movea.l	20+4(sp), a0
	subq.w	#1, d0
GenRcStore_l:	move.l	(a0)+, (a6)+
	move.l	(a0)+, (a6)+
	dbf	d0, GenRcStore_l
GenRcStore_x:	movem.l	(sp)+, d0/d6-d7/a0/a6
GenRcStore_r:	rts

; GenFuseBegin: the records written last build become the ones looked up.
GenRcBegin:
	move.l	a0, -(sp)
	movea.l	(RC_BASE).l, a0			; region written last build
	cmpi.b	#$5A, (RC_OK).l
	beq.s	GenRcBegin_v
	movea.l	#RC_R0, a0			; invalid (boot, attr table rebuilt): empty
	move.l	a0, (RC_W).l
	move.b	#$5A, (RC_OK).l
GenRcBegin_v:	move.l	a0, (RC_P).l
	move.l	(RC_W).l, (RC_PE).l
	cmpa.l	#RC_R0, a0
	beq.s	GenRcBegin_1
	movea.l	#RC_R0, a0
	move.l	#RC_R0E, (RC_WE).l
	bra.s	GenRcBegin_w
GenRcBegin_1:	movea.l	#RC_R1, a0
	move.l	#RC_R1E, (RC_WE).l
GenRcBegin_w:	move.l	a0, (RC_BASE).l
	move.l	a0, (RC_W).l
	movea.l	(sp)+, a0
	rts

; GenFMerge: GenSprMerge's pairing on the entries this GenMetaWalkF call wrote
; (4(sp) = list at entry, a2 = end), so reuse-cache hits copy merged entries and
; the global pass rarely runs. GEN_FMERGE = pairs merged (GenMetaWalkF_en adds it
; back: $DC and the area tally count the entries before merging). B's band tallies
; are removed (A's 32x16 entry has the same ones). Out: a2. Keeps the rest.
GenFMerge:
	clr.w	(GEN_FMERGE).l
	movem.l	d0-d6/a0-a1/a3-a4, -(sp)
	movea.l	44+4(sp), a0
	move.l	a2, d6
	sub.l	a0, d6
	lsr.w	#3, d6
	subq.w	#2, d6				; pairs (A, B) to test
	bmi.s	GenFMerge_x
	moveq	#-1, d5				; no HUD entry here (GenSprMergeTry)
	lea	(GEN_SPRHIST).l, a3
	lea	GenSprBandTab, a4
GenFMerge_s:	move.l	(a0), d0
	cmp.l	8(a0), d0
	beq.s	GenFMerge_sc
GenFMerge_sn:	addq.l	#8, a0
	dbf	d6, GenFMerge_s
	bra.s	GenFMerge_x
GenFMerge_sc:	jsr	GenSprMergeTry
	bne.s	GenFMerge_sn
	movea.l	a0, a1				; write position
	addq.w	#2, d6				; entries from A on
GenFMerge_mg:	move.l	d0, (a1)+			; merged pair
	move.l	d1, (a1)+
	lea	16(a0), a0
	addq.w	#1, (GEN_FMERGE).l
	move.l	d0, d2				; B's bands (y and size as A)
	swap	d2
	subi.w	#112, d2
	lsl.w	#4, d2
	move.w	(a4,d2.w), d3
	move.w	4(a4,d2.w), d2
	subq.w	#1, (a3,d3.w)
	subq.w	#1, 64(a3,d2.w)
	subq.w	#2, d6
	subq.w	#2, d6				; d6 = entries left at a0, -2
	bmi.s	GenFMerge_cl
GenFMerge_cp:	move.l	(a0)+, d0
	cmp.l	4(a0), d0
	beq.s	GenFMerge_ct
	move.l	d0, (a1)+
	move.l	(a0)+, (a1)+
	dbf	d6, GenFMerge_cp
GenFMerge_cl:	addq.w	#1, d6				; 0: the last entry is left
	bne.s	GenFMerge_e
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
GenFMerge_e:	movea.l	a1, a2
GenFMerge_x:	movem.l	(sp)+, d0-d6/a0-a1/a3-a4
	rts
GenFMerge_ct:	subq.l	#4, a0				; same first long: try the pair
	jsr	GenSprMergeTry
	bne.s	GenFMerge_cf
	addq.w	#2, d6				; entries left from A
	bra.s	GenFMerge_mg
GenFMerge_cf:	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	dbf	d6, GenFMerge_cp
	bra.s	GenFMerge_cl
	endif
