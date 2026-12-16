; ---------------------------------------------------------------------------
; Shared sprite palette system & tile recoloring.
;   Line 0: SNES OBJ palette 1 (Mega Man), exact.
;   Line 1: shared across active non-Mega-Man, non-HUD OBJ palettes (GenObjSharedL1),
;           using per-tile used-color-index bitmasks (OBJ_TILEMASK) and O(15*M)
;           weighted farthest-point greedy coverage + dominant-palette slot anchoring.
;   Line 2: HUD pinned + BG.
;   Line 3: BG3 text + BG + white (14) + black (15).
;
; Every active OBJ palette picks the Genesis line (0..3) that minimizes its
; tile-usage-weighted color error (GenObjLutLW), and only tiles that actually
; contain a remapped color index ((OBJ_TILEMASK[t] & OBJ_LUTDIFF[p]) != 0) are
; recolored via a 128-tile pool in verified unused SRAM ($7F:E000-$F5FF).
; ---------------------------------------------------------------------------
OBJ_TILEPAL	equ	WRAM7E+$6B28		; $7E:EB28, 512 bytes: palette a tile was last drawn with
OBJ_TILESLOT	equ	WRAM7E+$6D28		; 512 bytes: pool slot + 1 holding the original, 0 = none
OBJ_RQ		equ	WRAM7E+$6F28		; count.w, then OBJ_RQ_MAX tile words
OBJ_RQ_MAX	equ	64
OBJ_PASS	equ	WRAM7E+$6FAC		; byte: GenTilePass pass counter
OBJ_DIRTY	equ	WRAM7E+$6FAD		; byte: nonzero = force immediate GenTilePass
OBJ_BAKECUR	equ	SRAM7F+$FBB1		; byte: GenTilePass: $80 | current bake section, 0 = no bake table
OBJ_SETTLE	equ	WRAM7E+$6FAE		; byte: 1 = re-measure OAM weights once on next 8-frame tick

; Verified unused SRAM ($7F:C800-$FFBF is untouched across all 14 stages in ramstat.bin
; and max converted gfx set is $7E00).
OBJ_POOL	equ	SRAM7F+$E000		; 128 * 32 = 4096 bytes of original tiles
OBJ_POOL_N	equ	128
OBJ_TILEMASK	equ	SRAM7F+$F000		; 512 words (1024 B): used color indices (1..15) per OBJ tile
OBJ_SLOTTILE	equ	SRAM7F+$F400		; 128 words (256 B): tile held by each pool slot
OBJ_SLOTSEEN	equ	SRAM7F+$F500		; 128 bytes: GenTilePass pass that last drew each slot
OBJ_POOLUSE	equ	SRAM7F+$F580		; 128 bytes: slot in use
OBJ_IDXWT	equ	SRAM7F+$F600		; 8 * 16 words (256 B): active tile weight per (pal, idx)
OBJ_LUTDIFF	equ	SRAM7F+$F700		; 8 words (16 B): bit i set iff OBJ_LUT[p][i] != i
OBJ_SHCACHE	equ	SRAM7F+$F710		; 10 bytes: cached (act.w, csum.w, msum.w, lsum.w, dom.w)
OBJ_CURDOM	equ	SRAM7F+$F71A		; word: current Line-1 anchor palette
OBJ_L1MASK	equ	SRAM7F+$F71C		; byte: palettes assigned to Line 1 in current pass
OBJ_ACTMASK	equ	SRAM7F+$F71D		; byte: active non-(1,pinned) palettes
OBJ_LINEMOD	equ	SRAM7F+$F71E		; byte: nonzero if GEN_LINEMAP+16 changed
OBJ_PASSNO	equ	SRAM7F+$F71F		; byte: joint pass counter (0..1)
OBJ_OLDL1	equ	SRAM7F+$F720		; 16 bytes: previous GEN_SLOTSRC+16..31
OBJ_NEWL1	equ	SRAM7F+$F730		; 16 bytes: candidate GEN_SLOTSRC+16..31
OBJ_BESTL	equ	SRAM7F+$F740		; 8 bytes: best Genesis line (0..3) per OBJ palette
OBJ_BESTLUT	equ	SRAM7F+$F748		; 8 * 16 = 128 bytes: best LUT per OBJ palette
OBJ_LINEW	equ	SRAM7F+$F7C8		; 16 words (32 B): preloaded BGR555 colors of target line
OBJ_CANDW	equ	SRAM7F+$F7E8		; 128 words (256 B): unique candidate BGR555 colors
OBJ_CANDWT	equ	SRAM7F+$F8E8		; 128 words (256 B): candidate weights
OBJ_CANDD	equ	SRAM7F+$F9E8		; 128 words (256 B): candidate min distance to chosen set
OBJ_CANDIDX	equ	SRAM7F+$FAE8		; 128 bytes: candidate CGRAM source index ($80+p*16+i)
OBJ_CHOSENW	equ	SRAM7F+$FB68		; 16 words (32 B): chosen Line-1 BGR555 colors
OBJ_CHOSENI	equ	SRAM7F+$FB88		; 16 bytes: chosen Line-1 CGRAM source indices
OBJ_PALMASK	equ	SRAM7F+$FB98		; 8 words (16 B): ORed used-color bitmask per OBJ palette

OBJ_TILESTATE	equ	GENRAM+$200		; 512 bytes: key the tile's VRAM copy has / should have
OBJ_LUT		equ	GENRAM+$400		; 8 * 16: index -> slot on the palette's line
OBJ_KEY		equ	GENRAM+$480		; 8 bytes
OBJ_GEN		equ	GENRAM+$488		; 8 bytes: table generation per palette
OBJ_SUM		equ	GENRAM+$490		; 8 words: palette checksum when its table was made
OBJ_OSUM	equ	GENRAM+$4A0		; 8 words: line owners' checksums then
OBJ_TMP		equ	GENRAM+$4B0		; 32 bytes: recolor buffer (v-blank)
OBJ_TMP2	equ	GENRAM+$4D0		; 32 bytes: two tables (GenObjLuts)
OBJ_NPOOL	equ	GENRAM+$4F0		; word: pool slots in use
OBJ_PFAIL	equ	GENRAM+$4F2		; byte: OBJ_PASS in which allocation failed (fail fast)

; Recolor 32 bytes a0 -> a1 through the 16-byte table a2. Keeps a0-a2.
GenRecolor:
	movem.l	d0-d4/a0-a1, -(sp)
	moveq	#15, d3
	moveq	#16-1, d2
GenRecolor_b:
	moveq	#0, d0
	move.b	(a0)+, d0
	move.w	d0, d1
	lsr.w	#4, d0
	and.w	d3, d1
	move.b	(a2,d0.w), d4
	lsl.b	#4, d4
	or.b	(a2,d1.w), d4
	move.b	d4, (a1)+
	moveq	#0, d0
	move.b	(a0)+, d0
	move.w	d0, d1
	lsr.w	#4, d0
	and.w	d3, d1
	move.b	(a2,d0.w), d4
	lsl.b	#4, d4
	or.b	(a2,d1.w), d4
	move.b	d4, (a1)+
	dbf	d2, GenRecolor_b
	movem.l	(sp)+, d0-d4/a0-a1
	rts

; Compute 16-bit used-color-index bitmask (bits 1..15) for 32-byte packed tile at a0
; (8 diagonal bytes = 16 pixels across all 8 rows & all 4 column pairs), store in
; OBJ_TILEMASK[d1*2], and return mask in d0.w. Keeps d1-d7/a0-a6.
GenObjTileMask:
	movem.l	d1-d2/a1-a2, -(sp)
	lea	NibbleMaskTab(pc), a2
	moveq	#0, d0
	moveq	#0, d2
	move.b	0(a0), d2
	add.w	d2, d2
	or.w	(a2,d2.w), d0
	moveq	#0, d2
	move.b	5(a0), d2
	add.w	d2, d2
	or.w	(a2,d2.w), d0
	moveq	#0, d2
	move.b	10(a0), d2
	add.w	d2, d2
	or.w	(a2,d2.w), d0
	moveq	#0, d2
	move.b	15(a0), d2
	add.w	d2, d2
	or.w	(a2,d2.w), d0
	moveq	#0, d2
	move.b	16(a0), d2
	add.w	d2, d2
	or.w	(a2,d2.w), d0
	moveq	#0, d2
	move.b	21(a0), d2
	add.w	d2, d2
	or.w	(a2,d2.w), d0
	moveq	#0, d2
	move.b	26(a0), d2
	add.w	d2, d2
	or.w	(a2,d2.w), d0
	moveq	#0, d2
	move.b	31(a0), d2
	add.w	d2, d2
	or.w	(a2,d2.w), d0
	andi.w	#$1FF, d1
	add.w	d1, d1
	lea	(OBJ_TILEMASK).l, a1
	move.w	d0, (a1,d1.w)
	movem.l	(sp)+, d1-d2/a1-a2
	rts

; 256 words: byte b -> ((1<<(b>>4)) | (1<<(b&15))) & $FFFE
NibbleMaskTab:
	dc.w	$0000,$0002,$0004,$0008,$0010,$0020,$0040,$0080
	dc.w	$0100,$0200,$0400,$0800,$1000,$2000,$4000,$8000
	dc.w	$0002,$0002,$0006,$000A,$0012,$0022,$0042,$0082
	dc.w	$0102,$0202,$0402,$0802,$1002,$2002,$4002,$8002
	dc.w	$0004,$0006,$0004,$000C,$0014,$0024,$0044,$0084
	dc.w	$0104,$0204,$0404,$0804,$1004,$2004,$4004,$8004
	dc.w	$0008,$000A,$000C,$0008,$0018,$0028,$0048,$0088
	dc.w	$0108,$0208,$0408,$0808,$1008,$2008,$4008,$8008
	dc.w	$0010,$0012,$0014,$0018,$0010,$0030,$0050,$0090
	dc.w	$0110,$0210,$0410,$0810,$1010,$2010,$4010,$8010
	dc.w	$0020,$0022,$0024,$0028,$0030,$0020,$0060,$00A0
	dc.w	$0120,$0220,$0420,$0820,$1020,$2020,$4020,$8020
	dc.w	$0040,$0042,$0044,$0048,$0050,$0060,$0040,$00C0
	dc.w	$0140,$0240,$0440,$0840,$1040,$2040,$4040,$8040
	dc.w	$0080,$0082,$0084,$0088,$0090,$00A0,$00C0,$0080
	dc.w	$0180,$0280,$0480,$0880,$1080,$2080,$4080,$8080
	dc.w	$0100,$0102,$0104,$0108,$0110,$0120,$0140,$0180
	dc.w	$0100,$0300,$0500,$0900,$1100,$2100,$4100,$8100
	dc.w	$0200,$0202,$0204,$0208,$0210,$0220,$0240,$0280
	dc.w	$0300,$0200,$0600,$0A00,$1200,$2200,$4200,$8200
	dc.w	$0400,$0402,$0404,$0408,$0410,$0420,$0440,$0480
	dc.w	$0500,$0600,$0400,$0C00,$1400,$2400,$4400,$8400
	dc.w	$0800,$0802,$0804,$0808,$0810,$0820,$0840,$0880
	dc.w	$0900,$0A00,$0C00,$0800,$1800,$2800,$4800,$8800
	dc.w	$1000,$1002,$1004,$1008,$1010,$1020,$1040,$1080
	dc.w	$1100,$1200,$1400,$1800,$1000,$3000,$5000,$9000
	dc.w	$2000,$2002,$2004,$2008,$2010,$2020,$2040,$2080
	dc.w	$2100,$2200,$2400,$2800,$3000,$2000,$6000,$A000
	dc.w	$4000,$4002,$4004,$4008,$4010,$4020,$4040,$4080
	dc.w	$4100,$4200,$4400,$4800,$5000,$6000,$4000,$C000
	dc.w	$8000,$8002,$8004,$8008,$8010,$8020,$8040,$8080
	dc.w	$8100,$8200,$8400,$8800,$9000,$A000,$C000,$8000

; d0 = VRAM address of SNES OBJ tile d1 (0-511). Keeps d1.
GenObjTileAddr:
	move.w	d1, d0
	andi.w	#$1FF, d0
	add.w	d0, d0
	move.l	a0, -(sp)
	lea	GenObjPermTab, a0
	move.w	(a0,d0.w), d0
	movea.l	(sp)+, a0
	lsl.w	#5, d0
	rts

; a1 = pool slot of tile d1, allocating one if needed (Z set: none free). Keeps d1.
GenPoolSlot:
	movem.l	d0/a0, -(sp)
	lea	(OBJ_TILESLOT).l, a0
	moveq	#0, d0
	move.b	(a0,d1.w), d0
	bne.s	GenPoolSlot_have
	move.b	(OBJ_PASS).l, d0		; already failed in this pass: fail fast
	cmp.b	(OBJ_PFAIL).l, d0
	beq.s	GenPoolSlot_none
	lea	(OBJ_POOLUSE).l, a1		; find a free slot
	moveq	#0, d0
	cmpi.w	#OBJ_POOL_N, (OBJ_NPOOL).l	; full: no free slot to find
	bhs.s	GenPoolSlot_ev
GenPoolSlot_f:	tst.b	(a1,d0.w)
	beq.s	GenPoolSlot_new
	addq.w	#1, d0
	cmpi.w	#OBJ_POOL_N, d0
	blo.s	GenPoolSlot_f
GenPoolSlot_ev:
	bsr	GenPoolEvict
	bpl.s	GenPoolSlot_new
	move.b	(OBJ_PASS).l, (OBJ_PFAIL).l
GenPoolSlot_none:
	movem.l	(sp)+, d0/a0
	ori.b	#$04, ccr			; Z: none
	rts
GenPoolSlot_new:
	st	(a1,d0.w)
	addq.w	#1, (OBJ_NPOOL).l
	move.l	a1, -(sp)
	lea	(OBJ_SLOTSEEN).l, a1		; remember the tile, seen now
	move.b	(OBJ_PASS).l, (a1,d0.w)
	lea	(OBJ_SLOTTILE).l, a1
	add.w	d0, d0
	move.w	d1, (a1,d0.w)
	lsr.w	#1, d0
	movea.l	(sp)+, a1
	addq.w	#1, d0
	move.b	d0, (a0,d1.w)
GenPoolSlot_have:
	subq.w	#1, d0
	lsl.w	#5, d0
	lea	(OBJ_POOL).l, a1
	adda.w	d0, a1
	movem.l	(sp)+, d0/a0
	andi.b	#$FB, ccr			; NZ
	rts

; Pool full: find a slot whose tile wasn't drawn in the last 2 tile passes, write
; its original back to VRAM, free it. Returns d0 = slot (N clear) or N set if none.
; Keeps d1/a0/a1. v-blank only (writes VRAM).
GenPoolEvict:
	movem.l	d1-d3/a0-a2, -(sp)
	lea	(OBJ_SLOTSEEN).l, a2
	move.b	(OBJ_PASS).l, d2
	moveq	#0, d0
GenPoolEvict_s:	move.b	d2, d3
	sub.b	(a2,d0.w), d3
	cmpi.b	#2, d3
	bhs.s	GenPoolEvict_hit
	addq.w	#1, d0
	cmpi.w	#OBJ_POOL_N, d0
	blo.s	GenPoolEvict_s
	movem.l	(sp)+, d1-d3/a0-a2
	moveq	#-1, d0
	rts
GenPoolEvict_hit:
	move.w	d0, d3				; d3 = slot
	add.w	d0, d0
	lea	(OBJ_SLOTTILE).l, a2
	move.w	(a2,d0.w), d1			; its tile
	andi.w	#$1FF, d1
	bsr	GenObjTileAddr			; d0 = VRAM address: write the original back
	andi.l	#$FFFF, d0
	lsl.l	#2, d0
	lsr.w	#2, d0
	swap	d0
	ori.l	#$40000000, d0
	move.l	d0, (VDP_CTRL).l
	move.w	d3, d0
	lsl.w	#5, d0
	lea	(OBJ_POOL).l, a2
	adda.w	d0, a2
	moveq	#16-1, d2
GenPoolEvict_w:	move.w	(a2)+, (VDP_DATA).l
	dbf	d2, GenPoolEvict_w
	lea	(OBJ_TILESTATE).l, a2		; tile is original again, slot free
	clr.b	(a2,d1.w)
	lea	(OBJ_TILESLOT).l, a2
	clr.b	(a2,d1.w)
	lea	(OBJ_POOLUSE).l, a2
	clr.b	(a2,d3.w)
	subq.w	#1, (OBJ_NPOOL).l
	move.w	d3, d0
	movem.l	(sp)+, d1-d3/a0-a2
	tst.w	d0
	rts

; Free tile d1's pool slot.
GenPoolFree:
	movem.l	d0/a0, -(sp)
	lea	(OBJ_TILESLOT).l, a0
	moveq	#0, d0
	move.b	(a0,d1.w), d0
	beq.s	GenPoolFree_x
	clr.b	(a0,d1.w)
	lea	(OBJ_POOLUSE).l, a0
	clr.b	-1(a0,d0.w)
	subq.w	#1, (OBJ_NPOOL).l
GenPoolFree_x:	movem.l	(sp)+, d0/a0
	rts

; Read 32 bytes of VRAM at d0 into a1 (v-blank). Keeps a1.
GenVramRead32:
	movem.l	d0/a0-a1, -(sp)
	andi.l	#$FFFF, d0
	lsl.l	#2, d0
	lsr.w	#2, d0
	swap	d0				; CD = 0000: VRAM read
	move.l	d0, (VDP_CTRL).l
	lea	(VDP_DATA).l, a0
	move.l	(a0), (a1)+
	move.l	(a0), (a1)+
	move.l	(a0), (a1)+
	move.l	(a0), (a1)+
	move.l	(a0), (a1)+
	move.l	(a0), (a1)+
	move.l	(a0), (a1)+
	move.l	(a0), (a1)+
	movem.l	(sp)+, d0/a0-a1
	rts

; Main-loop pool allocation (GenVblPrepare): never touches VDP. If pool is full,
; evicts an unused slot only by queuing a 32-byte restore DMA into GEN_OBJBUF/GEN_VBLQ
; (if room); otherwise returns Z set so the tile stays original until next pass.
GenPoolSlotMain:
	movem.l	d0/a0, -(sp)
	lea	(OBJ_TILESLOT).l, a0
	moveq	#0, d0
	move.b	(a0,d1.w), d0
	bne.s	GenPoolSlotMain_have
	move.b	(OBJ_PASS).l, d0		; already failed in this pass: fail fast
	cmp.b	(OBJ_PFAIL).l, d0
	beq.s	GenPoolSlotMain_none
	lea	(OBJ_POOLUSE).l, a1
	moveq	#0, d0
	cmpi.w	#OBJ_POOL_N, (OBJ_NPOOL).l	; full: no free slot to find
	bhs.s	GenPoolSlotMain_ev
GenPoolSlotMain_f:
	tst.b	(a1,d0.w)
	beq.s	GenPoolSlotMain_new
	addq.w	#1, d0
	cmpi.w	#OBJ_POOL_N, d0
	blo.s	GenPoolSlotMain_f
GenPoolSlotMain_ev:
	bsr	GenPoolEvictMain
	bpl.s	GenPoolSlotMain_new
	move.b	(OBJ_PASS).l, (OBJ_PFAIL).l
GenPoolSlotMain_none:
	movem.l	(sp)+, d0/a0
	ori.b	#$04, ccr			; Z: none
	rts
GenPoolSlotMain_new:
	st	(a1,d0.w)
	addq.w	#1, (OBJ_NPOOL).l
	move.l	a1, -(sp)
	lea	(OBJ_SLOTSEEN).l, a1
	move.b	(OBJ_PASS).l, (a1,d0.w)
	lea	(OBJ_SLOTTILE).l, a1
	add.w	d0, d0
	move.w	d1, (a1,d0.w)
	lsr.w	#1, d0
	movea.l	(sp)+, a1
	addq.w	#1, d0
	move.b	d0, (a0,d1.w)
GenPoolSlotMain_have:
	subq.w	#1, d0
	lsl.w	#5, d0
	lea	(OBJ_POOL).l, a1
	adda.w	d0, a1
	movem.l	(sp)+, d0/a0
	andi.b	#$FB, ccr			; NZ
	rts

; Main-loop eviction: queues restoring the evicted tile's original via GEN_VBLQ + GEN_OBJBUF.
; Returns d0 = slot (N clear) or -1 (N set) if none or buffers full. Keeps d1/a0/a1.
GenPoolEvictMain:
	movem.l	d1-d4/a0-a3, -(sp)
	cmpi.w	#VBLQ_MAX, (GEN_VBLQN).l
	bhs.s	GenPoolEvictMain_no
	cmpi.w	#OBJBUF_MAX-32, (GEN_OBJUSED).l
	bhi.s	GenPoolEvictMain_no
	lea	(OBJ_SLOTSEEN).l, a2
	move.b	(OBJ_PASS).l, d2
	moveq	#0, d0
GenPoolEvictMain_s:
	move.b	d2, d3
	sub.b	(a2,d0.w), d3
	cmpi.b	#2, d3
	bhs.s	GenPoolEvictMain_hit
	addq.w	#1, d0
	cmpi.w	#OBJ_POOL_N, d0
	blo.s	GenPoolEvictMain_s
GenPoolEvictMain_no:
	movem.l	(sp)+, d1-d4/a0-a3
	moveq	#-1, d0
	rts
GenPoolEvictMain_hit:
	move.w	d0, d3				; d3 = slot
	add.w	d0, d0
	lea	(OBJ_SLOTTILE).l, a2
	move.w	(a2,d0.w), d1
	andi.w	#$1FF, d1
	bsr	GenObjTileAddr			; d0 = VRAM addr
	move.w	(GEN_OBJUSED).l, d4
	lea	(GEN_OBJBUF).l, a3
	adda.w	d4, a3
	addi.w	#32, (GEN_OBJUSED).l
	move.w	d3, d2
	lsl.w	#5, d2
	lea	(OBJ_POOL).l, a2
	adda.w	d2, a2
	move.l	a3, a0				; save DMA src
	move.l	(a2)+, (a3)+			; copy 32 bytes original -> GEN_OBJBUF
	move.l	(a2)+, (a3)+
	move.l	(a2)+, (a3)+
	move.l	(a2)+, (a3)+
	move.l	(a2)+, (a3)+
	move.l	(a2)+, (a3)+
	move.l	(a2)+, (a3)+
	move.l	(a2)+, (a3)+
	move.w	(GEN_VBLQN).l, d2		; append 32-byte DMA command
	addq.w	#1, (GEN_VBLQN).l
	lsl.w	#3, d2
	lea	(GEN_VBLQ).l, a2
	adda.w	d2, a2
	move.l	a0, (a2)+
	move.w	d0, (a2)+
	move.w	#32, (a2)+
	lea	(OBJ_TILESTATE).l, a2
	clr.b	(a2,d1.w)
	lea	(OBJ_TILESLOT).l, a2
	clr.b	(a2,d1.w)
	lea	(OBJ_POOLUSE).l, a2
	clr.b	(a2,d3.w)
	subq.w	#1, (OBJ_NPOOL).l
	move.w	d3, d0
	movem.l	(sp)+, d1-d4/a0-a3
	tst.w	d0
	rts

; Upload helper (GenVblPrepare / GenObjTileUp): when GEN_DYNOBJ is active, records
; OBJ_TILEMASK[d1] from 32-byte source tile at a0 and returns d2 = target recolor key
; for tile d1 (0 = plain). Skips recoloring when (mask & OBJ_LUTDIFF[p]) == 0.
; Keeps d1/a0/a1.
GenObjWantKey:
	moveq	#0, d2
	tst.b	(GEN_DYNOBJ).l
	beq	GenObjWantKey_off
	andi.w	#$1FF, d1
	cmpi.w	#32, d1				; tiles 0..31 ($6000-$61FF) are always Mega Man (Line 0)
	blo.s	GenObjWantKey_off
	bsr	GenTilePalGuess			; d0 = palette (a neighbour's if not drawn yet)
	cmp.b	(GEN_MMPAL).l, d0		; Mega Man: exact on line 0
	beq.s	GenObjWantKey_off
	btst	d0, (GEN_OBJPIN).l
	bne.s	GenObjWantKey_off
	move.w	d0, -(sp)
	jsr	GenObjBakeFind			; baked content (objbake.asm): key $80, a2 = remap
	beq.s	GenObjWantKey_nb
	addq.l	#2, sp
	moveq	#0, d2
	move.b	d0, d2				; $80 | section
	rts
GenObjWantKey_nb:
	move.w	(sp)+, d0
	moveq	#0, d2
	move.l	d3, -(sp)
	move.w	d0, -(sp)
	bsr	GenObjTileMask			; d0.w = tile's 16-bit color mask
	move.w	d0, d3
	move.w	(sp)+, d0
	cmpi.b	#8, d0
	blo.s	GenObjWantKey_pal
	lea	(OBJ_TILESTATE).l, a2		; palette unknown yet: check existing tilestate
	move.b	(a2,d1.w), d2
	beq.s	GenObjWantKey_x
	bpl.s	GenObjWantKey_uk
	moveq	#0, d2				; was baked: plain
	bra.s	GenObjWantKey_x
GenObjWantKey_uk:
	move.w	d2, d0
	andi.w	#$000F, d0
	subq.w	#1, d0
	bra.s	GenObjWantKey_chk
GenObjWantKey_pal:
	lea	(OBJ_KEY).l, a2
	move.b	(a2,d0.w), d2
	beq.s	GenObjWantKey_x
GenObjWantKey_chk:
	add.w	d0, d0
	lea	(OBJ_LUTDIFF).l, a2
	and.w	(a2,d0.w), d3
	bne.s	GenObjWantKey_x
	moveq	#0, d2
GenObjWantKey_x:
	move.l	(sp)+, d3
GenObjWantKey_off:
	rts

; d1 = tile (32-511): d0 = OBJ_TILEPAL[d1]. A tile not drawn yet (255) takes the
; palette of a drawn tile next to it (its 16x16 block, then the blocks left and
; right), so a new animation frame is recoloured as it is uploaded instead of up to
; 8 frames later (GenTilePass). Uses a2.
GenTilePalGuess:
	lea	(OBJ_TILEPAL).l, a2
	moveq	#0, d0
	move.b	(a2,d1.w), d0
	cmpi.b	#8, d0
	blo.s	GenTilePalGuess_x
	move.w	d1, -(sp)
	eori.w	#1, d1
	move.b	(a2,d1.w), d0
	cmpi.b	#8, d0
	blo.s	GenTilePalGuess_r
	eori.w	#$11, d1			; t ^ 16
	move.b	(a2,d1.w), d0
	cmpi.b	#8, d0
	blo.s	GenTilePalGuess_r
	eori.w	#1, d1				; t ^ 17
	move.b	(a2,d1.w), d0
	cmpi.b	#8, d0
	blo.s	GenTilePalGuess_r
	move.w	(sp), d1
	subq.w	#2, d1				; t - 2 (tiles >= 32 here)
	move.b	(a2,d1.w), d0
	cmpi.b	#8, d0
	blo.s	GenTilePalGuess_r
	addq.w	#4, d1				; t + 2
	cmpi.w	#512, d1
	bhs.s	GenTilePalGuess_u
	move.b	(a2,d1.w), d0
	cmpi.b	#8, d0
	blo.s	GenTilePalGuess_r
GenTilePalGuess_u:
	moveq	#-1, d0
	andi.w	#$FF, d0
GenTilePalGuess_r:
	move.w	(sp)+, d1
GenTilePalGuess_x:
	rts

; Main-loop helper (GenVblPrepare): stage tile d1 (0-511) from source a0 into buffer a1
; (32 bytes), updating OBJ_POOL and recoloring if needed. Keeps a0/a1/d1.
GenObjStageTile:
	movem.l	d0-d2/a0-a3, -(sp)
	andi.w	#$1FF, d1
	bsr	GenObjWantKey
	tst.b	d2
	beq.s	GenObjStageTile_plain
	bmi.s	GenObjStageTile_bake
	movea.l	a1, a3				; save output buffer
	bsr	GenPoolSlotMain			; a1 = pool copy
	beq.s	GenObjStageTile_full
	lea	(OBJ_TILESTATE).l, a2
	move.b	d2, (a2,d1.w)
	move.l	(a0)+, (a1)+			; save original into pool (32 bytes)
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	lea	-32(a1), a0
	bsr	GenLutOf
	movea.l	a3, a1
	bsr	GenRecolor
	movem.l	(sp)+, d0-d2/a0-a3
	rts
GenObjStageTile_full:
	lea	(OBJ_TILESTATE).l, a2
	clr.b	(a2,d1.w)
	movea.l	a3, a1
GenObjStageTile_plain:
	lea	(OBJ_TILESTATE).l, a2
	clr.b	(a2,d1.w)
	lea	(OBJ_TILESLOT).l, a2
	tst.b	(a2,d1.w)
	bmi.s	GenObjStageTile_cp
	bsr	GenPoolFree
	bra.s	GenObjStageTile_cp
GenObjStageTile_bake:				; a2 = remap: stage it remapped, no pool copy
	bsr	GenRecolor
	lea	(OBJ_TILESTATE).l, a2
	move.b	d2, (a2,d1.w)
	lea	(OBJ_TILESLOT).l, a2
	tst.b	(a2,d1.w)
	bmi.s	GenObjStageTile_bx
	bsr	GenPoolFree
GenObjStageTile_bx:
	movem.l	(sp)+, d0-d2/a0-a3
	rts
GenObjStageTile_cp:
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	movem.l	(sp)+, d0-d2/a0-a3
	rts

; a2 = OBJ_LUT row for key d2 (nonzero). Keeps d2.
GenLutOf:
	move.w	d2, -(sp)
	andi.w	#$000F, d2
	subq.w	#1, d2
	lsl.w	#4, d2
	lea	(OBJ_LUT).l, a2
	adda.w	d2, a2
	move.w	(sp)+, d2
	rts

; GenObjTilesDma helper (v-blank): SNES tile d6, source a0, VRAM address d0.
GenObjTileUp:
	movem.l	d0-d6/a0-a2, -(sp)
	move.w	d0, d3				; VRAM address
	move.w	d6, d1
	andi.w	#$1FF, d1
	bsr	GenObjWantKey
	tst.b	d2
	bmi.s	GenObjTileUp_bake
	lea	(OBJ_TILESTATE).l, a2
	tst.b	d2
	beq.s	GenObjTileUp_plain
GenObjTileUp_key:
	bsr	GenPoolSlot			; a1 = pool copy (new original)
	beq.s	GenObjTileUp_full
	move.b	d2, (a2,d1.w)
	moveq	#8-1, d0
GenObjTileUp_c:	move.l	(a0)+, (a1)+
	dbf	d0, GenObjTileUp_c
	lea	-32(a1), a0
	bsr	GenLutOf
	lea	(OBJ_TMP).l, a1
	bsr	GenRecolor
	movea.l	a1, a0
	bra.s	GenObjTileUp_dma
GenObjTileUp_full:
GenObjTileUp_plain:
	clr.b	(a2,d1.w)
	bsr	GenPoolFree			; VRAM gets the original: no copy needed
	bra.s	GenObjTileUp_dma
GenObjTileUp_bake:				; a2 = remap: upload it remapped, no pool copy
	lea	(OBJ_TMP).l, a1
	bsr	GenRecolor
	movea.l	a1, a0
	lea	(OBJ_TILESTATE).l, a2
	move.b	d2, (a2,d1.w)
	bsr	GenPoolFree
GenObjTileUp_dma:
	move.w	d3, d0
	moveq	#32, d4
	bsr	GenDma
	movem.l	(sp)+, d0-d6/a0-a2
	rts

; v-blank: bring queued tiles to their OBJ_TILESTATE key while v-blank budget remains.
GenRecolorQueue:
	lea	(OBJ_RQ).l, a3
	move.w	(a3)+, d7
	beq	GenRecolorQueue_x
	cmpi.w	#OBJ_RQ_MAX, d7
	bls.s	GenRecolorQueue_n
	moveq	#OBJ_RQ_MAX, d7
GenRecolorQueue_n:	subq.w	#1, d7
GenRecolorQueue_e:
	tst.b	(GEN_DISP_OFF).l		; active display: stop before v-blank ends
	bne.s	GenRecolorQueue_ok
	move.b	(VDP_CTRL+4).l, d0
	cmpi.b	#$E0, d0
	blo	GenRecolorQueue_defer
	cmpi.b	#$EC, d0
	bhs	GenRecolorQueue_defer
GenRecolorQueue_ok:
	move.w	(a3)+, d1			; tile
	lea	(OBJ_TILESTATE).l, a4
	moveq	#0, d2
	move.b	(a4,d1.w), d2
	bmi	GenRecolorQueue_bk		; baked: convert to the new section
	bsr	GenObjTileAddr			; d0 = VRAM address
	move.w	d0, d3
	lea	(OBJ_TILESLOT).l, a0
	tst.w	d2
	beq.s	GenRecolorQueue_restore
	tst.b	(a0,d1.w)			; first time: keep the original from VRAM
	bne.s	GenRecolorQueue_have
	bsr	GenPoolSlot
	beq.s	GenRecolorQueue_none
	bsr	GenVramRead32
	movea.l	a1, a0
	bsr	GenObjTileMask
	bra.s	GenRecolorQueue_rc
GenRecolorQueue_have:
	bsr	GenPoolSlot
GenRecolorQueue_rc:
	movea.l	a1, a0
	bsr	GenLutOf
	lea	(OBJ_TMP).l, a1
	bsr	GenRecolor
	movea.l	a1, a0
	bra.s	GenRecolorQueue_up
GenRecolorQueue_none:				; no pool slot even after eviction: stays
	clr.b	(a4,d1.w)			; original, retried by the next tile pass
	bra.s	GenRecolorQueue_nx
GenRecolorQueue_bk:				; baked tile, section changed: convert it in VRAM
	jsr	GenObjBakeTrans
	beq.s	GenRecolorQueue_nx
	move.b	d2, (a4,d1.w)
	bsr	GenObjTileAddr
	move.w	d0, d3
	lea	(OBJ_TMP).l, a1
	bsr	GenVramRead32
	movea.l	a1, a0
	bsr	GenRecolor
	bra.s	GenRecolorQueue_up
GenRecolorQueue_restore:
	tst.b	(a0,d1.w)
	beq.s	GenRecolorQueue_nx		; already original
	bsr	GenPoolSlot
	movea.l	a1, a0
	bsr	GenPoolFree
GenRecolorQueue_up:
	move.w	d3, d0
	moveq	#32, d4
	movem.l	d7/a3, -(sp)
	bsr	GenDma
	movem.l	(sp)+, d7/a3
GenRecolorQueue_nx:
	dbf	d7, GenRecolorQueue_e
	clr.w	(OBJ_RQ).l
GenRecolorQueue_x:
	rts
GenRecolorQueue_defer:				; keep the d7+1 unprocessed tiles for next v-blank
	lea	(OBJ_RQ).l, a0
	move.w	d7, d0
	addq.w	#1, d0
	move.w	d0, (a0)+
GenRecolorQueue_cp:
	move.w	(a3)+, (a0)+
	dbf	d7, GenRecolorQueue_cp
	rts

; GenRamInit: nothing recolored, palettes unknown.
GenRecolorInit:
	lea	(OBJ_TILESTATE).l, a0
	move.w	#512/4-1, d0
GenRecolorInit_s:	clr.l	(a0)+
	dbf	d0, GenRecolorInit_s
	lea	(OBJ_TILESLOT).l, a0
	move.w	#512/4-1, d0
GenRecolorInit_l:	clr.l	(a0)+
	dbf	d0, GenRecolorInit_l
	lea	(OBJ_TILEPAL).l, a0
	move.w	#512/4-1, d0
GenRecolorInit_p:	move.l	#-1, (a0)+
	dbf	d0, GenRecolorInit_p
	lea	(OBJ_TILEMASK).l, a0
	move.w	#512/2-1, d0
GenRecolorInit_m:	clr.l	(a0)+
	dbf	d0, GenRecolorInit_m
	lea	(OBJ_POOLUSE).l, a0
	moveq	#OBJ_POOL_N/4-1, d0
GenRecolorInit_u:	clr.l	(a0)+
	dbf	d0, GenRecolorInit_u
	clr.l	(OBJ_KEY).l
	clr.l	(OBJ_KEY+4).l
	clr.l	(OBJ_GEN).l
	clr.l	(OBJ_GEN+4).l
	lea	(OBJ_LUTDIFF).l, a0
	clr.l	(a0)+
	clr.l	(a0)+
	clr.l	(a0)+
	clr.l	(a0)+
	lea	(OBJ_SHCACHE).l, a0
	clr.l	(a0)+
	clr.l	(a0)+
	clr.w	(a0)+
	clr.w	(OBJ_NPOOL).l
	clr.w	(OBJ_RQ).l
	clr.b	(OBJ_PASS).l
	st	(OBJ_PFAIL).l
	clr.b	(OBJ_DIRTY).l
	clr.b	(OBJ_SETTLE).l
	rts

; Reset shared-palette cache on plan switch (GenSetPlan).
GenObjPlanReset:
	movem.l	a0, -(sp)
	lea	(OBJ_SHCACHE).l, a0
	clr.l	(a0)+
	clr.l	(a0)+
	clr.w	(a0)+
	tst.b	(GEN_DYNOBJ).l
	bne.s	GenObjPlanReset_x
	clr.l	(OBJ_KEY).l
	clr.l	(OBJ_KEY+4).l
	lea	(OBJ_LUTDIFF).l, a0
	clr.l	(a0)+
	clr.l	(a0)+
	clr.l	(a0)+
	clr.l	(a0)+
	st	(OBJ_DIRTY).l
GenObjPlanReset_x:
	movem.l	(sp)+, a0
	rts

; GenSprites (main): note each visible sprite tile's palette; queue the tiles whose
; key is wrong. Runs immediately when OBJ_DIRTY is set, else every 4th game frame.
GenTilePass:
	tst.b	(OBJ_DIRTY).l
	bne.s	GenTilePass_now
	moveq	#7, d0				; every 8th game frame (OBJ_DIRTY triggers immediately on
	and.b	(GEN_OBJTICK).l, d0		; palette/LUT changes; uploads are recolored as they happen)
	bne	GenTilePass_x
GenTilePass_now:
	clr.b	(OBJ_DIRTY).l
	addq.b	#1, (OBJ_PASS).l		; pass counter (pool slot ages)
	lea	(OBJ_KEY).l, a4
	move.l	(a4), d0
	or.l	4(a4), d0
	bne.s	GenTilePass_go
	tst.w	(OBJ_NPOOL).l
	beq	GenTilePass_x
GenTilePass_go:
	jsr	GenObjBakeCur			; OBJ_BAKECUR = state a baked tile has when current
	lea	(OBJ_TILESTATE).l, a2		; list entries (palette in x bits 9-11) in OAM
	lea	(OBJ_TILEMASK).l, a3		; order: HUD part [GEN_FHUD, n) first, then
	lea	(OBJ_TILEPAL).l, a6		; the objects [0, GEN_FHUD)
	moveq	#0, d0
	move.w	(GEN_FHUD).l, d0
	move.w	(GEN_FCOUNT).l, d7
	sub.w	d0, d7				; HUD entries
	lsl.w	#3, d0
	lea	(GEN_SPRLIST).l, a0
	adda.w	d0, a0
	move.w	(GEN_FHUD).l, -(sp)		; then the objects
	subq.w	#1, d7
	bpl.s	GenTilePass_e
	bra	GenTilePass_seg
GenTilePass_e:
	moveq	#0, d5
	move.b	2(a0), d5			; size bits: nonzero = 16x16
	moveq	#0, d4
	move.b	6(a0), d4
	lsr.w	#1, d4
	andi.w	#7, d4				; palette
	move.w	4(a0), d3
	andi.w	#$1FF, d3
	add.w	d3, d3
	lea	GenFuseInv, a1
	move.w	(a1,d3.w), d3			; SNES tile
	tst.b	(a4,d4.w)			; fast path: palette shown exactly and none of
	bne	GenTilePass_fb			; the sprite's tiles still recolored
	movea.l	a2, a1
	adda.w	d3, a1
	tst.b	(a1)
	bne.s	GenTilePass_slow
	tst.b	d5
	beq	GenTilePass_n
	move.b	1(a1), d0
	or.b	16(a1), d0
	or.b	17(a1), d0
	btst	#3, d5				; 32x16 (GenSprMerge): SNES tiles +2,+3,+18,+19 too
	beq.s	GenTilePass_f16
	or.b	2(a1), d0
	or.b	3(a1), d0
	or.b	18(a1), d0
	or.b	19(a1), d0
GenTilePass_f16:	tst.b	d0
	beq	GenTilePass_n
	bra.s	GenTilePass_slow
GenTilePass_fb:					; palette approximated: done if every tile is baked
	movea.l	a2, a1				; for the current section (objbake.asm)
	adda.w	d3, a1
	move.b	(OBJ_BAKECUR).l, d0
	beq.s	GenTilePass_slow
	cmp.b	(a1), d0
	bne.s	GenTilePass_slow
	tst.b	d5
	beq	GenTilePass_n
	cmp.b	1(a1), d0
	bne.s	GenTilePass_slow
	cmp.b	16(a1), d0
	bne.s	GenTilePass_slow
	cmp.b	17(a1), d0
	bne.s	GenTilePass_slow
	btst	#3, d5
	beq	GenTilePass_n
	cmp.b	2(a1), d0
	bne.s	GenTilePass_slow
	cmp.b	3(a1), d0
	bne.s	GenTilePass_slow
	cmp.b	18(a1), d0
	bne.s	GenTilePass_slow
	cmp.b	19(a1), d0
	beq	GenTilePass_n
GenTilePass_slow:
	move.w	d4, d6
	add.w	d6, d6
	lea	(OBJ_LUTDIFF).l, a1
	move.w	(a1,d6.w), d6			; d6.w = OBJ_LUTDIFF[d4]
	move.w	d3, d0
	bsr.s	GenTilePass_t
	tst.b	d5
	beq.s	GenTilePass_n
	move.w	d3, d0
	addq.w	#1, d0
	bsr.s	GenTilePass_t
	move.w	d3, d0
	addi.w	#16, d0
	bsr.s	GenTilePass_t
	move.w	d3, d0
	addi.w	#17, d0
	bsr.s	GenTilePass_t
	btst	#3, d5
	beq.s	GenTilePass_n
	addq.w	#2, d3				; 32x16: the right block
	bsr.s	GenTilePass_t4
	subq.w	#2, d3
GenTilePass_n:	addq.l	#8, a0
	dbf	d7, GenTilePass_e
GenTilePass_seg:
	move.w	(sp)+, d7			; second segment: the object entries
	bmi.s	GenTilePass_x			; (done: -1 marks the end)
	move.w	#-1, -(sp)
	lea	(GEN_SPRLIST).l, a0
	subq.w	#1, d7
	bpl	GenTilePass_e
	addq.l	#2, sp
GenTilePass_x:	rts

GenTilePass_t4:	move.w	d3, d0
	bsr.s	GenTilePass_t
	move.w	d3, d0
	addq.w	#1, d0
	bsr.s	GenTilePass_t
	move.w	d3, d0
	addi.w	#16, d0
	bsr.s	GenTilePass_t
	move.w	d3, d0
	addi.w	#17, d0				; (falls into GenTilePass_t)

; tile d0, palette d4, d6.w = OBJ_LUTDIFF[d4], a2=OBJ_TILESTATE, a3=OBJ_TILEMASK, a6=OBJ_TILEPAL.
; Keeps d3-d7/a0/a2-a6.
GenTilePass_t:
	andi.w	#$1FF, d0
	move.b	d4, (a6,d0.w)
	tst.b	(a2,d0.w)
	beq.s	GenTilePass_ns
	bmi.s	GenTilePass_bk			; baked (objbake.asm)
	lea	(OBJ_TILESLOT).l, a1		; recolored tile drawn: its pool slot is in use
	moveq	#0, d1
	move.b	(a1,d0.w), d1
	beq.s	GenTilePass_ns
	lea	(OBJ_SLOTSEEN-1).l, a1
	move.b	(OBJ_PASS).l, (a1,d1.w)
GenTilePass_ns:
	moveq	#0, d1
	move.b	(a4,d4.w), d1			; wanted key
	beq.s	GenTilePass_cmp
	move.w	d0, d2
	add.w	d2, d2
	move.w	(a3,d2.w), d2
	beq.s	GenTilePass_cmp			; mask 0 (unknown): recolor to be safe
	and.w	d6, d2
	bne.s	GenTilePass_cmp
	moveq	#0, d1				; tile uses only identity-mapped colors -> plain!
GenTilePass_cmp:
	cmp.b	(a2,d0.w), d1
	beq.s	GenTilePass_tx
	lea	(OBJ_RQ).l, a1
	move.w	sr, -(sp)			; append atomically (v-blank empties the queue)
	move.w	#$2700, sr
	move.w	(a1), d2
	cmpi.w	#OBJ_RQ_MAX, d2
	bhs.s	GenTilePass_full		; full: retry next frame
	move.b	d1, (a2,d0.w)
	addq.w	#1, (a1)
	add.w	d2, d2
	move.w	d0, 2(a1,d2.w)
GenTilePass_full:
	move.w	(sp)+, sr
GenTilePass_tx:	rts
GenTilePass_bk:					; baked tile: queue it if baked for another section
	move.w	d0, d1
	move.b	(a2,d1.w), d2
	cmp.b	(OBJ_BAKECUR).l, d2
	beq.s	GenTilePass_tx			; baked for this section
	lea	(OBJ_RQ).l, a1
	move.w	sr, -(sp)
	move.w	#$2700, sr
	move.w	(a1), d2
	cmpi.w	#OBJ_RQ_MAX, d2
	bhs.s	GenTilePass_full
	addq.w	#1, (a1)
	add.w	d2, d2
	move.w	d1, 2(a1,d2.w)
	bra.s	GenTilePass_full

; ---------------------------------------------------------------------------
; GenObjSharedL1: runtime tile-mask-weighted Joint Shared Line 1 + LUT builder.
; Called from GenObjDyn when active palette set changes, dominant switches, or
; every 8th game frame.
; In: d5.b = active non-(1,pinned) palette mask, d7.b = dominant switched flag.
; ---------------------------------------------------------------------------
GenAddTileMaskWt:
	movem.l	d0/a1, -(sp)
	andi.w	#$1FF, d0
	add.w	d0, d0
	lea	(OBJ_TILEMASK).l, a1
	move.w	(a1,d0.w), d0
	lsr.w	#1, d0				; shift out bit 0 (transparent)
	beq.s	GenAddTileMaskWt_x
	lea	2(a2), a1			; index 1..15 weights
GenAddTileMaskWt_b:
	lsr.w	#1, d0
	bcc.s	GenAddTileMaskWt_n
	addq.w	#1, (a1)
GenAddTileMaskWt_n:
	addq.l	#2, a1
	tst.w	d0
	bne.s	GenAddTileMaskWt_b
GenAddTileMaskWt_x:
	movem.l	(sp)+, d0/a1
	rts

GenObjSharedL1:
	movem.l	d0-d7/a0-a6, -(sp)
	move.b	d5, (OBJ_ACTMASK).l
	; ---- 1. Fast cache check BEFORE scanning OAM: (active_mask, cgram_sum, l23_sum, dom) ----
	moveq	#1, d0
	bsr	GenPalSum
	move.w	d0, d2				; d2 = cgram_sum
	moveq	#0, d1
GenObjSharedL1_cs:
	btst	d1, d5
	beq.s	GenObjSharedL1_csn
	move.w	d1, d0
	bsr	GenPalSum
	rol.w	#1, d2
	add.w	d0, d2
GenObjSharedL1_csn:
	addq.w	#1, d1
	cmpi.w	#8, d1
	blo.s	GenObjSharedL1_cs

	bsr	GenLineSum
	move.w	d0, d4				; d4 = l23_sum
	moveq	#0, d6
	move.b	(GEN_OBJL1).l, d6		; d6 = dominant palette
	moveq	#0, d1
	move.b	d5, d1
	lea	(OBJ_SHCACHE).l, a0
	tst.b	d7
	bne.s	GenObjSharedL1_upd
	cmp.w	(a0), d1
	bne.s	GenObjSharedL1_upd
	cmp.w	2(a0), d2
	bne.s	GenObjSharedL1_upd
	cmp.w	6(a0), d4
	bne.s	GenObjSharedL1_upd
	cmp.w	8(a0), d6
	beq	GenObjSharedL1_done		; nothing changed -> 0 OAM/LUT work!
GenObjSharedL1_upd:
	move.w	d1, (a0)
	move.w	d2, 2(a0)
	move.w	d4, 6(a0)
	move.w	d6, 8(a0)

	; ---- 2. Cache missed: accumulate per-index tile weights OBJ_IDXWT ----
	lea	(OBJ_IDXWT).l, a0
	moveq	#64-1, d0
GenObjSharedL1_cw:
	clr.l	(a0)+
	dbf	d0, GenObjSharedL1_cw
	lea	(GEN_SPRLIST).l, a0		; list entries (palette in x bits 9-11)
	move.w	(GEN_FCOUNT).l, d6
	subq.w	#1, d6
	bmi	GenObjSharedL1_oe
GenObjSharedL1_oam:
	moveq	#0, d1
	move.b	6(a0), d1
	lsr.w	#1, d1
	andi.w	#7, d1				; d1 = palette p
	btst	d1, d5
	beq.s	GenObjSharedL1_onx
	move.b	2(a0), d4			; size bits: nonzero = 16x16
	move.w	4(a0), d3
	andi.w	#$1FF, d3
	add.w	d3, d3
	lea	GenFuseInv, a2
	move.w	(a2,d3.w), d3			; d3 = 9-bit SNES tile
	lsl.w	#5, d1
	lea	(OBJ_IDXWT).l, a2
	adda.w	d1, a2				; a2 = &OBJ_IDXWT[p][0]
	move.w	d3, d0
	bsr	GenAddTileMaskWt
	tst.b	d4
	beq.s	GenObjSharedL1_onx
	move.w	d3, d0
	addq.w	#1, d0
	bsr	GenAddTileMaskWt
	move.w	d3, d0
	addi.w	#16, d0
	bsr	GenAddTileMaskWt
	move.w	d3, d0
	addi.w	#17, d0
	bsr	GenAddTileMaskWt
	btst	#3, d4				; 32x16 (GenSprMerge): the right block
	beq.s	GenObjSharedL1_onx
	move.w	d3, d0
	addq.w	#2, d0
	bsr	GenAddTileMaskWt
	move.w	d3, d0
	addq.w	#3, d0
	bsr	GenAddTileMaskWt
	move.w	d3, d0
	addi.w	#18, d0
	bsr	GenAddTileMaskWt
	move.w	d3, d0
	addi.w	#19, d0
	bsr	GenAddTileMaskWt
GenObjSharedL1_onx:
	addq.l	#8, a0
	dbf	d6, GenObjSharedL1_oam
GenObjSharedL1_oe:

	; Fallback: if an active palette had 0 mask bits across all its tiles, set weights 1..15 = 1
	moveq	#0, d1
GenObjSharedL1_fbp:
	btst	d1, d5
	beq.s	GenObjSharedL1_fbn
	move.w	d1, d0
	lsl.w	#5, d0
	lea	(OBJ_IDXWT+2).l, a0
	adda.w	d0, a0
	movea.l	a0, a1
	moveq	#0, d2
	moveq	#15-1, d0
GenObjSharedL1_fbc:
	or.w	(a0)+, d2
	dbf	d0, GenObjSharedL1_fbc
	tst.w	d2
	bne.s	GenObjSharedL1_fbn
	moveq	#15-1, d0
GenObjSharedL1_fbf:
	move.w	#1, (a1)+
	dbf	d0, GenObjSharedL1_fbf
GenObjSharedL1_fbn:
	addq.w	#1, d1
	cmpi.w	#8, d1
	blo.s	GenObjSharedL1_fbp

	; Save previous GEN_SLOTSRC+16..31 in OBJ_OLDL1
	lea	(GEN_SLOTSRC+16).l, a0
	lea	(OBJ_OLDL1).l, a1
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+

	; Fixed line 1 (objfix.asm): keep its colours, only map the palettes onto it
	tst.l	(GEN_OBJFIX).l
	bne	GenObjSharedL1_eval

	; ---- 4. Joint 2-pass shared Line-1 fit + line assignment ----
	move.b	d5, (OBJ_L1MASK).l
	clr.b	(OBJ_PASSNO).l
GenObjSharedL1_pass:
	; 4a. Choose anchor palette d_pal (OBJ_CURDOM) inside OBJ_L1MASK
	move.b	(OBJ_L1MASK).l, d4
	moveq	#0, d0
	move.b	(GEN_OBJL1).l, d0
	cmpi.b	#8, d0
	bhs.s	GenObjSharedL1_fdom
	btst	d0, d4
	bne.s	GenObjSharedL1_hdom
GenObjSharedL1_fdom:
	lea	(GEN_OBJAREAP).l, a0
	moveq	#0, d0
	moveq	#-1, d2
	moveq	#0, d1
GenObjSharedL1_fdl:
	btst	d1, d4
	beq.s	GenObjSharedL1_fdn
	move.w	d1, d3
	add.w	d3, d3
	cmp.w	(a0,d3.w), d2
	bge.s	GenObjSharedL1_fdn
	move.w	(a0,d3.w), d2
	move.w	d1, d0
GenObjSharedL1_fdn:
	addq.w	#1, d1
	cmpi.w	#8, d1
	blo.s	GenObjSharedL1_fdl
GenObjSharedL1_hdom:
	move.w	d0, (OBJ_CURDOM).l

	; 4b. Check if all palettes in OBJ_L1MASK have identical colors 1..15 to d_pal
	moveq	#0, d1
GenObjSharedL1_idchk:
	btst	d1, d4
	beq.s	GenObjSharedL1_idnx
	cmp.w	d0, d1
	beq.s	GenObjSharedL1_idnx
	bsr	GenPalSame01
	bne.s	GenObjSharedL1_multi
GenObjSharedL1_idnx:
	addq.w	#1, d1
	cmpi.w	#8, d1
	blo.s	GenObjSharedL1_idchk
	; Single unique palette on Line 1: fill GEN_SLOTSRC+16..31 with $80 + d_pal*16 + 0..15
	lea	(GEN_SLOTSRC+16).l, a0
	lsl.w	#4, d0
	addi.w	#$80, d0
	moveq	#16-1, d1
GenObjSharedL1_s1l:
	move.b	d0, (a0)+
	addq.w	#1, d0
	dbf	d1, GenObjSharedL1_s1l
	bra	GenObjSharedL1_eval

GenObjSharedL1_multi:
	; 4c. Gather deduplicated candidate colors across palettes in OBJ_L1MASK (d_pal first, then by area)
	move.b	d4, d6				; d6 = remaining palettes in OBJ_L1MASK
	move.w	(OBJ_CURDOM).l, d1		; start with d_pal
	bclr	d1, d6
	moveq	#0, d7				; d7 = M (candidate count)
GenObjSharedL1_gp:
	; Process palette d1: indices 1..15
	move.w	d1, d0
	lsl.w	#5, d0
	lea	(OBJ_IDXWT+2).l, a0
	adda.w	d0, a0				; a0 = &OBJ_IDXWT[d1][1]
	lea	(W+$0402).w, a1
	adda.w	d0, a1				; a1 = &CGRAM[$80 + d1*16 + 1]
	move.w	d1, d2
	lsl.w	#4, d2
	addi.w	#$81, d2			; d2 = CGRAM index $80 + d1*16 + i
	moveq	#15-1, d3
GenObjSharedL1_gi:
	move.w	(a0)+, d4			; d4 = wt
	beq.s	GenObjSharedL1_gin
	move.b	1(a1), d0
	lsl.w	#8, d0
	move.b	(a1), d0
	andi.w	#$7FFF, d0			; d0 = BGR555 color w
	; Search existing candidates 0..d7-1
	lea	(OBJ_CANDW).l, a2
	lea	(OBJ_CANDWT).l, a3
	move.w	d7, d1
	beq.s	GenObjSharedL1_gnew
	subq.w	#1, d1
GenObjSharedL1_gs:
	cmp.w	(a2)+, d0
	beq.s	GenObjSharedL1_ghit
	addq.l	#2, a3
	dbf	d1, GenObjSharedL1_gs
	bra.s	GenObjSharedL1_gnew
GenObjSharedL1_ghit:
	add.w	d4, (a3)
	bra.s	GenObjSharedL1_gin
GenObjSharedL1_gnew:
	move.w	d7, d1
	add.w	d1, d1
	lea	(OBJ_CANDW).l, a2
	move.w	d0, (a2,d1.w)
	lea	(OBJ_CANDWT).l, a3
	move.w	d4, (a3,d1.w)
	lea	(OBJ_CANDIDX).l, a2
	move.b	d2, (a2,d7.w)
	addq.w	#1, d7
GenObjSharedL1_gin:
	addq.l	#2, a1
	addq.w	#1, d2
	dbf	d3, GenObjSharedL1_gi

	; Next palette in d6 with largest GEN_OBJAREA
	tst.b	d6
	beq.s	GenObjSharedL1_gdone
	lea	(GEN_OBJAREAP).l, a0
	moveq	#-1, d2				; best area
	moveq	#0, d1				; best pal
	moveq	#0, d0
GenObjSharedL1_gnp:
	btst	d0, d6
	beq.s	GenObjSharedL1_gnn
	move.w	d0, d3
	add.w	d3, d3
	cmp.w	(a0,d3.w), d2
	bge.s	GenObjSharedL1_gnn
	move.w	(a0,d3.w), d2
	move.w	d0, d1
GenObjSharedL1_gnn:
	addq.w	#1, d0
	cmpi.w	#8, d0
	blo.s	GenObjSharedL1_gnp
	bclr	d1, d6
	bra	GenObjSharedL1_gp

GenObjSharedL1_gdone:
	; 4d. Select up to 15 colors (d6 = n_chosen) into OBJ_CHOSENW / OBJ_CHOSENI
	cmpi.w	#15, d7
	bhi.s	GenObjSharedL1_greedy
	; M <= 15: take all M colors
	move.w	d7, d6
	beq	GenObjSharedL1_anchor
	lea	(OBJ_CANDW).l, a0
	lea	(OBJ_CANDIDX).l, a1
	lea	(OBJ_CHOSENW).l, a2
	lea	(OBJ_CHOSENI).l, a3
	move.w	d7, d0
	subq.w	#1, d0
GenObjSharedL1_allc:
	move.w	(a0)+, (a2)+
	move.b	(a1)+, (a3)+
	dbf	d0, GenObjSharedL1_allc
	bra	GenObjSharedL1_anchor

GenObjSharedL1_greedy:
	; Find seed 0 = argmax_k OBJ_CANDWT[k]
	lea	(OBJ_CANDWT).l, a0
	moveq	#0, d0				; k
	moveq	#0, d1				; best_k
	moveq	#0, d2				; best_wt
GenObjSharedL1_s0:
	cmp.w	(a0)+, d2
	bhs.s	GenObjSharedL1_s0n
	move.w	-2(a0), d2
	move.w	d0, d1
GenObjSharedL1_s0n:
	addq.w	#1, d0
	cmp.w	d7, d0
	blo.s	GenObjSharedL1_s0

	lea	(OBJ_CANDIDX).l, a0
	move.b	(a0,d1.w), (OBJ_CHOSENI).l
	add.w	d1, d1
	lea	(OBJ_CANDW).l, a0
	move.w	(a0,d1.w), d2			; d2 = seed0 color
	move.w	d2, (OBJ_CHOSENW).l
	moveq	#1, d6				; d6 = n_chosen = 1

	; Initialize OBJ_CANDD[k] = GenColDist(OBJ_CANDW[k], d2)
	lea	(OBJ_CANDW).l, a0
	lea	(OBJ_CANDD).l, a1
	move.w	d7, d3
	subq.w	#1, d3
GenObjSharedL1_id:
	move.w	(a0)+, d1
	bsr	GenColDist
	move.w	d0, (a1)+
	dbf	d3, GenObjSharedL1_id

GenObjSharedL1_glp:
	cmpi.w	#15, d6
	bhs	GenObjSharedL1_anchor
	; Find best = argmax_k (OBJ_CANDD[k] * OBJ_CANDWT[k])
	lea	(OBJ_CANDD).l, a0
	lea	(OBJ_CANDWT).l, a1
	moveq	#0, d0				; k
	moveq	#0, d1				; best_k
	moveq	#0, d2				; best_score (32-bit)
GenObjSharedL1_gf:
	move.w	(a0)+, d3
	mulu.w	(a1)+, d3			; d3.l = min_d * wt
	cmp.l	d2, d3
	bls.s	GenObjSharedL1_gfn
	move.l	d3, d2
	move.w	d0, d1
GenObjSharedL1_gfn:
	addq.w	#1, d0
	cmp.w	d7, d0
	blo.s	GenObjSharedL1_gf

	tst.l	d2				; max min_d == 0 -> all remaining have dist 0
	beq	GenObjSharedL1_anchor
	lea	(OBJ_CANDIDX).l, a0
	lea	(OBJ_CHOSENI).l, a1
	move.b	(a0,d1.w), (a1,d6.w)
	add.w	d1, d1
	lea	(OBJ_CANDW).l, a0
	move.w	(a0,d1.w), d2			; d2 = wb (newly chosen color)
	move.w	d6, d0
	add.w	d0, d0
	lea	(OBJ_CHOSENW).l, a1
	move.w	d2, (a1,d0.w)
	addq.w	#1, d6

	; Update OBJ_CANDD[k] = min(OBJ_CANDD[k], GenColDist(OBJ_CANDW[k], wb))
	lea	(OBJ_CANDW).l, a0
	lea	(OBJ_CANDD).l, a1
	move.w	d7, d3
	subq.w	#1, d3
GenObjSharedL1_gu:
	move.w	(a0)+, d1
	tst.w	(a1)
	beq.s	GenObjSharedL1_gun
	bsr	GenColDist
	cmp.w	(a1), d0
	bhs.s	GenObjSharedL1_gun
	move.w	d0, (a1)
GenObjSharedL1_gun:
	addq.l	#2, a1
	dbf	d3, GenObjSharedL1_gu
	bra	GenObjSharedL1_glp

GenObjSharedL1_anchor:
	; 4e. Anchor-Slot Placement into GEN_SLOTSRC+16..31
	; Place any chosen color matching d_pal's used index i at slot i!
	move.w	(OBJ_CURDOM).l, d4		; d4 = d_pal
	move.w	d4, d0
	lsl.w	#4, d0
	addi.w	#$80, d0
	lea	(OBJ_NEWL1).l, a0
	move.b	d0, (a0)+			; slot 0 = $80 + d_pal*16
	moveq	#15-1, d1
GenObjSharedL1_acl:
	st	(a0)+				; slots 1..15 = $FF (unassigned)
	dbf	d1, GenObjSharedL1_acl

	move.w	d4, d0
	lsl.w	#5, d0
	lea	(OBJ_IDXWT+2).l, a0
	adda.w	d0, a0				; a0 = &OBJ_IDXWT[d_pal][1]
	lea	(W+$0402).w, a1
	adda.w	d0, a1				; a1 = &CGRAM[$80 + d_pal*16 + 1]
	lea	(OBJ_NEWL1+1).l, a2
	moveq	#0, d7				; d7 = bitmask of placed chosen indices 0..d6-1
	moveq	#1, d3				; slot i = 1..15
GenObjSharedL1_ap:
	tst.w	(a0)+
	beq.s	GenObjSharedL1_apn
	move.b	1(a1), d0
	lsl.w	#8, d0
	move.b	(a1), d0
	andi.w	#$7FFF, d0			; w = d_pal color i
	lea	(OBJ_CHOSENW).l, a3
	moveq	#0, d1				; j = 0..d6-1
GenObjSharedL1_aps:
	cmp.w	d6, d1
	bhs.s	GenObjSharedL1_apn
	cmp.w	(a3)+, d0
	bne.s	GenObjSharedL1_apsn
	btst	d1, d7
	bne.s	GenObjSharedL1_apsn
	bset	d1, d7
	move.w	d4, d0
	lsl.w	#4, d0
	addi.w	#$80, d0
	add.w	d3, d0
	move.b	d0, (a2)			; slot i = $80 + d_pal*16 + i
	bra.s	GenObjSharedL1_apn
GenObjSharedL1_apsn:
	addq.w	#1, d1
	bra.s	GenObjSharedL1_aps
GenObjSharedL1_apn:
	addq.l	#2, a1
	addq.l	#1, a2
	addq.w	#1, d3
	cmpi.w	#16, d3
	blo.s	GenObjSharedL1_ap

	; Fill remaining $FF slots in OBJ_NEWL1[1..15] with unplaced OBJ_CHOSENI[j]
	lea	(OBJ_NEWL1+1).l, a0
	lea	(OBJ_CHOSENI).l, a1
	moveq	#0, d1				; j = 0..d6-1
	moveq	#1, d3				; slot i = 1..15
GenObjSharedL1_af:
	cmpi.b	#$FF, (a0)
	bne.s	GenObjSharedL1_afn
GenObjSharedL1_afj:
	cmp.w	d6, d1
	bhs.s	GenObjSharedL1_affb
	btst	d1, d7
	beq.s	GenObjSharedL1_afput
	addq.w	#1, d1
	bra.s	GenObjSharedL1_afj
GenObjSharedL1_afput:
	bset	d1, d7
	move.b	(a1,d1.w), (a0)
	addq.w	#1, d1
	bra.s	GenObjSharedL1_afn
GenObjSharedL1_affb:
	move.w	d4, d0
	lsl.w	#4, d0
	addi.w	#$80, d0
	add.w	d3, d0
	move.b	d0, (a0)
GenObjSharedL1_afn:
	addq.l	#1, a0
	addq.w	#1, d3
	cmpi.w	#16, d3
	blo.s	GenObjSharedL1_af

	; Copy OBJ_NEWL1 into GEN_SLOTSRC+16..31
	lea	(OBJ_NEWL1).l, a0
	lea	(GEN_SLOTSRC+16).l, a1
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+

GenObjSharedL1_eval:
	; 4f. Map each active non-(1,pinned) palette onto shared Line 1 (or Line 0 if exact identity)
	move.b	(OBJ_ACTMASK).l, d5
	moveq	#0, d4				; d4 = palette p (0..7)
GenObjSharedL1_ep:
	btst	d4, d5
	beq.s	GenObjSharedL1_epn
	; First check if all used indices of p match Line 0 at their own index i
	; (not with baked tiles: those hold line-1 slots, so every palette stays on line 1)
	tst.l	(GEN_OBJBAKE).l
	bne.s	GenObjSharedL1_enb
	moveq	#0, d0
	move.w	d4, d1
	bsr	GenPalLineIdUsed
	beq.s	GenObjSharedL1_eid0
GenObjSharedL1_enb:
	; Next check if all used indices of p match Line 1 at their own index i
	moveq	#1, d0
	move.w	d4, d1
	bsr	GenPalLineIdUsed
	beq.s	GenObjSharedL1_eid1

	; Otherwise build weighted LUT against shared Line 1
	move.w	d4, d0
	lsl.w	#4, d0
	lea	(OBJ_BESTLUT).l, a1
	adda.w	d0, a1
	moveq	#1, d0
	move.w	d4, d1
	bsr	GenObjLutLW
	moveq	#1, d3
	cmpi.b	#PLAN_LAB, (GEN_PLAN).l	; scene plans (scene_plan.py, the lab and >= shop):
	beq.s	GenObjSharedL1_esc		; lines 2-3 hold sprite colours too: take the best line
	cmpi.b	#PLAN_SHOP, (GEN_PLAN).l
	blo.s	GenObjSharedL1_egot
GenObjSharedL1_esc:
	bsr	GenObjSceneLine
	bra.s	GenObjSharedL1_egot

GenObjSharedL1_eid0:
	moveq	#0, d3
	bra.s	GenObjSharedL1_eidf
GenObjSharedL1_eid1:
	moveq	#1, d3
GenObjSharedL1_eidf:
	move.w	d4, d0
	lsl.w	#4, d0
	lea	(OBJ_BESTLUT).l, a1
	adda.w	d0, a1
	moveq	#0, d0
GenObjSharedL1_eidl:
	move.b	d0, (a1)+
	addq.w	#1, d0
	cmpi.w	#16, d0
	blo.s	GenObjSharedL1_eidl

GenObjSharedL1_egot:
	lea	(OBJ_BESTL).l, a0
	move.b	d3, (a0,d4.w)
GenObjSharedL1_epn:
	addq.w	#1, d4
	cmpi.w	#8, d4
	blo.s	GenObjSharedL1_ep

GenObjSharedL1_commit:
	; ---- 5. Check if GEN_SLOTSRC+16..31 changed vs OBJ_OLDL1 ----
	lea	(OBJ_OLDL1).l, a0
	lea	(GEN_SLOTSRC+16).l, a1
	moveq	#4-1, d0
GenObjSharedL1_csl:
	cmpm.l	(a0)+, (a1)+
	bne.s	GenObjSharedL1_cschg
	dbf	d0, GenObjSharedL1_csl
	bra.s	GenObjSharedL1_cso
GenObjSharedL1_cschg:
	bset	#0, (GEN_FLAGS).l		; request CRAM upload
GenObjSharedL1_cso:

	; ---- 6. Commit GEN_LINEMAP+16, OBJ_LUT, OBJ_LUTDIFF, OBJ_KEY, OBJ_DIRTY ----
	clr.b	(OBJ_LINEMOD).l
	lea	(GEN_LINEMAP+16).l, a3
	; Always ensure Mega Man (palette GEN_MMPAL, normally 1) is exact on Line 0
	moveq	#0, d0
	move.b	(GEN_MMPAL).l, d0
	tst.b	(a3,d0.w)
	beq.s	GenObjSharedL1_mm0
	clr.b	(a3,d0.w)
	st	(OBJ_LINEMOD).l
GenObjSharedL1_mm0:
	lea	(OBJ_KEY).l, a0
	clr.b	(a0,d0.w)
	add.w	d0, d0
	lea	(OBJ_LUTDIFF).l, a0
	clr.w	(a0,d0.w)

	move.b	(OBJ_ACTMASK).l, d5
	moveq	#0, d4				; palette p = 0..7
GenObjSharedL1_cp:
	btst	d4, d5
	beq	GenObjSharedL1_cpn
	lea	(OBJ_BESTL).l, a0
	move.b	(a0,d4.w), d1			; best line
	cmp.b	(a3,d4.w), d1
	beq.s	GenObjSharedL1_clok
	move.b	d1, (a3,d4.w)
	st	(OBJ_LINEMOD).l
GenObjSharedL1_clok:
	; Build diff_mask (bits 1..15 where best_lut[i] != i) and check if any LUT entry changed
	move.w	d4, d0
	lsl.w	#4, d0
	lea	(OBJ_BESTLUT).l, a0
	adda.w	d0, a0
	lea	(OBJ_LUT).l, a1
	adda.w	d0, a1
	clr.b	(a1)+
	addq.l	#1, a0
	moveq	#0, d2				; d2.w = diff_mask
	moveq	#0, d3				; d3.b = lut changed
	moveq	#1, d1				; index i = 1..15
GenObjSharedL1_clut:
	move.b	(a0)+, d0
	cmp.b	(a1), d0
	beq.s	GenObjSharedL1_cleq
	moveq	#1, d3
GenObjSharedL1_cleq:
	move.b	d0, (a1)+
	cmp.b	d1, d0
	beq.s	GenObjSharedL1_clnx
	bset	d1, d2
GenObjSharedL1_clnx:
	addq.w	#1, d1
	cmpi.w	#16, d1
	blo.s	GenObjSharedL1_clut

	move.w	d4, d0
	add.w	d0, d0
	lea	(OBJ_LUTDIFF).l, a0
	move.w	d2, (a0,d0.w)
	lea	(OBJ_KEY).l, a2
	tst.w	d2
	bne.s	GenObjSharedL1_cneed
	; diff_mask == 0: palette is 100% identity on its line!
	tst.b	(a2,d4.w)
	beq.s	GenObjSharedL1_cpn
	clr.b	(a2,d4.w)
	st	(OBJ_DIRTY).l
	bra.s	GenObjSharedL1_cpn
GenObjSharedL1_cneed:
	tst.b	d3
	bne.s	GenObjSharedL1_cbump
	tst.b	(a2,d4.w)
	bne.s	GenObjSharedL1_cpn
GenObjSharedL1_cbump:
	lea	(OBJ_GEN).l, a0
	addq.b	#1, (a0,d4.w)
	move.b	(a0,d4.w), d0
	lsl.b	#4, d0
	move.b	d4, d1
	addq.b	#1, d1
	or.b	d1, d0
	move.b	d0, (a2,d4.w)
	st	(OBJ_DIRTY).l
GenObjSharedL1_cpn:
	addq.w	#1, d4
	cmpi.w	#8, d4
	blo	GenObjSharedL1_cp

	tst.b	(OBJ_LINEMOD).l
	beq.s	GenObjSharedL1_done
	bsr	GenObjAttrBuild
GenObjSharedL1_done:
	movem.l	(sp)+, d0-d7/a0-a6
	rts

; Preload 15 BGR555 colors of Genesis line d0.w (0..3) into OBJ_LINEW[1..15].
; Preserves all registers.
GenLoadLineW:
	movem.l	d0-d3/a0-a2, -(sp)
	move.w	d0, d3				; d3 = line
	cmpi.w	#1, d3				; fixed line 1 (objfix.asm)?
	bne.s	GenLoadLineW_nf
	move.l	(GEN_OBJFIX).l, d1
	beq.s	GenLoadLineW_nf
	movea.l	d1, a0
	addq.l	#2, a0
	lea	(OBJ_LINEW+2).l, a2
	moveq	#15-1, d2
GenLoadLineW_fx:
	move.w	(a0)+, d1
	andi.w	#$7FFF, d1
	move.w	d1, (a2)+
	dbf	d2, GenLoadLineW_fx
	movem.l	(sp)+, d0-d3/a0-a2
	rts
GenLoadLineW_nf:
	lsl.w	#4, d0
	lea	(GEN_SLOTSRC+1).l, a0
	adda.w	d0, a0
	lea	(W+$0300).w, a1
	lea	(OBJ_LINEW+2).l, a2
	moveq	#1, d2				; slot j = 1..15
GenLoadLineW_l:
	cmpi.w	#3, d3
	bne.s	GenLoadLineW_src
	cmpi.w	#14, d2
	blo.s	GenLoadLineW_src
	beq.s	GenLoadLineW_w
	clr.w	(a2)+				; line 3 slot 15: forced black
	addq.l	#1, a0
	bra.s	GenLoadLineW_n
GenLoadLineW_w:
	move.w	#$7FFF, (a2)+			; line 3 slot 14: forced white
	addq.l	#1, a0
	bra.s	GenLoadLineW_n
GenLoadLineW_src:
	moveq	#0, d0
	move.b	(a0)+, d0
	add.w	d0, d0
	move.b	1(a1,d0.w), d1
	lsl.w	#8, d1
	move.b	(a1,d0.w), d1
	andi.w	#$7FFF, d1
	move.w	d1, (a2)+
GenLoadLineW_n:
	addq.w	#1, d2
	cmpi.w	#16, d2
	blo.s	GenLoadLineW_l
	movem.l	(sp)+, d0-d3/a0-a2
	rts

; Z set when every used index (OBJ_IDXWT[d1][i] > 0) of OBJ palette d1.w has the
; exact same BGR555 color as slot i of Genesis line d0.w. Preserves d1-d7/a0-a6.
GenPalLineIdUsed:
	movem.l	d0-d3/a0-a2, -(sp)
	bsr	GenLoadLineW
	lsl.w	#5, d1
	lea	(OBJ_IDXWT+2).l, a0
	adda.w	d1, a0
	lea	(W+$0402).w, a1
	adda.w	d1, a1
	lea	(OBJ_LINEW+2).l, a2
	moveq	#15-1, d3
GenPalLineIdUsed_l:
	tst.w	(a0)+
	beq.s	GenPalLineIdUsed_n
	move.b	1(a1), d0
	lsl.w	#8, d0
	move.b	(a1), d0
	andi.w	#$7FFF, d0
	cmp.w	(a2), d0
	bne.s	GenPalLineIdUsed_no
GenPalLineIdUsed_n:
	addq.l	#2, a1
	addq.l	#2, a2
	dbf	d3, GenPalLineIdUsed_l
	movem.l	(sp)+, d0-d3/a0-a2
	ori.b	#$04, ccr			; Z set
	rts
GenPalLineIdUsed_no:
	movem.l	(sp)+, d0-d3/a0-a2
	andi.b	#$FB, ccr			; Z clear
	rts

; Scene plans: OBJ palette d1.w, its line-1 LUT at a1 with error d0.l. Tries lines
; 2 and 3 (GenObjLutLW); a better one replaces the LUT. Out: d3 = best line.
GenObjSceneLine:
	movem.l	d1-d2/d4/a0-a2, -(sp)
	move.l	d0, d4				; best error
	movea.l	a1, a2				; LUT
	lea	-16(sp), sp
	moveq	#2, d2
GenObjSceneLine_l:
	movea.l	sp, a1
	move.w	d2, d0
	bsr	GenObjLutLW
	cmp.l	d4, d0
	bhs.s	GenObjSceneLine_n
	move.l	d0, d4
	move.w	d2, d3
	move.l	(sp), (a2)
	move.l	4(sp), 4(a2)
	move.l	8(sp), 8(a2)
	move.l	12(sp), 12(a2)
GenObjSceneLine_n:
	addq.w	#1, d2
	cmpi.w	#4, d2
	blo.s	GenObjSceneLine_l
	lea	16(sp), sp
	movem.l	(sp)+, d1-d2/d4/a0-a2
	rts

; Weighted LUT for OBJ palette d1.w against Genesis line d0.w (0..3):
; writes 16-byte LUT at a1 (a1[0]=0, a1[i]=nearest slot 1..15, preferring slot i on ties),
; returns d0.l = sum_{i=1..15} dist(i, a1[i]) * OBJ_IDXWT[d1][i].
; Preserves d1-d7/a0-a6.
GenObjLutLW:
	movem.l	d1-d7/a0-a4, -(sp)
	bsr	GenLoadLineW
	lsl.w	#5, d1
	lea	(W+$0402).w, a0
	adda.w	d1, a0				; a0 = &CGRAM[$80 + p*16 + 1]
	lea	(OBJ_IDXWT+2).l, a3
	adda.w	d1, a3				; a3 = &OBJ_IDXWT[p][1]
	lea	(OBJ_LINEW).l, a4
	clr.b	(a1)+
	moveq	#0, d7				; d7.l = total weighted error
	moveq	#1, d6				; index i = 1..15
GenObjLutLW_i:
	move.b	1(a0), d1
	lsl.w	#8, d1
	move.b	(a0), d1
	andi.w	#$7FFF, d1
	addq.l	#2, a0
	; Prefer slot i first (short-circuits when slot i has distance 0!)
	move.w	d6, d5				; best slot = i
	move.w	d6, d0
	add.w	d0, d0
	move.w	(a4,d0.w), d2
	bsr	GenColDist
	move.w	d0, d4				; d4 = best dist
	beq.s	GenObjLutLW_got
	lea	2(a4), a2			; a2 = &OBJ_LINEW[1]
	moveq	#1, d3				; slot j = 1..15
GenObjLutLW_j:
	move.w	(a2)+, d2
	bsr	GenColDist
	cmp.w	d4, d0
	bhs.s	GenObjLutLW_jn
	move.w	d0, d4
	move.w	d3, d5
	tst.w	d4
	beq.s	GenObjLutLW_got
GenObjLutLW_jn:
	addq.w	#1, d3
	cmpi.w	#16, d3
	blo.s	GenObjLutLW_j
GenObjLutLW_got:
	move.b	d5, (a1)+
	move.w	(a3)+, d0			; wt = OBJ_IDXWT[p][i]
	mulu.w	d0, d4				; d4.l = best_dist * wt
	add.l	d4, d7
	addq.w	#1, d6
	cmpi.w	#16, d6
	blo.s	GenObjLutLW_i
	move.l	d7, d0
	movem.l	(sp)+, d1-d7/a0-a4
	rts

; Z set when OBJ palettes d0.w and d1.w have the same colors 1-15. Keeps registers.
GenPalSame01:
	movem.l	d0-d2/a0-a1, -(sp)
	lsl.w	#5, d0
	lea	(W+$0402).w, a0
	adda.w	d0, a0
	lsl.w	#5, d1
	lea	(W+$0402).w, a1
	adda.w	d1, a1
	moveq	#30-1, d2
GenPalSame01_l:	cmpm.b	(a0)+, (a1)+
	dbne	d2, GenPalSame01_l
	movem.l	(sp)+, d0-d2/a0-a1		; movem keeps the flags
	rts

; d0 = sum of OBJ palette d0's 16 CGRAM words. Keeps other registers.
GenPalSum:
	movem.l	d1-d2/a0, -(sp)
	lsl.w	#5, d0
	lea	(W+$0400).w, a0			; CGRAM $80 = OBJ palette 0
	adda.w	d0, a0
	moveq	#0, d0
	moveq	#16-1, d2			; 16 colour words (a cache key only)
GenPalSum_l:	add.w	(a0)+, d0
	rol.w	#3, d0
	dbf	d2, GenPalSum_l
	movem.l	(sp)+, d1-d2/a0
	rts

; d0 = sum of the source CGRAM indices of lines 2-3 (changes with sections).
GenLineSum:
	movem.l	d1-d2/a0, -(sp)
	lea	(GEN_SLOTSRC+32).l, a0
	moveq	#0, d0
	moveq	#32-1, d2
GenLineSum_l:	moveq	#0, d1
	move.b	(a0)+, d1
	add.w	d1, d0
	rol.w	#1, d0
	dbf	d2, GenLineSum_l
	movem.l	(sp)+, d1-d2/a0
	rts

; d0 = |dR|*3 + |dG|*4 + |dB|*2 between BGR555 colors d1 and d2. Keeps d1-d2.
GenColDist:
	movem.l	d1-d4, -(sp)
	move.w	d1, d3				; R * 3
	andi.w	#31, d3
	move.w	d2, d4
	andi.w	#31, d4
	sub.w	d4, d3
	bpl.s	GenColDist_r
	neg.w	d3
GenColDist_r:	move.w	d3, d0
	add.w	d3, d3
	add.w	d3, d0
	lsr.w	#5, d1				; G * 4
	lsr.w	#5, d2
	move.w	d1, d3
	andi.w	#31, d3
	move.w	d2, d4
	andi.w	#31, d4
	sub.w	d4, d3
	bpl.s	GenColDist_g
	neg.w	d3
GenColDist_g:	add.w	d3, d3
	add.w	d3, d3
	add.w	d3, d0
	lsr.w	#5, d1				; B * 2
	lsr.w	#5, d2
	andi.w	#31, d1
	andi.w	#31, d2
	sub.w	d2, d1
	bpl.s	GenColDist_b
	neg.w	d1
GenColDist_b:	add.w	d1, d1
	add.w	d1, d0
	movem.l	(sp)+, d1-d4
	rts
