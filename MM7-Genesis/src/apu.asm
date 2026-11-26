; ---------------------------------------------------------------------------
; Sound command queue (bank C0). Drains one entry per frame from $0B52+x
; (command, param), keeping exact SNES RAM parity ($0B50/$0B51/$7EFFFE),
; and forwards music changes ($7EFFFD), SFX ($00..$7F with stereo pan),
; and APU system commands ($F0..$FF: stop/pause/resume/fade/restart/tempo/pitch)
; to the Z80 FM+PSG+DAC audio driver (src/sound.asm).
; ---------------------------------------------------------------------------
CODE_C0315A:
	jsr	SoundCheckSong			; start new song if $7EFFFD changed
	moveq	#0, d1
	move.b	(W+$0B51).w, d1
	cmp.b	(W+$0B50).w, d1
	beq.s	CODE_C0319E
	addq.b	#1, (WRAM7E+$7FFE).l		; $7EFFFE: handshake counter
	lea	(W+$0B52).w, a0
	move.b	(a0,d1.w), d0			; command ($00..$7F SFX or $F0..$FF sys)
	move.w	d1, -(sp)
	move.b	1(a0,d1.w), d1			; param (pan for SFX, speed/offset for sys)
	tst.b	d0
	bpl.s	CODE_C0315A_send		; $00..$7F: SFX (including stereo-panned)
	cmpi.b	#$F0, d0
	blo.s	CODE_C0315A_skip		; ignore $80..$EF
CODE_C0315A_send:
	jsr	SoundCmd
CODE_C0315A_skip:
	move.w	(sp)+, d1
	addq.b	#2, d1
	andi.b	#$1E, d1
	move.b	d1, (W+$0B51).w
CODE_C0319E:
	rts
