; ---------------------------------------------------------------------------
; Sound engine: Z80-driven YM2612 FM (5 ch) + Ch6 DAC (MM7 BRR drums) +
; SN76489 PSG (3 tone + 1 noise), playing all 37 MM7 songs & 121 SFX
; converted from MM7.sfc (tools/z80drv.py, tools/musicconv.py).
;
; Z80 mailbox at $A01FC0..$A01FE3:
;   $1FC0..$1FDF : 16-byte command ring buffer (8 x (cmd, param))
;   $1FE0        : 68k write index (0, 2, 4, ..., 14)
;   $1FE1        : Z80 read index
;   $1FE2        : 68k shadow of $7EFFFD (last started song ID)
;   $1FE3        : Z80 heartbeat counter
; ---------------------------------------------------------------------------
Z80_RAM		equ	$A00000
Z80_BUSREQ	equ	$A11100
Z80_RESET	equ	$A11200
Z80_MB_RING	equ	Z80_RAM+$1FC0
Z80_MB_WIDX	equ	Z80_RAM+$1FE0
Z80_MB_LASTSONG	equ	Z80_RAM+$1FE2

Z80Stop	macro
	move.w	#$0100, (Z80_BUSREQ).l
Z80Stop_\@:
	btst	#0, (Z80_BUSREQ).l
	bne.s	Z80Stop_\@
	endm
Z80Go	macro
	move.w	#$0000, (Z80_BUSREQ).l
	endm

; Load the Z80 audio driver and start the Z80 (called once at boot)
SoundInit:
	move.w	#$0100, (Z80_BUSREQ).l
	move.w	#$0100, (Z80_RESET).l
SoundInit_wait:
	btst	#0, (Z80_BUSREQ).l
	bne.s	SoundInit_wait
	lea	(Z80_RAM).l, a1			; clear Z80 RAM, copy the driver
	move.w	#$2000-1, d0
SoundInit_clr:
	clr.b	(a1)+
	dbf	d0, SoundInit_clr
	lea	Z80Driver, a0
	lea	(Z80_RAM).l, a1
	move.w	#Z80DriverEnd-Z80Driver-1, d0
SoundInit_cp:
	move.b	(a0)+, (a1)+
	dbf	d0, SoundInit_cp
	move.w	#$0000, (Z80_RESET).l		; reset pulse
	moveq	#$40, d0
SoundInit_rst:
	dbf	d0, SoundInit_rst
	move.w	#$0100, (Z80_RESET).l
	Z80Go
	rts

; Queue (d0.b = cmd, d1.b = param) to the Z80 ring buffer. Keeps all registers.
SoundCmd:
	movem.l	d2/a0, -(sp)
	Z80Stop
	moveq	#0, d2
	move.b	(Z80_MB_WIDX).l, d2
	lea	(Z80_MB_RING).l, a0
	move.b	d0, (a0,d2.w)
	move.b	d1, 1(a0,d2.w)
	addq.b	#2, d2
	andi.b	#$0E, d2
	move.b	d2, (Z80_MB_WIDX).l
	Z80Go
	movem.l	(sp)+, d2/a0
	rts

; Check if CODE_C030C5 updated $7EFFFD with a new song ID ($10..$35).
; If changed, send Play Song ($80 | song_id) to the Z80. Keeps all registers.
SoundCheckSong:
	movem.l	d0-d2/a0, -(sp)
	move.b	(WRAM7E+$7FFD).l, d0
	cmpi.b	#$10, d0
	blo.s	SoundCheckSong_done
	cmpi.b	#$36, d0
	bhs.s	SoundCheckSong_done
	Z80Stop
	cmp.b	(Z80_MB_LASTSONG).l, d0
	beq.s	SoundCheckSong_go
	move.b	d0, (Z80_MB_LASTSONG).l
	ori.b	#$80, d0			; $80..$BF = Play Song
	moveq	#0, d2
	move.b	(Z80_MB_WIDX).l, d2
	lea	(Z80_MB_RING).l, a0
	move.b	d0, (a0,d2.w)
	clr.b	1(a0,d2.w)
	addq.b	#2, d2
	andi.b	#$0E, d2
	move.b	d2, (Z80_MB_WIDX).l
SoundCheckSong_go:
	Z80Go
SoundCheckSong_done:
	movem.l	(sp)+, d0-d2/a0
	rts

; Clear Z80_MB_LASTSONG so re-uploading the same song via CODE_C030DB restarts it.
; Keeps all registers.
SoundResetLastSong:
	Z80Stop
	clr.b	(Z80_MB_LASTSONG).l
	Z80Go
	rts

; Legacy alias for any direct SFX callers
SfxPlay:
	move.w	d1, -(sp)
	moveq	#0, d1
	bsr	SoundCmd
	move.w	(sp)+, d1
	rts

Z80Driver:
	incbin	"../build/sfx/z80drv.bin"
Z80DriverEnd:
	even
	include	"../build/sfx/sfx.asm"
	even
