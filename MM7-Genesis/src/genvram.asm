; ---------------------------------------------------------------------------
; NMI side of the video layer: SNES VRAM queues -> Genesis VRAM, palette plans.
; ---------------------------------------------------------------------------

BG3_TILE_BASE	equ	$7000/32	; Genesis tile of BG3 tile 0 (provisional; see PORTING.md)

; SNES VRAM word address d0 -> Genesis VRAM byte address d0, kind in d7:
; 0 = 4bpp tiles, 1 = BG3 2bpp tiles (Genesis size doubles), 2 = BG1/2 map,
; 3 = BG3 map, -1 = unmapped. Map kinds return the plane base in a4 and the
; word offset within the SNES map in d0.
GenVramKind:
	cmpi.w	#$0800, d0
	blo	GenVramKind_bg3chr
	cmpi.w	#$1000, d0
	blo	GenVramKind_bg3map
	cmpi.w	#$5000, d0
	blo	GenVramKind_bgchr
	cmpi.w	#$5800, d0
	blo	GenVramKind_mapa
	cmpi.w	#$6000, d0
	blo	GenVramKind_mapb
	subi.w	#$6000, d0			; sprite tiles at $8000
	add.w	d0, d0
	addi.w	#$8000, d0
	moveq	#0, d7
	rts
GenVramKind_bgchr:	subi.w	#$1000, d0
	add.w	d0, d0
	moveq	#0, d7
	rts
GenVramKind_bg3chr:
	lsl.w	#2, d0
	addi.w	#BG3_TILE_BASE*32, d0
	moveq	#1, d7
	rts
GenVramKind_bg3map:
	subi.w	#$0800, d0
	movea.w	#VRAM_WINDOW, a4
	moveq	#3, d7
	rts
GenVramKind_mapa:	subi.w	#$5000, d0
	movea.w	#VRAM_PLANE_A, a4
	moveq	#2, d7
	rts
GenVramKind_mapb:	subi.w	#$5800, d0
	movea.w	#VRAM_PLANE_B, a4
	moveq	#2, d7
	rts

; SNES map word offset d0 (64x32 map = two 32x32 halves) -> Genesis VRAM addr d0
GenMapAddr:
	move.w	d0, d2
	andi.w	#$001F, d2			; column within half
	btst	#10, d0
	beq	GenMapAddr_left
	cmpa.w	#VRAM_WINDOW, a4		; BG3 in 32x64 mode ($2109 size 2): the second
	bne	GenMapAddr_wide			; block is below and wraps onto the 32-row window
	btst	#0, (GEN_BG3SC).l
	beq	GenMapAddr_left
GenMapAddr_wide:
	addi.w	#32, d2
GenMapAddr_left:	lsr.w	#5, d0
	andi.w	#$001F, d0			; row
	cmpa.w	#VRAM_WINDOW, a4
	bne	GenMapAddr_scrolls
	addq.w	#4, d2				; window can't scroll: centre the 256 px playfield
	andi.w	#63, d2
	cmpi.w	#4, d2				; columns 0-3 are the black left margin
	blo.s	GenMapAddr_dummy
	cmpi.w	#40, d2				; columns 40-63 hold off-screen font/border tiles
	bhs.s	GenMapAddr_dummy
	cmpi.w	#28, d0				; rows 28-31 hold MARGIN_TILE ($DE00-$DFFF)
	bhs.s	GenMapAddr_dummy
	tst.b	(GEN_BOX).l			; stage text box: BG3 rows 0-19 go to the hidden
	beq.s	GenMapAddr_scrolls		; window rows 0-19 unchanged (GenBoxCompose copies
	cmpi.w	#BOX_ROW, d0			; the visible part to rows 20-27); rows 20+ dropped
	bhs.s	GenMapAddr_dummy
	tst.b	(GEN_BOXUP).l			; box at the top: rows 0-7 are the box, no copy
	bne.s	GenMapAddr_dbox
	st	(GEN_BOXDIRTY).l
	move.l	d1, -(sp)
	move.l	(GEN_BOXROWS).l, d1
	bset	d0, d1
	move.l	d1, (GEN_BOXROWS).l
	move.l	(sp)+, d1
	bra.s	GenMapAddr_scrolls
GenMapAddr_dbox:				; box at the top: hidden copy in window rows 8-27
	st	(GEN_BOXDIRTY).l
	move.l	d1, -(sp)
	move.l	(GEN_BOXROWS).l, d1
	bset	d0, d1
	move.l	d1, (GEN_BOXROWS).l
	move.l	(sp)+, d1
	addq.w	#BOX_ROWS, d0
	bra.s	GenMapAddr_scrolls
GenMapAddr_dummy:
	move.w	#$D050, d0
	rts
GenMapAddr_scrolls:
	lsl.w	#6, d0
	add.w	d2, d0				; row*64 + col
	add.w	d0, d0
	add.w	a4, d0
	rts

; Set VDP write address d0 (VRAM byte address)
GenVramAddr:
	move.l	d0, -(sp)
	andi.l	#$FFFF, d0
	lsl.l	#2, d0
	lsr.w	#2, d0
	swap	d0
	ori.l	#$40000000, d0
	move.l	d0, (VDP_CTRL).l
	move.l	(sp)+, d0
	rts

; DMA d4 bytes from 68k address a0 to VRAM byte address d0 (auto-inc 2)
GenDma:
	lea	(VDP_CTRL).l, a6
	move.w	#$8F02, (a6)
GenDma_go:
	move.w	d4, d3
	lsr.w	#1, d3
	move.w	#$9300, d5
	move.b	d3, d5
	move.w	d5, (a6)
	lsr.w	#8, d3
	move.w	#$9400, d5
	move.b	d3, d5
	move.w	d5, (a6)
	move.l	a0, d3
	lsr.l	#1, d3
	move.w	#$9500, d5
	move.b	d3, d5
	move.w	d5, (a6)
	lsr.l	#8, d3
	move.w	#$9600, d5
	move.b	d3, d5
	move.w	d5, (a6)
	lsr.l	#8, d3
	andi.w	#$7F, d3
	move.w	#$9700, d5
	move.b	d3, d5
	move.w	d5, (a6)
	andi.l	#$FFFF, d0
	lsl.l	#2, d0
	lsr.w	#2, d0
	swap	d0
	ori.l	#$40000080, d0
	move.l	d0, (a6)			; starts the DMA (68k halts until done)
	rts

; DMA d4 bytes vertically (auto-inc 128 = 1 row of 64-cell plane), restores $8F02.
GenDmaCol:
	lea	(VDP_CTRL).l, a6
	move.w	#$8F80, (a6)
	bsr.s	GenDma_go
	move.w	#$8F02, (a6)
	rts

; VDP DMA Fill: fill d4 bytes of VRAM at byte address d0 with 0. Restores $8F02.
GenDmaFill:
	bsr.s	GenDmaFillStart
GenDmaFillWait:
	movem.l	d5/a6, -(sp)
	lea	(VDP_CTRL).l, a6
GenDmaFill_w:
	move.w	(a6), d5			; wait for DMA busy (bit 1) to clear
	btst	#1, d5
	bne.s	GenDmaFill_w
	move.w	#$8F02, (a6)
	movem.l	(sp)+, d5/a6
	rts

; Start VDP DMA Fill (68k stays free while VDP fills; call GenDmaFillWait before VDP access).
GenDmaFillStart:
	movem.l	d0/d4-d5/a6, -(sp)
	lea	(VDP_CTRL).l, a6
	move.w	#$8F01, (a6)			; byte auto-increment
	subq.w	#1, d4				; fill writes 1 byte + (len) bytes
	move.w	#$9300, d5
	move.b	d4, d5
	move.w	d5, (a6)
	lsr.w	#8, d4
	move.w	#$9400, d5
	move.b	d4, d5
	move.w	d5, (a6)
	move.w	#$9780, (a6)			; DMA fill mode
	andi.l	#$FFFF, d0
	lsl.l	#2, d0
	lsr.w	#2, d0
	swap	d0
	ori.l	#$40000080, d0
	move.l	d0, (a6)
	move.w	#0, (VDP_DATA).l		; trigger fill with 0
	movem.l	(sp)+, d0/d4-d5/a6
	rts

; ---------------------------------------------------------------------------
; $0500 queue: VMAIN, VRAM word addr, size, source (24-bit), 8 bytes each
; ---------------------------------------------------------------------------
GenVramQueue:
	moveq	#0, d1
GenVramQueue_e:
	cmp.b	(W+$CB).w, d1
	beq	GenVramQueue_end
	lea	(W+$0500).w, a1
	adda.w	d1, a1
	movem.l	d1, -(sp)
	bsr	GenQueueEntry
	movem.l	(sp)+, d1
	addq.b	#8, d1
	bra	GenVramQueue_e
GenVramQueue_end:	clr.b	(W+$CB).w
	rts

; One $0500-style entry at a1: VMAIN, VRAM word addr, size, 24-bit source.
GenQueueEntry:
	moveq	#0, d0
	move.b	2(a1), d0
	lsl.w	#8, d0
	move.b	1(a1), d0			; SNES VRAM word address
	moveq	#0, d4
	move.b	4(a1), d4
	lsl.w	#8, d4
	move.b	3(a1), d4			; size in bytes
	tst.w	d4				; (test the whole word, not the low byte)
	beq	GenQueueEntry_done
	moveq	#0, d6
	move.b	6(a1), d6
	lsl.w	#8, d6
	move.b	5(a1), d6			; source offset
	move.b	7(a1), d5			; source bank
	move.w	d0, d7
	cmpi.w	#$6000, d7
	bhs	GenQueueEntry_obj
	cmpi.b	#$7F, d5
	bne	GenQueueEntry_rom
	cmpi.w	#$8000, d6			; raw SNES tilemaps in $7F:8000+ (Pause $7F:A300, etc.)
	bhs	GenQueueEntry_rom
	; ---- source in $7F:0000-$7FFF (pre-converted sets from CODE_C016D4) ----
	bsr	GenVramKind
	tst.b	d7
	bmi	GenQueueEntry_done
	beq	GenQueueEntry_tiles7f
	cmpi.b	#1, d7
	beq	GenQueueEntry_bg3
	cmpa.w	#VRAM_PLANE_A, a4		; Wave 1 Stage Select hides BG1 ($DF==4, $BA bit 0 == 0)
	bne.s	GenQueueEntry_mgo
	cmpi.b	#$04, (W+$DF).w
	bne.s	GenQueueEntry_mgo
	btst	#0, (W+$BA).w
	beq	GenQueueEntry_done
GenQueueEntry_mgo:
	; tilemap, already Genesis words: one DMA per row of a 32-column half
	jsr	GenQCacheInv
	move.w	d0, d1
	lsr.w	#1, d4
GenQueueEntry_row:
	move.w	d1, d0
	bsr	GenMapAddr
	move.w	d1, d2
	andi.w	#$1F, d2
	moveq	#32, d5
	sub.w	d2, d5
	cmp.w	d4, d5
	bls.s	GenQueueEntry_full
	move.w	d4, d5
GenQueueEntry_full:
	cmpi.w	#$D050, d0
	beq.s	GenQueueEntry_rskip
	movem.l	d1/d4-d6, -(sp)
	lea	(SRAM7F).l, a0
	adda.w	d6, a0
	move.w	d5, d4
	cmpa.w	#VRAM_WINDOW, a4		; never wrap past col 63 into next row's left margin
	bne.s	GenQueueEntry_rnw
	moveq	#64, d2
	move.w	d0, d1
	andi.w	#$7E, d1
	lsr.w	#1, d1
	sub.w	d1, d2
	cmp.w	d2, d4
	bls.s	GenQueueEntry_rnw
	move.w	d2, d4
GenQueueEntry_rnw:
	add.w	d4, d4
	bsr	GenDma
	movem.l	(sp)+, d1/d4-d6
GenQueueEntry_rskip:
	add.w	d5, d1
	add.w	d5, d6
	add.w	d5, d6
	sub.w	d5, d4
	bne.s	GenQueueEntry_row
	rts
GenQueueEntry_tiles7f:
	lea	(SRAM7F).l, a0
	adda.w	d6, a0
	bra	GenDma
GenQueueEntry_bg3:
	movea.l	(GEN_SET).l, a2			; expanded copy: bg3_dst + (src - bg3_src) * 2
	sub.w	6(a2), d6
	add.w	d6, d6
	add.w	10(a2), d6
	lea	(SRAM7F).l, a0
	adda.w	d6, a0
	moveq	#0, d1				; SNES word address -> first BG3 tile (8 words/tile)
	move.b	2(a1), d1
	lsl.w	#8, d1
	move.b	1(a1), d1
	lsr.w	#3, d1
	lsr.w	#4, d4				; tiles (16 bytes each in 2bpp)
	subq.w	#1, d4
	bmi	GenQueueEntry_bg3x
	lea	GenBg3Lut, a2
GenQueueEntry_bg3t:
	move.w	d1, d0
	andi.w	#$00FF, d0
	add.w	d0, d0
	move.w	(a2,d0.w), d0			; Genesis tile, 0 = not kept
	beq	GenQueueEntry_bg3n
	lsl.w	#5, d0
	movem.l	d1/d4/a0/a2, -(sp)
	bsr	GenFontUp			; text box: converted font tile (textbox.asm)
	moveq	#32, d4
	bsr	GenDma
	movem.l	(sp)+, d1/d4/a0/a2
GenQueueEntry_bg3n:
	lea	32(a0), a0
	addq.w	#1, d1
	dbf	d4, GenQueueEntry_bg3t
GenQueueEntry_bg3x:
	rts
	; ---- sprite tiles (any source): permuted, tile by tile ----
GenQueueEntry_obj:
	bsr	GenQueueSrc
	move.w	d7, d0
	subi.w	#$6000, d0
	lsr.w	#4, d0				; SNES OBJ tile number
	bra	GenObjTilesDma
	; ---- source in ROM / other RAM ----
GenQueueEntry_rom:
	bsr	GenQueueSrc			; a0 = source
	move.w	d7, d0
	bsr	GenVramKind
	tst.b	d7
	bmi	GenQueueEntry_done
	beq	GenDma				; tiles: patched ROM image is already packed
	cmpi.b	#1, d7
	beq	GenQueueEntry_done		; 2bpp tiles from ROM: not seen yet
	; tilemap in SNES format: convert word by word
	cmpi.b	#3, d7				; BG3 (window): never cached
	beq.s	GenQueueEntry_nqc
	bsr	GenQCache			; same map, same place, nothing else wrote
	beq	GenQueueEntry_done		; the planes since: VRAM already has it
	bra.s	GenQueueEntry_qc
GenQueueEntry_nqc:
	jsr	GenQCacheInv
GenQueueEntry_qc:
	move.w	d7, d3
	moveq	#0, d5
	moveq	#0, d6
	cmpi.b	#3, d3
	bne.s	GenQueueEntry_bgm
	moveq	#8, d5
	move.w	#BG3_TILE_BASE, d6
GenQueueEntry_bgm:
	move.w	d0, d1				; word offset within the SNES map
	lsr.w	#1, d4
	subq.w	#1, d4
	moveq	#-1, d7				; d7 = VRAM address the VDP will write next
GenQueueEntry_mw:
	move.w	d1, d0
	bsr	GenMapAddr
	cmpi.w	#$D050, d0		; cell not shown (margin / box): skip it
	beq.s	GenQueueEntry_mskip
	cmp.w	d7, d0				; continues the current run: no address write
	beq.s	GenQueueEntry_mseq
	bsr	GenVramAddr
GenQueueEntry_mseq:
	move.w	d0, d7
	addq.w	#2, d7
	move.b	1(a0), d0
	lsl.w	#8, d0
	move.b	(a0), d0
	tst.w	d5
	beq.s	GenQueueEntry_mnb3
	bsr	GenBg3ShadowPut
GenQueueEntry_mnb3:
	bsr	GenMapWord
	move.w	d0, (VDP_DATA).l
GenQueueEntry_mskip:
	addq.l	#2, a0
	addq.w	#1, d1
	dbf	d4, GenQueueEntry_mw
GenQueueEntry_done:
	rts

; Tilemap upload cache (VInt path). The SNES menus re-send a whole 4 KB map
; every frame; converting it word by word costs ~3 frames on the 68000. Key: a
; Fletcher-style checksum of the source words folded with destination, size,
; source address, plane, GEN_TILELINE and the BG line map. Any other plane write
; (pre-converted rows, prepared DMAs, clears, pause backup/restore, plan change,
; forced blank, another map entry) invalidates it.
; In: d0 SNES word address, d4 bytes, a0 source, a4 plane. Z set = skip.
GenQCache:
	movem.l	d0-d5/a0-a1, -(sp)
	move.w	d0, d1
	swap	d1
	move.w	d4, d1
	add.l	a0, d1
	add.l	a4, d1
	add.l	(GEN_TILELINE).l, d1
	lea	(GEN_LINEMAP).l, a1
	add.l	(a1)+, d1
	add.l	(a1)+, d1
	move.l	d1, d2
	move.w	d4, d3
	lsr.w	#2, d3
	bra.s	GenQCache_n
GenQCache_l:	move.l	(a0)+, d5
	add.l	d5, d1
	add.l	d1, d2
GenQCache_n:	dbf	d3, GenQCache_l
	btst	#1, d4
	beq.s	GenQCache_e
	add.w	(a0), d1
	add.l	d1, d2
GenQCache_e:
	cmp.w	(GEN_QKDEST).l, d0
	bne.s	GenQCache_new
	cmp.l	(GEN_QKA).l, d1
	bne.s	GenQCache_new
	cmp.l	(GEN_QKB).l, d2
	bne.s	GenQCache_new
	movem.l	(sp)+, d0-d5/a0-a1
	ori.b	#$04, ccr			; Z: skip
	rts
GenQCache_new:
	move.w	d0, (GEN_QKDEST).l
	move.l	d1, (GEN_QKA).l
	move.l	d2, (GEN_QKB).l
	movem.l	(sp)+, d0-d5/a0-a1
	andi.b	#$FB, ccr			; NZ: convert
	rts

GenQCacheInv:
	move.w	#$FFFF, (GEN_QKDEST).l
	rts

; a0 = Genesis address of the entry's source (bank d5, offset d6)
GenQueueSrc:
	move.l	d0, -(sp)
	moveq	#0, d0
	move.b	d5, d0
	swap	d0
	move.w	d6, d0
	jsr	GenSnesPtr
	move.l	(sp)+, d0
	rts

; ---------------------------------------------------------------------------
; Inline queues: VMAIN, VRAM word addr, byte count, data (SNES map words)
; ---------------------------------------------------------------------------
GenInlineQueue:					; $0600, length $CC
	lea	(W+$0600).w, a1
	moveq	#0, d7
	move.b	(W+$CC).w, d7
	bsr.s	GenInline
	clr.b	(W+$CC).w
	rts
GenInlineQueueE000:				; CODE_C02BC8: $7E:E000, length $CD (16-bit)
	lea	(WRAM7E+$6000).l, a1		; SNES $7E:E000 -> Genesis $FF6000
	moveq	#0, d7
	move.b	(W+$CE).w, d7
	lsl.w	#8, d7
	move.b	(W+$CD).w, d7
	bsr.s	GenInline
	clr.b	(W+$CD).w
	clr.b	(W+$CE).w
	rts

; a1 = queue, d7 = bytes used
GenInline:
	movea.l	a1, a0
	adda.w	d7, a0				; end
GenInline_e:	cmpa.l	a0, a1
	bhs	GenInline_done
	move.b	(a1), d1			; VMAIN: increment 1, 32 or 128 words
	andi.w	#3, d1
	move.w	#1, d3
	cmpi.b	#1, d1
	bne	GenInline_i1
	moveq	#32, d3
GenInline_i1:	cmpi.b	#2, d1
	blo	GenInline_i2
	move.w	#128, d3
GenInline_i2:	moveq	#0, d0
	move.b	2(a1), d0
	lsl.w	#8, d0
	move.b	1(a1), d0			; SNES word address
	moveq	#0, d4
	move.b	3(a1), d4			; byte count
	addq.l	#4, a1
	move.w	d0, d1				; d1 = running SNES address
	lsr.w	#1, d4
	subq.w	#1, d4
	bmi	GenInline_e
GenInline_w:	move.w	d1, d0
	movem.l	d1/d3-d4/a0, -(sp)
	bsr	GenVramKind
	cmpi.b	#2, d7
	blo	GenInline_skip				; tile data in inline queues: not used by the boot path
	move.w	d0, -(sp)
	moveq	#0, d5
	moveq	#0, d6
	cmpi.b	#3, d7
	bne	GenInline_bg
	moveq	#8, d5
	move.w	#BG3_TILE_BASE, d6
GenInline_bg:	move.w	(sp)+, d0
	move.w	d0, -(sp)
	bsr	GenMapAddr
	bsr	GenVramAddr
	move.b	1(a1), d0			; little-endian SNES map word
	lsl.w	#8, d0
	move.b	(a1), d0
	tst.w	d5
	beq.s	GenInline_nb3
	move.w	(sp), d1			; map word offset for GenBg3ShadowPut
	bsr	GenBg3ShadowPut
GenInline_nb3:
	addq.l	#2, sp
	bsr	GenMapWord
	move.w	d0, (VDP_DATA).l
GenInline_skip:	movem.l	(sp)+, d1/d3-d4/a0
	addq.l	#2, a1
	add.w	d3, d1
	dbf	d4, GenInline_w
	bra	GenInline_e
GenInline_done:	rts

; ---------------------------------------------------------------------------
; Main-loop V-blank preparation (GenVblPrepare) + V-blank DMA execution (GenVblExec).
; Moves tilemap conversion, OBJ permutation/recolouring, and run coalescing out of
; V-blank so active-display V-blanks only execute fast VDP DMAs.
; Each GEN_VBLQ entry (8 bytes): src.l, dst.w, len.w (bit 15 = $8F80 vertical col).
; ---------------------------------------------------------------------------

; Append DMA command (a0=src, d0.w=dst, d4.w=len|flags) to GEN_VBLQ.
; Returns C clear on success, C set if full. Keeps all registers.
GenVblAdd:
	movem.l	d1/a2, -(sp)
	move.w	(GEN_VBLQN).l, d1
	cmpi.w	#VBLQ_MAX, d1
	bhs.s	GenVblAdd_full
	addq.w	#1, (GEN_VBLQN).l
	lsl.w	#3, d1
	lea	(GEN_VBLQ).l, a2
	adda.w	d1, a2
	move.l	a0, (a2)+
	move.w	d0, (a2)+
	move.w	d4, (a2)+
	andi.b	#$FE, ccr			; CLC
	movem.l	(sp)+, d1/a2
	rts
GenVblAdd_full:
	ori.b	#$01, ccr			; SEC
	movem.l	(sp)+, d1/a2
	rts

; Allocate d2.w bytes from GEN_OBJBUF (1024B) or GEN_SATBACK (1240B if GEN_HLEN==0,
; else 640B below SATB_T2). Returns a3 = buffer ptr and C clear, or C set if full.
; Preserves all registers except a3.
GenObjAlloc:
	move.w	d0, -(sp)
	move.w	(GEN_OBJUSED).l, d0
	add.w	d2, d0
	cmpi.w	#OBJBUF_MAX, d0
	bhi.s	GenObjAlloc_s2
	lea	(GEN_OBJBUF).l, a3
	adda.w	(GEN_OBJUSED).l, a3
	move.w	d0, (GEN_OBJUSED).l
	move.w	(sp)+, d0
	andi.b	#$FE, ccr			; CLC
	rts
GenObjAlloc_s2:
	move.w	(GEN_OBJ2USED).l, d0
	add.w	d2, d0
	tst.w	(GEN_HLEN).l			; H-int pending on old SATB_T2 (+656..+1239)?
	beq.s	GenObjAlloc_s2f
	movea.l	(GEN_SATBACK).l, a3
	lea	SATB_T2(a3), a3
	cmpa.l	(GEN_HSRC).l, a3		; only restricted if H-int points into SATBACK
	bne.s	GenObjAlloc_s2f
	cmpi.w	#640, d0			; SATB_T1 (0..655) is always free after swap
	bhi.s	GenObjAlloc_full
	bra.s	GenObjAlloc_s2ok
GenObjAlloc_s2f:
	cmpi.w	#1240, d0
	bhi.s	GenObjAlloc_full
GenObjAlloc_s2ok:
	movea.l	(GEN_SATBACK).l, a3
	adda.w	(GEN_OBJ2USED).l, a3
	move.w	d0, (GEN_OBJ2USED).l
	move.w	(sp)+, d0
	andi.b	#$FE, ccr			; CLC
	rts
GenObjAlloc_full:
	move.w	(sp)+, d0
	ori.b	#$01, ccr			; SEC
	rts

; Allocate up to d2.w pairs (64B each) from GEN_OBJBUF or GEN_SATBACK.
; Returns a3 = buffer ptr, d2.w = allocated pairs (1..desired), C clear; or C set if <64B free.
GenObjAllocPart:
	move.w	d0, -(sp)
	move.w	#OBJBUF_MAX, d0
	sub.w	(GEN_OBJUSED).l, d0
	lsr.w	#6, d0				; whole 64B pairs free in GEN_OBJBUF
	beq.s	GenObjAllocPart_s2
	cmp.w	d2, d0
	bhs.s	GenObjAllocPart_1ok
	move.w	d0, d2
GenObjAllocPart_1ok:
	lea	(GEN_OBJBUF).l, a3
	adda.w	(GEN_OBJUSED).l, a3
	move.w	d2, d0
	lsl.w	#6, d0
	add.w	d0, (GEN_OBJUSED).l
	move.w	(sp)+, d0
	andi.b	#$FE, ccr			; CLC
	rts
GenObjAllocPart_s2:
	move.w	#1240, d0
	tst.w	(GEN_HLEN).l
	beq.s	GenObjAllocPart_s2l
	movea.l	(GEN_SATBACK).l, a3
	lea	SATB_T2(a3), a3
	cmpa.l	(GEN_HSRC).l, a3
	bne.s	GenObjAllocPart_s2l
	move.w	#640, d0
GenObjAllocPart_s2l:
	sub.w	(GEN_OBJ2USED).l, d0
	lsr.w	#6, d0
	beq.s	GenObjAllocPart_full
	cmp.w	d2, d0
	bhs.s	GenObjAllocPart_2ok
	move.w	d0, d2
GenObjAllocPart_2ok:
	movea.l	(GEN_SATBACK).l, a3
	adda.w	(GEN_OBJ2USED).l, a3
	move.w	d2, d0
	lsl.w	#6, d0
	add.w	d0, (GEN_OBJ2USED).l
	move.w	(sp)+, d0
	andi.b	#$FE, ccr			; CLC
	rts
GenObjAllocPart_full:
	move.w	(sp)+, d0
	ori.b	#$01, ccr			; SEC
	rts

; Called from CODE_C000D3 (main loop, right after GenSprites, before clr $D4).
GenVblPrepare:
	movem.l	d0-d7/a0-a6, -(sp)
	bsr	GenWindowPrepare		; keep GEN_BOX current before GenMapWord
	clr.w	(GEN_VBLQN).l
	clr.w	(GEN_MAPUSED).l
	clr.w	(GEN_OBJUSED).l
	clr.w	(GEN_OBJ2USED).l
	clr.b	(GEN_VBLFLAGS).l
	tst.b	(GEN_DISP_OFF).l		; forced blank: let VInt handle arbitrarily large loads
	bne	GenVblPrepare_x
	; ---- 1. $0500 VRAM queue ----
	move.b	(W+$CB).w, (GEN_PREPCB).l
	beq.s	GenVblPrepare_05ok
	bsr	GenPrep0500
	bcc.s	GenVblPrepare_05ok
	clr.w	(GEN_VBLQN).l			; overflow: rollback, VInt fallback handles $0500
	clr.w	(GEN_MAPUSED).l
	clr.w	(GEN_OBJUSED).l
	clr.w	(GEN_OBJ2USED).l
	bra.s	GenVblPrepare_06
GenVblPrepare_05ok:
	bset	#0, (GEN_VBLFLAGS).l
	; ---- 2. $0600 inline queue ----
GenVblPrepare_06:
	moveq	#0, d7
	move.b	(W+$CC).w, d7
	move.b	d7, (GEN_PREPCC).l
	beq.s	GenVblPrepare_06ok
	move.w	(GEN_VBLQN).l, -(sp)
	move.w	(GEN_MAPUSED).l, -(sp)
	lea	(W+$0600).w, a1
	bsr	GenPrepInline
	bcc.s	GenVblPrepare_06pop
	move.w	(sp)+, (GEN_MAPUSED).l		; overflow: rollback, VInt fallback handles $0600
	move.w	(sp)+, (GEN_VBLQN).l
	bra.s	GenVblPrepare_e0
GenVblPrepare_06pop:
	addq.l	#4, sp
GenVblPrepare_06ok:
	bset	#1, (GEN_VBLFLAGS).l
	; ---- 3. $7E:E000 inline queue ----
GenVblPrepare_e0:
	moveq	#0, d7
	move.b	(W+$CE).w, d7
	lsl.w	#8, d7
	move.b	(W+$CD).w, d7
	move.w	d7, (GEN_PREPCD).l
	beq.s	GenVblPrepare_e0ok
	move.w	(GEN_VBLQN).l, -(sp)
	move.w	(GEN_MAPUSED).l, -(sp)
	lea	(WRAM7E+$6000).l, a1
	bsr	GenPrepInline
	bcc.s	GenVblPrepare_e0pop
	move.w	(sp)+, (GEN_MAPUSED).l		; overflow: rollback, VInt fallback handles $E000
	move.w	(sp)+, (GEN_VBLQN).l
	bra.s	GenVblPrepare_box
GenVblPrepare_e0pop:
	addq.l	#4, sp
GenVblPrepare_e0ok:
	bset	#2, (GEN_VBLFLAGS).l
GenVblPrepare_box:
	bsr	GenBoxPrepare			; queue dirty dialogue box rows as 64B DMAs
GenVblPrepare_x:
	movem.l	(sp)+, d0-d7/a0-a6
	rts

; Prepare $0500 queue into GEN_VBLQ / GEN_OBJBUF / GEN_MAPBUF. C clear = handled.
GenPrep0500:
	; Pass 1: count total OBJ bytes and verify no unsafe/huge entry before mutating pool
	moveq	#0, d1
	moveq	#0, d6				; total OBJ bytes
	moveq	#0, d7				; worst-case DMA cmd estimate
GenPrep0500_p1:
	cmp.b	(W+$CB).w, d1
	beq	GenPrep0500_p1ok
	lea	(W+$0500).w, a1
	adda.w	d1, a1
	moveq	#0, d0
	move.b	2(a1), d0
	lsl.w	#8, d0
	move.b	1(a1), d0			; vram
	moveq	#0, d4
	move.b	4(a1), d4
	lsl.w	#8, d4
	move.b	3(a1), d4			; size
	tst.w	d4				; test whole word, not just low byte
	beq	GenPrep0500_p1n
	cmpi.w	#$6000, d0
	blo.s	GenPrep0500_p1no
	add.w	d4, d6				; OBJ bytes
	move.w	d4, d2
	lsr.w	#5, d2				; tiles
	move.w	d0, d3
	andi.w	#$01F0, d3			; even row, col 0?
	bne.s	GenPrep0500_p1pair
	cmpi.w	#17, d2				; 2-row block batches into 1..3 DMAs
	blo.s	GenPrep0500_p1pair
	moveq	#4, d2
	bra.s	GenPrep0500_p1oc
GenPrep0500_p1pair:
	; Check if next $0500 entry is the matching odd row (vram1 == vram0 + $100)
	bsr	GenPrep0500CanPair		; Z clear + d2/d3/d5 set if pairable (d4 = entry1 size)
	beq.s	GenPrep0500_p1oc
	add.w	d4, d6				; entry 1 OBJ bytes
	addq.w	#1, d7				; 1 batched DMA for the paired columns
	move.w	d2, d3
	sub.w	d5, d3				; |n0 - n1| leftover single-tile DMAs
	bpl.s	GenPrep0500_p1pd
	neg.w	d3
GenPrep0500_p1pd:
	add.w	d3, d7
	addq.b	#8, d1				; consume entry 1 too
	bra.s	GenPrep0500_p1n
GenPrep0500_p1oc:
	add.w	d2, d7
	bra.s	GenPrep0500_p1n
GenPrep0500_p1no:
	cmpi.b	#$7F, 7(a1)
	bne.s	GenPrep0500_p1rom
	tst.b	6(a1)				; $7F:8000+ = raw SNES tilemap (Pause $7F:A300, etc.)
	bmi.s	GenPrep0500_p1rom
	cmpi.w	#$0800, d0			; BG3 2bpp tiles
	bhs.s	GenPrep0500_p1m7f
	tst.b	(GEN_FONTTGT).l			; font upload while box open: rare, fallback
	bne	GenPrep0500_bail
	addq.w	#8, d7
	bra.s	GenPrep0500_p1n
GenPrep0500_p1m7f:
	addq.w	#4, d7
	bra.s	GenPrep0500_p1n
GenPrep0500_p1rom:
	cmpi.w	#$5000, d0
	bhs.s	GenPrep0500_p1rmap
	cmpi.w	#$0800, d0
	blo.s	GenPrep0500_p1n
	cmpi.w	#$1000, d0
	bhs.s	GenPrep0500_p1n
GenPrep0500_p1rmap:				; ROM/RAM tilemap: check MAPBUF room
	cmpi.w	#MAPBUF_MAX, d4
	bhi	GenPrep0500_bail
	addq.w	#8, d7
GenPrep0500_p1n:
	addq.b	#8, d1
	bra	GenPrep0500_p1
GenPrep0500_p1ok:
	cmpi.w	#VBLQ_MAX-8, d7			; leave room for inline queues + box + evictions
	bhi	GenPrep0500_bail
	move.w	d6, -(sp)			; (sp).w = total OBJ bytes in $0500
	; Pass 2: process each entry
	moveq	#0, d1
GenPrep0500_e:
	cmp.b	(W+$CB).w, d1
	beq.s	GenPrep0500_done
	lea	(W+$0500).w, a1
	adda.w	d1, a1
	; Pair adjacent even+odd OBJ row entries (e.g. $6000 + $6100) into 1 batched DMA
	moveq	#0, d0
	move.b	2(a1), d0
	lsl.w	#8, d0
	move.b	1(a1), d0			; vram0
	cmpi.w	#$6000, d0
	blo.s	GenPrep0500_esng
	moveq	#0, d2
	move.b	4(a1), d2
	lsl.w	#8, d2
	move.b	3(a1), d2
	lsr.w	#5, d2				; n0
	bsr.s	GenPrep0500CanPair		; Z clear -> d2=n0, d5=n1
	beq.s	GenPrep0500_esng
	movem.l	d1, -(sp)
	bsr	GenPrep0500Pair
	movem.l	(sp)+, d1
	bcs.s	GenPrep0500_fail
	addi.b	#16, d1				; consumed both entries
	bra.s	GenPrep0500_e
GenPrep0500_esng:
	move.w	(sp), d3			; d3 = total OBJ bytes
	movem.l	d1, -(sp)
	bsr	GenPrep0500Entry
	movem.l	(sp)+, d1
	bcs.s	GenPrep0500_fail
	addq.b	#8, d1
	bra.s	GenPrep0500_e
GenPrep0500_done:
	addq.l	#2, sp
	andi.b	#$FE, ccr			; CLC
	rts
GenPrep0500_fail:
	addq.l	#2, sp
GenPrep0500_bail:
	ori.b	#$01, ccr			; SEC
	rts

; Check if $0500 entry a1 (offset d1, vram0=d0 >= $6000, n0=d2 tiles) pairs with 8(a1)
; as matching even+odd OBJ rows (vram1 == vram0 + $100, both within same 16-tile row).
; Returns Z clear, d4=entry1 bytes, d5=n1 tiles if pairable; Z set otherwise.
; Preserves d0, d1, d2, d6, d7, a1.
GenPrep0500CanPair:
	move.b	d1, d3
	addq.b	#8, d3
	cmp.b	(W+$CB).w, d3
	beq.s	GenPrep0500CanPair_no
	move.w	d0, d3
	andi.w	#$010F, d3			; must be even row and tile-aligned
	bne.s	GenPrep0500CanPair_no
	move.w	d0, d3
	lsr.w	#4, d3
	andi.w	#$000F, d3			; col0 (0..15)
	moveq	#16, d5
	sub.w	d3, d5				; max_cols = 16 - col0
	cmpi.w	#2, d2
	blo.s	GenPrep0500CanPair_no
	cmp.w	d5, d2
	bhi.s	GenPrep0500CanPair_no
	moveq	#0, d3
	move.b	10(a1), d3
	lsl.w	#8, d3
	move.b	9(a1), d3			; vram1
	subi.w	#$0100, d3
	cmp.w	d0, d3
	bne.s	GenPrep0500CanPair_no
	moveq	#0, d4
	move.b	12(a1), d4
	lsl.w	#8, d4
	move.b	11(a1), d4			; size1
	move.w	d4, d3
	lsr.w	#5, d3				; n1
	cmpi.w	#2, d3
	blo.s	GenPrep0500CanPair_no
	cmp.w	d5, d3
	bhi.s	GenPrep0500CanPair_no
	move.w	d3, d5				; d5 = n1 (nonzero -> Z clear)
	rts
GenPrep0500CanPair_no:
	moveq	#0, d5				; Z set
	rts

; Stage paired even+odd OBJ entries at a1 and 8(a1) (d0=vram0, d2=n0, d5=n1).
; C set on overflow.
GenPrep0500Pair:
	movem.l	d2/d5, -(sp)			; save n0, n1
	move.w	d0, d7				; save vram0
	; Resolve entry 1 source -> a4
	moveq	#0, d6
	move.b	14(a1), d6
	lsl.w	#8, d6
	move.b	13(a1), d6
	move.b	15(a1), d5
	bsr	GenQueueSrc
	movea.l	a0, a4
	; Resolve entry 0 source -> a5
	moveq	#0, d6
	move.b	6(a1), d6
	lsl.w	#8, d6
	move.b	5(a1), d6
	move.b	7(a1), d5
	bsr	GenQueueSrc
	movea.l	a0, a5
	movem.l	(sp)+, d2/d5			; restore n0, n1
	move.w	d7, d6
	subi.w	#$6000, d6
	lsr.w	#4, d6				; d6 = s0
	move.w	d2, d3				; pairs = min(n0, n1)
	cmp.w	d5, d3
	bls.s	GenPrep0500Pair_m
	move.w	d5, d3
GenPrep0500Pair_m:
	move.w	d3, d4
	lsl.w	#6, d4				; chunk_bytes = pairs * 64
	movem.l	d2, -(sp)
	move.w	d4, d2
	bsr	GenObjAlloc			; a3 = staging buffer
	movem.l	(sp)+, d2			; movem preserves CCR!
	bcs	GenPrep0500Pair_ov
	movea.l	a3, a1
	move.w	d6, d1				; even-row tile s0+k
	move.w	d3, d7
	subq.w	#1, d7
GenPrep0500Pair_st:
	movea.l	a5, a0
	bsr	GenObjStageTile
	lea	32(a5), a5
	lea	32(a1), a1
	addi.w	#16, d1
	movea.l	a4, a0
	bsr	GenObjStageTile
	lea	32(a4), a4
	lea	32(a1), a1
	subi.w	#15, d1
	dbf	d7, GenPrep0500Pair_st
	; Queue 1 single DMA for all pairs*2 tiles
	move.w	d6, d0
	andi.w	#$1FF, d0
	add.w	d0, d0
	lea	GenObjPermTab, a2
	move.w	(a2,d0.w), d0
	lsl.w	#5, d0
	movea.l	a3, a0
	bsr	GenVblAdd
	bcs.s	GenPrep0500Pair_ov
	; Leftover even-row tiles (n0 - pairs) at s0 + pairs, src = a5
	sub.w	d3, d2				; rem0
	beq.s	GenPrep0500Pair_r1
	movem.l	d3/d5-d6, -(sp)
	add.w	d3, d6
	movea.l	a5, a0
	subq.w	#1, d2
GenPrep0500Pair_r0l:
	bsr	GenPrepObjSingle
	bcs.s	GenPrep0500Pair_ovp
	addq.w	#1, d6
	lea	32(a0), a0
	dbf	d2, GenPrep0500Pair_r0l
	movem.l	(sp)+, d3/d5-d6
GenPrep0500Pair_r1:
	; Leftover odd-row tiles (n1 - pairs) at s0 + 16 + pairs, src = a4
	sub.w	d3, d5				; rem1
	beq.s	GenPrep0500Pair_ok
	addi.w	#16, d6
	add.w	d3, d6
	movea.l	a4, a0
	subq.w	#1, d5
GenPrep0500Pair_r1l:
	bsr	GenPrepObjSingle
	bcs.s	GenPrep0500Pair_ov
	addq.w	#1, d6
	lea	32(a0), a0
	dbf	d5, GenPrep0500Pair_r1l
GenPrep0500Pair_ok:
	andi.b	#$FE, ccr			; CLC
	rts
GenPrep0500Pair_ovp:
	movem.l	(sp)+, d3/d5-d6
GenPrep0500Pair_ov:
	ori.b	#$01, ccr			; SEC
	rts

; Prepare one $0500 entry at a1. d3.w = total OBJ bytes in $0500. C set on overflow.
GenPrep0500Entry:
	moveq	#0, d0
	move.b	2(a1), d0
	lsl.w	#8, d0
	move.b	1(a1), d0			; SNES VRAM word address
	moveq	#0, d4
	move.b	4(a1), d4
	lsl.w	#8, d4
	move.b	3(a1), d4			; size in bytes
	tst.w	d4				; test whole word, not just low byte
	beq	GenPrep0500Entry_ok
	moveq	#0, d6
	move.b	6(a1), d6
	lsl.w	#8, d6
	move.b	5(a1), d6			; source offset
	move.b	7(a1), d5			; source bank
	move.w	d0, d7
	cmpi.w	#$6000, d7
	bhs	GenPrep0500_obj
	cmpi.b	#$7F, d5
	bne	GenPrep0500_rom
	cmpi.w	#$8000, d6			; raw SNES tilemaps in $7F:8000+ (Pause $7F:A300, etc.)
	bhs	GenPrep0500_rom
	; ---- source in $7F:0000-$7FFF (pre-converted sets) ----
	bsr	GenVramKind
	tst.b	d7
	bmi	GenPrep0500Entry_ok
	beq.s	GenPrep0500_t7f
	cmpi.b	#1, d7
	beq	GenPrep0500_bg3
	cmpa.w	#VRAM_PLANE_A, a4		; Wave 1 Stage Select hides BG1 ($DF==4, $BA bit 0 == 0)
	bne.s	GenPrep0500_mgo
	cmpi.b	#$04, (W+$DF).w
	bne.s	GenPrep0500_mgo
	btst	#0, (W+$BA).w
	beq	GenPrep0500Entry_ok
GenPrep0500_mgo:
	; tilemap already Genesis words in $7F: one DMA per 32-col row
	move.w	d0, d1
	lsr.w	#1, d4
GenPrep0500_row:
	move.w	d1, d0
	bsr	GenMapAddr
	move.w	d1, d2
	andi.w	#$1F, d2
	moveq	#32, d5
	sub.w	d2, d5
	cmp.w	d4, d5
	bls.s	GenPrep0500_rf
	move.w	d4, d5
GenPrep0500_rf:
	cmpi.w	#$D050, d0
	beq.s	GenPrep0500_rs
	lea	(SRAM7F).l, a0
	adda.w	d6, a0
	move.w	d4, -(sp)
	move.w	d5, d4
	cmpa.w	#VRAM_WINDOW, a4		; never wrap past col 63 into next row's left margin
	bne.s	GenPrep0500_rnw
	moveq	#64, d2
	move.w	d0, d3
	andi.w	#$7E, d3
	lsr.w	#1, d3
	sub.w	d3, d2
	cmp.w	d2, d4
	bls.s	GenPrep0500_rnw
	move.w	d2, d4
GenPrep0500_rnw:
	add.w	d4, d4
	bsr	GenVblAdd
	move.w	(sp)+, d4
	bcs	GenPrep0500Entry_ov
GenPrep0500_rs:
	add.w	d5, d1
	add.w	d5, d6
	add.w	d5, d6
	sub.w	d5, d4
	bne.s	GenPrep0500_row
	bra	GenPrep0500Entry_ok
GenPrep0500_t7f:
	lea	(SRAM7F).l, a0
	adda.w	d6, a0
	bra	GenVblAdd
GenPrep0500_bg3:				; BG3 2bpp tiles (GEN_FONTTGT == 0): batch contiguous Genesis tiles
	movea.l	(GEN_SET).l, a2
	sub.w	6(a2), d6
	add.w	d6, d6
	add.w	10(a2), d6
	lea	(SRAM7F).l, a0
	adda.w	d6, a0
	moveq	#0, d1
	move.b	2(a1), d1
	lsl.w	#8, d1
	move.b	1(a1), d1
	lsr.w	#3, d1				; first SNES BG3 tile
	lsr.w	#4, d4				; tile count
	subq.w	#1, d4
	bmi	GenPrep0500Entry_ok
	lea	GenBg3Lut, a2
	moveq	#0, d5				; run len in bytes (0 = no open run)
	moveq	#0, d6				; expected next Genesis tile
GenPrep0500_b3l:
	move.w	d1, d0
	andi.w	#$00FF, d0
	add.w	d0, d0
	move.w	(a2,d0.w), d0			; Genesis tile, 0 = skip
	beq.s	GenPrep0500_b3brk
	tst.w	d5
	beq.s	GenPrep0500_b3st
	cmp.w	d6, d0
	beq.s	GenPrep0500_b3ext
	; flush previous run
	movem.l	d0/d4/a0, -(sp)
	movea.l	a3, a0
	move.w	d3, d0
	move.w	d5, d4
	bsr	GenVblAdd
	movem.l	(sp)+, d0/d4/a0
	bcs	GenPrep0500Entry_ov
GenPrep0500_b3st:
	movea.l	a0, a3				; run src
	move.w	d0, d3
	lsl.w	#5, d3				; run dst VRAM addr
	moveq	#32, d5
	move.w	d0, d6
	addq.w	#1, d6
	bra.s	GenPrep0500_b3nx
GenPrep0500_b3ext:
	addi.w	#32, d5
	addq.w	#1, d6
	bra.s	GenPrep0500_b3nx
GenPrep0500_b3brk:
	tst.w	d5
	beq.s	GenPrep0500_b3nx
	movem.l	d4/a0, -(sp)
	movea.l	a3, a0
	move.w	d3, d0
	move.w	d5, d4
	bsr	GenVblAdd
	movem.l	(sp)+, d4/a0
	bcs	GenPrep0500Entry_ov
	moveq	#0, d5
GenPrep0500_b3nx:
	lea	32(a0), a0
	addq.w	#1, d1
	dbf	d4, GenPrep0500_b3l
	tst.w	d5
	beq	GenPrep0500Entry_ok
	movea.l	a3, a0
	move.w	d3, d0
	move.w	d5, d4
	bra	GenVblAdd

	; ---- OBJ tiles (d7 = vram, d4 = bytes, d3 = total OBJ bytes) ----
GenPrep0500_obj:
	bsr	GenQueueSrc			; a0 = source
	move.w	d7, d6
	subi.w	#$6000, d6
	lsr.w	#4, d6				; d6 = SNES tile s0
	lsr.w	#5, d4				; d4 = ntiles
	beq	GenPrep0500Entry_ok
GenPrep0500_ol:
	move.w	d6, d0
	andi.w	#$001F, d0			; even row, col 0?
	bne	GenPrep0500_osng
	cmpi.w	#17, d4				; >= 17 tiles -> 2-row contiguous block!
	blo	GenPrep0500_osng
	move.w	d4, d5
	subi.w	#16, d5				; pairs = min(16, ntiles - 16)
	cmpi.w	#16, d5
	bls.s	GenPrep0500_op
	moveq	#16, d5
GenPrep0500_op:
	; Greedily batch pairs (1..16) in chunks across GEN_OBJBUF and GEN_SATBACK.
	movem.l	d4-d6/a0, -(sp)
	move.w	d5, d3				; d3 = remaining pairs to stage
GenPrep0500_ochunk:
	move.w	d3, d2				; desired pairs
	bsr	GenObjAllocPart			; -> a3 = buf, d2 = k pairs, C set if <64B free
	bcs.s	GenPrep0500_orest
	move.w	d2, d7
	subq.w	#1, d7
	movea.l	a3, a1
	move.w	d6, d1				; even-row tile cur_s
	move.l	a0, -(sp)			; save cur_src
GenPrep0500_ost:
	bsr	GenObjStageTile			; even row tile -> (a1)
	lea	32(a1), a1
	addi.w	#16, d1				; odd row tile -> 32(a1)
	lea	512(a0), a0
	bsr	GenObjStageTile
	lea	-512+32(a0), a0
	lea	32(a1), a1
	subi.w	#15, d1
	dbf	d7, GenPrep0500_ost
	move.w	d6, d0				; base VRAM addr = GenObjPermTab[cur_s] * 32
	andi.w	#$1FF, d0
	add.w	d0, d0
	lea	GenObjPermTab, a2
	move.w	(a2,d0.w), d0
	lsl.w	#5, d0
	move.w	d2, d4
	lsl.w	#6, d4				; k * 64 bytes
	movea.l	a3, a0
	bsr	GenVblAdd
	movea.l	(sp)+, a0			; restore cur_src (movea preserves CCR!)
	bcs.s	GenPrep0500_oovp
	add.w	d2, d6				; cur_s += k
	move.w	d2, d0
	lsl.w	#5, d0
	adda.w	d0, a0				; cur_src += k * 32
	sub.w	d2, d3				; rem_pairs -= k
	bne.s	GenPrep0500_ochunk
	bra.s	GenPrep0500_odone
GenPrep0500_orest:
	move.w	d3, d7
	subq.w	#1, d7
GenPrep0500_orl:
	bsr.s	GenPrepObjSingle		; even row tile d6, src a0
	bcs.s	GenPrep0500_oovp
	addi.w	#16, d6
	lea	512(a0), a0
	bsr.s	GenPrepObjSingle		; odd row tile d6+16, src a0+512
	bcs.s	GenPrep0500_oovp
	subi.w	#15, d6
	lea	-512+32(a0), a0
	dbf	d7, GenPrep0500_orl
GenPrep0500_odone:
	movem.l	(sp)+, d4-d6/a0			; restore original ntiles, pairs, s0, src
	cmpi.w	#16, d5
	blo.s	GenPrep0500_orem
	addi.w	#32, d6
	lea	1024(a0), a0
	subi.w	#32, d4
	bne	GenPrep0500_ol
	bra	GenPrep0500Entry_ok
GenPrep0500_oovp:
	movem.l	(sp)+, d4-d6/a0
	bra	GenPrep0500Entry_ov
GenPrep0500_orem:				; pairs < 16: handle leftover even-row tiles s0+pairs..s0+15
	move.w	d5, d0
	add.w	d0, d6				; tile = s0 + pairs
	lsl.w	#5, d0
	adda.w	d0, a0				; src = a0 + pairs*32
	moveq	#16, d4
	sub.w	d5, d4				; count = 16 - pairs
GenPrep0500_osng:
	bsr.s	GenPrepObjSingle
	bcs	GenPrep0500Entry_ov
	addq.w	#1, d6
	lea	32(a0), a0
	subq.w	#1, d4
	bne	GenPrep0500_ol
	bra	GenPrep0500Entry_ok

; Stage or direct-DMA single SNES OBJ tile d6 from a0. Keeps d3-d6/a0.
GenPrepObjSingle:
	movem.l	d0-d2/d4/a0-a2, -(sp)
	move.w	d6, d1
	andi.w	#$1FF, d1
	bsr	GenObjWantKey
	move.w	d1, d0
	add.w	d0, d0
	lea	GenObjPermTab, a2
	move.w	(a2,d0.w), d0
	lsl.w	#5, d0				; VRAM byte addr
	tst.b	d2
	beq.s	GenPrepObjSingle_plain
	move.l	a3, -(sp)
	moveq	#32, d2
	bsr	GenObjAlloc
	movea.l	a3, a1
	movea.l	(sp)+, a3
	bcs.s	GenPrepObjSingle_full
	bsr	GenObjStageTile
	movea.l	a1, a0
	bra.s	GenPrepObjSingle_add
GenPrepObjSingle_full:
	lea	(OBJ_TILESTATE).l, a2
	clr.b	(a2,d1.w)
GenPrepObjSingle_plain:
	bsr	GenPoolFree
GenPrepObjSingle_add:
	moveq	#32, d4
	bsr	GenVblAdd
	movem.l	(sp)+, d0-d2/d4/a0-a2
	rts

	; ---- ROM / RAM source (not $7F, < $6000) ----
GenPrep0500_rom:
	bsr	GenQueueSrc			; a0 = source
	move.w	d7, d0
	bsr	GenVramKind
	tst.b	d7
	bmi	GenPrep0500Entry_ok
	beq	GenVblAdd			; 4bpp tiles from patched ROM
	cmpi.b	#1, d7
	beq	GenPrep0500Entry_ok
	; tilemap from ROM/RAM: convert into GEN_MAPBUF with contiguous horizontal runs
	moveq	#0, d5
	moveq	#0, d6
	cmpi.b	#3, d7
	bne.s	GenPrep0500_rm0
	moveq	#8, d5
	move.w	#BG3_TILE_BASE, d6
GenPrep0500_rm0:
	move.w	d0, d1				; SNES map word offset
	lsr.w	#1, d4
	subq.w	#1, d4
	bmi	GenPrep0500Entry_ok
	movea.l	a0, a1				; a1 = SNES source
	lea	(GEN_MAPBUF).l, a0
	adda.w	(GEN_MAPUSED).l, a0		; a0 = MAPBUF write ptr
	suba.l	a2, a2				; a2 = open run start (0 = none)
	moveq	#0, d7				; lo = run dst, hi = expected next vram
GenPrep0500_rmw:
	move.w	d1, d0
	bsr	GenMapAddr
	cmpi.w	#$D050, d0
	bne.s	GenPrep0500_rmv
	move.l	a2, d0
	beq.s	GenPrep0500_rmsk
	bsr	GenPrepFlushH
	bcs.s	GenPrep0500Entry_ov
GenPrep0500_rmsk:
	addq.l	#2, a1
	addq.w	#1, d1
	dbf	d4, GenPrep0500_rmw
	bra.s	GenPrep0500_rmend
GenPrep0500_rmv:
	move.l	a2, d2
	beq.s	GenPrep0500_rmnew
	move.l	d7, d2
	swap	d2
	cmp.w	d2, d0
	beq.s	GenPrep0500_rmput
	move.w	d0, -(sp)
	bsr	GenPrepFlushH
	bcs.s	GenPrep0500Entry_ovp
	move.w	(sp)+, d0
GenPrep0500_rmnew:
	movea.l	a0, a2
	move.w	d0, d7				; run dst
GenPrep0500_rmput:
	cmpa.l	#GEN_MAPBUF+MAPBUF_MAX, a0
	bhs.s	GenPrep0500Entry_ov
	swap	d7
	move.w	d0, d7
	addq.w	#2, d7				; expected next
	swap	d7
	move.b	1(a1), d0
	lsl.w	#8, d0
	move.b	(a1), d0
	addq.l	#2, a1
	tst.w	d5
	beq.s	GenPrep0500_rmnb3
	bsr	GenBg3ShadowPut
GenPrep0500_rmnb3:
	bsr	GenMapWord
	move.w	d0, (a0)+
	addq.w	#1, d1
	dbf	d4, GenPrep0500_rmw
GenPrep0500_rmend:
	move.l	a2, d0
	beq.s	GenPrep0500_rmsav
	bsr	GenPrepFlushH
	bcs.s	GenPrep0500Entry_ov
GenPrep0500_rmsav:
	suba.l	#GEN_MAPBUF, a0
	move.w	a0, (GEN_MAPUSED).l
GenPrep0500Entry_ok:
	andi.b	#$FE, ccr
	rts
GenPrep0500Entry_ovp:
	addq.l	#2, sp
GenPrep0500Entry_ov:
	ori.b	#$01, ccr
	rts

; Flush horizontal MAPBUF run [a2..a0) to dst d7.w. Clears a2. C set on overflow.
GenPrepFlushH:
	movem.l	d0/d4/a0, -(sp)
	move.l	a0, d4
	sub.l	a2, d4
	movea.l	a2, a0
	move.w	d7, d0
	bsr	GenVblAdd
	suba.l	a2, a2
	movem.l	(sp)+, d0/d4/a0
	rts

; Prepare inline queue (a1 = queue, d7.w = byte count) into GEN_MAPBUF + GEN_VBLQ.
; Horizontal runs -> $8F02 DMA; vertical column runs (VMAIN=1) -> $8F80 DMA!
; Returns C clear on success, C set on overflow.
GenPrepInline:
	movea.l	a1, a5
	adda.w	d7, a5				; a5 = queue end
	lea	(GEN_MAPBUF).l, a0
	adda.w	(GEN_MAPUSED).l, a0		; a0 = MAPBUF write ptr
GenPrepInline_e:
	cmpa.l	a5, a1
	bhs	GenPrepInline_ok
	moveq	#0, d0
	move.b	(a1), d0
	andi.w	#3, d0
	move.l	#(2<<16)|1, d3			; hi = vram_stride (2), lo = snes_step (1)
	cmpi.b	#1, d0
	bne.s	GenPrepInline_i1
	move.l	#(128<<16)|32, d3		; vertical column: stride 128, step 32
	bra.s	GenPrepInline_i2
GenPrepInline_i1:
	cmpi.b	#2, d0
	blo.s	GenPrepInline_i2
	move.l	#(0<<16)|128, d3		; +128: single-word runs
GenPrepInline_i2:
	moveq	#0, d0
	move.b	2(a1), d0
	lsl.w	#8, d0
	move.b	1(a1), d0			; SNES VRAM word addr
	moveq	#0, d4
	move.b	3(a1), d4			; byte count
	addq.l	#4, a1
	lsr.w	#1, d4				; word count
	beq.s	GenPrepInline_e
	bsr	GenVramKind			; d0 = map word offset, a4 = plane base, d7 = kind
	cmpi.b	#2, d7
	bhs.s	GenPrepInline_map
	add.w	d4, d4				; non-map entry: skip (same as GenInline)
	adda.w	d4, a1
	bra.s	GenPrepInline_e
GenPrepInline_map:
	moveq	#0, d5
	moveq	#0, d6
	cmpi.b	#3, d7
	bne.s	GenPrepInline_bg
	moveq	#8, d5
	move.w	#BG3_TILE_BASE, d6
GenPrepInline_bg:
	move.w	d0, d1				; running SNES map word offset
	subq.w	#1, d4
	suba.l	a2, a2				; a2 = open run start (0 = none)
	moveq	#0, d7				; lo = run dst, hi = expected next vram
GenPrepInline_w:
	move.w	d1, d0
	andi.w	#$07FF, d0
	bsr	GenMapAddr
	cmpi.w	#$D050, d0
	bne.s	GenPrepInline_v
	move.l	a2, d0
	beq.s	GenPrepInline_sk
	bsr	GenPrepFlushIn
	bcs.s	GenPrepInline_ov
GenPrepInline_sk:
	addq.l	#2, a1
	add.w	d3, d1
	dbf	d4, GenPrepInline_w
	bra.s	GenPrepInline_ee
GenPrepInline_v:
	move.l	a2, d2
	beq.s	GenPrepInline_new
	move.l	d3, d2
	swap	d2
	tst.w	d2				; stride 0 -> always new run
	beq.s	GenPrepInline_fl2
	move.l	d7, d2
	swap	d2
	cmp.w	d2, d0
	beq.s	GenPrepInline_put
GenPrepInline_fl2:
	move.w	d0, -(sp)
	bsr.s	GenPrepFlushIn
	bcs.s	GenPrepInline_ovp
	move.w	(sp)+, d0
GenPrepInline_new:
	movea.l	a0, a2
	move.w	d0, d7				; run dst
GenPrepInline_put:
	cmpa.l	#GEN_MAPBUF+MAPBUF_MAX, a0
	bhs.s	GenPrepInline_ov
	swap	d3
	move.w	d3, d2				; vram_stride
	swap	d3
	add.w	d0, d2				; expected next vram
	swap	d7
	move.w	d2, d7
	swap	d7
	move.b	1(a1), d0
	lsl.w	#8, d0
	move.b	(a1), d0
	addq.l	#2, a1
	tst.w	d5
	beq.s	GenPrepInline_nb3
	bsr	GenBg3ShadowPut
GenPrepInline_nb3:
	bsr	GenMapWord
	move.w	d0, (a0)+
	add.w	d3, d1
	dbf	d4, GenPrepInline_w
GenPrepInline_ee:
	move.l	a2, d0
	beq	GenPrepInline_e
	bsr.s	GenPrepFlushIn
	bcc	GenPrepInline_e
	bra.s	GenPrepInline_ov
GenPrepInline_ovp:
	addq.l	#2, sp
GenPrepInline_ov:
	ori.b	#$01, ccr			; SEC
	rts
GenPrepInline_ok:
	suba.l	#GEN_MAPBUF, a0
	move.w	a0, (GEN_MAPUSED).l
	andi.b	#$FE, ccr			; CLC
	rts

; Flush MAPBUF run [a2..a0) to dst d7.w with stride hi(d3). Clears a2. C set on overflow.
GenPrepFlushIn:
	movem.l	d0/d2/d4/a0, -(sp)
	move.l	a0, d4
	sub.l	a2, d4
	move.l	d3, d2
	swap	d2
	cmpi.w	#128, d2
	bne.s	GenPrepFlushIn_h
	cmpi.w	#2, d4				; 1 word doesn't need $8F80
	bls.s	GenPrepFlushIn_h
	ori.w	#$8000, d4			; vertical column DMA flag
GenPrepFlushIn_h:
	movea.l	a2, a0
	move.w	d7, d0
	bsr	GenVblAdd
	suba.l	a2, a2
	movem.l	(sp)+, d0/d2/d4/a0
	rts

; V-blank: execute all queued DMAs in GEN_VBLQ, then clear or fallback each queue.
GenVblExec:
	move.w	(GEN_VBLQN).l, d7
	beq.s	GenVblExec_done
	jsr	GenQCacheInv			; prepared DMAs may write the planes
	lea	(GEN_VBLQ).l, a2
	subq.w	#1, d7
GenVblExec_l:
	movea.l	(a2)+, a0
	move.w	(a2)+, d0
	move.w	(a2)+, d4
	bclr	#15, d4
	bne.s	GenVblExec_col
	bsr	GenDma
	dbf	d7, GenVblExec_l
	bra.s	GenVblExec_done
GenVblExec_col:
	bsr	GenDmaCol
	dbf	d7, GenVblExec_l
GenVblExec_done:
	clr.w	(GEN_VBLQN).l
	move.b	(GEN_VBLFLAGS).l, d0
	clr.b	(GEN_VBLFLAGS).l
	move.w	d0, -(sp)
	btst	#0, d0
	beq.s	GenVblExec_fb05
	moveq	#0, d1
	move.b	(GEN_PREPCB).l, d1
	bsr	GenVramQueue_e			; handle any entries appended after GenVblPrepare
	bra.s	GenVblExec_chk06
GenVblExec_fb05:
	bsr	GenVramQueue
GenVblExec_chk06:
	move.w	(sp), d0
	btst	#1, d0
	beq.s	GenVblExec_fb06
	moveq	#0, d7
	move.b	(W+$CC).w, d7
	moveq	#0, d1
	move.b	(GEN_PREPCC).l, d1
	sub.w	d1, d7
	bls.s	GenVblExec_c06
	lea	(W+$0600).w, a1
	adda.w	d1, a1
	bsr	GenInline
GenVblExec_c06:
	clr.b	(W+$CC).w
	bra.s	GenVblExec_chke0
GenVblExec_fb06:
	bsr	GenInlineQueue
GenVblExec_chke0:
	move.w	(sp)+, d0
	btst	#2, d0
	beq.s	GenVblExec_fbe0
	moveq	#0, d7
	move.b	(W+$CE).w, d7
	lsl.w	#8, d7
	move.b	(W+$CD).w, d7
	move.w	(GEN_PREPCD).l, d1
	sub.w	d1, d7
	bls.s	GenVblExec_ce0
	lea	(WRAM7E+$6000).l, a1
	adda.w	d1, a1
	bsr	GenInline
GenVblExec_ce0:
	clr.b	(W+$CD).w
	clr.b	(W+$CE).w
	rts
GenVblExec_fbe0:
	bra	GenInlineQueueE000

; ---------------------------------------------------------------------------
; Palette plans. A plan is 24 line-map bytes (BG 0-7, BG3 0-7, OBJ 0-7),
; 64 color-slot sources (SNES CGRAM index per Genesis slot) and a window word.
; ---------------------------------------------------------------------------
GenSetPlan:					; d0 = plan number
	jsr	GenQCacheInv
	move.b	d0, (GEN_PLAN).l
	move.b	#1, (GEN_MMPAL).l		; Mega Man's OBJ palette: 1, but 0 in Auto's shop
	cmpi.b	#PLAN_LAB, d0			; lab: Mega Man is OBJ palette 4
	bne.s	GenSetPlan_nl
	move.b	#4, (GEN_MMPAL).l
	bra.s	GenSetPlan_mm
GenSetPlan_nl:
	cmpi.b	#PLAN_SHOP, d0			; and in the intro story (plans 24-29)
	beq.s	GenSetPlan_m0
	cmpi.b	#PLAN_INTRO, d0
	blo.s	GenSetPlan_mm
	cmpi.b	#PLAN_WGET, d0			; weapon get (30): not an intro plan
	beq.s	GenSetPlan_mm
GenSetPlan_m0:	clr.b	(GEN_MMPAL).l
	cmpi.b	#PLAN_TRIAL, d0			; intro trial: line 0 is BG palette 4, the sprites
	bne.s	GenSetPlan_mm			; go to line 1 (no OBJ palette 7 there)
	move.b	#7, (GEN_MMPAL).l
GenSetPlan_mm:
	andi.w	#$FF, d0
	mulu.w	#24+64+2, d0
	lea	GenPlans, a0
	adda.w	d0, a0
	lea	(GEN_LINEMAP).l, a1
	moveq	#24+64-1, d1
GenSetPlan_c:	move.b	(a0)+, (a1)+
	dbf	d1, GenSetPlan_c
	move.b	(a0)+, (GEN_WINDOW).l
	move.b	(a0)+, (GEN_WINDOW+1).l
	moveq	#0, d0
	move.b	(GEN_PLAN).l, d0
	add.w	d0, d0
	add.w	d0, d0
	lea	GenPlanTiles, a0
	move.l	(a0,d0.w), (GEN_TILELINE).l	; per-tile lines (tileplan.py), 0 = none
	lea	GenPlanSections, a0
	move.l	(a0,d0.w), (GEN_SECTAB).l	; per-section line 2-3 colors, 0 = none
	lea	GenPlanObjLine, a0		; fixed sprite line 1 (objfix.asm), 0 = dynamic
	move.l	(a0,d0.w), (GEN_OBJFIXT).l
	clr.l	(GEN_OBJFIX).l
	lea	GenPlanObjBake, a0		; baked sprite tiles (objbake.asm), 0 = none
	move.l	(a0,d0.w), (GEN_OBJBAKE).l
	st	(GEN_SECKEY).l
	lea	(GEN_LINEMAP+16).l, a0		; OBJ palettes the plan puts on lines 2-3: pinned
	moveq	#0, d1
	moveq	#7, d0
GenSetPlan_pin:	cmpi.b	#2, (a0,d0.w)
	blo.s	GenSetPlan_pn
	bset	d0, d1
GenSetPlan_pn:	dbf	d0, GenSetPlan_pin
	move.b	d1, (GEN_OBJPIN).l
	clr.b	(GEN_DYNOBJ).l			; stage plans (2..7): sprite line 1 follows the screen
	move.b	(GEN_PLAN).l, d0
	cmpi.b	#PLAN_STAGE, d0
	blo.s	GenSetPlan_ndyn
	cmpi.b	#PLAN_PAUSE, d0
	blo.s	GenSetPlan_dyn
	cmpi.b	#PLAN_LAB, d0			; lab (generated scene plan): dynamic sprites too
	beq.s	GenSetPlan_dyn
	cmpi.b	#PLAN_WGET, d0			; weapon get: static (logo sprites exact on line 1)
	beq.s	GenSetPlan_ndyn
	cmpi.b	#13, d0			; generated stage plans (13..): sprite line 1 follows the screen too
	blo.s	GenSetPlan_ndyn
GenSetPlan_dyn:
	st	(GEN_DYNOBJ).l
GenSetPlan_ndyn:
	st	(GEN_OBJL1).l
	bsr	GenObjPlanReset
	lea	(GEN_OBJAREAP).l, a0		; GenObjDyn sees no area this tick,
	clr.l	(a0)+
	clr.l	(a0)+
	clr.l	(a0)+
	clr.l	(a0)+
	tst.b	(GEN_FBUILD).l			; nor next tick unless this tick's
	bne.s	GenSetPlan_ka			; pass already ran (it tallies after)
	lea	(GEN_OBJAREA).l, a0
	clr.l	(a0)+
	clr.l	(a0)+
	clr.l	(a0)+
	clr.l	(a0)+
GenSetPlan_ka:
	clr.b	(OBJ_HOLD).l			; new plan: no anchor hold
	bsr	GenCramCacheInv
	bset	#0, (GEN_FLAGS).l		; re-upload the palette (Genesis-only flag)
	bra	GenObjAttrBuild

GenPlanSections:				; per plan: PlanSections table (tileplan.py) or 0
	dc.l	0, 0, 0, PlanSections3, PlanSections4, PlanSections5, PlanSections6, PlanSections7
	dc.l	0, 0, 0, 0, 0, PlanSections13, PlanSections14, PlanSections15
	dc.l	PlanSections16, PlanSections17, PlanSections18, PlanSections19, PlanSections20, PlanSections21, 0, 0
	dc.l	0, 0, 0, 0, 0, 0, 0, 0

PLAN_DEFAULT	equ	0
PLAN_BOOT_TEXT	equ	1
PLAN_STAGE	equ	2
PLAN_STAGE0	equ	3
PLAN_STAGE1	equ	4			; Freeze Man
PLAN_STAGE2	equ	5			; Cloud Man
PLAN_STAGE3	equ	6			; Junk Man
PLAN_STAGE7	equ	7			; Burst Man
PLAN_PAUSE	equ	8			; Weapons / Pause menu (BG1/3/4/6)
PLAN_STAGESEL	equ	9			; Stage Select (BG1/2/4 + OBJ0 cursor)
PLAN_PASSWORD	equ	10			; Password screen (OBJ1 portraits, BG1 sky, BG4 cabinet, BG6 LED)
PLAN_TITLE	equ	11			; Title screen (BG1 logo, BG3 VII/triangle, BG4 text, OBJ0 CAPCOM/cursor)
PLAN_LAB	equ	12			; Dr. Light's lab (generated, lab_plan.py; BG tile set 142, TM $16)
PLAN_WGET	equ	30			; weapon get screen (same tile set, TM $15: BG1 portrait)
PLAN_STAGE5	equ	21			; stage $5 (generated)
PLAN_INTRO	equ	24			; intro story: 24-29 (generated, tools/intro_plan.py; tile/map sets switch)
PLAN_TRIAL	equ	26			; intro: trial (BG1 + hidden BG2 newspaper)
PLAN_NEWS	equ	29			; intro: newspaper (BG2 alone, TM $16)
PLAN_SHOP	equ	22			; Auto's shop (generated, scene_plan.py; set 127 switches to it)
PLAN_STAGED	equ	20			; stage $D (generated)
PLAN_STAGEC	equ	19			; stage $C (generated)
PLAN_STAGEB	equ	18			; stage $B (generated)
PLAN_STAGEA	equ	17			; stage $A (generated)
PLAN_STAGE9	equ	16			; stage $9 (generated)
PLAN_STAGE8	equ	15			; stage $8 (generated)
PLAN_STAGE6	equ	14			; stage $6 (generated)
PLAN_STAGE4	equ	13			; stage $4 (generated)

GenStagePlanTab:				; stage ($0B73) -> palette plan
	dc.b	PLAN_STAGE0, PLAN_STAGE1, PLAN_STAGE2, PLAN_STAGE3
	dc.b	PLAN_STAGE4, PLAN_STAGE5, PLAN_STAGE6, PLAN_STAGE7
	dc.b	PLAN_STAGE8, PLAN_STAGE9, PLAN_STAGEA, PLAN_STAGEB
	dc.b	PLAN_STAGEC, PLAN_STAGED, PLAN_STAGE, PLAN_STAGE
	even

; GenSetStagePlan: switch to the active stage's palette plan (preserves all regs)
GenSetStagePlan:
	movem.l	d0-d2/a0-a1, -(sp)
	moveq	#0, d0
	move.b	(W+$0B73).w, d0
	andi.w	#$0F, d0
	lea	GenStagePlanTab, a0
	move.b	(a0,d0.w), d0
	cmp.b	(GEN_PLAN).l, d0
	beq.s	GenSetStagePlan_x
	bsr	GenSetPlan
GenSetStagePlan_x:
	movem.l	(sp)+, d0-d2/a0-a1
	rts

GenPlans:
; 0: default - line n shows SNES palette n, BG3 on line 0, OBJ p -> line p&3
	dc.b	0,1,2,3,0,1,2,3, 0,0,0,0,0,0,0,0, 0,1,2,3,0,1,2,3
	dc.b	$00,$01,$02,$03,$04,$05,$06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F
	dc.b	$10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F
	dc.b	$20,$21,$22,$23,$24,$25,$26,$27,$28,$29,$2A,$2B,$2C,$2D,$2E,$2F
	dc.b	$30,$31,$32,$33,$34,$35,$36,$37,$38,$39,$3A,$3B,$3C,$3D,$3E,$3F
	dc.w	$0000
; 1: boot text (copyright screen) - BG3 palette 1 (CGRAM 4-7) on line 0,
;    window covers the whole screen
	dc.b	0,1,2,3,0,1,2,3, 0,0,0,0,0,0,0,0, 0,1,2,3,0,1,2,3
	dc.b	$00,$05,$06,$07,$04,$05,$06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F
	dc.b	$10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F
	dc.b	$20,$21,$22,$23,$24,$25,$26,$27,$28,$29,$2A,$2B,$2C,$2D,$2E,$2F
	dc.b	$30,$31,$32,$33,$34,$35,$36,$37,$38,$39,$3A,$3B,$3C,$3D,$3E,$3F
	dc.w	$9280				; window: from row 0 down (whole screen)
; 2: stages (stand-in until the per-stage planner): lines 0-1 = OBJ palettes 1
;    and 3 (Mega Man, most enemies), lines 2-3 = BG palettes 2 and 3; other
;    palettes fall onto the nearest of those lines. BG3 (dialogue) on line 3.
	dc.b	2,3,2,3,2,3,2,3, 3,3,3,3,3,3,3,3, 1,0,1,1,1,0,1,1
	dc.b	$00,$91,$92,$93,$94,$95,$96,$97,$98,$99,$9A,$9B,$9C,$9D,$9E,$9F
	dc.b	$B0,$B1,$B2,$B3,$B4,$B5,$B6,$B7,$B8,$B9,$BA,$BB,$BC,$BD,$BE,$BF
	dc.b	$20,$21,$22,$23,$24,$25,$26,$27,$28,$29,$2A,$2B,$2C,$2D,$2E,$2F
	dc.b	$30,$31,$32,$33,$34,$35,$36,$37,$38,$39,$3A,$3B,$3C,$3D,$3E,$3F
	dc.w	$0000				; window: only for dialogue (see GenWindow)
; 3: intro stage (generated)
	include	"../build/plans/plan3.asm"
; 4: Freeze Man stage ($0B73 = 1, generated)
	include	"../build/plans/plan4.asm"
; 5: Cloud Man stage ($0B73 = 2, generated)
	include	"../build/plans/plan5.asm"
; 6: Junk Man stage ($0B73 = 3, generated)
	include	"../build/plans/plan6.asm"
; 7: Burst Man stage ($0B73 = 7, generated)
	include	"../build/plans/plan7.asm"
; 8: Weapons / Pause menu - exact 4 active BG palettes (BG1, BG2, BG3, BG5) + black backdrop
	dc.b	3,0,1,2,3,3,3,3, 3,3,3,3,3,3,3,3, 0,1,2,3,0,1,2,3
	dc.b	$00,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F
	dc.b	$20,$21,$22,$23,$24,$25,$26,$27,$28,$29,$2A,$2B,$2C,$2D,$2E,$2F
	dc.b	$30,$31,$32,$33,$34,$35,$36,$37,$38,$39,$3A,$3B,$3C,$3D,$3E,$3F
	dc.b	$50,$51,$52,$53,$54,$55,$56,$57,$58,$59,$5A,$5B,$5C,$5D,$5E,$5F
	dc.w	$0000
; 9: Stage Select (generated, tools/stagesel_plan.py)
	include	"../build/plans/plan9.asm"
; 10: Password screen - line 0 = OBJ3 (warm character portraits), line 1 = BG1 (sky/clouds/city),
;     line 2 = BG4 (silver cabinet/gold latches/red button), line 3 = BG6 (orange PASSWORD LED)
	dc.b	2,1,3,1,2,2,3,3, 2,2,2,2,2,2,2,2, 0,0,0,0,0,0,0,0
	dc.b	$50,$B1,$B2,$B3,$B4,$B5,$B6,$B7,$B8,$B9,$BA,$BB,$BC,$BD,$BE,$BF
	dc.b	$10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F
	dc.b	$40,$41,$42,$43,$44,$45,$46,$47,$48,$49,$4A,$4B,$4C,$4D,$4E,$4F
	dc.b	$60,$61,$62,$63,$64,$65,$66,$67,$68,$69,$6A,$6B,$6C,$6D,$6E,$6F
	dc.w	$0000
; 11: Title screen - line 0 = BG1 (MEGA MAN logo + dark navy backdrop), line 1 = BG3 (VII + red triangle),
;     line 2 = BG4 (white/grey menu text), line 3 = OBJ0 (CAPCOM + cursor dot + -STEREO-)
	dc.b	2,0,0,1,2,3,2,2, 2,2,2,2,2,2,2,2, 3,3,3,3,3,3,3,3
	dc.b	$00,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F
	dc.b	$00,$31,$32,$33,$34,$35,$36,$37,$38,$39,$3A,$3B,$3C,$3D,$3E,$3F
	dc.b	$00,$41,$42,$43,$44,$45,$46,$47,$48,$49,$4A,$4B,$4C,$4D,$4E,$4F
	dc.b	$00,$81,$82,$83,$84,$85,$86,$87,$88,$89,$8A,$8B,$8C,$8D,$8E,$8F
	dc.w	$0000
; 12: Dr. Light's lab (generated, tools/lab_plan.py; set 142 switches to it)
	include	"../build/plans/plan12.asm"
	even

; 13: stage $4 (generated)
	include	"../build/plans/plan13.asm"
; 14: stage $6 (generated)
	include	"../build/plans/plan14.asm"
; 15: stage $8 (generated)
	include	"../build/plans/plan15.asm"
; 16: stage $9 (generated)
	include	"../build/plans/plan16.asm"
; 17: stage $A (generated)
	include	"../build/plans/plan17.asm"
; 18: stage $B (generated)
	include	"../build/plans/plan18.asm"
; 19: stage $C (generated)
	include	"../build/plans/plan19.asm"
; 20: stage $D (generated)
	include	"../build/plans/plan20.asm"
; 21: stage $5 (generated)
	include	"../build/plans/plan21.asm"
; 22: Auto's shop (generated, tools/scene_plan.py)
	include	"../build/plans/plan22.asm"
; 23: Password screen (generated, tools/scene_plan.py)
	include	"../build/plans/plan23.asm"
; 24-29: intro story scenes (generated, tools/intro_plan.py)
	include	"../build/plans/plan24.asm"
	include	"../build/plans/plan25.asm"
	include	"../build/plans/plan26.asm"
	include	"../build/plans/plan27.asm"
	include	"../build/plans/plan28.asm"
	include	"../build/plans/plan29.asm"
; 30: weapon get screen (generated, tools/lab_plan.py; GenWindowPrepare: plan 12 with TM $15)
	include	"../build/plans/plan30.asm"
; ---------------------------------------------------------------------------
; Palette upload: each Genesis slot takes the SNES color named in GEN_SLOTSRC,
; scaled by the SNES master brightness ($AD & 15).
; ---------------------------------------------------------------------------
; GenPalPrepare (main loop, end of a game frame): rebuild the CRAM buffer when the
; game changed CGRAM ($C9), the palette plan changed (GEN_FLAGS bit 0) or the
; brightness changed. v-blank only DMAs it (GenPalUpload).
GenPalPrepare:
	bsr.s	GenPalPrepare_0
	bra	GenWaterPrep			; water palette split (water.asm)
GenPalPrepare_0:
	bclr	#0, (GEN_FLAGS).l
	bne.s	GenPalPrepare_go
	tst.b	(W+$C9).w
	bne.s	GenPalPrepare_go
	moveq	#$0F, d0
	and.b	(W+$AD).w, d0
	cmp.b	(GEN_LAST_AD).l, d0
	bne.s	GenPalPrepare_go
	move.b	(W+$BD).w, d0			; check SNES colour-math ($BD,$BE,$BF,$C0) change
	lsl.w	#8, d0
	move.b	(W+$BE).w, d0
	swap	d0
	move.b	(W+$BF).w, d0
	lsl.w	#8, d0
	move.b	(W+$C0).w, d0
	cmp.l	(GEN_LASTMATH).l, d0
	beq.s	GenPalPrepare_x
GenPalPrepare_go:
	bra	GenPaletteSlots
GenPalPrepare_x:	rts

; v-blank: DMA the prepared colours to CRAM (64 words = 128 bytes, < 1 line).
GenPalUpload:
	tst.b	(GEN_PALREADY).l
	beq.s	GenPalUpload_x
	clr.b	(GEN_PALREADY).l
	lea	(VDP_CTRL).l, a6
	move.w	#$8F02, (a6)
	move.w	#$9340, (a6)			; 64 words
	move.w	#$9400, (a6)
	move.l	#GEN_CRAMBUF>>1, d0
	move.w	#$9500, d1
	move.b	d0, d1
	move.w	d1, (a6)
	lsr.l	#8, d0
	move.w	#$9600, d1
	move.b	d0, d1
	move.w	d1, (a6)
	lsr.l	#8, d0
	andi.w	#$7F, d0
	ori.w	#$9700, d0
	move.w	d0, (a6)
	move.l	#$C0000080, (a6)		; CRAM DMA to $0000
	bra	GenWaterNrm			; copy for the water split (water.asm)
GenPalUpload_x:	rts

GenCramCacheInv:
	lea	(GEN_CRAMSRC).l, a0
	moveq	#-1, d0
	moveq	#32-1, d1
GenCramCacheInv_l:
	move.l	d0, (a0)+
	dbf	d1, GenCramCacheInv_l
	rts

GenPaletteSlots:
	move.b	(W+$BD).w, d0			; record current ($BD,$BE,$BF,$C0)
	lsl.w	#8, d0
	move.b	(W+$BE).w, d0
	swap	d0
	move.b	(W+$BF).w, d0
	lsl.w	#8, d0
	move.b	(W+$C0).w, d0
	cmp.l	(GEN_LASTMATH).l, d0		; colour-math changed (e.g. a flash ended)?
	beq.s	GenPaletteSlots_sm		; GEN_CRAMBUF still holds the old tint:
	move.l	d0, -(sp)
	bsr	GenCramCacheInv			; rebuild every slot from CGRAM
	move.l	(sp)+, d0
GenPaletteSlots_sm:
	move.l	d0, (GEN_LASTMATH).l
	move.b	(W+$AD).w, d7
	andi.w	#$0F, d7
	move.b	d7, (GEN_LAST_AD).l
	cmpi.b	#$0F, d7			; full brightness: straight table lookup
	bne	GenPaletteSlots_fade
	; If colour-math is active, invalidate cache so GEN_CRAMBUF is rebuilt cleanly from CGRAM
	tst.b	(W+$BD).w
	beq.s	GenPaletteSlots_cgo
	btst	#1, (W+$BC).w
	bne.s	GenPaletteSlots_cgo
	tst.b	(W+$C5).w
	beq.s	GenPaletteSlots_c5
	cmpi.b	#PLAN_INTRO, (GEN_PLAN).l	; intro: the colour window only keeps the bars black
	blo.s	GenPaletteSlots_cgo
GenPaletteSlots_c5:
	move.b	(W+$BE).w, d0
	or.b	(W+$BF).w, d0
	or.b	(W+$C0).w, d0
	beq.s	GenPaletteSlots_cgo
	bsr	GenCramCacheInv
GenPaletteSlots_cgo:
	lea	(GEN_CRAMBUF).l, a1		; colours go to a RAM buffer (DMA'd in v-blank)
	lea	(GEN_SLOTSRC).l, a3
	lea	(W+$0300).w, a0
	lea	SnesToGenColor, a2
	lea	(GEN_CRAMSRC).l, a4
	moveq	#0, d5				; dirty flag
	moveq	#16-1, d6
	bra.s	GenPaletteSlots_q
GenPaletteSlots_new:				; d1 = new colour; a4 = past its GEN_CRAMSRC word
	move.w	d1, -2(a4)
	ror.w	#8, d1
	add.w	d1, d1				; strip bit 15 + *2 for 64 KB table
	andi.l	#$FFFF, d1
	move.w	(a2,d1.l), GEN_CRAMBUF-GEN_CRAMSRC-2(a4)
	moveq	#1, d5
	rts
GenPaletteSlots_q:				; 4 slots per pass; unchanged slot = 48 cycles
	rept	4
	moveq	#0, d0
	move.b	(a3)+, d0
	add.w	d0, d0
	move.w	(a0,d0.w), d1			; little-endian BGR555 (even-aligned)
	cmp.w	(a4)+, d1
	beq.s	*+4
	bsr.s	GenPaletteSlots_new
	endr
	dbf	d6, GenPaletteSlots_q
GenPaletteSlots_chk:
	tst.b	d5
	beq	GenPaletteSlots_x		; 0 slots changed: skip CRAM DMA
GenPaletteSlots_black:
	jsr	GenObjFixCram			; fixed sprite line 1 (objfix.asm)
	; Full-screen SNES fixed-color colour-math (flashes, lightning, fade-to-white, tints)
	move.b	(W+$BD).w, d0
	beq	GenPaletteSlots_nomath
	btst	#1, (W+$BC).w			; subscreen mode (not fixed color)?
	bne	GenPaletteSlots_nomath
	tst.b	(W+$C5).w			; window-clipped (speech bubble)?
	beq.s	GenPaletteSlots_w0
	cmpi.b	#PLAN_INTRO, (GEN_PLAN).l	; intro story: the window only keeps the letterbox
	blo	GenPaletteSlots_nomath		; bars out, and they are the backdrop (entry 0, kept)
GenPaletteSlots_w0:
	moveq	#0, d2
	move.b	(W+$BE).w, d2			; R (0..31)
	moveq	#0, d3
	move.b	(W+$BF).w, d3			; G (0..31)
	moveq	#0, d4
	move.b	(W+$C0).w, d4			; B (0..31)
	move.w	d2, d1
	or.w	d3, d1
	or.w	d4, d1
	beq	GenPaletteSlots_nomath
	lsr.w	#2, d2				; 0..7
	add.w	d2, d2				; 0..14 (Genesis R step = 2)
	lsr.w	#2, d3
	lsl.w	#5, d3				; Genesis G ($00E0)
	lsr.w	#2, d4
	lsl.w	#8, d4
	add.w	d4, d4				; Genesis B ($0E00)
	lea	(GEN_CRAMBUF).l, a1
	move.w	(a1), -(sp)			; backdrop, restored for the intro plans
	moveq	#64-1, d6
	tst.b	d0				; bit 7: 0 = add, 1 = subtract
	bmi.s	GenPaletteSlots_sub
GenPaletteSlots_add:
	move.w	(a1), d0
	move.w	d0, d1
	andi.w	#$000E, d1
	add.w	d2, d1
	cmpi.w	#$000E, d1
	bls.s	GenPaletteSlots_ar
	moveq	#$0E, d1
GenPaletteSlots_ar:
	move.w	d0, d5
	andi.w	#$00E0, d5
	add.w	d3, d5
	cmpi.w	#$00E0, d5
	bls.s	GenPaletteSlots_ag
	move.w	#$00E0, d5
GenPaletteSlots_ag:
	or.w	d5, d1
	andi.w	#$0E00, d0
	add.w	d4, d0
	cmpi.w	#$0E00, d0
	bls.s	GenPaletteSlots_ab
	move.w	#$0E00, d0
GenPaletteSlots_ab:
	or.w	d0, d1
	move.w	d1, (a1)+
	dbf	d6, GenPaletteSlots_add
	bra.s	GenPaletteSlots_mend
GenPaletteSlots_sub:
	move.w	(a1), d0
	move.w	d0, d1
	andi.w	#$000E, d1
	sub.w	d2, d1
	bpl.s	GenPaletteSlots_sr
	moveq	#0, d1
GenPaletteSlots_sr:
	move.w	d0, d5
	andi.w	#$00E0, d5
	sub.w	d3, d5
	bpl.s	GenPaletteSlots_sg
	moveq	#0, d5
GenPaletteSlots_sg:
	or.w	d5, d1
	andi.w	#$0E00, d0
	sub.w	d4, d0
	bpl.s	GenPaletteSlots_sb
	moveq	#0, d0
GenPaletteSlots_sb:
	or.w	d0, d1
	move.w	d1, (a1)+
	dbf	d6, GenPaletteSlots_sub
GenPaletteSlots_mend:
	move.w	(sp)+, d0
	cmpi.b	#PLAN_INTRO, (GEN_PLAN).l
	blo.s	GenPaletteSlots_nomath
	move.w	d0, (GEN_CRAMBUF).l
GenPaletteSlots_nomath:
	clr.w	(GEN_CRAMBUF+$7E).l		; line 3 slot 15: always black (margin sprites)
	st	(GEN_PALREADY).l
	tst.b	(GEN_DYNOBJ).l			; stage plans: line 3 slot 14 = text-box white,
	bne.s	GenPaletteSlots_boxw
	cmpi.b	#PLAN_LAB, (GEN_PLAN).l		; lab and weapon get (scene plans) too
	beq.s	GenPaletteSlots_boxw
	cmpi.b	#PLAN_WGET, (GEN_PLAN).l
	bne.s	GenPaletteSlots_x
GenPaletteSlots_boxw:				; dimmed with the screen brightness
	moveq	#0, d0
	move.b	(GEN_LAST_AD).l, d0
	lsl.w	#3, d0
	lea	BrightTab+7, a0
	moveq	#0, d1
	move.b	(a0,d0.w), d1			; level 0-7
	add.w	d1, d1
	move.w	d1, d0
	lsl.w	#4, d0
	or.w	d0, d1				; G
	lsl.w	#4, d0
	or.w	d0, d1				; B
	move.w	d1, (GEN_CRAMBUF+$7C).l
GenPaletteSlots_x:
	rts
GenPaletteSlots_fade:
	bsr	GenCramCacheInv			; fade modifies brightness: invalidate cache
	lsl.w	#3, d7
	lea	BrightTab, a2
	adda.w	d7, a2
	lea	(GEN_CRAMBUF).l, a1
	lea	(GEN_SLOTSRC).l, a3
	lea	(W+$0300).w, a0
	lea	Round5to3, a4
	moveq	#64-1, d6
GenPaletteSlots_col:
	moveq	#0, d0
	move.b	(a3)+, d0
	add.w	d0, d0
	move.w	(a0,d0.w), d1			; little-endian BGR555 (even)
	ror.w	#8, d1
	move.w	d1, d2
	andi.w	#31, d2
	move.b	(a4,d2.w), d2			; 5-bit -> nearest 3-bit level
	move.b	(a2,d2.w), d2
	add.w	d2, d2				; R
	move.w	d1, d3
	lsr.w	#5, d3
	andi.w	#31, d3
	move.b	(a4,d3.w), d3
	move.b	(a2,d3.w), d3
	lsl.w	#5, d3				; G
	or.w	d3, d2
	lsr.w	#8, d1
	lsr.w	#2, d1
	andi.w	#31, d1
	move.b	(a4,d1.w), d1
	move.b	(a2,d1.w), d1
	lsl.w	#8, d1
	add.w	d1, d1				; B
	or.w	d1, d2
	move.w	d2, (a1)+
	dbf	d6, GenPaletteSlots_col
	bra	GenPaletteSlots_black

Round5to3:
	dc.b	0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 7, 7, 7
	even

; BG3 -> window plane. Split into GenWindowPrepare (main loop, before map
; conversion so GEN_BOX is current) and GenWindow (v-blank, VDP writes + compose).
GenWindowPrepare:
	move.b	(GEN_PLAN).l, d0
	cmpi.b	#PLAN_LAB, d0			; lab (TM $16) <-> weapon get (TM $15): one tile set,
	beq.s	GenWindowPrepare_lab		; two plans (tools/lab_plan.py)
	cmpi.b	#PLAN_WGET, d0
	bne.s	GenWindowPrepare_nl
GenWindowPrepare_lab:
	moveq	#PLAN_LAB, d1
	cmpi.b	#$15, (W+$BA).w
	bne.s	GenWindowPrepare_lt
	moveq	#PLAN_WGET, d1
GenWindowPrepare_lt:
	cmp.b	d1, d0
	beq.s	GenWindowPrepare_go
	cmpi.b	#PLAN_WGET, d1			; to the weapon get: clear the lab's text box
	bne.s	GenWindowPrepare_lc		; (window rows 20-27, GenWindow)
	st	(GEN_WINCLR).l
GenWindowPrepare_lc:
	move.b	d1, d0
	bra.s	GenWindowPrepare_sw
GenWindowPrepare_nl:
	cmpi.b	#PLAN_INTRO, d0			; intro plans live while the intro runs ($DF = 2);
	blo.s	GenWindowPrepare_go		; it ends (or start is pressed) into the title
	cmpi.b	#2, (W+$DF).w
	beq.s	GenWindowPrepare_in
	moveq	#PLAN_TITLE, d0
	bra.s	GenWindowPrepare_sw
GenWindowPrepare_in:
	cmpi.b	#PLAN_TRIAL, d0			; intro trial <-> newspaper: same map sets, the
	beq.s	GenWindowPrepare_tr		; newspaper is BG2 alone (TM $16): its own plan
	cmpi.b	#PLAN_NEWS, d0
	bne.s	GenWindowPrepare_go
	cmpi.b	#$16, (W+$BA).w
	beq.s	GenWindowPrepare_go
	moveq	#PLAN_TRIAL, d0
	bra.s	GenWindowPrepare_sw
GenWindowPrepare_tr:
	cmpi.b	#$16, (W+$BA).w
	bne.s	GenWindowPrepare_go
	moveq	#PLAN_NEWS, d0
GenWindowPrepare_sw:
	movem.l	d0-d7/a0-a6, -(sp)
	jsr	GenSetPlan
	movem.l	(sp)+, d0-d7/a0-a6
GenWindowPrepare_go:
	btst	#2, (W+$BA).w
	beq	GenWindowPrepare_off
	cmpi.b	#$0A, (GEN_BG3SC).l
	bne	GenWindowPrepare_plan
	cmpi.b	#PLAN_WGET, (GEN_PLAN).l	; weapon get: BG3 (grey, "YOU GET" text) in the
	beq	GenWindowPrepare_plan		; plan's window, the whole screen
	cmpi.b	#PLAN_INTRO, (GEN_PLAN).l	; intro story: captions in the plan's window (rows 20-27)
	bhs	GenWindowPrepare_plan
	tst.b	(GEN_DYNOBJ).l			; stage: text box at the bottom (rows 20-27)
	bne.s	GenWindowPrepare_box
	cmpi.b	#PLAN_LAB, (GEN_PLAN).l		; Dr. Light's Lab / Weapon Get also uses bottom text box
	beq.s	GenWindowPrepare_box
	move.w	#$920A, (GEN_BOXWIN).l		; dialogue rows 0-9 (non-stage screens)
	bra	GenWindowPrepare_nobox
GenWindowPrepare_box:
	move.w	#$9280|BOX_ROW, (GEN_BOXWIN).l
	sf	(GEN_BOXUP).l
	cmpi.b	#PLAN_SHOP, (GEN_PLAN).l	; Auto's shop: the bubble is in the upper half,
	beq.s	GenWindowPrepare_bup		; the characters stand on the bottom rows
	bsr	GenBubbleUp			; SNES white bubble at the top (textbox.asm)
	bne.s	GenWindowPrepare_bdn
GenWindowPrepare_bup:
	move.w	#$9200|BOX_ROWS, (GEN_BOXWIN).l	; window rows 0-7
	st	(GEN_BOXUP).l
GenWindowPrepare_bdn:
	tst.b	(GEN_BOX).l
	bne.s	GenWindowPrepare_have
	st	(GEN_BOX).l			; box opens: font background white, full compose
	move.b	#1, (GEN_FONTTGT).l
	clr.w	(GEN_FONTCUR).l
	st	(GEN_BOXSRC).l
	move.l	#-1, (GEN_BOXROWS).l
GenWindowPrepare_have:
	bsr	GenBubbleTop			; d0 = bubble's top BG3 row
	move.b	d0, (GEN_BOXTOP).l
	moveq	#0, d1				; + BG3 vertical scroll in whole rows
	move.b	(W+$B8).w, d1
	addq.w	#4, d1
	lsr.w	#3, d1
	add.w	d0, d1
	move.b	d1, (GEN_BOXNEW).l
	rts
GenWindowPrepare_plan:
	move.w	(GEN_WINDOW).l, d0
	beq.s	GenWindowPrepare_off
	move.w	d0, (GEN_BOXWIN).l
	bra.s	GenWindowPrepare_nobox
GenWindowPrepare_off:
	move.w	#$9200, (GEN_BOXWIN).l
GenWindowPrepare_nobox:
	tst.b	(GEN_BOX).l			; box closes: font background back to clear
	beq.s	GenWindowPrepare_x
	clr.b	(GEN_BOX).l
	clr.b	(GEN_FONTTGT).l
	clr.w	(GEN_FONTCUR).l
GenWindowPrepare_x:
	rts

GenWindow:
	lea	(VDP_CTRL).l, a6
	tst.b	(GEN_WINCLR).l			; weapon get: the lab's BG3 (bubble, box) goes, rows
	beq.s	GenWindow_nc			; 0-27, columns 4-35 (0-3 and 36-39: black margin)
	sf	(GEN_WINCLR).l
	movem.l	d0/d4/d7, -(sp)
	move.w	#VRAM_WINDOW+4*2, d0
	moveq	#28-1, d7
GenWindow_cl:
	moveq	#64, d4
	bsr	GenDmaFill
	addi.w	#128, d0
	dbf	d7, GenWindow_cl
	movem.l	(sp)+, d0/d4/d7
GenWindow_nc:
	move.w	#$9102, (a6)			; left 32 px: window (black margin, GenWindowMargin)
	move.w	(GEN_BOXWIN).l, (a6)
	tst.b	(GEN_BOX).l
	beq.s	GenWindow_x
	moveq	#0, d1
	move.b	(GEN_BOXNEW).l, d1
	cmp.b	(GEN_BOXSRC).l, d1
	beq.s	GenWindow_same
	move.b	d1, (GEN_BOXSRC).l
	clr.b	(GEN_BOXDIRTY).l
	move.l	#-1, (GEN_BOXROWS).l		; scroll/open: compose all 8 rows
	bra	GenBoxCompose
GenWindow_same:
	tst.b	(GEN_BOXDIRTY).l
	beq.s	GenWindow_x
	clr.b	(GEN_BOXDIRTY).l
	bra	GenBoxCompose			; only dirty rows in GEN_BOXROWS
GenWindow_x:	rts

; ---------------------------------------------------------------------------
; Sprite tiles: SNES OBJ tile s (16 per row) is stored at Genesis tile
; GEN_OBJ_TILE0 + perm(s), perm = 2x2 blocks in column-major order, so an
; aligned SNES 16x16 sprite is one Genesis 16x16 sprite.
; ---------------------------------------------------------------------------
GEN_OBJ_TILE0	equ	$8000/32

; d0.w = SNES OBJ tile (0-511) -> d0.w = perm(s). Uses d3.
GenObjPerm:
	movem.l	d3-d5, -(sp)
	move.w	d0, d3
	lsr.w	#4, d3				; row
	andi.w	#$0F, d0			; col
	move.w	d3, d4
	lsr.w	#1, d4
	lsl.w	#3, d4				; (row>>1)*8
	move.w	d0, d5
	lsr.w	#1, d5
	add.w	d5, d4				; block
	lsl.w	#2, d4				; block*4
	andi.w	#1, d3				; row&1
	add.w	d3, d4
	andi.w	#1, d0
	add.w	d0, d0				; (col&1)*2
	add.w	d4, d0
	movem.l	(sp)+, d3-d5
	rts

; DMA d4 bytes of sprite tiles from a0 to SNES OBJ tile d0 onward (permuted).
GenObjTilesDma:
	movem.l	d0-d7/a0/a3, -(sp)
	lea	GenObjPermTab, a3
	move.w	d0, d6				; SNES tile
	move.w	d4, d7
	lsr.w	#5, d7				; tiles
	subq.w	#1, d7
	bmi.s	GenObjTilesDma_done
GenObjTilesDma_t:
	move.w	d6, d0
	andi.w	#$1FF, d0
	add.w	d0, d0
	move.w	(a3,d0.w), d0
	lsl.w	#5, d0				; VRAM byte address
	bsr	GenObjTileUp			; shadow copy + recolor (objrecolor.asm)
	lea	32(a0), a0
	addq.w	#1, d6
	dbf	d7, GenObjTilesDma_t
GenObjTilesDma_done:
	movem.l	(sp)+, d0-d7/a0/a3
	rts

; ---------------------------------------------------------------------------
; GenSprites: SNES OAM mirror ($0700, $0900 high table) -> GEN_SAT.
; Called by the scheduler when a game frame is complete (before $D4 clears).
; Table-driven: GenObjPermTab (tile -> Genesis tile), GEN_OBJATTR (SNES attr
; byte -> Genesis priority/line/flip bits | tile bit 8, rebuilt by GenSetPlan).
; ---------------------------------------------------------------------------
GenSprites:
	movem.l	d0-d7/a0-a6, -(sp)
	if DEBUG
	bsr	GenDebugCheat
	endif
	bsr	GenSection
	clr.b	(GEN_OAMEND).l
	moveq	#0, d7				; entries in GEN_SPRLIST
	tst.b	(GEN_FBUILD).l
	beq.s	GenSprites_nb
	clr.b	(GEN_FBUILD).l
	movea.l	(GEN_FPTR).l, a1		; object entries are already in the list:
	move.l	a1, d7				; decode the HUD (groups 0-5) after them
	subi.l	#GEN_SPRLIST, d7
	lsr.w	#3, d7
	move.w	d7, (GEN_FHUD).l
	clr.l	(GEN_FMADDR).l			; ring start (flicker) = list entry of OAM slot
	moveq	#0, d0				; GEN_FLICK, as the SNES-order decode started there
	move.b	(GEN_FLICK).l, d0
	cmpi.b	#$18, d0
	bhs.s	GenSprites_bo
	bsr	GenSprites_fma			; a HUD slot: found by the decode below
	bra.s	GenSprites_bh
GenSprites_bo:	tst.b	(GEN_FMPEND).l			; an object slot past the last one used:
	beq.s	GenSprites_bh			; the HUD comes first
	move.l	a1, (GEN_FMARK).l
GenSprites_bh:	moveq	#6-1, d6
	bra	GenSprites_dec
GenSprites_fma:	add.w	d0, d0				; d0 = OAM slot: look for it from a1
	add.w	d0, d0
	addi.l	#W+$0700, d0
	move.l	d0, (GEN_FMADDR).l
	move.l	a1, (GEN_FMARK).l
	rts
GenSprites_nb:	bsr	GenFuseArea			; previous area -> GEN_OBJAREAP
	if FUSE=0
	bra.s	GenSprites_leg			; old path: the walker wrote OAM, decode it all
	endif
	tst.b	(GEN_OAMDIRTY).l		; no build this frame: OAM unchanged ->
	bne.s	GenSprites_leg			; reuse the list (the area tally stays)
	moveq	#0, d0				; ring start: slots are not known here, so
	move.b	(GEN_FLICK).l, d0		; rotate by entries from the HUD
	add.w	(GEN_FHUD).l, d0
	lsl.w	#3, d0
	lea	(GEN_SPRLIST).l, a0
	adda.w	d0, a0
	move.l	a0, (GEN_FMARK).l
	move.w	(GEN_FCOUNT).l, d7
	bsr	GenFuseRetally			; the SNES order re-decoded OAM: area again
	bra	GenSprites_end
GenSprites_leg:	clr.b	(GEN_OAMDIRTY).l		; something wrote OAM directly: decode all of it
	clr.w	(GEN_FHUD).l
	clr.b	(GEN_FDROP).l
	move.l	(GEN_LINEMAP+16).l, (GEN_FLMAP).l
	move.l	(GEN_LINEMAP+20).l, (GEN_FLMAP+4).l
	lea	(GEN_OBJAREA).l, a5
	clr.l	(a5)+
	clr.l	(a5)+
	clr.l	(a5)+
	clr.l	(a5)+
	lea	(GEN_SPRHIST).l, a5
	moveq	#32-1, d0
GenSprites_hc:	clr.l	(a5)+
	dbf	d0, GenSprites_hc
	lea	(GEN_SPRLIST).l, a1
	moveq	#0, d0
	move.b	(GEN_FLICK).l, d0
	bsr	GenSprites_fma
	moveq	#32-1, d6
GenSprites_dec:
	lea	(GEN_SPRHIST).l, a5
	lea	GenSprBandTab, a6		; (tally is GEN_OBJAREA = GEN_SPRHIST-$30, via a5)
	lea	(W+$0700).w, a0			; OAM low table
	lea	(W+$0900).w, a2			; high table
	lea	GenObjPermTab, a3
	lea	(GEN_OBJATTR).l, a4
GenSprites_g:
	cmpa.l	(GEN_FMADDR).l, a0		; group of slot GEN_FLICK: the ring starts here
	bne.s	GenSprites_gm
	move.l	a1, (GEN_FMARK).l
GenSprites_gm:
	cmpi.w	#SPRLIST_MAX-16, d7		; room for 4 split sprites
	bhi	GenSprites_full
	move.b	(a2)+, d5			; bits 0-1 entry 0, 2-3 entry 1, ...
	swap	d6
	move.w	#4-1, d6
GenSprites_e:
	moveq	#0, d3
	move.b	1(a0), d3			; y
	addi.b	#16, d3				; 240..255 -> 0..15, 0..223 -> 16..239, 224..239 -> 240..255
	cmpi.b	#240, d3
	bhs	GenSprites_skip			; hidden band
	moveq	#0, d2
	move.b	(a0), d2			; x
	btst	#0, d5
	beq.s	GenSprites_xok
	subi.w	#256, d2
	cmpi.w	#-16, d2
	ble	GenSprites_skip
GenSprites_xok:
	moveq	#0, d1
	move.b	3(a0), d1			; SNES attr: vhoopppN
	moveq	#0, d0
	move.b	2(a0), d0			; tile low 8 bits
	bclr	#0, d1				; extract tile bit 8 & make word offset (attr & $FE)
	beq.s	GenSprites_t0
	ori.w	#$0100, d0
GenSprites_t0:
	btst	#1, d5
	bne.s	GenSprites_big
	; ---- 8x8 sprite (zero stack pushes) ----
	add.w	d0, d0
	move.w	(a3,d0.w), d0			; Genesis tile
	or.w	(a4,d1.w), d0			; | pure $F800 attr bits
	andi.w	#$0E, d1			; pal * 2
	addq.w	#1, -48(a5,d1.w)
	lsl.w	#8, d1
	add.w	d1, d2				; palette in x bits 9-11 (src/fuse.asm)
	move.w	d3, d1
	lsl.w	#4, d1
	move.l	6(a6,d1.w), (a1)+		; Genesis y, size | y1+64 (clamped)
	move.w	d0, (a1)+			; tile
	addi.w	#128+32, d2
	move.w	d2, (a1)+			; x
	move.w	(a6,d1.w), d0			; start band
	addq.w	#1, (a5,d0.w)
	move.w	2(a6,d1.w), d0			; end band
	addq.w	#1, 64(a5,d0.w)
	addq.w	#1, d7
	bra	GenSprites_skip
GenSprites_big:
	; ---- 16x16 sprite (zero stack pushes) ----
	btst	#4, d0				; odd row -> split
	bne.s	GenSprites_split
	btst	#0, d0				; check col 15 ($xF) -> split
	beq.s	GenSprites_bigok
	btst	#1, d0
	beq.s	GenSprites_bigok
	btst	#2, d0
	beq.s	GenSprites_bigok
	btst	#3, d0
	bne.s	GenSprites_split
GenSprites_bigok:
	add.w	d0, d0
	move.w	(a3,d0.w), d0
	or.w	(a4,d1.w), d0			; | pure $F800 attr bits
	andi.w	#$0E, d1			; pal * 2
	addq.w	#4, -48(a5,d1.w)
	lsl.w	#8, d1
	add.w	d1, d2				; palette in x bits 9-11
	move.w	d3, d1
	lsl.w	#4, d1
	move.l	10(a6,d1.w), (a1)+		; Genesis y, 16x16 size | y1+64 (clamped)
	move.w	d0, (a1)+			; tile
	addi.w	#128+32, d2
	move.w	d2, (a1)+			; x
	move.w	(a6,d1.w), d0			; start band
	addq.w	#1, (a5,d0.w)
	move.w	4(a6,d1.w), d0			; end band
	addq.w	#1, 64(a5,d0.w)
	addq.w	#1, d7
	bra.s	GenSprites_skip
GenSprites_split:				; odd row or column 15: four 8x8 pieces
	move.w	(a4,d1.w), -(sp)		; pure $F800 attr bits
	andi.w	#$0E, d1
	addq.w	#4, -48(a5,d1.w)		; tally (GEN_OBJAREA = GEN_SPRHIST-$30)
	lsl.w	#8, d1
	add.w	d1, d2				; palette in x bits 9-11
	move.l	a5, -(sp)
	movea.w	4(sp), a5			; pass attr bits in a5
	subi.w	#16, d3				; restore signed screen y (-16..223)
	bsr	GenSpritesSplit
	movea.l	(sp)+, a5
	addq.l	#2, sp
GenSprites_skip:
	addq.l	#4, a0
	lsr.b	#2, d5
	dbf	d6, GenSprites_e
	swap	d6
GenSprites_gn:	dbf	d6, GenSprites_g
	bra.s	GenSprites_end
GenSprites_full:				; list full (rare): partition sees it as dropped
	st	(GEN_FDROP).l
GenSprites_end:
	move.w	d7, (GEN_FCOUNT).l
	bsr	GenObjDyn			; palette lines (last tick's area, as the SNES order)
	bsr	GenPalPrepare			; colours for the next v-blank
	move.w	(GEN_FCOUNT).l, d7
	bsr	GenFuseRemap			; line map changed since the list was built
	bsr	GenTilePass			; recolor tiles of approximated palettes
	move.w	(GEN_FCOUNT).l, d7
	bsr	GenSprMerge			; side-by-side 16x16 pairs -> 32x16
	sf	(GEN_FTMOFF).l
	btst	#4, (W+$BA).w			; SNES TM bit 4 (OBJ enable): hide sprites when off (Pause)
	bne.s	GenSprites_on
	moveq	#0, d7
	st	(GEN_FTMOFF).l			; (the SNES path tallies no area then)
GenSprites_on:	move.l	(GEN_FMARK).l, d0		; ring start (flicker rotation)
	subi.l	#GEN_SPRLIST, d0
	lsr.l	#3, d0
	tst.w	d7
	beq.s	GenSprites_r0
	divu	d7, d0
	swap	d0				; mod n
GenSprites_r0:	move.w	d0, (GEN_FRING).l
	bsr	GenSprPartition			; -> sprite tables, mid-screen split if needed
	movem.l	(sp)+, d0-d7/a0-a6
	rts

; ---------------------------------------------------------------------------
; GenSprMerge: two 16x16 entries side by side (same y, line, priority, flips,
; SNES palette; x 16 apart; tiles 4 apart, as GenObjPermTab lays out SNES
; blocks T and T+2) -> one 32x16 sprite. Same pixels, same order against the
; other sprites, fewer sprites (less flicker). Keeps GEN_FMARK, GEN_FHUD and
; the GEN_SPRHIST band tallies in step. In/out: d7 = entries.
; ---------------------------------------------------------------------------
GenSprMerge:
	cmpi.w	#80-MARGIN_SPRITES, d7		; only past the 80-sprite limit (it costs time)
	bls	GenSprMerge_r
	movem.l	d0-d6/a0-a1, -(sp)
	move.l	(GEN_FMARK).l, d4
	subi.l	#GEN_SPRLIST, d4
	lsr.l	#3, d4				; d4 = ring start index (original order)
	move.w	(GEN_FHUD).l, d5		; d5 = first HUD index (original order)
	lea	(GEN_SPRLIST).l, a0
	move.w	d7, d6
	subq.w	#2, d6				; pairs (A, B) to test
GenSprMerge_s:	move.l	(a0), d0			; scan: nothing moves until the first merge
	cmp.l	8(a0), d0
	beq.s	GenSprMerge_sc
GenSprMerge_sn:	addq.l	#8, a0
	dbf	d6, GenSprMerge_s
	bra.s	GenSprMerge_x
GenSprMerge_sc:	bsr.s	GenSprMergeTry
	bne.s	GenSprMerge_sn
	movea.l	a0, a1				; write position
	addq.w	#2, d6				; entries from A on
GenSprMerge_mg:	move.l	d0, (a1)+			; merged pair
	move.l	d1, (a1)+
	lea	16(a0), a0
	bsr	GenSprMergeDrop
	subq.w	#2, d6
GenSprMerge_c:	subq.w	#2, d6				; d6 = entries left at a0, -2 (dbf: entries with a successor)
	bmi.s	GenSprMerge_cl
GenSprMerge_cp:	move.l	(a0)+, d0
	cmp.l	4(a0), d0
	beq.s	GenSprMerge_ct
	move.l	d0, (a1)+
	move.l	(a0)+, (a1)+
	dbf	d6, GenSprMerge_cp
GenSprMerge_cl:	addq.w	#1, d6				; 0: the last entry is left
	bne.s	GenSprMerge_cx
	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	bra.s	GenSprMerge_cx
GenSprMerge_ct:	subq.l	#4, a0				; same first long: try the pair
	bsr	GenSprMergeTry
	bne.s	GenSprMerge_cf
	addq.w	#2, d6				; entries left from A
	bra.s	GenSprMerge_mg
GenSprMerge_cf:	move.l	(a0)+, (a1)+
	move.l	(a0)+, (a1)+
	dbf	d6, GenSprMerge_cp
	bra.s	GenSprMerge_cl
GenSprMerge_cx:	move.w	d7, (GEN_FCOUNT).l
GenSprMerge_x:	movem.l	(sp)+, d0-d6/a0-a1
GenSprMerge_r:	rts

; A at a0, B at 8(a0), d0 = A's first long (= B's). Z set if they merge:
; d0/d1 = the 32x16 entry. Uses d2-d3.
GenSprMergeTry:
	move.w	d0, d2
	clr.b	d2
	cmpi.w	#$0500, d2			; 16x16
	bne.s	GenSprMergeTry_r
	move.l	4(a0), d1
	move.l	12(a0), d2
	move.l	d1, d3
	eor.l	d2, d3
	andi.l	#$F800FE00, d3			; same attributes, same palette (x bits 9-15)
	bne.s	GenSprMergeTry_r
	move.w	d2, d3
	sub.w	d1, d3
	cmpi.w	#16, d3				; B 16 px right of A
	bne.s	GenSprMergeTry_r
	swap	d1
	swap	d2
	move.w	d2, d3
	sub.w	d1, d3				; B tile - A tile
	btst	#11, d1
	bne.s	GenSprMergeTry_hf
	subq.w	#4, d3
	bne.s	GenSprMergeTry_r
	bra.s	GenSprMergeTry_h
GenSprMergeTry_hf:
	addq.w	#4, d3				; h-flipped: B holds the first tiles
	bne.s	GenSprMergeTry_r
	move.w	d2, d1
GenSprMergeTry_h:
	move.l	a0, d2				; B must not be the first HUD entry
	subi.l	#GEN_SPRLIST-8, d2
	lsr.l	#3, d2
	cmp.w	d5, d2
	bne.s	GenSprMergeTry_ok
	moveq	#1, d2				; Z clear: no merge
	rts
GenSprMergeTry_ok:
	swap	d1
	ori.w	#$0800, d0			; 32x16
	moveq	#0, d2				; Z set
GenSprMergeTry_r:
	rts

; B (original index (a0 - 8 - list) / 8) removed: mark, HUD start, band tallies, count.
GenSprMergeDrop:
	move.l	a1, -(sp)
	move.l	a0, d2
	subi.l	#GEN_SPRLIST+8, d2
	lsr.l	#3, d2
	cmp.w	d4, d2
	bhs.s	GenSprMergeDrop_m
	subq.l	#8, (GEN_FMARK).l
GenSprMergeDrop_m:
	cmp.w	d5, d2
	bhs.s	GenSprMergeDrop_h
	subq.w	#1, (GEN_FHUD).l
GenSprMergeDrop_h:
	move.l	d0, d2
	swap	d2
	subi.w	#112, d2
	lsl.w	#4, d2
	lea	GenSprBandTab, a1
	move.w	(a1,d2.w), d3
	move.w	4(a1,d2.w), d2
	lea	(GEN_SPRHIST).l, a1
	subq.w	#1, (a1,d3.w)
	subq.w	#1, 64(a1,d2.w)
	subq.w	#1, d7
	movea.l	(sp)+, a1
	rts

;---------------------------------------------------------------------------
; Sprite multiplexing. The Genesis shows 80 sprites per frame (7 are the right
; margin); MM7 often needs more. When the list doesn't fit, pick a split line H:
;   table 1 (uploaded in v-blank) = margin, sprites that reach the split zone
;   [H, H+SPR_GUARD) ("span"), then sprites that end above H ("top");
;   the H-int at line H overwrites the "top" entries with sprites that start at or
;   below H+SPR_GUARD ("bottom"). The guard covers the DMA time (about 18 bytes
;   per line in H40 active display: 73 entries = 33 lines).
; Margin and span entries come first in the link chain and never change mid-frame.
; Tables are double-buffered (GEN_SATCUR front for the interrupts, GEN_SATBACK).
;---------------------------------------------------------------------------
SPR_GUARD	equ	40
SATCHECK	equ	0		; 1 = test build: GenSatDma reads table 1 back from VRAM
SPR_MULTIPLEX	equ	1		; 0 = no mid-screen split (faster: ~120 vs ~98 ticks per 300 frames)
GEN_SPRHIST	equ	GENRAM+$140			; 32 words start bands, 32 words end bands

GenSprPartition:				; d7 = sprites in GEN_SPRLIST
	movea.l	(GEN_SATBACK).l, a2
	sf	SATB_UP(a2)			; new contents: GenSatDma uploads all of it
	lea	SATB_T1(a2), a1
	lea	GenMarginSat, a0
	moveq	#MARGIN_SPRITES*2-1, d0
GenSprPartition_m:	move.l	(a0)+, (a1)+
	dbf	d0, GenSprPartition_m
	moveq	#MARGIN_SPRITES, d6		; d6 = next entry index
	moveq	#0, d2				; d2 = something dropped
	move.w	d7, d0
	addi.w	#MARGIN_SPRITES, d0
	cmpi.w	#80, d0
	if SPR_MULTIPLEX
	bhi.s	GenSprPartition_split
	endif
	moveq	#0, d4				; fits: one table, no split
	moveq	#80, d3
	bsr	GenSprCopy
	clr.w	SATB_N2(a2)
	clr.w	SATB_H(a2)
	bra	GenSprPartition_t1
GenSprPartition_split:
	bsr	GenSprChooseH			; d5 = H, d3 = sprites spanning the split zone
	move.w	d5, SATB_H(a2)
	tst.w	d3				; band counts gone negative: no spans (a negative
	bpl.s	GenSprPartition_sp		; s0 below the margin made the pad loop run
	moveq	#0, d3				; through all of RAM)
GenSprPartition_sp:
	addq.w	#MARGIN_SPRITES, d3		; s0 = first entry replaced mid-screen
	cmpi.w	#79, d3
	bls.s	GenSprPartition_s0
	moveq	#79, d3
GenSprPartition_s0:	move.w	d3, SATB_S0(a2)
	bsr	GenSprWrite			; -> d6 = table 1 size, d3 = phase-2 end
	move.w	d3, d0
	sub.w	SATB_S0(a2), d0
	move.w	d0, SATB_N2(a2)
	lsl.w	#3, d0				; last phase-2 entry: link 0
	lea	SATB_T2-8+2(a2), a0
	andi.w	#$0F00, (a0,d0.w)
GenSprPartition_t1:
	move.w	d6, SATB_N1(a2)
	move.w	d6, d0				; last table-1 entry: link 0
	lsl.w	#3, d0
	lea	SATB_T1-8+2(a2), a0
	andi.w	#$0F00, (a0,d0.w)
	move.l	(GEN_SATCUR).l, d0		; publish
	move.l	a2, (GEN_SATCUR).l
	move.l	d0, (GEN_SATBACK).l
	cmpi.w	#SPRLIST_MAX-4, d7		; list itself was full
	bhs.s	GenSprPartition_rot
	tst.b	(GEN_FDROP).l			; the object pass dropped entries
	bne.s	GenSprPartition_rot
	tst.b	d2				; dropped some: rotate the build order (flicker)
	bne.s	GenSprPartition_rot
	clr.b	(GEN_FLICK).l			; all shown: OAM order (correct layering)
	rts
GenSprPartition_rot:
	addi.b	#7*4, (GEN_FLICK).l		; rotate by 7 groups of 4 entries
	andi.b	#127, (GEN_FLICK).l
	rts

; Off-screen placeholder entry at a1 (index d6).
GenSprDummy:
	clr.l	(a1)
	clr.l	4(a1)
	addq.w	#1, d6
	move.w	d6, 2(a1)
	addq.l	#8, a1
	rts

; Copy all GEN_SPRLIST entries to a1 while d6 < d3, linking each to the next
; index. d7 = list size, read as a ring from GEN_FRING. Sets d2 when an entry
; didn't fit. Uses d0-d1, a0.
GenSprCopy:
	move.w	(GEN_FRING).l, d0
	move.w	d0, -(sp)			; second part: entries 0 .. ring start - 1
	lea	(GEN_SPRLIST).l, a0
	lsl.w	#3, d0
	adda.w	d0, a0
	move.w	d7, d1
	sub.w	(sp), d1
	bsr.s	GenSprCopy_p
	lea	(GEN_SPRLIST).l, a0
	move.w	(sp)+, d1
GenSprCopy_p:
	subq.w	#1, d1
	bmi.s	GenSprCopy_x
	move.w	d3, d0
	sub.w	d6, d0				; room
	cmp.w	d0, d1
	blt.s	GenSprCopy_l			; all fit
	pea	GenSprCopy_over(pc)		; copy what fits, then flag it
	move.w	d0, d1
	subq.w	#1, d1
	bmi.s	GenSprCopy_x
GenSprCopy_l:
	move.w	(a0)+, (a1)+			; y
	move.w	(a0)+, d0			; size << 8 | junk
	addq.w	#1, d6
	move.b	d6, d0				; link -> next entry
	move.w	d0, (a1)+
	move.l	(a0)+, (a1)+			; attr|tile + x
	dbf	d1, GenSprCopy_l
GenSprCopy_x:	rts
GenSprCopy_over:	moveq	#1, d2
	rts

; One pass over GEN_SPRLIST (byte 3 of each entry = bottom line + 64, from
; GenSprChooseH): span -> table 1 from index 7, top -> table 1 from s0, bottom ->
; phase 2 from s0. In: d5 = H, a2 = buffer. Out: d6 = table 1 size, d3 = s0 +
; phase-2 count. Sets d2 when something didn't fit. Keeps a2, d5.
GenSprWrite:
	movem.l	d4-d5/d7/a3-a6, -(sp)
	move.w	(GEN_FRING).l, d0		; ring: entries from GEN_FRING, then 0 ..
	move.w	d0, -(sp)			; (sp) = second part's length
	sub.w	d0, d7
	lea	(GEN_SPRLIST).l, a0
	lsl.w	#3, d0
	adda.w	d0, a0
	lea	SATB_T1+MARGIN_SPRITES*8(a2), a1	; span out
	move.w	SATB_S0(a2), d6			; top index
	move.w	d6, d3				; bottom index
	movea.w	d6, a6				; a6 = SATB_S0 (hoisted)
	move.w	d6, d0
	lsl.w	#3, d0
	lea	SATB_T1(a2), a3
	adda.w	d0, a3				; top out
	lea	SATB_T2(a2), a4			; bottom out
	move.w	d5, d0
	addi.w	#SPR_GUARD+128, d0
	movea.w	d0, a5				; a5 = H + SPR_GUARD + 128
	addi.w	#64, d5				; d5.b = H + 64 (unsigned 80..224)
	moveq	#MARGIN_SPRITES, d4		; span index
	subq.w	#1, d7
	bmi	GenSprWrite_e
GenSprWrite_l:
	move.w	(a0)+, d0			; y0 + 128
	move.w	(a0)+, d1			; size << 8 | (y1 + 64)
	cmp.b	d1, d5				; H+64 >= y1+64 <=> y1 <= H
	bhs.s	GenSprWrite_top
	cmpa.w	d0, a5				; H+GUARD+128 <= y0+128 <=> y0 >= H+GUARD
	bls.s	GenSprWrite_bot
	cmpa.w	d4, a6				; d4 >= s0 ?
	bls.s	GenSprWrite_ov
	move.w	d0, (a1)+
	addq.w	#1, d4
	move.b	d4, d1
	move.w	d1, (a1)+
	move.l	(a0)+, (a1)+
	dbf	d7, GenSprWrite_l
	bra.s	GenSprWrite_e
GenSprWrite_top:
	cmpi.w	#80, d6
	bhs.s	GenSprWrite_ov
	move.w	d0, (a3)+
	addq.w	#1, d6
	move.b	d6, d1
	move.w	d1, (a3)+
	move.l	(a0)+, (a3)+
	dbf	d7, GenSprWrite_l
	bra.s	GenSprWrite_e
GenSprWrite_bot:
	cmpi.w	#80, d3
	bhs.s	GenSprWrite_ov
	move.w	d0, (a4)+
	addq.w	#1, d3
	move.b	d3, d1
	move.w	d1, (a4)+
	move.l	(a0)+, (a4)+
	dbf	d7, GenSprWrite_l
	bra.s	GenSprWrite_e
GenSprWrite_ov:
	moveq	#1, d2
	addq.l	#4, a0
	dbf	d7, GenSprWrite_l
GenSprWrite_e:
	move.w	(sp), d7			; second part of the ring left?
	beq.s	GenSprWrite_e2
	clr.w	(sp)
	lea	(GEN_SPRLIST).l, a0
	subq.w	#1, d7
	bra	GenSprWrite_l
GenSprWrite_e2:	addq.l	#2, sp
	cmpa.w	d4, a6				; fewer spans than reserved (capped list):
	bls.s	GenSprWrite_sok			; pad with placeholders so the chain holds
GenSprWrite_pad:	exg	d4, d6			; GenSprDummy writes at a1, index d6
	bsr	GenSprDummy
	exg	d4, d6
	cmpa.w	d4, a6
	bhi.s	GenSprWrite_pad			; until d4 >= s0 (never an exact-match loop)
GenSprWrite_sok:
	cmpa.w	d6, a6				; no top entries: placeholder keeps s0 linked
	bne.s	GenSprWrite_t
	exg	a1, a3
	bsr	GenSprDummy
	exg	a1, a3
GenSprWrite_t:
	cmpa.w	d3, a6
	bne.s	GenSprWrite_b
	exg	a1, a4
	exg	d3, d6
	bsr	GenSprDummy
	exg	a1, a4
	exg	d3, d6
GenSprWrite_b:
	movem.l	(sp)+, d4-d5/d7/a3-a6
	rts

; Split line: pick the largest k in 2..20 where both tables fit <= 80 sprites
; (minimising active-display H-int DMA phase 2); fall back to min-max if none
; fits. Returns d5 = H and d3 = sprites spanning the split zone; stores each
; entry's bottom line + 64 (clamped to 255) in its byte 3 for GenSprWrite.
GenSprChooseH:
	movem.l	d0-d2/d4/d6-d7/a0-a1/a3-a5, -(sp)
	lea	(GEN_SPRHIST).l, a1		; +0 start bands, +64 end bands (populated inline by GenSprites)
	moveq	#0, d0				; start bands -> suffix sums down to band 7 (2 + SPR_GUARD/8)
	moveq	#31*2, d1
GenSprChooseH_suf:
	add.w	(a1,d1.w), d0
	move.w	d0, (a1,d1.w)
	subq.w	#2, d1
	cmpi.w	#(2+SPR_GUARD/8)*2, d1
	bge.s	GenSprChooseH_suf
	move.w	64(a1), d3			; top(k) running sum of end bands 0..k
	add.w	64+2(a1), d3
	move.w	#$7FFF, d4			; fallback best min-max cost
	moveq	#2, d6				; k = 2 .. 20 (H = 16 .. 160)
	moveq	#2, d5				; fallback best k
	suba.l	a3, a3				; a3 = largest fitting k (0 = none)
	suba.l	a4, a4				; a4 = top(a3)
	suba.l	a5, a5				; a5 = top(d5)
	lea	64+4(a1), a0			; &end[2]
	lea	(2+SPR_GUARD/8)*2(a1), a1	; &start_suf[2+SPR_GUARD/8]
GenSprChooseH_k:
	add.w	(a0)+, d3			; top(k)
	move.w	d7, d1				; n - top(k) = table2 - MARGIN
	sub.w	d3, d1
	move.w	d7, d2				; n - bottom(k) = table1 - MARGIN
	sub.w	(a1)+, d2
	cmp.w	d1, d2				; cost = max(table1, table2) - MARGIN
	bge.s	GenSprChooseH_m
	move.w	d1, d2
GenSprChooseH_m:
	cmpi.w	#80-MARGIN_SPRITES, d2		; both tables fit <= 80 sprites?
	bhi.s	GenSprChooseH_fb
	movea.w	d6, a3				; prefer largest fitting k (smallest phase 2)
	movea.w	d3, a4
GenSprChooseH_fb:
	cmp.w	d4, d2
	bge.s	GenSprChooseH_nk
	move.w	d2, d4
	move.w	d6, d5
	movea.w	d3, a5
GenSprChooseH_nk:
	addq.w	#1, d6
	cmpi.w	#20, d6
	bls.s	GenSprChooseH_k
	move.w	a3, d0				; use largest fitting k if any
	beq.s	GenSprChooseH_usefb
	move.w	d0, d5
	move.w	a4, d3				; top(k)
	bra.s	GenSprChooseH_span
GenSprChooseH_usefb:
	move.w	a5, d3				; top(k)
GenSprChooseH_span:
	lea	(GEN_SPRHIST).l, a1
	move.w	d5, d0
	addq.w	#SPR_GUARD/8, d0
	add.w	d0, d0
	sub.w	d7, d3				; -(n - top)
	neg.w	d3				; n - top
	sub.w	(a1,d0.w), d3			; span = n - top - bottom
	lsl.w	#3, d5				; H = 8k
	movem.l	(sp)+, d0-d2/d4/d6-d7/a0-a1/a3-a5
	rts

; Black right margin (H40 shows 320 px, the playfield is 256; the left margin is
; the window plane, GenWindowMargin): 7 high-priority 32x32 sprites, tiles MARGIN_TILE.. (color 15 of line 3, kept black
; by GenPaletteSlots).
	if DEBUG
MARGIN_SPRITES	equ	8			; + the debug wrench icon (bottom-left margin)
	else
MARGIN_SPRITES	equ	7			; black right-margin sprites
	endif
GenMarginSat:					; right margin: y, size 4x4 | link, priority + line 3 + tile, x
	dc.w	128, $0F01, $E000|MARGIN_TILE, 416
	dc.w	160, $0F02, $E000|MARGIN_TILE, 416
	dc.w	192, $0F03, $E000|MARGIN_TILE, 416
	dc.w	224, $0F04, $E000|MARGIN_TILE, 416
	dc.w	256, $0F05, $E000|MARGIN_TILE, 416
	dc.w	288, $0F06, $E000|MARGIN_TILE, 416
	dc.w	320, $0F07, $E000|MARGIN_TILE, 416
	if DEBUG
	dc.w	128+204, $0008, $E000|WRENCH_TILE, 128+12
	endif
; The same with the chain ended (link 0): GenSatDma uses it while the SNES OBJ
; layer is off (TM bit 4 of $BA clear, e.g. Pause menu), whose loop builds no
; sprite table: the last gameplay table would otherwise stay on screen.
GenMarginSatOff:
	dc.w	128, $0F01, $E000|MARGIN_TILE, 416
	dc.w	160, $0F02, $E000|MARGIN_TILE, 416
	dc.w	192, $0F03, $E000|MARGIN_TILE, 416
	dc.w	224, $0F04, $E000|MARGIN_TILE, 416
	dc.w	256, $0F05, $E000|MARGIN_TILE, 416
	dc.w	288, $0F06, $E000|MARGIN_TILE, 416
	if DEBUG
	dc.w	320, $0F07, $E000|MARGIN_TILE, 416
	dc.w	128+204, $0000, $E000|WRENCH_TILE, 128+12
	else
	dc.w	320, $0F00, $E000|MARGIN_TILE, 416
	endif

; d0 = SNES tile s, a5 = pure $F800 attr bits, d2 = x, d3 = y (-16..223), d7 = count, a1 = SAT out.
; Pieces: s (top left), s+1, s+16, s+17; flips swap their positions.
GenSpritesSplit:
	movem.l	d4-d6/a0/a2, -(sp)
	lea	(GEN_SPRHIST).l, a0
	moveq	#3, d6
GenSpritesSplit_p:
	move.w	d6, d4
	moveq	#0, d1
	btst	#0, d4
	beq.s	GenSpritesSplit_a
	addq.w	#1, d1
GenSpritesSplit_a:
	btst	#1, d4
	beq.s	GenSpritesSplit_b
	addi.w	#16, d1
GenSpritesSplit_b:
	add.w	d0, d1
	andi.w	#$01FF, d1
	add.w	d1, d1
	move.w	(a3,d1.w), d1
	move.w	a5, d5
	or.w	d5, d1				; attr|tile
	move.w	d4, d5				; dx = 8 * (right column xor hflip)
	andi.w	#1, d5
	exg	d1, a5
	btst	#11, d1
	exg	d1, a5
	beq.s	GenSpritesSplit_c
	eori.w	#1, d5
GenSpritesSplit_c:
	lsl.w	#3, d5
	add.w	d2, d5
	addi.w	#128+32, d5
	lsr.w	#1, d4				; dy = 8 * (bottom row xor vflip)
	andi.w	#1, d4
	exg	d1, a5
	btst	#12, d1
	exg	d1, a5
	beq.s	GenSpritesSplit_d
	eori.w	#1, d4
GenSpritesSplit_d:
	lsl.w	#3, d4
	add.w	d3, d4
	addi.w	#128, d4
	move.w	d4, (a1)+
	lea	SprBandStart, a2
	moveq	#0, d4
	move.w	-2(a1), d4
	move.b	(a2,d4.w), d4
	addq.w	#1, (a0,d4.w)
	lea	SprBandEnd, a2
	moveq	#0, d4
	move.w	-2(a1), d4
	addq.w	#8, d4				; y1 + 128
	move.b	(a2,d4.w), d4
	addq.w	#1, (a0,d4.w)
	lea	SprY1Byte, a2
	move.w	-2(a1), d4
	addq.w	#8, d4
	move.b	(a2,d4.w), d4
	andi.w	#$00FF, d4
	move.w	d4, (a1)+			; size 1x1 | y1+64
	move.w	d1, (a1)+
	move.w	d5, (a1)+
	addq.w	#1, d7
	dbf	d6, GenSpritesSplit_p
	movem.l	(sp)+, d4-d6/a0/a2
	rts

; Rebuild GEN_OBJATTR (128 words, indexed by attr & $FE) from GEN_LINEMAP (OBJ palette -> line).
; SNES attr byte vhoopppN (bits 7..1) -> Genesis priority (SNES priority 3), line, flips ($F800).
GenObjAttrBuild:
	if FUSE
	clr.b	(RC_OK).l			; reuse cache: entries carry the old attr bits
	move.l	(RC_P).l, (RC_PE).l
	endif
	movem.l	d0-d3/a0-a1, -(sp)
	lea	(GEN_OBJATTR).l, a0
	lea	(GEN_LINEMAP+16).l, a1
	moveq	#0, d0
GenObjAttrBuild_l:
	moveq	#0, d1
	move.b	d0, d2
	lsr.b	#1, d2
	andi.w	#7, d2
	move.b	(a1,d2.w), d3
	andi.w	#3, d3
	ror.w	#3, d3				; line -> bits 13-14
	or.w	d3, d1
	btst	#6, d0
	beq.s	GenObjAttrBuild_h
	ori.w	#$0800, d1
GenObjAttrBuild_h:
	btst	#7, d0
	beq.s	GenObjAttrBuild_v
	ori.w	#$1000, d1
GenObjAttrBuild_v:
	move.b	d0, d2
	andi.b	#$30, d2
	cmpi.b	#PLAN_SHOP, (GEN_PLAN).l	; Auto's shop: BG1 is all high priority
	bne.s	GenObjAttrBuild_p3		; (scene_plan.py --prio), so SNES priority
	tst.b	d2				; 1-3 is in front and 0 behind it, as on the SNES
	beq.s	GenObjAttrBuild_p
	bra.s	GenObjAttrBuild_hi
GenObjAttrBuild_p3:
	cmpi.b	#$30, d2
	bne.s	GenObjAttrBuild_p
GenObjAttrBuild_hi:
	ori.w	#$8000, d1
GenObjAttrBuild_p:
	move.w	d1, (a0)+
	addq.w	#2, d0
	cmpi.w	#256, d0
	blo.s	GenObjAttrBuild_l
	movem.l	(sp)+, d0-d3/a0-a1
	rts

;---------------------------------------------------------------------------
; GenSection: stage plans switch the line 2-3 slot sources when the stage enters
; another palette section (SNES $0B7E). Table (tileplan.py): count.w, then 32
; bytes per section value.
;---------------------------------------------------------------------------
GenSection:
	jsr	GenObjFixSection
	movea.l	(GEN_SECTAB).l, a0
	cmpa.w	#0, a0
	beq.s	GenSection_x
	moveq	#0, d0
	move.b	(W+$0B7E).w, d0
	cmp.b	(GEN_SECKEY).l, d0
	beq.s	GenSection_x
	cmp.w	(a0)+, d0
	bhs.s	GenSection_x
	move.b	d0, (GEN_SECKEY).l
	lsl.w	#5, d0
	adda.w	d0, a0
	lea	(GEN_SLOTSRC+32).l, a1
	moveq	#32/4-1, d1
GenSection_c:	move.l	(a0)+, (a1)+
	dbf	d1, GenSection_c
	bset	#0, (GEN_FLAGS).l		; palette upload
GenSection_x:	rts

;---------------------------------------------------------------------------
; GenObjDyn: dynamic sprite palette lines (stage plans). SNES OBJ palette 1
; (Mega Man) stays on line 0. Line 1 shows the other OBJ palette with the most
; on-screen area in the last frame (switching only when the new one is more than
; twice the current one's area). Every other OBJ palette goes to whichever of the
; two lines has the closer colors, index by index. Called by GenSprites before it
; converts OAM; reads and then clears GEN_OBJAREA.
; Damping (2026-12-13, fewer visible colour shifts): after a line-1 anchor switch
; the anchor is held for OBJ_HOLD_T game frames unless it leaves the screen, and
; GenObjSharedL1 no longer refits when palettes only leave the screen.
;---------------------------------------------------------------------------
OBJ_HOLD	equ	SRAM7F+$FBB0		; byte: frames left before the line-1 anchor may switch again
OBJ_HOLD_T	equ	60
GenObjDyn:
	tst.b	(GEN_DYNOBJ).l
	beq	GenObjDyn_x
	lea	(GEN_OBJAREAP).l, a0
	moveq	#-1, d2				; best palette
	moveq	#0, d3				; its area
	moveq	#0, d5				; d5 = active non-(1,pinned) palette mask
	moveq	#0, d0
GenObjDyn_f:	cmp.b	(GEN_MMPAL).l, d0		; Mega Man's palette stays on line 0
	beq.s	GenObjDyn_fn
	btst	d0, (GEN_OBJPIN).l		; pinned on a background line by the plan
	bne.s	GenObjDyn_fn
	move.w	d0, d1
	add.w	d1, d1
	move.w	(a0,d1.w), d1
	beq.s	GenObjDyn_fn
	bset	d0, d5
	cmp.w	d3, d1
	bls.s	GenObjDyn_fn
	move.w	d1, d3
	move.w	d0, d2
GenObjDyn_fn:	addq.w	#1, d0
	cmpi.w	#8, d0
	blo.s	GenObjDyn_f
	addq.b	#1, (GEN_OBJTICK).l
	tst.b	d5
	beq.s	GenObjDyn_clr			; no other sprites on screen
	moveq	#0, d7				; d7 = anchor switched
	lea	(OBJ_HOLD).l, a1
	tst.b	(a1)
	beq.s	GenObjDyn_hz
	subq.b	#1, (a1)
GenObjDyn_hz:	moveq	#0, d0
	move.b	(GEN_OBJL1).l, d0
	cmpi.b	#8, d0
	bhs.s	GenObjDyn_sw
	btst	d0, d5
	beq.s	GenObjDyn_sw
	cmp.w	d0, d2
	beq.s	GenObjDyn_keep
	tst.b	(a1)				; recently switched: hold the anchor
	bne.s	GenObjDyn_keep
	add.w	d0, d0
	move.w	(a0,d0.w), d0			; current anchor's area * 2 >= best: keep
	add.w	d0, d0
	cmp.w	d3, d0
	bhs.s	GenObjDyn_keep
GenObjDyn_sw:	move.b	d2, (GEN_OBJL1).l
	move.b	#OBJ_HOLD_T, (a1)
	moveq	#1, d7
GenObjDyn_keep:
	tst.b	d7
	bne.s	GenObjDyn_map
	move.b	(OBJ_SHCACHE+1).l, d0		; a palette not in the last fit appeared: update now
	move.b	d0, d1
	not.b	d1
	and.b	d5, d1
	bne.s	GenObjDyn_map
	move.b	d0, d5				; palettes only left: keep the last fit (no colour shift)
	moveq	#7, d0				; colors may be reloaded: re-check every 8 frames
	and.b	(GEN_OBJTICK).l, d0
	bne.s	GenObjDyn_clr
GenObjDyn_map:
	bsr	GenObjSharedL1			; shared Line 1 + weighted LUTs
GenObjDyn_clr:					; (reads GEN_OBJAREAP: the area tallied by the previous tick's pass)
GenObjDyn_x:	rts

; d0 = sum over indices 1-15 of |dR|+|dG|+|dB| between the SNES colors at a1 and
; a2 (little-endian CGRAM entries, 15 each). Keeps other registers.
GenPalDist:
	movem.l	d1-d6/a1-a2, -(sp)
	moveq	#0, d0
	moveq	#15-1, d6
GenPalDist_c:	move.b	1(a1), d1
	lsl.w	#8, d1
	move.b	(a1), d1
	addq.l	#2, a1
	move.b	1(a2), d2
	lsl.w	#8, d2
	move.b	(a2), d2
	addq.l	#2, a2
	moveq	#3-1, d5
GenPalDist_f:	move.w	d1, d3
	andi.w	#31, d3
	move.w	d2, d4
	andi.w	#31, d4
	sub.w	d4, d3
	bpl.s	GenPalDist_p
	neg.w	d3
GenPalDist_p:	add.w	d3, d0
	lsr.w	#5, d1
	lsr.w	#5, d2
	dbf	d5, GenPalDist_f
	dbf	d6, GenPalDist_c
	movem.l	(sp)+, d1-d6/a1-a2
	rts

; NMI: upload sprite table 1 (every frame: the H-int overwrote part of it) and
; arm the H-int for the mid-screen part.
GenSatDma:
	tst.b	(GEN_DISP_OFF).l		; forced blank: bulk loads may touch VRAM,
	beq.s	GenSatDma_on			; so upload the whole table next time
	sf	(GEN_SATBUF0+SATB_UP).l
	sf	(GEN_SATBUF1+SATB_UP).l
GenSatDma_on:
	btst	#4, (W+$BA).w			; SNES OBJ layer off: margin only
	bne.s	GenSatDma_obj
	sf	(GEN_SATBUF0+SATB_UP).l		; the margin / arrow overwrite the table
	sf	(GEN_SATBUF1+SATB_UP).l
	jsr	GenPauseArrow			; Pause menu: + the selection arrow (pausearrow.asm)
	beq	GenSatDma_noh
	lea	GenMarginSatOff, a0
	move.w	#MARGIN_SPRITES*8, d4
	move.w	#VRAM_SAT, d0
	bsr	GenDma
	bra	GenSatDma_noh
GenSatDma_obj:
	movea.l	(GEN_SATCUR).l, a2
	move.w	SATB_N1(a2), d4
	beq.s	GenSatDma_noh
	moveq	#0, d0				; first entry to upload
	bset	#0, SATB_UP(a2)
	beq.s	GenSatDma_t1			; new table: all of it
	move.w	SATB_N2(a2), d0			; uploaded before (lag frame): only what the
	beq.s	GenSatDma_noh			; H-int overwrote, entries s0 .. n1-1
	move.w	SATB_S0(a2), d0
	sub.w	d0, d4
	bls.s	GenSatDma_t2
GenSatDma_t1:
	lsl.w	#3, d4
	lsl.w	#3, d0
	lea	SATB_T1(a2,d0.w), a0
	addi.w	#VRAM_SAT, d0
	bsr	GenDma
GenSatDma_t2:
	if SATCHECK
	bsr	GenSatCheck
	endif
	move.w	SATB_N2(a2), d4
	beq.s	GenSatDma_noh
	lsl.w	#3, d4
	move.w	d4, (GEN_HLEN).l
	move.w	SATB_S0(a2), d0
	lsl.w	#3, d0
	lea	SATB_T2(a2), a0
	move.l	a0, (GEN_HSRC).l
	addi.w	#VRAM_SAT, d0
	move.w	d0, (GEN_HDST).l
	move.w	SATB_H(a2), d0
	move.w	d0, (GEN_HLINE).l
	bra	GenHIntArm			; + the water split (water.asm)
GenSatDma_noh:
	clr.w	(GEN_HLEN).l
	bra	GenHIntArm

	if SATCHECK
; Test build: VRAM entries 0 .. n1-1 must equal table 1 (a2) after GenSatDma's
; upload or skip; counts mismatching frames in GENRAM+$13D.
GenSatCheck:
	movem.l	d0-d1/a0, -(sp)
	move.l	#$40000003+((VRAM_SAT&$3FFF)<<16)-$40000000, (VDP_CTRL).l
	lea	SATB_T1(a2), a0
	move.w	SATB_N1(a2), d1
	lsl.w	#2, d1
	subq.w	#1, d1
GenSatCheck_l:
	move.w	(VDP_DATA).l, d0
	cmp.w	(a0)+, d0
	bne.s	GenSatCheck_bad
	dbf	d1, GenSatCheck_l
	bra.s	GenSatCheck_x
GenSatCheck_bad:
	addq.b	#1, (GENRAM+$13D).l
	bcc.s	GenSatCheck_x
	st	(GENRAM+$13D).l
GenSatCheck_x:
	movem.l	(sp)+, d0-d1/a0
	rts
	endif

	if DEBUG
; Debug build only (MM7_DEBUG=1 ./build.sh -> build/mm7_debug.bin). Runs once per tick
; while Mega Man has HP ($0C2E nonzero, i.e. in a stage and alive): HP full,
; hit-invincibility timer $0C2F kept >= 2 (no contact damage or spike deaths; he blinks),
; lives $0B81 = 9. Pits still kill; lives never run out.
GenDebugCheat:
	tst.b	(W+$0C2E).w
	beq	GenDebugCheat_x
	move.b	#$1C, (W+$0C2E).w
	cmpi.b	#2, (W+$0C2F).w
	bhs.s	GenDebugCheat_i
	move.b	#2, (W+$0C2F).w
GenDebugCheat_i:
	move.b	#9, (W+$0B81).w
	movem.l	d0-d2/a0, -(sp)			; all 15 weapon slots ($0B82+2n: $FF, $0B83+2n: bit 7 owned
	lea	(W+$0B82).w, a0			; + energy); only slots not owned yet, so energy use works.
	moveq	#-1, d2				; Owning slot n = stage n's boss beaten (CODE_C03530):
	move.b	(W+$0B73).w, d0			; never give the current robot-master stage's slot,
	subq.b	#1, d0				; and take it back if the cheat gave it (DBG_GAVE)
	cmpi.b	#8, d0
	bhs.s	GenDebugCheat_ns		; not stages 1-8: no slot held back
	moveq	#0, d2
	move.b	(W+$0B73).w, d2
GenDebugCheat_ns:
	moveq	#0, d1				; slot number
GenDebugCheat_w:
	cmp.w	d1, d2
	bne.s	GenDebugCheat_g
	move.w	(DBG_GAVE).l, d0
	btst	d1, d0
	beq.s	GenDebugCheat_n			; not ours (none, or won from the boss): leave it
	bclr	d1, d0
	move.w	d0, (DBG_GAVE).l
	clr.b	(a0)
	clr.b	1(a0)
	bra.s	GenDebugCheat_n
GenDebugCheat_g:
	tst.b	1(a0)
	bmi.s	GenDebugCheat_n
	st	(a0)
	move.b	#$9C, 1(a0)
	move.w	(DBG_GAVE).l, d0
	bset	d1, d0
	move.w	d0, (DBG_GAVE).l
GenDebugCheat_n:
	addq.w	#1, d1
	addq.l	#2, a0
	cmpa.w	#(W+$0BA0)&$FFFF, a0
	blo.s	GenDebugCheat_w
	movem.l	(sp)+, d0-d2/a0
	cmpi.b	#4, (W+$0BA0).w			; E tanks
	bhs.s	GenDebugCheat_e
	move.b	#4, (W+$0BA0).w
GenDebugCheat_e:
	tst.b	(W+$0BA1).w			; W tank
	bne.s	GenDebugCheat_wt
	move.b	#1, (W+$0BA1).w
GenDebugCheat_wt:
	tst.b	(W+$0BA2).w			; S tank
	bne.s	GenDebugCheat_st
	move.b	#1, (W+$0BA2).w
GenDebugCheat_st:
	tst.b	(W+$0BA3).w			; Beat ($84 when given by the game)
	bmi.s	GenDebugCheat_bt
	move.b	#$84, (W+$0BA3).w
GenDebugCheat_bt:
	st	(W+$0BA4).w			; all 8 shop items (bits set by the shop's TSB)
GenDebugCheat_x:
	rts
	endif

