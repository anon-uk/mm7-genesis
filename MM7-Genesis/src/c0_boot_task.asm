; ---------------------------------------------------------------------------
; CODE_C004B5: the first task. Boot screens (Capcom logo, intro), up to the
; point ported so far.
; ---------------------------------------------------------------------------
CODE_C004B5:
	moveq	#PLAN_BOOT_TEXT, d0		; Genesis: palette plan for the copyright screen
	bsr	GenSetPlan
	move.b	#$07, (W+$CA).w			; clear BG1-3 tilemaps
	move.b	#$80, (W+$AD).w			; forced blank
	bsr	CODE_C00114
	moveq	#$00, d1
	bsr	CODE_C03BDC
	moveq	#$01, d1
	bsr	CODE_C03BDC
	moveq	#$04, d0
	bsr	CODE_C008E8			; JSL: load palette set 4
	moveq	#$02, d2
	bsr	CODE_C016D4			; decompress graphics set 2
	; PAL consoles show the PAL warning (DATA_80E72E) here; this is NTSC
CODE_C004F0:
	moveq	#$1E, d2
	bsr	CODE_C03B83
	bsr	CODE_C00114
	bsr	CODE_C0397E
	move.b	#$90, d0
	bsr	CODE_C00121
	bsr	CODE_C039A0
	ori.b	#$04, (W+$CA).w
	bsr	CODE_C00114
	moveq	#PLAN_DEFAULT, d0		; exit copyright full-screen window before Capcom logo / title / intro
	bsr	GenSetPlan
	move.w	#$001E, d1			; REP #$20 : LDX #$1E : LDY #$00
	moveq	#$00, d2
	jmp	CODE_C00510			; continues in src/gen/unit001.asm
