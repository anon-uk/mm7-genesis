; Toolchain smoke test: boots in H40, checks 64 KB SRAM at $200000 is
; word-wide and writable, and turns the backdrop green on success, red on failure.

VDP_DATA	equ	$C00000
VDP_CTRL	equ	$C00004
SRAM		equ	$200000
RESULT		equ	$FF0000		; RAM marker the test harness reads back

	org	0
	dc.l	$01000000, Start	; SSP wraps to top of RAM, entry point
	rept	26
	dc.l	Exception
	endr
	dc.l	HBlank, Exception, VBlank
	rept	33
	dc.l	Exception
	endr

	; ---- header ($100) ----
	dc.b	"SEGA MEGA DRIVE "
	dc.b	"(C)HOMEBREW 2026"
	dc.b	"MM7 GENESIS TOOLCHAIN SMOKE TEST                "
	dc.b	"MM7 GENESIS TOOLCHAIN SMOKE TEST                "
	dc.b	"GM 00000000-00"
	dc.w	0			; checksum (unused)
	dc.b	"J               "
	dc.l	0, RomEnd-1		; ROM range
	dc.l	$FF0000, $FFFFFF	; RAM range
	dc.b	"RA", $E0, $20		; backup RAM, 16-bit wide
	dc.l	SRAM, SRAM+$FFFF	; SRAM range
	dc.b	"            "		; modem
	dc.b	"                                        "
	dc.b	"U               "

Start:
	move.w	#$2700, sr
	move.b	$A10001, d0		; TMSS
	andi.b	#$0F, d0
	beq.s	.notmss
	move.l	#"SEGA", $A14000
.notmss:
	move.b	#1, $A130F1		; map SRAM in (needed once ROM > 2 MB)

	lea	VDP_CTRL, a0
	lea	VdpRegs(pc), a1
	moveq	#(VdpRegsEnd-VdpRegs)/2-1, d0
.regs:	move.w	(a1)+, (a0)
	dbf	d0, .regs

	; clear 64 KB of work RAM below the stack
	lea	$FF0000, a1
	move.w	#($FE00/4)-1, d0
.clr:	clr.l	(a1)+
	dbf	d0, .clr

	; SRAM test: fill all 32K words with a pattern, read back
	lea	SRAM, a1
	move.w	#$7FFF, d0
	move.w	#$A55A, d1
.wr:	move.w	d1, (a1)+
	addq.w	#3, d1
	dbf	d0, .wr
	lea	SRAM, a1
	move.w	#$7FFF, d0
	move.w	#$A55A, d1
	moveq	#0, d2			; error count
.rd:	cmp.w	(a1)+, d1
	beq.s	.ok
	addq.l	#1, d2
.ok:	addq.w	#3, d1
	dbf	d0, .rd
	move.l	#"MM7G", RESULT
	move.l	d2, RESULT+4

	; backdrop color: green if SRAM passed, red otherwise
	move.l	#$C0000000, (a0)	; CRAM write, color 0
	move.w	#$00E0, d3		; green (BGR 0GR0)
	tst.l	d2
	beq.s	.pass
	move.w	#$000E, d3		; red
.pass:	move.w	d3, VDP_DATA
	move.w	#$8164, (a0)		; display on, V-int on
	move.w	#$2000, sr
.idle:	stop	#$2000
	bra.s	.idle

VBlank:
HBlank:
	rte

Exception:
	move.l	#"EXCP", RESULT
.hang:	bra.s	.hang

VdpRegs:
	dc.w	$8004, $8104, $8230, $8334, $8407, $855C, $8700, $8AFF
	dc.w	$8B00, $8C81, $8D3F, $8F02, $9001, $9100, $9200
VdpRegsEnd:
	even
RomEnd:
