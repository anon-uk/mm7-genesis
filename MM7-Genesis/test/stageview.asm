; Stage viewer: a converted MM7 screen (plane A = BG1, plane B = BG2) inside the
; animated stage border. Built from build_stage/<stage>/ (snes2gen.py output).

VDP_DATA	equ	$C00000
VDP_CTRL	equ	$C00004
FRAME		equ	$FF0000
ANIM_TICK	equ	$FF0004		; vblanks until next animation frame
ANIM_STEP	equ	$FF0008		; index into the step sequence
	include	"build/border_anim.inc"
	include	"build_stage/cur/info.inc"

	org	0
	dc.l	$01000000, Start
	rept	26
	dc.l	Hang
	endr
	dc.l	HInt, Hang, VInt
	rept	33
	dc.l	Hang
	endr

	dc.b	"SEGA MEGA DRIVE "
	dc.b	"(C)HOMEBREW 2026"
	dc.b	"MM7 GENESIS STAGE VIEWER                        "
	dc.b	"MM7 GENESIS STAGE VIEWER                        "
	dc.b	"GM 00000000-00"
	dc.w	0
	dc.b	"J               "
	dc.l	0, RomEnd-1
	dc.l	$FF0000, $FFFFFF
	dc.b	"            "
	dc.b	"            "
	dc.b	"                                        "
	dc.b	"U               "

Start:
	move.w	#$2700, sr
	move.b	$A10001, d0
	andi.b	#$0F, d0
	beq.s	.notmss
	move.l	#"SEGA", $A14000
.notmss:
	lea	VDP_CTRL, a0
	lea	VDP_DATA, a2
	lea	VdpRegs(pc), a1
	moveq	#(VdpRegsEnd-VdpRegs)/2-1, d0
.regs:	move.w	(a1)+, (a0)
	dbf	d0, .regs
	clr.l	FRAME
	move.w	#ANIM_RATE, ANIM_TICK
	clr.w	ANIM_STEP

	move.l	#$40000000, (a0)	; clear all VRAM
	move.w	#$8000-1, d0
.cv:	move.w	#0, (a2)
	dbf	d0, .cv

	move.l	#$C0000000, (a0)	; palette line 0: border (temporary home)
	lea	Pal(pc), a1
	moveq	#16-1, d0
.pal:	move.w	(a1)+, (a2)
	dbf	d0, .pal
	move.l	#$C0400000, (a0)	; palette lines 2-3: backgrounds
	lea	BgPal(pc), a1
	moveq	#32-1, d0
.bpal:	move.w	(a1)+, (a2)
	dbf	d0, .bpal
	move.w	#$8720, (a0)		; backdrop = line 2 color 0 (SNES color 0)

	move.l	#$60000000, (a0)	; BG tiles at VRAM $2000 (tile $100)
	lea	BgTiles, a1
	move.w	#(BgTilesEnd-BgTiles)/2-1, d0
.bgt:	move.w	(a1)+, (a2)
	dbf	d0, .bgt

	move.l	#$60000003, (a0)	; plane B at $E000
	lea	PlaneB, a1
	move.w	#2048-1, d0
.pb:	move.w	(a1)+, (a2)
	dbf	d0, .pb

	move.l	#$40000000, (a0)	; tiles at VRAM 0
	lea	Tiles(pc), a1
	move.w	#(TilesEnd-Tiles)/2-1, d0
.til:	move.w	(a1)+, (a2)
	dbf	d0, .til

	move.l	#$40000003, (a0)	; plane A at $C000
	lea	PlaneA, a1
	move.w	#2048-1, d0
.map:	move.w	(a1)+, (a2)
	dbf	d0, .map

	move.l	#$78000002, (a0)	; sprite table at $B800
	lea	Sprites(pc), a1
	move.w	#(SpritesEnd-Sprites)/2-1, d0
.spr:	move.w	(a1)+, (a2)
	dbf	d0, .spr

	move.w	#$8174, (a0)		; display + V-int + DMA on
	move.w	#$2500, sr
.idle:	bra.s	.idle

VInt:
	movem.l	d0-d1/a0-a1, -(sp)
	addq.l	#1, FRAME
	move.l	FRAME, d0
	lea	VDP_CTRL, a0
	move.l	#$7C000003, (a0)	; H scroll: playfield starts 32 px in
	move.w	#(32-BG1H)&$3FF, VDP_DATA
	move.w	#(32-BG2H)&$3FF, VDP_DATA
	move.l	#$40000010, (a0)	; V scroll
	move.w	#BG1V&$3FF, VDP_DATA
	move.w	#BG2V&$3FF, VDP_DATA

	subq.w	#1, ANIM_TICK		; border animation: DMA next frame's tiles
	bne.s	.noanim
	move.w	#ANIM_RATE, ANIM_TICK
	move.w	ANIM_STEP, d0		; frame = Seq[step]; step wraps at ANIM_STEPS
	addq.w	#1, ANIM_STEP
	cmpi.w	#ANIM_STEPS, ANIM_STEP
	blo.s	.stepok
	clr.w	ANIM_STEP
.stepok:
	lea	Seq(pc), a1
	moveq	#0, d1
	move.b	(a1,d0.w), d1
	mulu.w	#ANIM_BYTES, d1
	addi.l	#Anim, d1
	lsr.l	#1, d1			; DMA source is in words
	move.w	#$9300|((ANIM_BYTES/2)&$FF), (a0)
	move.w	#$9400|((ANIM_BYTES/2)>>8), (a0)
	move.w	d1, -(sp)		; $95 = src bits 1-8
	move.b	#$95, (sp)
	move.w	(sp)+, (a0)
	lsr.l	#8, d1
	move.w	d1, -(sp)		; $96 = src bits 9-16
	move.b	#$96, (sp)
	move.w	(sp)+, (a0)
	lsr.l	#8, d1
	andi.w	#$7F, d1
	ori.w	#$9700, d1		; $97 = src bits 17-23, mode 0 (68k -> VRAM)
	move.w	d1, (a0)
	move.l	#$40400080, (a0)	; VRAM write $0040 via DMA
.noanim:
	movem.l	(sp)+, d0-d1/a0-a1
HInt:	rte
Hang:	bra.s	Hang

VdpRegs:
	dc.w	$8004, $8104, $8230, $8334, $8407, $855C, $8700, $8AFF
	dc.w	$8B00, $8C81, $8D3F, $8F02, $9001, $9100, $9200
VdpRegsEnd:

Pal:	incbin	"build/border_pal.bin"
Tiles:	incbin	"build/border_tiles.bin"
TilesEnd:
BgPal:	incbin	"build_stage/cur/bg_pal.bin"
PlaneA:	incbin	"build_stage/cur/plane_a.bin"
PlaneB:	incbin	"build_stage/cur/plane_b.bin"
BgTiles: incbin	"build_stage/cur/bg_tiles.bin"
BgTilesEnd:
Sprites: incbin	"build/border_sprites.bin"
SpritesEnd:
	even
Seq:	incbin	"build/border_seq.bin"
	even
Anim:	incbin	"build/border_anim.bin"
AnimEnd:
	even
RomEnd:
