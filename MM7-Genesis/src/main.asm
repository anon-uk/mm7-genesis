; ===========================================================================
; Mega Man 7 for the Sega Genesis / Mega Drive
; Port of Yoshifanatic1's MM7 disassembly. See PORTING.md.
; ===========================================================================
	include	"macros.asm"
	include	"ram.asm"
	include	"../build/debug.inc"	; DEBUG equ 0/1 (build.sh, MM7_DEBUG)
	include	"../build/labels.asm"

	org	0
	dc.l	MAIN_STACK_TOP
	dc.l	CODE_C00000
	dc.l	ExcV2
	dc.l	ExcV3
	dc.l	ExcV4
	dc.l	ExcV5
	dc.l	ExcV6
	dc.l	ExcV7
	dc.l	ExcV8
	dc.l	ExcV9
	dc.l	ExcV10
	dc.l	ExcV11
	dc.l	ExcV12
	dc.l	ExcV13
	dc.l	ExcV14
	dc.l	ExcV15
	dc.l	ExcV16
	dc.l	ExcV17
	dc.l	ExcV18
	dc.l	ExcV19
	dc.l	ExcV20
	dc.l	ExcV21
	dc.l	ExcV22
	dc.l	ExcV23
	dc.l	ExcV24
	dc.l	ExcV25
	dc.l	ExcV26
	dc.l	ExcV27
	dc.l	HInt
	dc.l	ExcV29
	dc.l	VInt
	dc.l	ExcV31
	dc.l	ExcV32
	dc.l	ExcV33
	dc.l	ExcV34
	dc.l	ExcV35
	dc.l	ExcV36
	dc.l	ExcV37
	dc.l	ExcV38
	dc.l	ExcV39
	dc.l	ExcV40
	dc.l	ExcV41
	dc.l	ExcV42
	dc.l	ExcV43
	dc.l	ExcV44
	dc.l	ExcV45
	dc.l	ExcV46
	dc.l	ExcV47
	dc.l	ExcV48
	dc.l	ExcV49
	dc.l	ExcV50
	dc.l	ExcV51
	dc.l	ExcV52
	dc.l	ExcV53
	dc.l	ExcV54
	dc.l	ExcV55
	dc.l	ExcV56
	dc.l	ExcV57
	dc.l	ExcV58
	dc.l	ExcV59
	dc.l	ExcV60
	dc.l	ExcV61
	dc.l	ExcV62
	dc.l	ExcV63

	dc.b	"SEGA MEGA DRIVE "
	dc.b	"(C)HOMEBREW 2026"
	dc.b	"MEGA MAN 7 GENESIS PORT                         "
	dc.b	"MEGA MAN 7 GENESIS PORT                         "
	dc.b	"GM 00000000-00"
	dc.w	0
	dc.b	"J6              "		; 6-button pad
	dc.l	0, RomEnd-1
	dc.l	$FF0000, $FFFFFF
	dc.b	"RA", $E0, $20			; 64 KB SRAM, 16-bit: SNES bank $7F
	dc.l	$200000, $20FFFF
	dc.b	"            "
	dc.b	"                                        "
	dc.b	"U               "

; CPU exceptions: TRAP_ADDR = $FFFFxx (xx = vector number), TRAP_PC = stack
; pointer at entry, TRAP_FRAME = first 16 bytes of the exception frame.
ExcV2:
	move.w	#2, -(sp)
	bra	ExcCommon
ExcV3:
	move.w	#3, -(sp)
	bra	ExcCommon
ExcV4:
	move.w	#4, -(sp)
	bra	ExcCommon
ExcV5:
	move.w	#5, -(sp)
	bra	ExcCommon
ExcV6:
	move.w	#6, -(sp)
	bra	ExcCommon
ExcV7:
	move.w	#7, -(sp)
	bra	ExcCommon
ExcV8:
	move.w	#8, -(sp)
	bra	ExcCommon
ExcV9:
	move.w	#9, -(sp)
	bra	ExcCommon
ExcV10:
	move.w	#10, -(sp)
	bra	ExcCommon
ExcV11:
	move.w	#11, -(sp)
	bra	ExcCommon
ExcV12:
	move.w	#12, -(sp)
	bra	ExcCommon
ExcV13:
	move.w	#13, -(sp)
	bra	ExcCommon
ExcV14:
	move.w	#14, -(sp)
	bra	ExcCommon
ExcV15:
	move.w	#15, -(sp)
	bra	ExcCommon
ExcV16:
	move.w	#16, -(sp)
	bra	ExcCommon
ExcV17:
	move.w	#17, -(sp)
	bra	ExcCommon
ExcV18:
	move.w	#18, -(sp)
	bra	ExcCommon
ExcV19:
	move.w	#19, -(sp)
	bra	ExcCommon
ExcV20:
	move.w	#20, -(sp)
	bra	ExcCommon
ExcV21:
	move.w	#21, -(sp)
	bra	ExcCommon
ExcV22:
	move.w	#22, -(sp)
	bra	ExcCommon
ExcV23:
	move.w	#23, -(sp)
	bra	ExcCommon
ExcV24:
	move.w	#24, -(sp)
	bra	ExcCommon
ExcV25:
	move.w	#25, -(sp)
	bra	ExcCommon
ExcV26:
	move.w	#26, -(sp)
	bra	ExcCommon
ExcV27:
	move.w	#27, -(sp)
	bra	ExcCommon
ExcV29:
	move.w	#29, -(sp)
	bra	ExcCommon
ExcV31:
	move.w	#31, -(sp)
	bra	ExcCommon
ExcV32:
	move.w	#32, -(sp)
	bra	ExcCommon
ExcV33:
	move.w	#33, -(sp)
	bra	ExcCommon
ExcV34:
	move.w	#34, -(sp)
	bra	ExcCommon
ExcV35:
	move.w	#35, -(sp)
	bra	ExcCommon
ExcV36:
	move.w	#36, -(sp)
	bra	ExcCommon
ExcV37:
	move.w	#37, -(sp)
	bra	ExcCommon
ExcV38:
	move.w	#38, -(sp)
	bra	ExcCommon
ExcV39:
	move.w	#39, -(sp)
	bra	ExcCommon
ExcV40:
	move.w	#40, -(sp)
	bra	ExcCommon
ExcV41:
	move.w	#41, -(sp)
	bra	ExcCommon
ExcV42:
	move.w	#42, -(sp)
	bra	ExcCommon
ExcV43:
	move.w	#43, -(sp)
	bra	ExcCommon
ExcV44:
	move.w	#44, -(sp)
	bra	ExcCommon
ExcV45:
	move.w	#45, -(sp)
	bra	ExcCommon
ExcV46:
	move.w	#46, -(sp)
	bra	ExcCommon
ExcV47:
	move.w	#47, -(sp)
	bra	ExcCommon
ExcV48:
	move.w	#48, -(sp)
	bra	ExcCommon
ExcV49:
	move.w	#49, -(sp)
	bra	ExcCommon
ExcV50:
	move.w	#50, -(sp)
	bra	ExcCommon
ExcV51:
	move.w	#51, -(sp)
	bra	ExcCommon
ExcV52:
	move.w	#52, -(sp)
	bra	ExcCommon
ExcV53:
	move.w	#53, -(sp)
	bra	ExcCommon
ExcV54:
	move.w	#54, -(sp)
	bra	ExcCommon
ExcV55:
	move.w	#55, -(sp)
	bra	ExcCommon
ExcV56:
	move.w	#56, -(sp)
	bra	ExcCommon
ExcV57:
	move.w	#57, -(sp)
	bra	ExcCommon
ExcV58:
	move.w	#58, -(sp)
	bra	ExcCommon
ExcV59:
	move.w	#59, -(sp)
	bra	ExcCommon
ExcV60:
	move.w	#60, -(sp)
	bra	ExcCommon
ExcV61:
	move.w	#61, -(sp)
	bra	ExcCommon
ExcV62:
	move.w	#62, -(sp)
	bra	ExcCommon
ExcV63:
	move.w	#63, -(sp)
	bra	ExcCommon
ExcCommon:
	movem.l	d0-d7/a0-a6, (TRAP_REGS).l	; registers at the exception (d7 = vector after)
	move.w	(sp)+, d7
	move.l	sp, (TRAP_PC).l
	lea	(TRAP_FRAME).l, a0
	move.l	(sp), (a0)+
	move.l	4(sp), (a0)+
	move.l	8(sp), (a0)+
	move.l	12(sp), (a0)+
	andi.l	#$FF, d7
	ori.l	#$00FFFF00, d7
	move.l	d7, (TRAP_ADDR).l
	jmp	Trap

	include	"sched.asm"
	include	"video.asm"
	include	"apu.asm"
	include	"sound.asm"
	include	"c0_boot_task.asm"
	include	"c0_misc.asm"
	include	"fuse.asm"			; fused sprite path (GenFuseBegin, tables)
	include	"genvram.asm"
	include	"objrecolor.asm"
	include	"textbox.asm"
	include	"water.asm"
	include	"fastmeta.asm"
	include	"objperm.asm"
	include	"bg3lut.asm"
	include	"sprtabs.asm"
	include	"c0_gfxload.asm"
	include	"helpers.asm"
	include	"gen/units.asm"
SnesToGenColor:					; 32768 entries: SNES BGR555 -> Genesis color
	incbin	"../build/snes2gen_pal.bin"
	include	"../build/gfx/gfx.asm"
	even

; The original SNES ROM, embedded so MM7's tables and pointers stay byte-identical.
; SNES HiROM offset o lives at SNESROM+o. Built from the user's own ROM file.
	dcb.b	SNESROM-*, $FF
	incbin	"../build/mm7_patched.sfc"	; user's ROM, uncompressed graphics pre-converted
SfxData:					; = SFX_BASE ($300000): sound-effect PCM
	incbin	"../build/sfx/sfx.bin"
	even
	include	"gen/units_w2.asm"		; Wave 2 + Wily Castle + Ending translated units ($316000+)
	even
	include	"../build/stubs.asm"
	even
	include	"../build/codemap.asm"
; Graphics variants and per-section plan colours: plain data reached through long pointers, placed after the
; SNES image because the area below SNESROM is full (tools/make_stage_plans.py appends plan_sec includes here)
	include	"../build/gfx/variants.asm"	; converted graphics (data last, code stays contiguous)
	include	"../build/plans/plan3_sec.asm"	; per-section stage colors (tileplan.py)
	include	"../build/plans/plan4_sec.asm"
	include	"../build/plans/plan5_sec.asm"
	include	"../build/plans/plan6_sec.asm"
	include	"../build/plans/plan7_sec.asm"
	include	"../build/plans/plan21_sec.asm"
	include	"../build/plans/plan13_sec.asm"
	include	"../build/plans/plan14_sec.asm"
	include	"../build/plans/plan15_sec.asm"
	include	"../build/plans/plan16_sec.asm"
	include	"../build/plans/plan17_sec.asm"
	include	"../build/plans/plan18_sec.asm"
	include	"../build/plans/plan19_sec.asm"
	include	"../build/plans/plan20_sec.asm"
	include	"../build/plans/objlines.asm"	; fixed sprite line 1 tables (objline.py) + GenPlanObjLine
	include	"../build/plans/objbakes.asm"	; baked sprite tile remaps (objbake.py) + GenPlanObjBake
	include	"bandtab.asm"			; GenSprBandTab (tools/make_bandtab.py)
	even
	include	"pausearrow.asm"
	include	"objfix.asm"
	include	"objbake.asm"			; baked sprite tile lookup
	include	"rcache.asm"			; sprite reuse cache (fused path)
	if DEBUG
	include	"debugmenu.asm"		; debug build only
	endif
RomEnd:
