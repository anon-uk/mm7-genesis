; ---------------------------------------------------------------------------
; Translation helpers. See PORTING.md.
; ---------------------------------------------------------------------------

; SNES low-RAM / bank $7E:0000-7FFF base for short absolute addressing.
; SNES address $xxxx (D=0) is written (W+$xxxx).w
W		equ	$FFFF8000
; Genesis address of SNES $7E:xxxx (any xxxx) as a long
WRAM7E		equ	$FF0000
SRAM7F		equ	$200000		; SNES $7F:xxxx -> SRAM7F+xxxx

; SNES $7E:8000-FFFF live at $FF0000-$FF7FFF (bank rotated by $8000)
R7E	macro	addr			; \addr = SNES offset in bank $7E -> Genesis long address
	dc.l	WRAM7E+((\addr+$8000)&$FFFF)
	endm

; Little-endian 16-bit access. Even addresses only (word ops trap on odd).
LDW	macro	src, dst
	move.w	\src, \dst
	ror.w	#8, \dst
	endm
STW	macro	src, dst		; \src register is byte-swapped back afterwards
	ror.w	#8, \src
	move.w	\src, \dst
	ror.w	#8, \src
	endm
; Odd or unknown alignment: \1 = An-relative operand base as "off(an)" pieces
LDWB	macro	lo, hi, dst		; dst.w = hi<<8 | lo
	move.b	\hi, \dst
	lsl.w	#8, \dst
	move.b	\lo, \dst
	endm
STWB	macro	src, lo, hi
	move.b	\src, \lo
	ror.w	#8, \src
	move.b	\src, \hi
	ror.w	#8, \src
	endm

; VDP
VDP_DATA	equ	$C00000
VDP_CTRL	equ	$C00004
VDP_HV		equ	$C00008		; HV counter: high byte = line
SPRSKIP_LINE	equ	150		; sprite frameskip: GenSprites skipped from this line on (sched.asm)
VRAM_W	macro	addr			; set VDP to write VRAM at \addr (const)
	move.l	#$40000000|((\addr&$3FFF)<<16)|(\addr>>14), (VDP_CTRL).l
	endm
CRAM_W	macro	addr
	move.l	#$C0000000|((\addr&$3FFF)<<16)|(\addr>>14), (VDP_CTRL).l
	endm
VSRAM_W	macro	addr
	move.l	#$40000010|((\addr&$3FFF)<<16)|(\addr>>14), (VDP_CTRL).l
	endm
VERSION_PORT	equ	$A10001

SNESROM		equ	$100000		; the original SNES ROM image (HiROM offset o at SNESROM+o)

MARGIN_TILE	equ	$DE00/32	; their 16 solid color-15 tiles (VRAM $DE00-$DFFF, off-screen window rows 28-31)
WRENCH_TILE	equ	$DA60/32	; debug ROM: wrench icon (off-screen window row 20, col 48+)
BOX_TL_TILE	equ	$D8E0/32	; dialogue box border: top-left corner (off-screen window col 48+)
BOX_TOP_TILE	equ	$D960/32	; dialogue box border: horizontal edge
BOX_LEFT_TILE	equ	$D9E0/32	; dialogue box border: vertical edge
