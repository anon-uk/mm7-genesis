; ---------------------------------------------------------------------------
; unit170: Password validation tail, animated tile object, object search
; helpers, input edge helper, and solid-object collision pushout
; (CODE_C06B33..CODE_C10C2B). DB = $80 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C06B33: Password decoded-state sanity checks ----------------------
; D = $1DC0, DB = $80, A8 X8 -> A16 X16 -> A8 X8.
CODE_C06B33:
	; REP #$30
	move.w	#$0078, d2
	move.w	#$0088, d0
	jsr	CODE_C06BD8
	STW	d0, (W+$0004).w
	move.w	#$0088, d2
	move.w	#$0098, d0
	jsr	CODE_C06BD8
	STW	d0, (W+$0006).w
	move.w	#$0098, d2
	move.w	#$009C, d0
	jsr	CODE_C06BD8
	STW	d0, (W+$0008).w
	LDW	(W+$0BA6).w, d0
	cmpi.w	#$03E8, d0
	bhs	CODE_C06BD3
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$0B79).w, d0
	beq	CODE_C06B75
	move.b	(W+$0004).w, d0
	or.b	(W+$0006).w, d0
	or.b	(W+$0008).w, d0
	bne	CODE_C06BD3
	bra	CODE_C06BC5

CODE_C06B75:
	move.b	(W+$0B7B).w, d0
	bne	CODE_C06B89
	move.b	(W+$0B7C).w, d0
	bne	CODE_C06BD3
	move.b	(W+$0006).w, d0
	or.b	(W+$0008).w, d0
	bne	CODE_C06BD3
	bra	CODE_C06BC5

CODE_C06B89:
	move.b	(W+$0B7C).w, d0
	bne	CODE_C06B9C
	move.b	(W+$0B7A).w, d0
	beq	CODE_C06BD3
	move.b	(W+$0004).w, d0
	cmpi.b	#$04, d0
	blo	CODE_C06BD3
	bra	CODE_C06BC5

CODE_C06B9C:
	move.b	(W+$0004).w, d0
	cmpi.b	#$04, d0
	blo	CODE_C06BD3
	move.b	(W+$0006).w, d0
	cmpi.b	#$04, d0
	blo	CODE_C06BD3
	move.b	(W+$0BA0).w, d0
	cmpi.b	#$05, d0
	bhs	CODE_C06BD3
	move.b	(W+$0BA1).w, d0
	cmpi.b	#$05, d0
	bhs	CODE_C06BD3
	move.b	(W+$0BA3).w, d0
	bmi	CODE_C06BBF
	bne	CODE_C06BD3
CODE_C06BBF:
	andi.b	#$7F, d0
	cmpi.b	#$05, d0
	bhs	CODE_C06BD3
CODE_C06BC5:
	move.b	$4D(a5), d0
	beq	CODE_C06BCE
	move.b	#$04, d0
	move.b	d0, (W+$0B7C).w
CODE_C06BCE:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$00, d0			; Z=1 (valid)
	rts

CODE_C06BD3:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$01, d0			; Z=0 (invalid)
	rts

; -- CODE_C06BFA: Copy 16 bytes $1DF2..$1E01 -> $1E42..$1E51 ----------------
CODE_C06BFA:
	moveq	#$0F, d1
	lea	(W+$1DF2).w, a0
	lea	(W+$1E42).w, a1
CODE_C06BFC:
	move.b	(a0,d1.w), d0
	move.b	d0, (a1,d1.w)
	subq.b	#1, d1
	bpl	CODE_C06BFC
	andi.w	#$00FF, d1
	rts

; -- CODE_C07643: Animated palette/VRAM-cycle object ------------------------
; D = $1E60 (a5), DB = $80, A8 X8.
CODE_C07643:
	move.b	$01(a5), d0
	bne	CODE_C07686
	bsr	CODE_C1000F			; JSL CODE_C1000F
	tst.b	d1				; CPX #$00
	beq	CODE_C07653
	jmp	CODE_C108DE			; JML CODE_C108DE

CODE_C07653:
	addq.b	#1, $01(a5)			; INC $01
	; REP #$30
	moveq	#0, d0
	move.b	$0B(a5), d0			; LDA $0B : AND #$00FF
	add.w	d0, d0				; ASL
	move.w	d0, d1				; TAX
	lea	(DATA_80DAB9).l, a0
	LDWB	(a0,d1.w), 1(a0,d1.w), d0	; LDA DATA_80DAB9,x
	move.w	d0, d1				; TAX
	addi.w	#$DABF, d0			; CLC : ADC #DATA_80DABF
	STWB	d0, $0E(a5), $0F(a5)		; STA $0E
	LDWB	2(a0,d1.w), 3(a0,d1.w), d0	; LDA DATA_80DAB9+$02,x
	STWB	d0, $06(a5), $07(a5)		; STA $06
	LDWB	4(a0,d1.w), 5(a0,d1.w), d0	; LDA DATA_80DAB9+$04,x
	STWB	d0, $04(a5), $05(a5)		; STA $04
	; SEP #$20
	move.b	(a0,d1.w), d0			; LDA DATA_80DAB9,x
	move.b	d0, $09(a5)
	move.b	1(a0,d1.w), d0			; LDA DATA_80DAB9+$01,x
	move.b	d0, $08(a5)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	move.b	#$01, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C07686:
	subq.b	#1, $02(a5)			; DEC $02
	bne	CODE_C076AD
	move.b	(W+$00D0).w, d0
	cmpi.b	#$04, d0
	blo	CODE_C07695
	addq.b	#1, $02(a5)			; INC $02
	bra	CODE_C076AD

CODE_C07695:
	moveq	#0, d2
	move.b	$03(a5), d2			; LDY $03
	moveq	#0, d3
	LDWB	$0E(a5), $0F(a5), d3		; ($0E) in bank $80
	lea	(SNESROM).l, a0
	adda.l	d3, a0
	move.b	(a0,d2.w), d0			; LDA ($0E),y
	lsl.b	#1, d0				; ASL
	moveq	#0, d2
	move.b	d0, d2				; TAY
	jsr	CODE_C03A3E
	move.b	$08(a5), d0
	move.b	d0, $02(a5)
	move.b	$03(a5), d0
	addq.b	#1, d0
	cmp.b	$09(a5), d0
	blo	CODE_C076AB
	move.b	#$00, d0
CODE_C076AB:
	move.b	d0, $03(a5)
CODE_C076AD:
	; REP #$20
	LDWB	(W+$1DC5).w, (W+$1DC6).w, d0	; LDA $1DC5 (odd)
	LDWB	$04(a5), $05(a5), d3
	cmp.w	d3, d0				; CMP $04 : BPL
	bpl	CODE_C076BB
	LDWB	$06(a5), $07(a5), d3
	cmp.w	d3, d0				; CMP $06 : BMI
	bmi	CODE_C076BB
	rts					; RTL

CODE_C076BB:
	jmp	CODE_C108DE			; JML CODE_C108DE

; -- CODE_C1000F: Find duplicate object IDs in $1E60..$1F50 (step $10) ------
; D = $1E60 (a5), DB = $80, A8 X8 -> A16 X16 -> A8 X8.
CODE_C1000F:
	; PHP : REP #$30
	move.l	a5, d0				; TDC
	subi.w	#$8000, d0
	STW	d0, (W+$0000).w			; STA $0000
	moveq	#0, d0
	move.b	$0A(a5), d0			; LDA $0A : AND #$00FF
	STW	d0, (W+$0002).w			; STA $0002
CODE_C1001E:
	moveq	#0, d1				; LDX #$0000
	move.w	#$1E60, d2			; LDY #$1E60
	lea	(W).w, a0
	lea	(SRAM7F+$8000).l, a1
CODE_C10024:
	; SEP #$20
	move.b	(a0,d2.w), d0			; LDA $0000,y
	beq	CODE_C10041
	move.b	$0A(a0,d2.w), d0		; LDA $000A,y
	cmp.b	(W+$0002).w, d0			; CMP $0002
	bne	CODE_C10041
	LDW	(W+$0000).w, d3
	cmp.w	d3, d2				; CPY $0000
	beq	CODE_C10041
	; REP #$20
	move.w	d2, d0				; TYA
	STWB	d0, (a1,d1.w), 1(a1,d1.w)	; STA $7F8000,x
	addq.w	#2, d1				; INX : INX
CODE_C10041:
	; REP #$20
	move.w	d2, d0				; TYA
	addi.w	#$0010, d0			; CLC : ADC #$0010
	move.w	d0, d2				; TAY
	cmpi.w	#$1F60, d0
	blo	CODE_C10024
	andi.w	#$00FF, d1			; PLP (restores A8 X8)
	andi.w	#$00FF, d2
	rts					; RTL

; -- CODE_C1005F: Find duplicate object IDs in $19C0..$1D80 (step $40) ------
; D = $1A00 (a5), DB = $80, A16 X16.
CODE_C1005F:
	; PHP : REP #$30
	move.l	a5, d0				; TDC
	subi.w	#$8000, d0
	STW	d0, (W+$0000).w			; STA $0000
	moveq	#0, d0
	move.b	$0A(a5), d0			; LDA $0A : AND #$00FF
	STW	d0, (W+$0002).w			; STA $0002
CODE_C1006E:
	moveq	#0, d1				; LDX #$0000
	move.w	#$19C0, d2			; LDY #$19C0
	lea	(W).w, a0
	lea	(SRAM7F+$8000).l, a1
CODE_C10074:
	; SEP #$20
	move.b	(a0,d2.w), d0			; LDA $0000,y
	beq	CODE_C10091
	move.b	$0A(a0,d2.w), d0		; LDA $000A,y
	cmp.b	(W+$0002).w, d0			; CMP $0002
	bne	CODE_C10091
	LDW	(W+$0000).w, d3
	cmp.w	d3, d2				; CPY $0000
	beq	CODE_C10091
	; REP #$20
	move.w	d2, d0				; TYA
	STWB	d0, (a1,d1.w), 1(a1,d1.w)	; STA $7F8000,x
	addq.w	#2, d1				; INX : INX
CODE_C10091:
	; REP #$20
	move.w	d2, d0				; TYA
	addi.w	#$0040, d0			; CLC : ADC #$0040
	move.w	d0, d2				; TAY
	cmpi.w	#$1DC0, d0
	blo	CODE_C10074
	; PLP (caller is A16 X16)
	rts					; RTL

; -- CODE_C105DC: Adjust object Y ($08,x) by ($11 - $0E) --------------------
; D = $0000, DB = $80, A8 X16 -> A16 X16 -> A8 X16.
CODE_C105DC:
	LDW	(W+$2C).w, d1			; REP #$20 : LDX $2C
	move.w	#$0011, d0
	LDW	(W+$0E).w, d3
	sub.w	d3, d0				; SEC : SBC $0E
	lea	(W+$08).w, a0
	adda.w	d1, a0
	LDWB	(a0), 1(a0), d3
	add.w	d3, d0				; CLC : ADC $08,x
	STWB	d0, (a0), 1(a0)			; STA $08,x
	; SEP #$20
	move.b	#$01, d0
	rts

; -- CODE_C1075E: Check mash/direction input activity -----------------------
; D = $0C00, DB = $80, A8 X8.
CODE_C1075E:
	move.b	(W+$0C41).w, d0
	move.b	(W+$0C43).w, d3
	eor.b	d3, d0
	beq	CODE_C1077D
	andi.b	#$0F, d0
	beq	CODE_C10776
	move.b	(W+$0C41).w, d0
	andi.b	#$0F, d0
	bne	CODE_C10776
	move.b	#$02, d0
	rts					; RTL

CODE_C10776:
	move.b	(W+$0C45).w, d0
	beq	CODE_C1077D
	move.b	#$01, d0
CODE_C1077D:
	rts					; RTL

; -- CODE_C10A4A: Solid object vs Mega Man ($0C00) collision ----------------
; D = ????, DB = $80, A8 X8/16 -> A16 X16 -> PLP + SEC/CLC + RTL.
CODE_C10A4A:
	; PHP : REP #$30
	move.w	#$0C00, d1			; LDX #$0C00
	jsr	CODE_C10C76
CODE_C10A53:
	jsr	CODE_C10AC2			; JSL CODE_C10AC2 (carry return)
	bcs	CODE_C10A6D
	bsr	CODE_C10BD2			; JSL CODE_C10BD2
	lea	(W).w, a0
	LDWB	$26(a0,d1.w), $27(a0,d1.w), d0	; LDA $0026,x
	andi.w	#$000F, d0
	beq	CODE_C10A6D
	ori.b	#$80, $26(a5)			; LDA #$0080 : TSB $26
	; PLP : SEC : RTL
	ori	#$11, ccr
	rts

CODE_C10A6D:
	btst	#7, $26(a5)			; BIT $25 (16-bit LE) : BPL
	beq	CODE_C10A7B
	ori.b	#$04, $26(a5)			; LDA #$0004 : TSB $26
	andi.b	#$7F, $26(a5)			; LDA #$0080 : TRB $26
CODE_C10A7B:
	; PLP : CLC : RTL
	andi	#$EE, ccr
	rts

; -- CODE_C10BD2: Solid-object axis pushout (X axis) ------------------------
; D = ????, DB = $80, A16 X16.
CODE_C10BD2:
	clr.w	(W+$0016).w			; STZ $0016
	LDW	(W+$0010).w, d0
	LDW	(W+$0012).w, d3
	or.w	d3, d0
	bne	CODE_C10BD2_nz
	jmp	CODE_C10BC4
CODE_C10BD2_nz:
	LDWB	$26(a5), $27(a5), d0		; LDA $26
	andi.w	#$007F, d0
	bne	CODE_C10C01
CODE_C10BE4:
	LDW	(W+$0010).w, d0
	LDW	(W+$0012).w, d3
	cmp.w	d3, d0				; CMP $0012 : BCS CODE_C10C2D
	blo	CODE_C10BE4_lt
	jmp	CODE_C10C2D
CODE_C10BE4_lt:
	lea	(W).w, a0
	LDWB	$26(a0,d1.w), $27(a0,d1.w), d0	; LDA $0026,x
	andi.w	#$000C, d0
	beq	CODE_C10BE4_nc
	jmp	CODE_C10C72
CODE_C10BE4_nc:
	LDW	(W+$0010).w, d0
	bne	CODE_C10BE4_nz10
	jmp	CODE_C10C72
CODE_C10BE4_nz10:
	LDW	(W+$0014).w, d0
	LDW	(W+$0012).w, d3
	cmp.w	d3, d0				; CMP $0012 : BCS CODE_C10C2D
	blo	CODE_C10C01
	jmp	CODE_C10C2D
CODE_C10C01:
	move.w	#$0008, d0
	LDW	(W+$0010).w, d3
	cmp.w	d3, d0				; CMP $0010 : BCS
	bhs	CODE_C10C0C
	STW	d0, (W+$0010).w			; STA $0010
CODE_C10C0C:
	moveq	#4, d2				; LDY #$0004
	LDW	(W+$001E).w, d0
	LDW	(W+$001C).w, d3
	cmp.w	d3, d0				; CMP $001C (preserve carry before LDA $0010)
	bhs	CODE_C10C0C_ge
	moveq	#8, d2				; LDY #$0008
	LDW	(W+$0010).w, d0
	neg.w	d0				; EOR #$FFFF : INC
	bra	CODE_C10C21
CODE_C10C0C_ge:
	LDW	(W+$0010).w, d0
CODE_C10C21:
	lea	(W).w, a0
	adda.w	d1, a0
	LDWB	5(a0), 6(a0), d3		; CLC : ADC $0005,x
	add.w	d3, d0
	clr.b	4(a0)				; STZ $0004,x (16-bit LE)
	clr.b	5(a0)
	STWB	d0, 5(a0), 6(a0)		; STA $0005,x (16-bit LE)
	jmp	CODE_C10C68
