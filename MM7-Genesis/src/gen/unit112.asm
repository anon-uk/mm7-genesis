; ---------------------------------------------------------------------------
; unit112: bank C0 object sprite drawing (CODE_C03E03 .. CODE_C04017).
; Translated from build/work/unit112.txt. D = 0 throughout.
; CODE_C03E18 / C03E7C walk the six object lists ($09CA-$09CF counts,
; $09D0/$0A10/$0A50/$0A90/$0AD0/$0B10 object pointers) and call CODE_C03EE0
; per object; CODE_C03EE0 fetches the object's sprite map ($C7:3600 tables)
; and dispatches on the flip bits to the four map walkers (C03F36, C03FA4,
; C04018, C0408C), which emit OAM entries through CODE_C04106.
;
; Stack contract with CODE_C04106: when $DC overflows it does PLA:PLA:PLB:RTS,
; i.e. drops its own return address (68k: addq.l #4,sp) and returns straight
; to whoever called CODE_C03EE0. PHB/PLB produce no code here, so the map
; walkers must push nothing while CODE_C04106 runs.
; DB inside the map walkers is the byte at $12 (PHA:PLB of $12).
; ---------------------------------------------------------------------------

; -- CODE_C03E03: draw the object at $0C00 if $0C0E != 0 ---------------------
CODE_C03E03:
	move.b	(W+$DC).w, d0			; LDA $DC : BMI
	bmi.s	CODE_C03E17
	move.b	(W+$0C0E).w, d0			; LDA.l $000C0E
	beq.s	CODE_C03E17
	move.w	#$0C00, d1			; PHP : REP #$30 : LDX #$0C00
	bsr	CODE_C03EE0
	andi.w	#$00FF, d1			; PLP (back to X8)
	andi.w	#$00FF, d2
CODE_C03E17:
	rts

; -- CODE_C03E18: lists 0-2 ------------------------------------------------
CODE_C03E18:
	move.b	(W+$09CA).w, d0		; LDA.l $0009CA
	beq	CODE_C03E39
	moveq	#0, d1				; LDX #$00
CODE_C03E20:
	move.b	(W+$DC).w, d0			; LDA $DC : BMI
	bmi	CODE_C03E5A
	move.w	d1, -(sp)			; PHX
	lea	(W+$09D0).w, a0		; REP #$30 : LDA.l $0009D0,x
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	move.w	d0, d1				; TAX
	bsr	CODE_C03EE0
	move.w	(sp)+, d1			; PLX (X8)
	addq.b	#2, d1				; INX : INX
	move.b	d1, d0				; TXA
	cmp.b	(W+$09CA).w, d0		; CMP.l $0009CA : BCC
	blo	CODE_C03E20

CODE_C03E39:
	move.b	(W+$09CB).w, d0		; LDA.l $0009CB
	beq	CODE_C03E5A
	moveq	#0, d1				; LDX #$00
CODE_C03E41:
	move.b	(W+$DC).w, d0			; LDA $DC : BMI
	bmi	CODE_C03E5A
	move.w	d1, -(sp)			; PHX
	lea	(W+$0A10).w, a0		; REP #$30 : LDA.l $000A10,x
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	move.w	d0, d1				; TAX
	bsr	CODE_C03EE0
	move.w	(sp)+, d1			; PLX (X8)
	addq.b	#2, d1				; INX : INX
	move.b	d1, d0				; TXA
	cmp.b	(W+$09CB).w, d0		; CMP.l $0009CB : BCC
	blo	CODE_C03E41

CODE_C03E5A:
	move.b	(W+$09CC).w, d0		; LDA.l $0009CC
	beq	CODE_C03E7B
	moveq	#0, d1				; LDX #$00
CODE_C03E62:
	move.b	(W+$DC).w, d0			; LDA $DC : BMI
	bmi	CODE_C03E7B
	move.w	d1, -(sp)			; PHX
	lea	(W+$0A50).w, a0		; REP #$30 : LDA.l $000A50,x
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	move.w	d0, d1				; TAX
	bsr	CODE_C03EE0
	move.w	(sp)+, d1			; PLX (X8)
	addq.b	#2, d1				; INX : INX
	move.b	d1, d0				; TXA
	cmp.b	(W+$09CC).w, d0		; CMP.l $0009CC : BCC
	blo	CODE_C03E62

CODE_C03E7B:
	rts

; -- CODE_C03E7C: lists 3-5 ------------------------------------------------
CODE_C03E7C:
	move.b	(W+$09CD).w, d0		; LDA.l $0009CD
	beq	CODE_C03E9D
	moveq	#0, d1				; LDX #$00
CODE_C03E84:
	move.b	(W+$DC).w, d0			; LDA $DC : BMI
	bmi	CODE_C03EDF
	move.w	d1, -(sp)			; PHX
	lea	(W+$0A90).w, a0		; REP #$30 : LDA.l $000A90,x
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	move.w	d0, d1				; TAX
	bsr	CODE_C03EE0
	move.w	(sp)+, d1			; PLX (X8)
	addq.b	#2, d1				; INX : INX
	move.b	d1, d0				; TXA
	cmp.b	(W+$09CD).w, d0		; CMP.l $0009CD : BCC
	blo	CODE_C03E84

CODE_C03E9D:
	move.b	(W+$09CE).w, d0		; LDA.l $0009CE
	beq	CODE_C03EBE
	moveq	#0, d1				; LDX #$00
CODE_C03EA5:
	move.b	(W+$DC).w, d0			; LDA $DC : BMI
	bmi	CODE_C03EDF
	move.w	d1, -(sp)			; PHX
	lea	(W+$0AD0).w, a0		; REP #$30 : LDA.l $000AD0,x
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	move.w	d0, d1				; TAX
	bsr	CODE_C03EE0
	move.w	(sp)+, d1			; PLX (X8)
	addq.b	#2, d1				; INX : INX
	move.b	d1, d0				; TXA
	cmp.b	(W+$09CE).w, d0		; CMP.l $0009CE : BCC
	blo	CODE_C03EA5

CODE_C03EBE:
	move.b	(W+$09CF).w, d0		; LDA.l $0009CF
	beq	CODE_C03EDF
	moveq	#0, d1				; LDX #$00
CODE_C03EC6:
	move.b	(W+$DC).w, d0			; LDA $DC : BMI
	bmi	CODE_C03EDF
	move.w	d1, -(sp)			; PHX
	lea	(W+$0B10).w, a0		; REP #$30 : LDA.l $000B10,x
	move.b	1(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	move.w	d0, d1				; TAX
	bsr	CODE_C03EE0
	move.w	(sp)+, d1			; PLX (X8)
	addq.b	#2, d1				; INX : INX
	move.b	d1, d0				; TXA
	cmp.b	(W+$09CF).w, d0		; CMP.l $0009CF : BCC
	blo	CODE_C03EC6

CODE_C03EDF:
	rts
; -- CODE_C03EE0: draw one object (X = object address, A16 X16) ---------------
; $00/$02 = object X/Y minus camera ($D8/$DA); $10-$12 = 24-bit pointer to the
; sprite map (from the $C7:3600 table by $12,x / $13,x); $16-$18 = flip bits,
; palette/priority, tile base; then JMP (DATA_C03F2E,x) on the flip bits.
CODE_C03EE0:
	lea	(W).w, a4
	move.b	$05(a4,d1.w), d0		; LDA $05,x : SEC : SBC $D8 (bytewise, SUBX)
	sub.b	(W+$D8).w, d0
	move.b	d0, (W+$00).w
	move.b	$06(a4,d1.w), d0
	move.b	(W+$D9).w, d3
	subx.b	d3, d0
	move.b	d0, (W+$01).w
	move.b	$08(a4,d1.w), d0		; LDA $08,x : SEC : SBC $DA
	sub.b	(W+$DA).w, d0
	move.b	d0, (W+$02).w
	move.b	$09(a4,d1.w), d0
	move.b	(W+$DB).w, d3
	subx.b	d3, d0
	move.b	d0, (W+$03).w
	moveq	#0, d2				; LDA $13,x : AND #$00FF : *3
	move.b	$13(a4,d1.w), d2
	move.w	d2, d3
	add.w	d2, d2
	add.w	d3, d2				; d2 = $2C (also Y)
	move.w	d2, d0
	ror.w	#8, d0
	move.w	d0, (W+$2C).w
	moveq	#0, d0				; LDA $12,x : AND #$00FF : ASL
	move.b	$12(a4,d1.w), d0
	add.w	d0, d0
	lea	DATA_C73600, a0			; LDA.w DATA_C73600,y (DB=$C7)
	move.b	1(a0,d0.w), d3
	lsl.w	#8, d3
	move.b	(a0,d0.w), d3
	move.w	d3, d0
	ror.w	#8, d0
	move.w	d0, (W+$28).w
	andi.l	#$0000FFFF, d3			; ($28),y with DB=$C7 (24-bit add)
	moveq	#0, d4
	move.w	d2, d4
	add.l	d4, d3
	lea	SNESROM+$070000, a1
	adda.l	d3, a1
	move.b	(a1), (W+$10).w			; raw LE copy to $10..$13 (avoids 2x ror)
	move.b	1(a1), (W+$11).w
	addq.w	#2, d2				; INY : INY
	move.b	2(a1), (W+$12).w
	move.b	3(a1), (W+$13).w
	move.b	$14(a4,d1.w), d0		; SEP #$20 : LDA $14,x
	move.b	d0, d3
	andi.b	#$3F, d3
	move.b	d3, (W+$17).w
	move.b	$15(a4,d1.w), (W+$18).w
	andi.b	#$C0, d0
	move.b	d0, (W+$16).w
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	lsr.b	#6, d0				; bits 7..6 -> 0..3
	move.b	d0, d7				; mode for GenMetaWalk (0..3)
	add.b	d0, d0				; 0, 2, 4, 6 (exact X reg)
	move.b	d0, d1
	jmp	GenMetaWalk

DATA_C03F2E_68k:
	dc.l	CODE_C03F36
	dc.l	CODE_C03FA4
	dc.l	CODE_C04018
	dc.l	CODE_C0408C

; Local helper: a1 = Genesis address of DB:($10) with DB = $12 (the bank
; PLB'd at the walker's entry; nothing in the walk writes $12). Keeps d0-d7.
CODE_C03F36_p10:
	move.l	d0, -(sp)
	moveq	#0, d0
	move.b	(W+$12).w, d0
	swap	d0
	move.b	(W+$11).w, d0
	lsl.w	#8, d0
	move.b	(W+$10).w, d0
	jsr	GenSnesPtr
	movea.l	a0, a1
	move.l	(sp)+, d0
	rts

; -- CODE_C03F36: sprite map walker, no flip ---------------------------------
; Map: count byte, then 4-byte entries (dx, dy, tile, attr). Each entry on
; screen goes to CODE_C04106 with $04/$06 = screen X/Y.
CODE_C03F36:
	moveq	#0, d7			; Genesis: fast walker (src/fastmeta.asm)
	bra	GenMetaWalk
CODE_C03F36_orig:
	move.b	(W+$12).w, d0			; PHB : LDA $12 : PHA : PLB
	bsr	CODE_C03F36_p10
	move.b	(a1), d0			; LDA ($10)
	move.b	d0, (W+$19).w
	addq.b	#1, (W+$10).w			; INC $10 : BNE
	bne.s	CODE_C03F45
	addq.b	#1, (W+$11).w
CODE_C03F45:
	clr.b	(W+$1A).w
	moveq	#$03, d2			; LDY #$03
	bsr	CODE_C03F36_p10
	move.b	3(a1), d0			; LDA ($10),y : AND #$1F : LSR
	andi.b	#$1F, d0
	lsr.b	#1, d0
	move	sr, d7
	move.b	d0, (W+$1B).w
	move	d7, ccr
	bcc.s	CODE_C03F54
	addq.b	#1, (W+$1A).w
CODE_C03F54:
	move.b	(a1), d0			; REP #$31 : LDA ($10) : AND #$FF
	ext.w	d0				; BIT #$80 : BEQ : ORA #$FF00
	LDW	(W+$00).w, d3
	add.w	d3, d0				; ADC $00 (C = 0)
	STW	d0, (W+$04).w
	addi.w	#$0010, d0			; CLC : ADC #$0010
	cmpi.w	#$010F, d0			; CMP #$010F : BCS
	bhs.s	CODE_C03F91
	moveq	#$01, d2			; LDY #$0001
	move.b	1(a1), d0			; LDA ($10),y : AND : sign-extend
	ext.w	d0
	LDW	(W+$02).w, d3
	add.w	d3, d0				; CLC : ADC $02
	STW	d0, (W+$06).w
	addi.w	#$0010, d0
	cmpi.w	#$00EF, d0			; CMP #$00EF : BCS
	bhs.s	CODE_C03F91
	jsr	CODE_C04106
CODE_C03F91:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$10).w, d0			; LDA $10 : CLC : ADC #$04 : STA $10
	addq.b	#4, d0
	bcc.s	CODE_C03F91_nc
	move.b	d0, (W+$10).w
	addq.b	#1, (W+$11).w			; INC $11
	bra.s	CODE_C03F9E
CODE_C03F91_nc:
	move.b	d0, (W+$10).w
CODE_C03F9E:
	subq.b	#1, (W+$19).w			; DEC $19 : BNE
	bne	CODE_C03F45
	rts					; PLB : RTS

; -- CODE_C03FA4: sprite map walker, X flip ----------------------------------
; Same as CODE_C03F36 but X = $00 + sext(~dx) - $1B.
CODE_C03FA4:
	moveq	#1, d7			; Genesis: fast walker (src/fastmeta.asm)
	bra	GenMetaWalk
CODE_C03FA4_orig:
	move.b	(W+$12).w, d0			; PHB : LDA $12 : PHA : PLB
	bsr	CODE_C03F36_p10
	move.b	(a1), d0			; LDA ($10)
	move.b	d0, (W+$19).w
	addq.b	#1, (W+$10).w			; INC $10 : BNE
	bne.s	CODE_C03FB3
	addq.b	#1, (W+$11).w
CODE_C03FB3:
	clr.b	(W+$1A).w
	moveq	#$03, d2			; LDY #$03
	bsr	CODE_C03F36_p10
	move.b	3(a1), d0			; LDA ($10),y : AND #$1F : LSR
	andi.b	#$1F, d0
	lsr.b	#1, d0
	move	sr, d7
	move.b	d0, (W+$1B).w
	move	d7, ccr
	bcc.s	CODE_C03FC2
	addq.b	#1, (W+$1A).w
CODE_C03FC2:
	move.b	(a1), d0			; REP #$31 : LDA ($10) : AND #$FF
	not.b	d0				; EOR #$00FF
	ext.w	d0				; BIT #$80 : BEQ : ORA #$FF00
	LDW	(W+$00).w, d3
	add.w	d3, d0				; ADC $00 (C = 0)
	move.b	(W+$1C).w, d3			; SEC : SBC $1B (16-bit, odd address)
	lsl.w	#8, d3
	move.b	(W+$1B).w, d3
	sub.w	d3, d0
	STW	d0, (W+$04).w
	addi.w	#$0010, d0			; CLC : ADC #$0010
	cmpi.w	#$010F, d0			; CMP #$010F : BCS
	bhs.s	CODE_C04005
	moveq	#$01, d2			; LDY #$0001
	move.b	1(a1), d0			; LDA ($10),y : AND : sign-extend
	ext.w	d0
	LDW	(W+$02).w, d3
	add.w	d3, d0				; CLC : ADC $02
	STW	d0, (W+$06).w
	addi.w	#$0010, d0
	cmpi.w	#$00EF, d0			; CMP #$00EF : BCS
	bhs.s	CODE_C04005
	jsr	CODE_C04106
CODE_C04005:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$10).w, d0			; LDA $10 : CLC : ADC #$04 : STA $10
	addq.b	#4, d0
	bcc.s	CODE_C04005_nc
	move.b	d0, (W+$10).w
	addq.b	#1, (W+$11).w			; INC $11
	bra.s	CODE_C04012
CODE_C04005_nc:
	move.b	d0, (W+$10).w
CODE_C04012:
	subq.b	#1, (W+$19).w			; DEC $19 : BNE
	bne	CODE_C03FB3
	rts					; PLB : RTS
