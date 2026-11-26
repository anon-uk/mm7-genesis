; ---------------------------------------------------------------------------
; unit138: bank C3 object/hitbox overlap tests (CODE_C302A5 .. CODE_C305AC).
; Translated from build/work/unit138.txt.
; D = ???? on entry (current object): direct-page accesses use a5.
; X-indexed accesses use a4 = W (SNES $0000) with d1.w as the index.
; Carry/zero returns follow the unit convention: 68k C = X = SNES carry,
; 68k Z = SNES Z.
; ---------------------------------------------------------------------------

; -- CODE_C302A5: Y = (A & $FF) * 5, X = DATA_809489[Y], continue at C30278 ---
CODE_C302A5:
	andi.w	#$00FF, d0			; PHP : REP #$30 : AND #$00FF
	STW	d0, (W+$0000).w			; STA.w $0000
	lsl.w	#2, d0				; ASL : ASL
	LDW	(W+$0000).w, d3
	add.w	d3, d0				; CLC : ADC.w $0000
	move.w	d0, d2				; TAY
	move.b	#$00, d0			; SEP #$20 : LDA #$00
	ror.w	#8, d0				; XBA
	lea	DATA_809489, a0
	move.b	(a0,d2.w), d0			; LDA.w DATA_809489,y
	move.w	d0, d1				; TAX (X16, A8: B = 0)
	jmp	CODE_C30278			; BRA (its PLP pairs with our PHP)

; Local helper: d3.w = DB=$80 offset -> a2 = Genesis address.
; Low RAM below $8000, bank $80 ROM from $8000. Keeps all data registers.
CODE_C30371_dbptr:
	movea.w	d3, a2
	cmpi.w	#$8000, d3
	bhs.s	CODE_C30371_dbrom
	adda.l	#W, a2
	rts
CODE_C30371_dbrom:
	adda.l	#SNESROM+$10000, a2		; sign-extended d3 - $10000 + $10000
	rts

; -- CODE_C30371: hitbox overlap of object D against object X ---------------
; Returns SNES carry set (68k C = X = 1) when the boxes overlap.
CODE_C30371:
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05
	STW	d0, (W+$0008).w
	LDWB	$08(a5), $09(a5), d0		; LDA $08
	STW	d0, (W+$000A).w
	lea	(W).w, a4
	LDWB	$05(a4,d1.w), $06(a4,d1.w), d0	; LDA.w $0005,x
	STW	d0, (W+$000C).w
	LDWB	$08(a4,d1.w), $09(a4,d1.w), d0	; LDA.w $0008,x
	STW	d0, (W+$000E).w
	move.b	$14(a5), d0			; SEP #$20 : LDA $14
	move.b	d0, (W+$0006).w
	move.b	$14(a4,d1.w), d0		; LDA.w $0014,x
	move.b	d0, (W+$0007).w
	move.w	d1, -(sp)			; PHX
	move.l	a5, -(sp)			; PHD
	LDWB	$23(a4,d1.w), $24(a4,d1.w), d2	; LDY.w $0023,x
	LDWB	$23(a5), $24(a5), d1		; LDX $23
	lea	(W).w, a5			; PEA $0000 : PLD
	move.w	d2, d3
	bsr	CODE_C30371_dbptr
	movea.l	a2, a1				; a1 = DB:Y
	move.w	d1, d3
	bsr	CODE_C30371_dbptr
	movea.l	a2, a3				; a3 = DB:X
	movea.l	a1, a2				; a2 = DB:Y
	move.b	2(a2), d0			; LDA.w $0002,y
	move.b	d0, (W+$24).w
	add.b	2(a3), d0			; CLC : ADC.w $0002,x
	subq.b	#1, d0				; DEC
	move.b	d0, (W+$00).w
	clr.b	(W+$01).w
	move.b	3(a2), d0			; LDA.w $0003,y
	move.b	d0, (W+$26).w
	add.b	3(a3), d0			; CLC : ADC.w $0003,x
	subq.b	#1, d0				; DEC
	move.b	d0, (W+$02).w
	clr.b	(W+$03).w
	move.b	(a3), d0			; REP #$20 : LDA.w $0000,x : AND #$FF
	ext.w	d0				; BIT #$80 : BEQ : ORA #$FF00
CODE_C303CD:
	btst	#6, (W+$06).w			; BIT.b $05 (16): V = bit 6 of $06
	beq.s	CODE_C303D5
	neg.w	d0				; EOR #$FFFF : INC
CODE_C303D5:
	LDW	(W+$08).w, d3
	add.w	d3, d0				; CLC : ADC $08
	STW	d0, (W+$08).w
	move.b	(a2), d0			; LDA.w $0000,y : AND #$FF
	ext.w	d0				; BIT #$80 : BEQ : ORA #$FF00
CODE_C303E8:
	btst	#6, (W+$07).w			; BIT.b $06 (16): V = bit 6 of $07
	beq.s	CODE_C303F0
	neg.w	d0
CODE_C303F0:
	LDW	(W+$0C).w, d3
	add.w	d3, d0				; CLC : ADC $0C
	STW	d0, (W+$0C).w
	LDW	(W+$08).w, d3
	sub.w	d3, d0				; SEC : SBC $08
	bcc.s	CODE_C303FE			; BCS (no borrow)
	neg.w	d0
CODE_C303FE:
	STW	d0, (W+$20).w
	LDW	(W+$00).w, d0
	LDW	(W+$20).w, d3
	cmp.w	d3, d0				; CMP $20
	blo	CODE_C3044B			; BCC
	move.b	1(a3), d0			; LDA.w $0001,x : AND #$FF
	ext.w	d0				; BIT #$80 : BEQ : ORA #$FF00
CODE_C30414:
	tst.b	(W+$06).w			; BIT.b $05 (16): N = bit 7 of $06
	bpl.s	CODE_C3041C
	neg.w	d0
CODE_C3041C:
	LDW	(W+$0A).w, d3
	add.w	d3, d0				; CLC : ADC $0A
	STW	d0, (W+$0A).w
	move.b	1(a2), d0			; LDA.w $0001,y : AND #$FF
	ext.w	d0
CODE_C3042F:
	tst.b	(W+$07).w			; BIT.b $06 (16): N = bit 7 of $07
	bpl.s	CODE_C30437
	neg.w	d0
CODE_C30437:
	LDW	(W+$0E).w, d3
	add.w	d3, d0				; CLC : ADC $0E
	STW	d0, (W+$0E).w
	LDW	(W+$0A).w, d3
	sub.w	d3, d0				; SEC : SBC $0A
	bcc.s	CODE_C30445
	neg.w	d0
CODE_C30445:
	STW	d0, (W+$22).w
	LDW	(W+$02).w, d0
	LDW	(W+$22).w, d3
	cmp.w	d3, d0				; CMP $22
CODE_C3044B:
	scc	d3				; d3 = $FF when SNES carry set (A >= M)
	movea.l	(sp)+, a5			; SEP #$20 : PLD
	move.w	(sp)+, d1			; PLX
	add.b	d3, d3				; C = X = SNES carry (Z not kept; unused)
	rts					; RTL

; -- CODE_C30450 ---------------------------------------------------------------
CODE_C30450:
	move.b	$2F(a5), d0			; LDA $2F
	bne.s	CODE_C30458
	move.b	$2E(a5), d0			; LDA $2E
	bne.s	CODE_C3045C
CODE_C30458:
	move.b	#$00, d0
	andi	#$EE, ccr			; CLC
	rts

CODE_C3045C:
	bsr	CODE_C3050B
	beq.s	CODE_C30462
	rts					; RTL with C3050B's flags

CODE_C30462:
	move.b	$30(a5), d0			; REP #$30 : LDA $30 : AND #$FF
	andi.w	#$00FF, d0
	add.w	d0, d0				; ASL
	move.w	d0, d1				; TAX
	lea	DATA_80FC96, a0
	move.b	1(a0,d1.w), d0			; LDA.w DATA_80FC96,x (16)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, (W+$0018).w
	move.w	#$0CC0, d1			; LDX #$0CC0
CODE_C30474:
	lea	(W).w, a4
	move.b	$0A(a4,d1.w), d0		; LDA.w $000A,x : AND #$FF
	andi.w	#$00FF, d0
	LDW	(W+$0018).w, d3
	add.w	d3, d0				; CLC : ADC.w $0018
	move.w	d0, d2				; TAY
	lea	DATA_80FC96, a0			; SEP #$20
	move.b	(a0,d2.w), d0			; LDA.w DATA_80FC96,y
	move.b	d0, (W+$001C).w
	beq.s	CODE_C30498
	move.b	(a4,d1.w), d0			; LDA.w $0000,x
	beq.s	CODE_C30498
	move.b	$2F(a4,d1.w), d0		; LDA.w $002F,x
	bne.s	CODE_C30498
	bsr	CODE_C304AC
	bne	CODE_C304A9
CODE_C30498:
	move.w	d1, d0				; REP #$20 : TXA
	addi.w	#$0040, d0			; CLC : ADC #$0040
	move.w	d0, d1				; TAX
	cmpi.w	#$0EC0, d0
	blo	CODE_C30474			; BCC
	move.w	#$0000, d0			; LDA #$0000
	andi	#$EE, ccr			; CLC
CODE_C304A9:
	move	sr, d7				; SEP #$30 (keep flags)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move	d7, ccr
	rts

; -- CODE_C304AC: test object X against D; A/flags say what happened ---------
CODE_C304AC:
	bsr	CODE_C30371
	bcs.s	CODE_C304B5
	move.b	#$00, d0			; Z = 1; C = X = 0 already
	rts

; Disassembly decodes C304BB.. in X8 (CPX.b #$80 / TSB.w $04D0); the code runs
; in X16, where the bytes are CPX #$0C80 / BNE CODE_C304C4.
CODE_C304B5:
	jsr	CODE_C30606
	move.w	d1, d3				; STX.w $0BDF (16, odd address)
	move.b	d3, (W+$0BDF).w
	lsr.w	#8, d3
	move.b	d3, (W+$0BE0).w
	lea	(W).w, a4
	cmpi.w	#$0C80, d1			; CPX #$0C80
	bne.s	CODE_C304C4
	move.b	#$0B, d0			; LDA #$0B
	bra.s	CODE_C304C7

CODE_C304C4:
	move.b	$0A(a4,d1.w), d0		; LDA.w $000A,x
CODE_C304C7:
	move.b	d0, (W+$0BDE).w
	addq.b	#1, $2F(a4,d1.w)		; INC.w $002F,x
	move.b	(W+$001C).w, d0			; LDA.w $001C
	bpl.s	CODE_C304E4
	ori.b	#$40, $36(a4,d1.w)		; LDA $0036,x : ORA #$40 : STA
	move.b	#$1A, d0
	jsr	CODE_C031DA
	move.b	#$01, d0
	ori	#$11, ccr			; SEC
	rts

CODE_C304E4:
	move.b	#$18, d0
	jsr	CODE_C031DA
	lea	(W).w, a4
	move.b	$2E(a5), d0			; LDA $2E
	sub.b	(W+$001C).w, d0			; SEC : SBC.w $001C
	move.b	d0, $2E(a5)			; STA $2E (N/Z same as SBC)
	beq.s	CODE_C304F8
	bpl.s	CODE_C304FF
	clr.b	$2E(a5)				; STZ $2E
CODE_C304F8:
	addq.b	#1, $36(a4,d1.w)		; INC.w $0036,x
	move.b	#$FF, d0
	andi	#$EE, ccr			; CLC
	rts

CODE_C304FF:
	ori.b	#$80, $36(a4,d1.w)		; LDA $0036,x : ORA #$80 : STA
	move.b	#$01, d0
	andi	#$EE, ccr			; CLC
	rts

; -- CODE_C3050B ---------------------------------------------------------------
CODE_C3050B:
	move.b	(W+$0C80).w, d0
	beq	CODE_C30549
	move.b	(W+$0C8A).w, d0
	bne	CODE_C30549
	move.w	a5, d0				; REP #$30 : TDC
	subi.w	#$8000, d0
	LDW	(W+$0C8C).w, d3
	cmp.w	d3, d0				; CMP.w $0C8C
	beq	CODE_C30549
	move.b	$30(a5), d0			; LDA $30 : AND #$FF
	andi.w	#$00FF, d0
	add.w	d0, d0				; ASL
	move.w	d0, d1				; TAX
	lea	DATA_80FC96, a0
	move.b	1(a0,d1.w), d0			; LDA.w DATA_80FC96,x (16)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	addi.w	#$000B, d0			; CLC : ADC #$000B
	move.w	d0, d1				; TAX
	move.b	1(a0,d1.w), d0			; LDA.w DATA_80FC96,x (16)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STW	d0, (W+$001C).w
	tst.w	d0
	beq	CODE_C30549
	move.w	#$0C80, d1			; SEP #$20 : LDX #$0C80
	bsr	CODE_C304AC
	beq	CODE_C30549
	move	sr, d7				; PHP
	move.w	a5, d0				; REP #$20 : TDC
	subi.w	#$8000, d0
	STW	d0, (W+$0C8C).w
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move	d7, ccr				; PLP
	rts

CODE_C30549:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$00, d0
	andi	#$EE, ccr			; CLC
	rts

; -- CODE_C3054F ---------------------------------------------------------------
CODE_C3054F:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	clr.b	(W+$0BE1).w
	move.b	(W+$0BCA).w, d0
	or.b	(W+$0C2F).w, d0
	bne.s	CODE_C30561
	move.b	(W+$0C2E).w, d0
	bne.s	CODE_C30565
CODE_C30561:
	move.b	#$00, d0
	andi	#$EE, ccr			; CLC
	rts

CODE_C30565:
	jsr	CODE_C305B1
	beq.s	CODE_C30565_go
	rts					; BNE CODE_C305B0 (an RTL)
CODE_C30565_go:
	move.b	(W+$0C8A).w, d0			; REP #$10 : LDA.w $0C8A
	beq.s	CODE_C30581
	LDW	(W+$0C8C).w, d1			; LDX.w $0C8C
	beq.s	CODE_C30581
	lea	(W).w, a4
	move.b	(a4,d1.w), d0			; LDA.w $0000,x
	bne.s	CODE_C30581
	move.w	#$0000, d1			; LDX #$0000
	clr.b	(W+$0C8C).w			; STX.w $0C8C
	clr.b	(W+$0C8D).w
CODE_C30581:
	move.w	#$0C00, d1			; LDX #$0C00
	bsr	CODE_C30371
	move	sr, d7				; SEP #$30 (keep carry)
	andi.w	#$00FF, d1
	andi.w	#$00FF, d2
	move	d7, ccr
	bcs.s	CODE_C3058C
	jmp	CODE_C305AD			; BCC CODE_C305AD
CODE_C3058C:
	move.b	(W+$0C2E).w, d0
	sub.b	$31(a5), d0			; SEC : SBC $31
	scc	d3				; d3 = SNES carry (no borrow)
	bcc.s	CODE_C30596
	move.b	#$00, d0
CODE_C30596:
	move.b	d0, (W+$0C2E).w
	move.b	#$0C, d0
	tst.b	d3
	beq.s	CODE_C305A1			; BCC
	jsr	CODE_C03205
CODE_C305A1:
	move.b	#$3C, d0
	move.b	d0, (W+$0C2F).w
	move.b	#$01, d0
	move.b	d0, (W+$0C30).w
	andi	#$EE, ccr			; CLC
	rts
