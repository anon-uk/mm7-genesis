; ---------------------------------------------------------------------------
; unit113: bank C0 OAM builder pieces (CODE_C04018 .. CODE_C042CA).
; Translated from build/work/unit113.txt.
;  - C04018 / C0408C: draw a sprite-piece list (pointer $10-$12, count first
;    byte) with X-flip / XY-flip; C04106 emits one OAM entry.
;  - C04155 / C041B5 / C0422E: three small HUD meters (state $0BCE/$0BCF/$0BD0)
;    in fixed OAM slots, with C042A2..C042BF (hide) and C042CA (draw).
;
; WRAM port ($2180): C03D7B sets the WRAM address to $7E:0700 + 4*$DC with
; $DC = $18, and only C04106 writes the port: 4 bytes, then INC $DC. So at
; C04106 entry the port address is always $0700 + 4*$DC; the port writes are
; translated as byte stores there (a1), with no extra Genesis state.
; ---------------------------------------------------------------------------

; a0 = Genesis address of the SNES pointer $12:$11$10 (DB = $12 here).
; Keeps d0-d7.
CODE_C04018_ptr:
	move.l	d0, -(sp)
	moveq	#0, d0
	move.b	(W+$12).w, d0
	cmpi.b	#$C0, d0			; Genesis fast path: ROM banks $C0-$FF
	blo.s	CODE_C04018_ptr_slow
	andi.b	#$3F, d0
	swap	d0
	move.b	(W+$11).w, d0
	lsl.w	#8, d0
	move.b	(W+$10).w, d0
	addi.l	#SNESROM, d0
	movea.l	d0, a0
	move.l	(sp)+, d0
	rts
CODE_C04018_ptr_slow:
	swap	d0
	move.b	(W+$11).w, d0
	lsl.w	#8, d0
	move.b	(W+$10).w, d0
	jsr	GenSnesPtr
	move.l	(sp)+, d0
	rts

; -- CODE_C04018: piece list, X-flipped -----------------------------------
CODE_C04018:
	moveq	#2, d7			; Genesis: fast walker (src/fastmeta.asm)
	bra	GenMetaWalk
CODE_C04018_orig:
	move.b	(W+$12).w, d0			; PHB : LDA $12 : PHA : PLB (DB = $12)
	bsr	CODE_C04018_ptr
	move.b	(a0), d0			; LDA ($10)
	move.b	d0, (W+$19).w
	addq.b	#1, (W+$10).w
	bne.s	CODE_C04027
	addq.b	#1, (W+$11).w
CODE_C04027:
	clr.b	(W+$1A).w
	moveq	#3, d2				; LDY #$03
	bsr	CODE_C04018_ptr
	move.b	3(a0), d0			; LDA ($10),y
	andi.b	#$1F, d0
	lsr.b	#1, d0				; LSR : STA $1B : BCC
	bcc.s	CODE_C04018_nc
	move.b	d0, (W+$1B).w
	addq.b	#1, (W+$1A).w
	bra.s	CODE_C04036
CODE_C04018_nc:
	move.b	d0, (W+$1B).w
CODE_C04036:					; REP #$31: A16 X16, carry clear
	moveq	#0, d0
	move.b	(a0), d0			; LDA ($10) : AND #$00FF
	ext.w	d0				; BIT #$0080 : BEQ : ORA #$FF00
CODE_C04045:
	LDW	(W+$00).w, d3
	add.w	d3, d0				; ADC $00 (carry 0)
	STW	d0, (W+$04).w
	addi.w	#$0010, d0
	cmpi.w	#$010F, d0
	bhs.s	CODE_C04079
	moveq	#1, d2				; LDY #$0001
	moveq	#0, d0
	move.b	1(a0), d0			; LDA ($10),y : AND #$00FF
	not.b	d0				; EOR #$00FF
	ext.w	d0
CODE_C04065:
	LDW	(W+$02).w, d3
	add.w	d3, d0				; CLC : ADC $02
	move.b	(W+$1C).w, d3			; SEC : SBC $1B (16-bit, odd address)
	lsl.w	#8, d3
	move.b	(W+$1B).w, d3
	sub.w	d3, d0
	STW	d0, (W+$06).w
	addi.w	#$0010, d0
	cmpi.w	#$00EF, d0
	bhs.s	CODE_C04079
	bsr	CODE_C04106
CODE_C04079:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$10).w, d0
	addq.b	#4, d0				; CLC : ADC #$04 : STA $10 : BCC
	bcc.s	CODE_C04079_nc
	move.b	d0, (W+$10).w
	addq.b	#1, (W+$11).w
	bra.s	CODE_C04086
CODE_C04079_nc:
	move.b	d0, (W+$10).w
CODE_C04086:
	subq.b	#1, (W+$19).w
	bne	CODE_C04027
	rts					; PLB : RTS

; -- CODE_C0408C: piece list, X- and Y-flipped ----------------------------
CODE_C0408C:
	moveq	#3, d7			; Genesis: fast walker (src/fastmeta.asm)
	bra	GenMetaWalk
CODE_C0408C_orig:
	move.b	(W+$12).w, d0			; PHB : LDA $12 : PHA : PLB (DB = $12)
	bsr	CODE_C04018_ptr
	move.b	(a0), d0			; LDA ($10)
	move.b	d0, (W+$19).w
	addq.b	#1, (W+$10).w
	bne.s	CODE_C0409B
	addq.b	#1, (W+$11).w
CODE_C0409B:
	clr.b	(W+$1A).w
	moveq	#3, d2				; LDY #$03
	bsr	CODE_C04018_ptr
	move.b	3(a0), d0			; LDA ($10),y
	andi.b	#$1F, d0
	lsr.b	#1, d0				; LSR : STA $1B : BCC
	bcc.s	CODE_C0408C_nc
	move.b	d0, (W+$1B).w
	addq.b	#1, (W+$1A).w
	bra.s	CODE_C040AA
CODE_C0408C_nc:
	move.b	d0, (W+$1B).w
CODE_C040AA:					; REP #$31: A16 X16, carry clear
	moveq	#0, d0
	move.b	(a0), d0			; LDA ($10) : AND #$00FF
	not.b	d0				; EOR #$00FF
	ext.w	d0				; BIT #$0080 : BEQ : ORA #$FF00
CODE_C040BC:
	LDW	(W+$00).w, d3
	add.w	d3, d0				; ADC $00 (carry 0)
	move.b	(W+$1C).w, d3			; SEC : SBC $1B (16-bit, odd address)
	lsl.w	#8, d3
	move.b	(W+$1B).w, d3
	sub.w	d3, d0
	STW	d0, (W+$04).w
	addi.w	#$0010, d0
	cmpi.w	#$010F, d0
	bhs.s	CODE_C040F3
	moveq	#1, d2				; LDY #$0001
	moveq	#0, d0
	move.b	1(a0), d0			; LDA ($10),y : AND #$00FF
	not.b	d0				; EOR #$00FF
	ext.w	d0
CODE_C040DF:
	LDW	(W+$02).w, d3
	add.w	d3, d0				; CLC : ADC $02
	move.b	(W+$1C).w, d3			; SEC : SBC $1B (16-bit)
	lsl.w	#8, d3
	move.b	(W+$1B).w, d3
	sub.w	d3, d0
	STW	d0, (W+$06).w
	addi.w	#$0010, d0
	cmpi.w	#$00EF, d0
	bhs.s	CODE_C040F3
	bsr	CODE_C04106
CODE_C040F3:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$10).w, d0
	addq.b	#4, d0				; CLC : ADC #$04 : STA $10 : BCC
	bcc.s	CODE_C040F3_nc
	move.b	d0, (W+$10).w
	addq.b	#1, (W+$11).w
	bra.s	CODE_C04100
CODE_C040F3_nc:
	move.b	d0, (W+$10).w
CODE_C04100:
	subq.b	#1, (W+$19).w
	bne	CODE_C0409B
	rts					; PLB : RTS

; -- CODE_C04106: write one OAM entry through the WRAM port ---------------
; Also called (jsr) from CODE_C03F36 / CODE_C03FA4.
CODE_C04106:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	moveq	#0, d3				; WRAM port address = $0700 + 4*$DC
	move.b	(W+$DC).w, d3
	lsl.w	#2, d3
	lea	(W+$0700).w, a1
	adda.w	d3, a1
	if FUSE
	tst.b	(GEN_FBUILD).l			; Genesis fused build: the entry goes to
	beq.s	CODE_C04106_oam			; GEN_SPRLIST, the OAM bytes to scratch
	lea	(GEN_FSCR).l, a1
	bra.s	CODE_C04106_go
CODE_C04106_oam:
	clr.b	(GEN_OAMCLEAN).l
CODE_C04106_go:
	endif
	move.b	(W+$04).w, d0
	move.b	d0, (a1)+			; STA.l $2180
	move.b	(W+$06).w, d0
	move.b	d0, (a1)+			; STA.l $2180
	moveq	#2, d2				; LDY #$02
	bsr	CODE_C04018_ptr
	move.b	2(a0), d0			; LDA ($10),y
	add.b	(W+$18).w, d0			; CLC : ADC $18
	move.b	d0, (a1)+			; STA.l $2180
	addq.w	#1, d2				; INY
	move.b	3(a0), d0			; LDA ($10),y
	andi.b	#$C0, d0
	move.b	(W+$16).w, d3
	eor.b	d3, d0				; EOR $16
	or.b	(W+$17).w, d0			; ORA $17
	if FUSE
	tst.b	(GEN_FBUILD).l
	beq.s	CODE_C04106_nf
	jsr	GenFuse04106
CODE_C04106_nf:
	endif
	move.b	d0, (a1)+			; STA.l $2180
	move.b	(W+$05).w, d3			; LSR $05
	lsr.b	#1, d3
	move.b	d3, (W+$05).w			; (move keeps X = carry)
	move.b	(W+$15).w, d3			; ROR $15
	roxr.b	#1, d3
	move.b	d3, (W+$15).w
	move.b	(W+$1A).w, d3			; LSR $1A
	lsr.b	#1, d3
	move.b	d3, (W+$1A).w
	move.b	(W+$15).w, d3			; ROR $15
	roxr.b	#1, d3
	move.b	d3, (W+$15).w
	addq.b	#1, (W+$DC).w			; INC $DC
	bmi.s	CODE_C0414B
	move.b	(W+$DC).w, d0
	andi.b	#$03, d0
	bne.s	CODE_C0414A
	move.b	(W+$DC).w, d0
	lsr.b	#2, d0				; LSR : LSR
	subq.b	#1, d0				; DEC
	move.b	d0, d1				; TAX (X8)
	move.b	(W+$15).w, d0
	lea	(W+$0900).w, a0
	move.b	d0, (a0,d1.w)			; STA.l $000900,x
CODE_C0414A:
	rts

; OAM full: store the last high-table byte and return from the piece-list
; routine (PLA : PLA drops our return address; A = its high byte, $40).
CODE_C0414B:
	move.b	(W+$15).w, d0
	move.b	d0, (W+$091F).w
	addq.l	#4, sp				; PLA : PLA
	move.b	#$40, d0			; A = high byte of the SNES return address
	rts					; PLB : RTS

; -- CODE_C04155: HUD meter 1 (state $0BCE) -------------------------------
CODE_C04155:
	moveq	#0, d1
	move.b	(W+$0BCE).w, d1			; LDX $0BCE
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C0415B_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C0415B,x)

DATA_C0415B_68k:
	dc.l	CODE_C042A2
	dc.l	CODE_C0416C
	dc.l	CODE_C04163
	dc.l	CODE_C0416B

CODE_C04163:
	move.b	(W+$0C2E).w, d0
	cmp.b	(W+$0BD1).w, d0
	bne.s	CODE_C0419B
CODE_C0416B:
	rts

CODE_C0416C:
	move.b	#$04, d0
	move.b	d0, (W+$0BCE).w
	move.b	#$48, d0
	move.b	d0, (W+$0701).w
	move.b	#$00, d0
	move.b	d0, (W+$0705).w
	move.b	#$80, d0
	move.b	d0, (W+$0702).w
	move.b	#$86, d0
	move.b	d0, (W+$0706).w
	moveq	#$1C, d1			; LDX #$1C
	moveq	#$08, d2			; LDY #$08
	lea	(W+$0700).w, a0
CODE_C04189:
	move.b	#$08, d0
	move.b	d0, (a0,d1.w)			; STA $0700,x
	move.b	#$36, d0
	move.b	d0, 3(a0,d1.w)			; STA $0703,x
	move.b	d1, d0				; TXA : SEC : SBC #$04 : TAX
	subq.b	#4, d0
	move.b	d0, d1
	subq.b	#1, d2				; DEY
	bne.s	CODE_C04189
CODE_C0419B:
	move.b	(W+$0C2E).w, d0
	move.b	d0, (W+$00).w
	move.b	d0, (W+$0BD1).w
	clr.b	(W+$01).w
	move.b	#$08, d0
	move.b	d0, (W+$02).w
	move.b	#$AA, d0
	move.b	d0, (W+$0900).w
	move.b	d0, (W+$0901).w
	bsr	CODE_C042CA
	rts

; -- CODE_C041B5: HUD meter 2 (state $0BCF) -------------------------------
CODE_C041B5:
	moveq	#0, d1
	move.b	(W+$0BCF).w, d1			; LDX $0BCF
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C041BB_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C041BB,x)

DATA_C041BB_68k:
	dc.l	CODE_C042AB
	dc.l	CODE_C041D3
	dc.l	CODE_C041C3
	dc.l	CODE_C041D2

CODE_C041C3:
	move.b	(W+$0BC7).w, d0
	add.b	d0, d0				; ASL
	move.b	d0, d1				; TAX
	lea	(W+$0B83).w, a0
	move.b	(a0,d1.w), d0			; LDA $0B83,x
	andi.b	#$1F, d0
	cmp.b	(W+$0BD2).w, d0
	bne.s	CODE_C0420B
CODE_C041D2:
	rts

; (not in any unit input: never run in the reference playthrough)
CODE_C041D3:
	move.b	#$04, d0
	move.b	d0, (W+$0BCF).w
	move.b	#$48, d0
	move.b	d0, (W+$0721).w
	move.b	#$00, d0
	move.b	d0, (W+$0725).w
	move.b	#$8A, d0
	move.b	d0, (W+$0722).w
	move.b	#$86, d0
	move.b	d0, (W+$0726).w
	moveq	#$3C, d1			; LDX #$3C
	moveq	#$08, d2			; LDY #$08
	lea	(W+$0700).w, a0
CODE_C041F0:
	move.b	#$18, d0
	move.b	d0, (a0,d1.w)			; STA $0700,x
	move.b	(W+$0BD6).w, d0
	move.b	d0, 3(a0,d1.w)			; STA $0703,x
	move.b	d1, d0				; TXA : SEC : SBC #$04 : TAX
	subq.b	#4, d0
	move.b	d0, d1
	subq.b	#1, d2				; DEY
	bne.s	CODE_C041F0
	move.b	#$36, d0
	move.b	d0, (W+$0723).w
	move.b	d0, (W+$0727).w
CODE_C0420B:
	move.b	(W+$0BC7).w, d0
	add.b	d0, d0				; ASL
	move.b	d0, d1				; TAX
	lea	(W+$0B83).w, a0
	move.b	(a0,d1.w), d0			; LDA $0B83,x
	andi.b	#$1F, d0
	move.b	d0, (W+$00).w
	move.b	d0, (W+$0BD2).w
	move.b	#$08, d0
	move.b	d0, (W+$01).w
	move.b	#$18, d0
	move.b	d0, (W+$02).w
	move.b	#$AA, d0
	move.b	d0, (W+$0902).w
	move.b	d0, (W+$0903).w
	bsr	CODE_C042CA
	rts

; -- CODE_C0422E: HUD meter 3 (state $0BD0, value from object $0BD4) ------
CODE_C0422E:
	moveq	#0, d1
	move.b	(W+$0BD0).w, d1			; LDX $0BD0
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C04234_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_C04234,x)

DATA_C04234_68k:
	dc.l	CODE_C042B4
	dc.l	CODE_C0424E
	dc.l	CODE_C0423C
	dc.l	CODE_C0424D

CODE_C0423C:
	LDW	(W+$0BD4).w, d1			; REP #$10 : LDX $0BD4
	lea	(W).w, a0
	move.b	$2E(a0,d1.w), d0		; LDA $002E,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	andi.b	#$1F, d0
	cmp.b	(W+$0BD3).w, d0
	bne.s	CODE_C0427D
CODE_C0424D:
	rts

; (not in any unit input: never run in the reference playthrough)
CODE_C0424E:
	move.b	#$04, d0
	move.b	d0, (W+$0BD0).w
	move.b	#$48, d0
	move.b	d0, (W+$0741).w
	move.b	#$00, d0
	move.b	d0, (W+$0745).w
	move.b	#$8E, d0
	move.b	d0, (W+$0742).w
	move.b	#$86, d0
	move.b	d0, (W+$0746).w
	moveq	#$5C, d1			; LDX #$5C
	moveq	#$08, d2			; LDY #$08
	lea	(W+$0700).w, a0
CODE_C0426B:
	move.b	#$E8, d0
	move.b	d0, (a0,d1.w)			; STA $0700,x
	move.b	#$36, d0
	move.b	d0, 3(a0,d1.w)			; STA $0703,x
	move.b	d1, d0				; TXA : SEC : SBC #$04 : TAX
	subq.b	#4, d0
	move.b	d0, d1
	subq.b	#1, d2				; DEY
	bne.s	CODE_C0426B
CODE_C0427D:
	LDW	(W+$0BD4).w, d1			; REP #$10 : LDX $0BD4
	lea	(W).w, a0
	move.b	$2E(a0,d1.w), d0		; LDA $002E,x
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	andi.b	#$1F, d0
	move.b	d0, (W+$00).w
	move.b	d0, (W+$0BD3).w
	move.b	#$10, d0
	move.b	d0, (W+$01).w
	move.b	#$E8, d0
	move.b	d0, (W+$02).w
	move.b	#$AA, d0
	move.b	d0, (W+$0904).w
	move.b	d0, (W+$0905).w
	bsr	CODE_C042CA
	rts

; -- CODE_C042A2 / AB / B4: hide meter (8 OAM entries, Y = $E0) -----------
CODE_C042A2:
	move.b	#$06, d0
	move.b	d0, (W+$0BCE).w
	moveq	#$1C, d1
	bra.s	CODE_C042BB

CODE_C042AB:
	move.b	#$06, d0
	move.b	d0, (W+$0BCF).w
	moveq	#$3C, d1
	bra.s	CODE_C042BB

CODE_C042B4:
	move.b	#$06, d0
	move.b	d0, (W+$0BD0).w
	moveq	#$5C, d1
CODE_C042BB:
	moveq	#$08, d2			; LDY #$08
	move.b	#$E0, d0
	lea	(W+$0700).w, a0
CODE_C042BF:
	move.b	d0, 1(a0,d1.w)			; STA $0701,x
	subq.b	#4, d1				; DEX x4
	subq.b	#1, d2				; DEY
	bne.s	CODE_C042BF
	rts

; -- CODE_C042CA: draw meter ($00 = value, $01 = first slot, $02 = X) -----
CODE_C042CA:
	move.b	(W+$01).w, d0
	addq.b	#2, d0				; INC : INC
	lsl.b	#2, d0				; ASL : ASL
	move.b	d0, d1				; TAX
	moveq	#$02, d2			; LDY #$02
	move.b	(W+$00).w, d0
	cmpi.b	#$1C, d0
	bhs.s	CODE_C042CA_full
	jmp	CODE_C04312			; BCC CODE_C04312
CODE_C042CA_full:
	lea	(W+$0700).w, a0
	move.b	(W+$02).w, d0
	move.b	d0, $00(a0,d1.w)
	move.b	d0, $04(a0,d1.w)
	move.b	d0, $08(a0,d1.w)
	move.b	d0, $0C(a0,d1.w)
	move.b	#$38, d0
	move.b	d0, $01(a0,d1.w)
	move.b	#$28, d0
	move.b	d0, $05(a0,d1.w)
	move.b	#$18, d0
	move.b	d0, $09(a0,d1.w)
	move.b	#$10, d0
	move.b	d0, $0D(a0,d1.w)
	move.b	#$82, d0
	move.b	d0, $02(a0,d1.w)
	move.b	d0, $06(a0,d1.w)
	move.b	d0, $0A(a0,d1.w)
	move.b	d0, $0E(a0,d1.w)
	move.b	#$E0, d0
	move.b	d0, $11(a0,d1.w)
	move.b	d0, $15(a0,d1.w)
	rts
