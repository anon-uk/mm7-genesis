; ---------------------------------------------------------------------------
; unit161: Stage Select boss-portrait clear/DMA, sprite-walker inner labels,
; Mega Man teleport-out and stage-clear victory states, screen-lock helper,
; and Bass1 main loop (CODE_C038B7..CODE_C32AE9).
; ---------------------------------------------------------------------------

; -- CODE_C038B7: clear $7FC000-$7FC7FF, mark defeated bosses, queue DMA ----
; D = $0000, DB = $80, A8 X8.
CODE_C038B7:
	move.w	#$07FE, d1			; REP #$30 : DB = $7F : LDX #$07FE
	lea	(SRAM7F+$C000).l, a0
CODE_C038C0:
	clr.w	(a0,d1.w)			; STZ $7FC000,x (16-bit, even)
	subq.w	#2, d1				; DEX : DEX : BPL
	bpl.s	CODE_C038C0
	andi.w	#$00FF, d2			; SEP #$30 (DB = $80)
	moveq	#$10, d1			; LDX #$10
CODE_C038CC:
	lea	(W+$0B83).w, a0
	move.b	(a0,d1.w), d0			; LDA $0B83,x
	bpl.s	CODE_C038D6
	move.w	d1, -(sp)			; PHX (word for X8 invariant)
	jsr	CODE_C03902
	move.w	(sp)+, d1			; PLX
CODE_C038D6:
	subq.b	#2, d1				; DEX : DEX : BNE
	bne.s	CODE_C038CC
	moveq	#0, d1
	move.b	(W+$00CB).w, d1			; LDX $00CB
	lea	(W+$0500).w, a0
	move.w	#$0800, d0			; REP #$20 : LDA #$0800
	move.b	d0, 1(a0,d1.w)			; STA $0501,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, 2(a0,d1.w)
	ror.w	#8, d0
	move.b	d0, 3(a0,d1.w)			; STA $0503,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, 4(a0,d1.w)
	ror.w	#8, d0
	move.w	#$C000, d0			; LDA #$7FC000 (low 16)
	move.b	d0, 5(a0,d1.w)			; STA $0505,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, 6(a0,d1.w)
	ror.w	#8, d0
	move.b	#$80, d0			; SEP #$20
	move.b	d0, (a0,d1.w)			; STA $0500,x
	move.b	#$7F, d0			; LDA #$7FC000>>16
	move.b	d0, 7(a0,d1.w)			; STA $0507,x
	move.b	d1, d0				; TXA : CLC : ADC #$08 : STA $00CB
	addq.b	#8, d0
	move.b	d0, (W+$00CB).w
	rts

; -- CODE_C03F63 / CODE_C03FD4: sprite walker inner labels (see unit112) ----
; D = $0000, DB = $12, A16 X16, C = 0 on entry.
CODE_C03F63:
	LDW	(W+$00).w, d3
	add.w	d3, d0				; ADC $00 (C = 0)
	STW	d0, (W+$04).w
	addi.w	#$0010, d0			; CLC : ADC #$0010
	cmpi.w	#$010F, d0			; CMP #$010F : BCS CODE_C03F91
	blo.s	CODE_C03F63_y
	jmp	CODE_C03F91
CODE_C03F63_y:
	moveq	#1, d2				; LDY #$0001
	moveq	#0, d0
	move.b	(W+$12).w, d0
	swap	d0
	move.b	(W+$11).w, d0
	lsl.w	#8, d0
	move.b	(W+$10).w, d0
	jsr	GenSnesPtr			; a0 = ($10) in bank $12
	moveq	#0, d0
	move.b	1(a0), d0			; LDA ($10),y : AND #$00FF
	btst	#7, d0				; BIT #$0080 : BEQ CODE_C03F80
	beq.s	CODE_C03F80
	ori.w	#$FF00, d0
CODE_C03F80:
	LDW	(W+$02).w, d3
	add.w	d3, d0				; CLC : ADC $02
	STW	d0, (W+$06).w
	addi.w	#$0010, d0			; CLC : ADC #$0010
	cmpi.w	#$00EF, d0			; CMP #$00EF : BCS CODE_C03F91
	blo.s	CODE_C03F80_draw
	jmp	CODE_C03F91
CODE_C03F80_draw:
	jsr	CODE_C04106
	jmp	CODE_C03F91

CODE_C03FD4:
	LDW	(W+$00).w, d3
	add.w	d3, d0				; ADC $00 (C = 0)
	LDWB	(W+$1B).w, (W+$1C).w, d3	; SEC : SBC $1B (odd, 16-bit LE)
	sub.w	d3, d0
	STW	d0, (W+$04).w
	addi.w	#$0010, d0			; CLC : ADC #$0010
	cmpi.w	#$010F, d0			; CMP #$010F : BCS CODE_C04005
	blo.s	CODE_C03FD4_y
	jmp	CODE_C04005
CODE_C03FD4_y:
	moveq	#1, d2				; LDY #$0001
	moveq	#0, d0
	move.b	(W+$12).w, d0
	swap	d0
	move.b	(W+$11).w, d0
	lsl.w	#8, d0
	move.b	(W+$10).w, d0
	jsr	GenSnesPtr			; a0 = ($10) in bank $12
	moveq	#0, d0
	move.b	1(a0), d0			; LDA ($10),y : AND #$00FF
	btst	#7, d0				; BIT #$0080 : BEQ CODE_C03FF4
	beq.s	CODE_C03FF4
	ori.w	#$FF00, d0
CODE_C03FF4:
	LDW	(W+$02).w, d3
	add.w	d3, d0				; CLC : ADC $02
	STW	d0, (W+$06).w
	addi.w	#$0010, d0			; CLC : ADC #$0010
	cmpi.w	#$00EF, d0			; CMP #$00EF : BCS CODE_C04005
	blo.s	CODE_C03FF4_draw
	jmp	CODE_C04005
CODE_C03FF4_draw:
	jsr	CODE_C04106
	jmp	CODE_C04005

; -- CODE_C1100E: Mega Man teleport-out / beam-up state ---------------------
; D = $0C00 (a5), DB = $80, A8 X8.
CODE_C1100E:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02 : JMP (DATA_C11013,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C11013_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C11013_68k:
	dc.l	CODE_C11019
	dc.l	CODE_C11033
	dc.l	CODE_C1104E

CODE_C11019:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	addq.b	#1, (W+$0BD8).w			; INC $0BD8
	move.b	d0, $0E(a5)
	move.b	#$9B, d0			; LDA #DATA_81B89B (SNES low)
	move.b	d0, $2C(a5)
	move.b	#$B8, d0			; LDA #DATA_81B89B>>8 (SNES high)
	move.b	d0, $2D(a5)
	clr.b	$12(a5)
	move.b	#$24, d0
	jsr	CODE_C03C3C
	rts

CODE_C11033:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bpl.s	CODE_C1104D
	move.b	#$04, d0
	move.b	d0, $02(a5)
	move.b	#$00, d0
	move.b	d0, $1A(a5)
	move.b	#$08, d0
	move.b	d0, $1B(a5)
	move.b	#$3C, d0
	jsr	CODE_C03205
CODE_C1104D:
	rts

CODE_C1104E:
	jsr	CODE_C10270
	LDW	$08(a5), d0			; REP #$21 : LDA $08 (even)
	addi.w	#$0018, d0			; ADC #$0018 (C = 0)
	bmi.s	CODE_C11063
	LDW	(W+$1DC8).w, d3
	cmp.w	d3, d0				; CMP $1DC8 : BCC
	blo.s	CODE_C11063
	rts					; SEP #$20 : RTS

CODE_C11063:
	clr.b	$0E(a5)				; SEP #$20 : STZ $0E
	move.b	#$FF, d0
	move.b	d0, (W+$0BDB).w
	rts

; -- CODE_C1200D: Mega Man stage-clear / victory state ----------------------
; D = $0C00 (a5), DB = $80, A8 X8.
CODE_C1200D:
	moveq	#0, d1
	move.b	$55(a5), d1			; LDX $55 : JMP (DATA_C12012,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C12012_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C12012_68k:
	dc.l	CODE_C1201E
	dc.l	CODE_C12030
	dc.l	CODE_C1203E
	dc.l	CODE_C12072
	dc.l	CODE_C120D3
	dc.l	CODE_C120C5

CODE_C1201E:
	move.b	#$02, d0
	move.b	d0, $55(a5)
	clr.b	$6A(a5)
	jsr	CODE_C12146
	jsr	CODE_C12D16
	jsr	CODE_C12166
	jsr	CODE_C1216F
CODE_C12030:
	move.b	$02(a5), d0
	bne.s	CODE_C1203D			; CMP #$00 : BNE
	move.b	#$04, d0
	move.b	d0, $55(a5)
	jmp	CODE_C12188

CODE_C1203D:
	rts

CODE_C1203E:
	jsr	CODE_C12188
	bne.s	CODE_C12059
	move.b	$02(a5), d0
	bne.s	CODE_C12059			; CMP #$00 : BNE
	move.b	$53(a5), d0
	btst	#3, d0				; BIT #$08 : BNE
	bne.s	CODE_C1205A
	move.b	#$08, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
	addq.l	#4, sp				; PLA : PLA (drop caller return addr)
CODE_C12059:
	rts

CODE_C1205A:
	move.b	#$06, d0
	move.b	d0, $55(a5)
	move.b	#$82, d0
	jsr	CODE_C050B9
	moveq	#$70, d1
	jsr	CODE_C050DE
	move.b	#$B1, d0
	moveq	#$40, d1
	jsr	CODE_C008F4
CODE_C12072:
	move.b	#$80, d0
	move.b	d0, $52(a5)
	move.w	#$0780, d0			; REP #$20 : LDA #$0780
	STWB	d0, $5B(a5), $5C(a5)		; STA $5B (odd)
	LDW	$1A(a5), d0			; LDA $1A (even)
	bpl.s	CODE_C120C2
	LDW	(W+$1DC8).w, d0
	addi.w	#$0070, d0			; CLC : ADC #$0070
	LDW	$08(a5), d3
	sub.w	d3, d0				; SEC : SBC $08
	cmpi.w	#$0010, d0			; CMP #$0010 : BCS
	bhs.s	CODE_C120C2
	jsr	CODE_C04BA3			; SEP #$20
	jsr	CODE_C12226
	move.b	#$08, d0
	move.b	d0, $55(a5)
	move.b	#$3D, d0
	jsr	CODE_C03205
	clr.b	$70(a5)
CODE_C120A5:
	jsr	CODE_C10893			; returns X16 in d1, Z=1 if slot found
	bne.s	CODE_C120C2
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)			; STA $0000,x
	move.b	#$42, d0
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	move.b	$70(a5), d0
	move.b	d0, $0B(a0,d1.w)		; STA $000B,x
	addq.b	#1, $70(a5)			; INC $70
	move.b	$70(a5), d0
	cmpi.b	#$08, d0			; CMP #$08 : BCC
	blo.s	CODE_C120A5
CODE_C120C2:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C2011B / CODE_C20120: bank C2 -> C3 boss trampolines --------------
CODE_C2011B:
	jsr	CODE_C32A88
	rts

CODE_C20120:
	jsr	CODE_C3307E
	rts

; -- CODE_C30E4E: boss screen-lock / scroll target helper -------------------
; D = $1A00, DB = $80, A8 X8.
CODE_C30E4E:
	andi.w	#$00FF, d1			; PHP : SEP #$30
	andi.w	#$00FF, d2
	move.b	d0, (W+$0C53).w
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; REP #$21 : LDA $1DC5 (odd)
	addi.w	#$0080, d0			; ADC #$0080 (C = 0)
	STW	d0, (W+$0C50).w			; STA $0C50 (even)
	addq.b	#1, (W+$0BC6).w			; SEP #$20 : INC $0BC6
	move.b	#$20, d0
	or.b	d0, (W+$0C67).w			; TSB $0C67
	move.b	#$04, d0
	move.b	d0, (W+$0C54).w
	clr.b	(W+$0C55).w
	rts					; PLP : RTL

; -- CODE_C32A88: Bass (intro stage) main update ----------------------------
; D = $19C0 (a5), DB = $80, A8 X8.
CODE_C32A88:
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01 : JSR (DATA_C32B98,x)
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C32B98_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	moveq	#0, d0				; REP #$30 : LDA $17 : AND #$0007
	move.b	$17(a5), d0
	andi.w	#$0007, d0
	add.w	d0, d0				; ASL
	move.w	d0, d1				; TAX
	lea	(DATA_80B2E2).l, a0
	move.b	1(a0,d1.w), d0			; LDA DATA_80B2E2,x (16-bit LE)
	lsl.w	#8, d0
	move.b	(a0,d1.w), d0
	STWB	d0, $23(a5), $24(a5)		; STA $23 ($19E3, odd)
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$38(a5), d0
	bpl.s	CODE_C32AB7
	andi.b	#$01, d0
	bne.s	CODE_C32AB7
	move.b	#$3E, d0
	jsr	CODE_C031DA
	move.b	#$01, d0
	or.b	d0, $38(a5)			; TSB $38
CODE_C32AB7:
	move.b	$17(a5), d0
	andi.b	#$20, d0
	beq.s	CODE_C32AB7_cont
	jmp	CODE_C32B23
CODE_C32AB7_cont:
	jsr	CODE_C3054F
	move.b	(W+$0BEE).w, d0
	bne.s	CODE_C32AD6
	move.b	(W+$0C4E).w, d0
	beq.s	CODE_C32AD6
	moveq	#1, d1				; LDX #$01
	moveq	#4, d2				; LDY #$04
	move.b	(W+$0C2E).w, d0
	cmpi.b	#$08, d0			; CMP #$08 : BCC
	blo.s	CODE_C32AE9
CODE_C32AD6:
	move.b	$2E(a5), d0
	move.b	d0, (W+$0BEC).w
	jsr	CODE_C30450			; returns Z, C (SNES carry), N
	bne.s	CODE_C32AD6_nz
	jmp	CODE_C32B23
CODE_C32AD6_nz:
	bcc.s	CODE_C32AD6_nc
	jmp	CODE_C32B23
CODE_C32AD6_nc:
	bmi.s	CODE_C32AD6_mi
	jmp	CODE_C32AFF
CODE_C32AD6_mi:
	moveq	#2, d1				; LDX #$02
	moveq	#0, d2				; LDY #$00
CODE_C32AE9:
	move.b	(W+$0BEE).w, d0
	beq.s	CODE_C32AE9_ok
	jmp	CODE_C32B23
CODE_C32AE9_ok:
	move.b	d2, $33(a5)
	move.b	#$0A, d0
	move.b	d0, $02(a5)
	move.b	d1, (W+$0BEE).w
	move.b	d1, (W+$0BC6).w
	move.b	d1, (W+$0BCA).w
	jmp	CODE_C32B23

DATA_C32B98_68k:
	dc.l	CODE_C32BC1
	dc.l	CODE_C32BBC
