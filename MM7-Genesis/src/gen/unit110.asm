; ---------------------------------------------------------------------------
; unit110: bank C0 sound-command helpers, task launchers, OAM clear and the
; VRAM-DMA queue builder (CODE_C030B7 .. CODE_C03B82).
; Translated from build/work/unit110.txt.
; Sound queue: entries at $0B52+x (command, param), write index $0B50,
; read index $0B51 (see src/apu.asm). APU port writes are dropped.
; ---------------------------------------------------------------------------

; -- CODE_C030B7: play music A (JSL entry, sets D = 0) ------------------------
CODE_C030B7:
	move.l	a5, -(sp)			; PHD
	lea	(W).w, a5			; PEA $0000 : PLD
	bsr	CODE_C030C5
	movea.l	(sp)+, a5			; PLD
	rts					; PLP : RTL

CODE_C030C5:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$1FE0).w, d1			; LDX $1FE0
	bne	CODE_C030F0
	move.b	d0, d2				; TAY
	lea	(DATA_809221-$10).l, a0
	move.b	(a0,d2.w), d0
	move.b	d0, d2				; TAY
	lea	(DATA_809231-$10).l, a0
	move.b	(a0,d2.w), d0
	beq	CODE_C030E4
	move.b	d0, -(sp)			; PHA (A8)
	bsr	CODE_C030F1
	move.b	(sp)+, d0			; PLA (A8: B untouched)
CODE_C030DB:
	move.b	d0, (WRAM7E+$7FFD).l		; STA $7EFFFD
	jsr	SoundResetLastSong		; allow same-song restart after $F0/$F2/$F6
	move.w	#$00FA, d2			; LDY #$FA
	jmp	CODE_C03015

CODE_C030E4:
	move.b	d1, d0				; TXA
	cmp.b	(WRAM7E+$7FFD).l, d0
	bne	CODE_C030DB
	move.b	#$FB, d0
	bra	CODE_C031C3

CODE_C030F0:
	rts

; upload each sample set listed at DATA_809231-$0F+y until $FF
CODE_C030F1:
	lea	(DATA_809231-$0F).l, a0
	move.b	(a0,d2.w), d0
	cmpi.b	#$FF, d0
	beq	CODE_C03102
	move.w	d2, -(sp)			; PHY
	move.w	#$00F9, d2			; LDY #$F9
	jsr	CODE_C03015
	move.w	(sp)+, d2			; PLY
	addq.b	#1, d2				; INY
	bra	CODE_C030F1

CODE_C03102:
	rts

; -- CODE_C0318D / C03193: tail of CODE_C0315A (send queued command) -------------
; Only reached from inside CODE_C0315A on the SNES (src/apu.asm currently
; skips the APU handshake and does not branch here). Port writes dropped.
CODE_C0318D:					; STZ APUPort2 : STY APUPort3 (dropped)
CODE_C03193:					; STA APUPort0 (dropped)
	addq.b	#2, d1				; INX : INX
	move.b	d1, d0				; TXA
	andi.b	#$1E, d0
	move.b	d0, (W+$0B51).w
	rts					; CODE_C0319E

; -- queue a sound command (A = command, Y = parameter) -----------------------
CODE_C031AB:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$F6, d0
	bra	CODE_C031C7

CODE_C031B1:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$F0, d0
	bra	CODE_C031C7

CODE_C031C3:
	andi.w	#$00FF, d1			; SEP #$30
	moveq	#0, d2				; LDY #$00
CODE_C031C7:
	moveq	#0, d1
	move.b	(W+$0B50).w, d1			; LDX $0B50
	lea	(W+$0B52).w, a0
	move.b	d0, (a0,d1.w)			; STA $0B52,x
	move.b	d2, d0				; TYA
	move.b	d0, 1(a0,d1.w)			; STA $0B53,x
	addq.b	#2, d1				; INX : INX
	move.b	d1, d0				; TXA
	andi.b	#$1E, d0
	move.b	d0, (W+$0B50).w
	rts

; -- CODE_C031DA: queue sound A with stereo pan from object X position ---------
; Y = clamp((($05 - $0C05) >> 1, sign-filled), -$7F..$7F)
CODE_C031DA:
	move.w	d1, -(sp)			; PHX
	move.w	d2, -(sp)			; PHY
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.w	d0, -(sp)			; PHA (16-bit)
	move.b	$06(a5), d0			; LDA $05 (16)
	lsl.w	#8, d0
	move.b	$05(a5), d0
	move.b	(W+$0C06).w, d3
	lsl.w	#8, d3
	move.b	(W+$0C05).w, d3
	sub.w	d3, d0				; SEC : SBC $0C05
	bpl	CODE_C031F8
	lsr.w	#1, d0
	ori.w	#$8000, d0
	cmpi.w	#$FF81, d0
	bpl	CODE_C03201
	move.w	#$FF81, d0
	bra	CODE_C03201

CODE_C031F8:
	lsr.w	#1, d0
	cmpi.w	#$007F, d0
	bmi	CODE_C03201
	move.w	#$007F, d0
CODE_C03201:
	move.b	d0, d2				; TAY (X8)
	move.w	(sp)+, d0			; PLA (16-bit)
	bra	CODE_C0320C

; -- CODE_C03205: queue sound A with parameter 0 (JSL, keeps X/Y) ---------------
CODE_C03205:
	move.w	d1, -(sp)			; PHX
	move.w	d2, -(sp)			; PHY
	andi.w	#$00FF, d1			; SEP #$10
	moveq	#0, d2				; LDY #$00
CODE_C0320C:
	andi.w	#$00FF, d1			; SEP #$31 (carry unused)
	andi.w	#$00FF, d2
	moveq	#0, d1
	move.b	(W+$0B50).w, d1			; LDX $0B50
	lea	(W+$0B52).w, a0
	move.b	d0, (a0,d1.w)			; STA $0B52,x
	move.b	d2, d0				; TYA
	move.b	d0, 1(a0,d1.w)			; STA $0B53,x
	addq.b	#2, d1
	move.b	d1, d0
	andi.b	#$1E, d0
	move.b	d0, (W+$0B50).w
	move.w	(sp)+, d2			; PLP : PLY
	move.w	(sp)+, d1			; PLX
	rts

CODE_C03224:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$5E, d0
	bsr	CODE_C03205
	move.b	#$1D, d0
	bsr	CODE_C03205
	rts					; PLP : RTL

; -- task bodies / launchers ----------------------------------------------------
CODE_C03934:
	moveq	#0, d1
	move.b	(W+$49).w, d1			; LDX $49
	moveq	#0, d2
	move.b	(W+$48).w, d2			; LDY $48
	jsr	CODE_C03984
	jmp	CODE_C00198

CODE_C0393E:
	moveq	#0, d1
	move.b	(W+$49).w, d1
	moveq	#0, d2
	move.b	(W+$48).w, d2
	jsr	CODE_C039A6
	jmp	CODE_C00198

CODE_C0394E:
	move.b	d1, (W+$49).w			; STX $0049 (X8: one byte)
	move.b	d2, (W+$48).w			; STY $0048
	move.w	#$3934, d0
	STW	d0, (W+$2C).w			; task entry = $C03934
	moveq	#$10, d1			; LDX #$10
	jmp	CODE_C0015B

CODE_C03969:
	move.b	d1, (W+$49).w
	move.b	d2, (W+$48).w
	move.w	#$393E, d0
	STW	d0, (W+$2C).w			; task entry = $C0393E
	moveq	#$10, d1
	jmp	CODE_C0015B

; -- CODE_C03A25: hide all 128 sprites (OAM Y = $E0) ---------------------------
CODE_C03A25:
	move.b	#$E0, d0
	move.w	#$01FC, d1			; REP #$10 : LDX #$01FC
	lea	(W+$0701).w, a0
	st	(GEN_OAMDIRTY).l		; Genesis: GenSprites decodes OAM if no build follows
	st	(GEN_OAMCLEAN).l
CODE_C03A2F:
	move.b	d0, (a0,d1.w)
	subq.w	#4, d1
	bpl	CODE_C03A2F
	andi.w	#$00FF, d1			; PLP back to X8 clears XH
	rts

; -- CODE_C03A99: object VRAM upload request (D = object) -----------------------
; If bit 7 of $11 is set, queue VRAM DMA entries at $0500 from the bank $81
; frame list: base table $2C, frame $13, tile offset $15, page bit 0 of $14.
CODE_C03A99:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$11(a5), d0
	bmi	CODE_C03AA0
	rts

CODE_C03AA0:
	andi.b	#$7F, d0
	move.b	d0, $11(a5)
	moveq	#0, d0				; REP #$30 : LDA $15 : AND #$00FF
	move.b	$15(a5), d0
	lsl.w	#4, d0
	STW	d0, (W+$0000).w			; STA.w $0000
	move.w	#$6000, d0
	btst	#0, $14(a5)			; LDA $14 : LSR : BCC
	beq	CODE_C03AC2
	move.w	#$7000, d0
CODE_C03AC2:
	LDW	(W+$0000).w, d3
	add.w	d3, d0				; CLC : ADC.w $0000
	STW	d0, (W+$0006).w
	moveq	#0, d0
	move.b	$13(a5), d0
	add.w	d0, d0				; ASL (carry out 0)
	move.b	$2D(a5), d3
	lsl.w	#8, d3
	move.b	$2C(a5), d3
	add.w	d3, d0				; ADC $2C
	move.w	d0, d1				; TAX (X16)
	move.l	#$810000, d0			; LDA.w $0000,x (DB = $81)
	move.w	d1, d0
	jsr	GenSnesPtr
	move.b	1(a0), d0
	lsl.w	#8, d0
	move.b	(a0), d0
	STW	d0, (W+$0010).w			; STA.w $0010
	move.l	#$810000, d0			; a1 = Genesis address of $81:($10)
	move.w	(W+$0010).w, d0
	ror.w	#8, d0
	jsr	GenSnesPtr
	movea.l	a0, a1
	move.l	a5, -(sp)			; PHD
	moveq	#0, d0				; LDA #$0000 : TCD
	lea	(W).w, a5
	moveq	#0, d1				; SEP #$30 : LDX $CB
	move.b	(W+$CB).w, d1
	moveq	#0, d2				; LDY #$00
	lea	(W+$0500).w, a0
CODE_C03AE3:
	move.b	(a1,d2.w), d0			; LDA ($10),y
	beq	CODE_C03B33
	andi.w	#$00FF, d0
	lsl.w	#4, d0
	STW	d0, (W+$00).w
	addq.b	#1, d2
	move.b	1(a1,d2.w), d0			; LDA ($10),y (16)
	lsl.w	#8, d0
	move.b	(a1,d2.w), d0
	STW	d0, (W+$14).w
	addq.b	#2, d2
	move.b	1(a1,d2.w), d0
	lsl.w	#8, d0
	move.b	(a1,d2.w), d0
	STW	d0, (W+$16).w
	addq.b	#1, d2
	move.b	1(a1,d2.w), d0
	lsl.w	#8, d0
	move.b	(a1,d2.w), d0
	andi.w	#$007F, d0
	ror.w	#8, d0				; XBA
	LDW	(W+$06).w, d3
	add.w	d3, d0				; CLC : ADC $06
	STW	d0, (W+$18).w
	bsr	CODE_C03B43
	lea	(W+$0500).w, a0
	LDW	(W+$18).w, d0
	move.b	d0, 1(a0,d1.w)			; STA $0501,x
	ror.w	#8, d0
	move.b	d0, 2(a0,d1.w)
	ror.w	#8, d0
	LDW	(W+$00).w, d0
	move.b	d0, 3(a0,d1.w)			; STA $0503,x
	ror.w	#8, d0
	move.b	d0, 4(a0,d1.w)
	ror.w	#8, d0
	LDW	(W+$14).w, d0
	move.b	d0, 5(a0,d1.w)			; STA $0505,x
	ror.w	#8, d0
	move.b	d0, 6(a0,d1.w)
	ror.w	#8, d0
	move.b	(W+$16).w, d0			; SEP #$20 : LDA $16
	move.b	d0, 7(a0,d1.w)
	move.b	#$80, d0
	move.b	d0, (a0,d1.w)			; STA $0500,x
	move.b	d1, d0				; TXA : CLC : ADC #$08 : TAX
	addq.b	#8, d0
	move.b	d0, d1
	move.b	(a1,d2.w), d0			; LDA ($10),y
	bmi	CODE_C03B33
	addq.b	#1, d2
	bra	CODE_C03AE3

CODE_C03B33:
	move.b	d1, (W+$CB).w			; STX $00CB
	movea.l	(sp)+, a5			; PLD (PLB: DB = $80)
	move.b	(W+$0BD7).w, d0
	cmpi.b	#$03, d0
	blo	CODE_C03B42
	addq.b	#1, (W+$D0).w			; INC $00D0
CODE_C03B42:
	rts

; split an entry that crosses the end of the 64 KB VRAM word range in two
CODE_C03B43:
	LDW	(W+$00).w, d0
	LDW	(W+$14).w, d3
	add.w	d3, d0				; CLC : ADC $14
	bcc	CODE_C03B82
	beq	CODE_C03B82
	STW	d0, (W+$02).w
	LDW	(W+$00).w, d0
	LDW	(W+$02).w, d3
	sub.w	d3, d0				; SBC $02 (carry set)
	lea	(W+$0500).w, a0
	move.b	d0, 3(a0,d1.w)			; STA $0503,x
	ror.w	#8, d0
	move.b	d0, 4(a0,d1.w)
	ror.w	#8, d0
	lsr.w	#1, d0
	STW	d0, (W+$04).w
	LDW	(W+$02).w, d0
	STW	d0, (W+$00).w
	LDW	(W+$18).w, d0
	move.b	d0, 1(a0,d1.w)			; STA $0501,x
	ror.w	#8, d0
	move.b	d0, 2(a0,d1.w)
	ror.w	#8, d0
	LDW	(W+$04).w, d3
	add.w	d3, d0				; CLC : ADC $04
	STW	d0, (W+$18).w
	LDW	(W+$14).w, d0
	move.b	d0, 5(a0,d1.w)			; STA $0505,x
	ror.w	#8, d0
	move.b	d0, 6(a0,d1.w)
	ror.w	#8, d0
	clr.w	(W+$14).w			; STZ $14 (16)
	move.b	(W+$16).w, d0			; SEP #$20 : LDA $16
	move.b	d0, 7(a0,d1.w)
	addq.b	#1, (W+$16).w
	move.b	#$80, d0
	move.b	d0, (a0,d1.w)
	move.b	d1, d0				; TXA : CLC : ADC #$08 : TAX
	addq.b	#8, d0
	move.b	d0, d1
CODE_C03B82:
	rts
