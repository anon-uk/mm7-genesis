; Genesis-only Pause / Weapon Select cursor (called from GenSatDma, genvram.asm)

; GenPauseArrow (v-blank, OBJ layer off): Genesis-only cursor for the Pause /
; Weapon Select menu. The SNES marks the selected entry by darkening the rest
; through a colour-math window (HDMA table $7F:B300, CODE_C04BF2), which the
; port does not draw; this puts an arrow sprite left of the same rectangle
; (DATA_80969A: top, left, right, height). Out: Z set = margin + arrow uploaded,
; Z clear = not the menu (caller uploads the margin alone).
ARROW_TILE	equ	$DAE0/32		; off-screen window row 21, col 48+
GenPauseArrow:
	cmpi.b	#PLAN_PAUSE, (GEN_PLAN).l
	bne.s	GenPauseArrow_no
	move.b	(W+$1F94).w, d1			; $34 (D = $1F60): page / mode
	bmi.s	GenPauseArrow_no		; special layouts: no arrow
	move.b	(W+$1F90).w, d0			; $30: weapon index
	subq.b	#1, d1
	bne.s	GenPauseArrow_ix
	move.b	(W+$1F91).w, d0			; $34 = 1: $31 + $10
	addi.b	#$10, d0
GenPauseArrow_ix:
	andi.w	#$FF, d0
	cmpi.w	#21, d0
	bhs.s	GenPauseArrow_no
	lsl.w	#2, d0
	lea	DATA_80969A, a0
	moveq	#0, d6
	move.b	(a0,d0.w), d6			; top
	addi.w	#128+8, d6			; sprite y: icon middle
	moveq	#0, d7
	move.b	1(a0,d0.w), d7			; left
	addi.w	#128+32-6, d7			; sprite x (32 = left margin)
	bsr.s	GenArrowTile
	lea	GenMarginSat, a0		; margin (+ debug wrench), links on
	move.w	#MARGIN_SPRITES*8, d4		; to entry MARGIN_SPRITES
	move.w	#VRAM_SAT, d0
	jsr	GenDma
	move.l	#$40000003+(((VRAM_SAT+MARGIN_SPRITES*8)&$3FFF)<<16), (a6)
	lea	(VDP_DATA).l, a0
	move.w	d6, (a0)			; y
	move.w	#$0000, (a0)			; 1x1, link 0 (end)
	move.w	#$E000|ARROW_TILE, (a0)		; priority, line 3
	move.w	d7, (a0)			; x
	moveq	#0, d0				; Z: done
	rts
GenPauseArrow_no:
	moveq	#1, d0				; NZ
	rts

; Arrow tile: outline colour 15 of line 3 (kept black), fill the brightest of
; line 3's colours 1..14 (as the colours change with the menu page). Uses d0-d5/a0.
GenArrowTile:
	lea	(GEN_CRAMBUF+48*2+2).l, a0
	moveq	#1, d1				; d1 = brightest index
	moveq	#-1, d2
	moveq	#1, d3
GenArrowTile_s:	move.w	(a0)+, d4
	moveq	#0, d0
	moveq	#3-1, d5
GenArrowTile_c:	lsr.w	#1, d4
	move.w	d4, -(sp)
	andi.w	#7, d4
	add.w	d4, d0
	move.w	(sp)+, d4
	lsr.w	#3, d4
	dbf	d5, GenArrowTile_c
	cmp.w	d2, d0
	ble.s	GenArrowTile_n
	move.w	d0, d2
	move.w	d3, d1
GenArrowTile_n:	addq.w	#1, d3
	cmpi.w	#15, d3
	blo.s	GenArrowTile_s
	move.l	#$40000003+(((ARROW_TILE*32)&$3FFF)<<16), (VDP_CTRL).l
	lea	GenArrowBits(pc), a0
	moveq	#8-1, d3
GenArrowTile_r:	move.w	(a0)+, d0			; fill mask, high word (nibbles 1)
	mulu.w	d1, d0
	swap	d0
	move.w	(a0)+, d4			; low word
	mulu.w	d1, d4
	move.w	d4, d0
	or.l	(a0)+, d0			; outline (nibbles F)
	move.l	d0, (VDP_DATA).l
	dbf	d3, GenArrowTile_r
	rts
GenArrowBits:					; per row: fill mask (long), outline (long)
	dc.l	$00000000, $FF000000
	dc.l	$01000000, $F0FF0000
	dc.l	$01110000, $F000FF00
	dc.l	$01111100, $F00000F0
	dc.l	$01111100, $F00000F0
	dc.l	$01110000, $F000FF00
	dc.l	$01000000, $F0FF0000
	dc.l	$00000000, $FF000000
