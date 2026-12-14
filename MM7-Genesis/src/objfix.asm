; ---------------------------------------------------------------------------
; Fixed sprite line 1 per stage section (owner's choice, 2026-12-13).
; A stage plan with an ObjLine<N> table (tools/objline.py, build/plans/objlines.asm)
; gives Genesis line 1 fifteen fixed colours per stage section ($0B7E) instead of
; the runtime refit of GenObjSharedL1, which changed them as enemies came and
; went (visible colour shifts on big enemies). Every OBJ palette other than Mega
; Man's (line 0) and the HUD's (pinned) is mapped index by index onto these
; colours by GenObjLutLW, so an enemy always looks the same in a section.
;   GEN_OBJFIXT: the plan's table (dc.w sections, then 16 SNES BGR555 words per
;                section, slot 0 unused), 0 = dynamic line 1 as before.
;   GEN_OBJFIX:  the current section's 16 words, 0 = none.
; ---------------------------------------------------------------------------

; GenObjFixSection (main loop, from GenSection): follow $0B7E. Keeps all registers.
GenObjFixSection:
	movem.l	d0/a0, -(sp)
	move.l	(GEN_OBJFIXT).l, d0
	beq.s	GenObjFixSection_x
	movea.l	d0, a0
	moveq	#0, d0
	move.b	(W+$0B7E).w, d0
	cmp.w	(a0)+, d0
	blo.s	GenObjFixSection_ok
	moveq	#0, d0				; section past the table: the first one
GenObjFixSection_ok:
	lsl.w	#5, d0
	adda.w	d0, a0
	cmpa.l	(GEN_OBJFIX).l, a0
	beq.s	GenObjFixSection_x
	move.l	a0, (GEN_OBJFIX).l
	jsr	GenCramCacheInv			; new colours: rebuild and upload CRAM,
	bset	#0, (GEN_FLAGS).l
	move.w	#$FFFF, (OBJ_SHCACHE).l		; and refit the sprite LUTs to them
GenObjFixSection_x:
	movem.l	(sp)+, d0/a0
	rts

; GenObjFixCram (from GenPaletteSlots, colours built, before colour math):
; line 1 slots 1-15 of GEN_CRAMBUF = the fixed colours, at the screen brightness.
GenObjFixCram:
	move.l	(GEN_OBJFIX).l, d0
	beq	GenObjFixCram_x
	movem.l	d1-d3/d6/a0-a4, -(sp)
	movea.l	d0, a0
	addq.l	#2, a0
	lea	(GEN_CRAMBUF+16*2+2).l, a1
	moveq	#15-1, d6
	moveq	#$0F, d0
	and.b	(GEN_LAST_AD).l, d0
	cmpi.b	#$0F, d0
	bne.s	GenObjFixCram_fade
	lea	SnesToGenColor, a2
GenObjFixCram_l:
	moveq	#0, d1
	move.w	(a0)+, d1
	add.w	d1, d1				; strip bit 15, *2
	move.w	(a2,d1.l), (a1)+
	dbf	d6, GenObjFixCram_l
	bra	GenObjFixCram_d
GenObjFixCram_fade:				; as GenPaletteSlots_col
	lsl.w	#3, d0
	lea	BrightTab, a2
	adda.w	d0, a2
	lea	Round5to3, a4
GenObjFixCram_f:
	move.w	(a0)+, d1
	move.w	d1, d2
	andi.w	#31, d2
	move.b	(a4,d2.w), d2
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
	dbf	d6, GenObjFixCram_f
GenObjFixCram_d:
	movem.l	(sp)+, d1-d3/d6/a0-a4
GenObjFixCram_x:
	rts
