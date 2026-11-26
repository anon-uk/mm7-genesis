; ---------------------------------------------------------------------------
; Bank C0 helpers: palette loader, fades, text/tilemap queue, solid tiles.
; ---------------------------------------------------------------------------

; SNES ROM pointer helpers: the original ROM image is embedded at SNESROM.
; HiROM: banks $80-$BF ($8000-$FFFF) and $C0-$FF (all) map to offset (bank&$3F)<<16|addr.
SNES80	macro	reg			; \reg.w = bank $80 address -> \reg.l = Genesis address
	andi.l	#$FFFF, \reg
	addi.l	#SNESROM, \reg
	endm

; Read a little-endian word at (\an + \idx.w) -> \dst.w
LDWT	macro	an, idx, dst
	move.b	1(\an,\idx\.w), \dst
	lsl.w	#8, \dst
	move.b	0(\an,\idx\.w), \dst
	endm

; -- CODE_C008DC / C008E8 / C008F4: copy palette set A into the CGRAM mirror ----
; C008E8: A = set, destination offset 0. C008F4: X = destination color offset.
; DATA_808456[set] -> records: count, word pointer (bank $C4), first color; 0 ends.
CODE_C008DC:
	movem.l	d1-d2, -(sp)			; (PHP PHD) - D is 0 inside
	clr.b	(W+$00).w
	bra.s	CODE_C00905
CODE_C008E8:
	movem.l	d1-d2, -(sp)
	clr.b	(W+$00).w
	clr.b	(W+$01).w
	bra.s	CODE_C008FE
CODE_C008F4:
	movem.l	d1-d2, -(sp)
	move.b	d1, (W+$00).w
	clr.b	(W+$01).w
CODE_C008FE:
	move.b	(W+$00).w, d3			; ASL $00 (16-bit; $01 = 0)
	add.b	d3, d3
	move.b	d3, (W+$00).w
	andi.w	#$00FF, d0
CODE_C00905:
	add.w	d0, d0				; ASL : TAY
	lea	(SNESROM+$008456).l, a0		; DATA_808456
	moveq	#0, d3
	LDWT	a0, d0, d3
	move.b	d3, (W+$10).w			; $10 = record pointer (bank $80)
	lsr.w	#8, d3
	move.b	d3, (W+$11).w
	move.b	#$C4, (W+$16).w			; $16 = $00C4
	clr.b	(W+$17).w
	bset	#0, (W+$C9).w			; TSB $C9: palette dirty
CODE_C00917:
	moveq	#0, d3
	move.b	(W+$11).w, d3
	lsl.w	#8, d3
	move.b	(W+$10).w, d3
	movea.l	d3, a0
	adda.l	#SNESROM, a0			; a0 = record (bank $80)
	moveq	#0, d0
	move.b	(a0)+, d0			; count
	beq.s	CODE_C00948
	subq.w	#1, d0
	add.w	d0, d0
	move.w	d0, d2				; Y = (count-1)*2
	move.b	(a0)+, (W+$14).w		; $14 = color data pointer (bank $C4)
	move.b	(a0)+, (W+$15).w
	moveq	#0, d0
	move.b	(a0)+, d0			; first color
	add.w	d0, d0
	addi.w	#$0300, d0
	moveq	#0, d3
	move.b	(W+$00).w, d3
	add.w	d3, d0
	move.b	d0, (W+$18).w			; $18 = destination in the mirror
	lsr.w	#8, d0
	move.b	d0, (W+$19).w
	addq.w	#4, d3				; $10 += 4
	move.l	a0, d3
	subi.l	#SNESROM, d3
	move.b	d3, (W+$10).w
	lsr.w	#8, d3
	move.b	d3, (W+$11).w
	; copy Y/2+1 words from $C4:($14) to ($18), last first
	moveq	#0, d3
	move.b	(W+$15).w, d3
	lsl.w	#8, d3
	move.b	(W+$14).w, d3
	movea.l	d3, a1
	adda.l	#SNESROM+$040000, a1
	moveq	#0, d3
	move.b	(W+$19).w, d3
	lsl.w	#8, d3
	move.b	(W+$18).w, d3
	lea	(W).w, a2
	adda.w	d3, a2
CODE_C0093E:
	move.b	(a1,d2.w), (a2,d2.w)
	move.b	1(a1,d2.w), 1(a2,d2.w)
	subq.w	#2, d2
	bpl.s	CODE_C0093E
	bra	CODE_C00917
CODE_C00948:
	movem.l	(sp)+, d1-d2
	rts

; -- CODE_C0397E: fade in, one brightness step every 2 frames ------------------
CODE_C0397E:
	moveq	#$02, d1
	moveq	#$01, d2
CODE_C03984:
CODE_C03986:
	move.b	d2, d0
	add.b	(W+$AD).w, d0
	andi.b	#$1F, d0
	cmpi.b	#$0F, d0
	blo.s	CODE_C03997
	move.b	#$0F, (W+$AD).w
	rts
CODE_C03997:
	move.b	d0, (W+$AD).w
	move.b	d1, d0
	bsr	CODE_C00121
	bra.s	CODE_C03986

; -- CODE_C039A0: fade out, then forced blank ----------------------------------
CODE_C039A0:
	moveq	#$02, d1
	moveq	#$01, d2
CODE_C039A6:
CODE_C039A8:
	move.b	d2, (W+$00).w
	move.b	(W+$AD).w, d0
	andi.b	#$1F, d0
	sub.b	d2, d0
	bls.s	CODE_C039C1			; borrow or zero
	move.b	d0, (W+$AD).w
	move.b	d1, d0
	bsr	CODE_C00121
	bra.s	CODE_C039A8
CODE_C039C1:
	move.b	#$80, (W+$AD).w
	rts

; -- CODE_C03B83: queue tilemap text from DATA_80E4B6[Y] into the $0600 queue ---
; record: count, attribute, VRAM word address, count tile bytes; 0 ends.
CODE_C03B83:
	movem.l	d1-d2, -(sp)
	lea	(SNESROM+$00E4B6).l, a0		; DATA_80E4B6
	andi.w	#$00FF, d2
	moveq	#0, d3
	LDWT	a0, d2, d3
	move.b	d3, (W+$10).w
	lsr.w	#8, d3
	move.b	d3, (W+$11).w
	move.b	(W+$11).w, d3
	lsl.w	#8, d3
	move.b	(W+$10).w, d3
	movea.l	d3, a0
	adda.l	#SNESROM, a0
	cmpi.w	#$1E, d2			; Genesis: copyright screen uses GenText1E
	bne.s	.orig
	lea	GenText1E(pc), a0
.orig:	lea	(W+$0600).w, a1
	moveq	#0, d1
	move.b	(W+$CC).w, d1
CODE_C03B96:
	move.b	(a0)+, d0
	beq.s	CODE_C03BCD
	move.b	d0, (W+$00).w
	add.b	d0, d0
	move.b	d0, 3(a1,d1.w)			; byte count
	move.b	(a0)+, (W+$02).w		; attribute (high byte of each map word)
	move.b	(a0)+, 1(a1,d1.w)		; VRAM address
	move.b	(a0)+, 2(a1,d1.w)
	move.b	#$80, (a1,d1.w)			; increment after high byte
	addq.b	#4, d1
CODE_C03BBA:
	move.b	(a0)+, (a1,d1.w)		; tile
	move.b	(W+$02).w, 1(a1,d1.w)		; attribute
	addq.b	#2, d1
	subq.b	#1, (W+$00).w
	bne.s	CODE_C03BBA
	bra.s	CODE_C03B96
CODE_C03BCD:
	move.b	d1, (W+$CC).w
	move.l	a0, d3				; $10 ends past the list (RAM parity)
	subi.l	#SNESROM, d3
	movem.l	(sp)+, d1-d2
	rts

; DATA_80E6E1 (copyright screen text) with "LICENCED BY NINTENDO" replaced by
; "ALL RIGHTS RESERVED", which is true on this hardware. Same format: count,
; attribute, VRAM word address, tile bytes (ASCII); 0 ends.
GenText1E:
	dc.b	$16, $24, $46, $09, "@", $00, "CAPCOM CO., LTD.1995"
	dc.b	$16, $24, $86, $09, "@", $00, "CAPCOM USA, INC.1995"
	dc.b	$14, $24, $C6, $09, "ALL RIGHTS RESERVED "	; same length as the original line
	dc.b	$00
	even

CODE_C03BD2:
	bsr.s	CODE_C03BDC
	rts

; -- CODE_C03BDC: write 16 solid-color tiles (tile n = all pixels n) ----------
; X = 0: BG tiles at SNES $1000 (Genesis tile 0). X = 1: BG3 tiles at SNES $0000.
CODE_C03BDC:
	tst.b	d1
	bne.s	.bg3
	move.w	sr, -(sp)			; Genesis: no H-int (sprite DMA) mid-VDP access
	move.w	#$2700, sr
	VRAM_W	$0000
	lea	(VDP_DATA).l, a0
	moveq	#0, d0
.tile:	move.b	d0, d3
	lsl.b	#4, d3
	or.b	d0, d3				; two pixels of color n
	move.b	d3, d4
	lsl.w	#8, d3
	move.b	d4, d3
	moveq	#16-1, d4			; 32 bytes
.w:	move.w	d3, (a0)
	dbf	d4, .w
	addq.b	#1, d0
	cmpi.b	#$10, d0
	blo.s	.tile
	move.w	(sp)+, sr
	move.b	#$10, d0			; A ends at $10 like the SNES loop
	rts
.bg3:	; BG3 tile area not allocated in Genesis VRAM yet
	move.b	#$10, d0
	rts
