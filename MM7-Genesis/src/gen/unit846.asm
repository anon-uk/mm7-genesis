; ---------------------------------------------------------------------------
; unit846: Bank $D8 Weapon Get / Dr. Light's Lab cutscene bodies
;          CODE_D8E7C3..CODE_D8EB0D (dispatched from CODE_D8E7B1 in unit827).
; D = object slot (a5), DB = $80, A8 X8 unless noted.
; Where the SNES code does `JSL C108EF / PLA / PLA / RTS` (D8E86F, D8E93B,
; D8E98F, D8EA09) it drops one JSR level and returns to the caller of the
; dispatcher: `addq.l #4,sp` before the rts on the 68k.
; ---------------------------------------------------------------------------

CODE_D8E7C3:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8E7CD_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8E7CD,x)
	jsr	CODE_C03CC4
	rts

DATA_D8E7CD_68k:
	dc.l	CODE_D8E7D3
	dc.l	CODE_D8E809
	dc.l	CODE_D8E816

CODE_D8E7D3:
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	#$8B, d0
	move.b	d0, $12(a5)
	clr.b	$0F(a5)
	move.b	#$2F, d0
	move.b	d0, $14(a5)
	clr.b	$15(a5)
	move.b	#$01, d0
	jsr	CODE_C03C3C
	move.b	#$FC, d0
	moveq	#$70, d1			; LDX #$70
	jsr	CODE_C008F4
	move.w	#$00A0, d0			; REP #$20
	STW	d0, $08(a5)
	move.w	#$0130, d0
	STWB	d0, $05(a5), $06(a5)		; STA $05 (odd)
	move.w	#$F180, d0
	STW	d0, $18(a5)
	move.b	#$10, d0			; SEP #$20
	move.b	d0, $32(a5)
	rts

CODE_D8E809:
	jsr	CODE_C10257
	subq.b	#1, $32(a5)
	bne	CODE_D8E815
	move.b	#$04, d0
	move.b	d0, $02(a5)
CODE_D8E815:
	rts

CODE_D8E816:
	jsr	CODE_C03C17
	rts

; ---------------------------------------------------------------------------
CODE_D8E81B:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8E829_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8E829,x)
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

DATA_D8E829_68k:
	dc.l	CODE_D8E831
	dc.l	CODE_D8E86F
	dc.l	CODE_D8E89C
	dc.l	CODE_D8E904

CODE_D8E831:
	move.b	#$28, d0
	move.b	d0, $14(a5)
	move.b	#$02, d0
	move.b	d0, $0F(a5)
	clr.b	$12(a5)
	clr.b	$15(a5)
	move.b	(W+$0BEC).w, d0
	moveq	#$40, d1			; LDX #$40
	jsr	CODE_C008F4
	move.w	#$B89B, d0			; REP #$20 : LDA #DATA_81B89B : STA $2C
	STW	d0, $2C(a5)
	move.w	#$00B0, d0
	STWB	d0, $05(a5), $06(a5)		; STA $05 (odd)
	move.w	#$0090, d0
	STW	d0, $08(a5)
	move.b	#$04, d0			; SEP #$20
	move.b	d0, $02(a5)
	move.b	(W+$0BE8).w, d0
	bmi	CODE_D8E89C
	move.b	#$02, d0
	move.b	d0, $02(a5)
	move.b	d0, $03(a5)
	move.b	#$01, d0
	move.b	d0, (W+$0BE8).w
	bra	CODE_D8E88D

CODE_D8E86F:
	move.b	(W+$0BE8).w, d0
	addq.b	#1, d0				; INC A
	bne	CODE_D8E87C
	jsr	CODE_C108EF
	addq.l	#4, sp				; PLA : PLA
	rts
CODE_D8E87C:
	move.b	(W+$0BE8).w, d0
	bpl	CODE_D8E886
	move.b	#$06, d0
	move.b	d0, $02(a5)
	rts
CODE_D8E886:
	move.b	(W+$0BE8).w, d0
	cmp.b	$33(a5), d0			; CMP $33
	beq	CODE_D8E897
CODE_D8E88D:
	move.b	d0, $33(a5)
	moveq	#0, d1				; TAX
	move.b	d0, d1
	lea	DATA_80C5C9, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
CODE_D8E897:
	jsr	CODE_C03C17
	rts

CODE_D8E89C:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8E8A1_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_D8E8A1,x)

DATA_D8E8A1_68k:
	dc.l	CODE_D8E8A7
	dc.l	CODE_D8E8D2
	dc.l	CODE_D8E8ED

CODE_D8E8A7:
	move.b	#$22, d0
	jsr	CODE_C03C3C
	move.b	#$80, d0
	andi.b	#$7F, (W+$0BE8).w		; TRB.w $0BE8
	clr.w	$18(a5)				; REP #$20 : STZ $18
	move.w	#$F800, d0
	STW	d0, $1A(a5)
	move.w	#$FFE0, d0
	STW	d0, $08(a5)
	btst	#6, (W+$0BE8).w			; SEP #$20 : BIT.w $0BE8 : BVC
	beq	CODE_D8E8D1
	move.b	#$0E, d0
	jsr	CODE_C03205
	addq.b	#1, $03(a5)			; INC $03 : INC $03
	addq.b	#1, $03(a5)
CODE_D8E8D1:
	rts

CODE_D8E8D2:
	jsr	CODE_C10270
	LDW	$08(a5), d0			; REP #$20 : LDA $08
	bmi	CODE_D8E8EA			; N of the 16-bit load
	cmpi.w	#$009F, d0
	blo	CODE_D8E8EA			; BCC
	move.w	#$009F, d0
	STW	d0, $08(a5)
	addq.b	#2, $03(a5)			; INC.b $03 x2 with A16: 16-bit inc ($03/$04)
	bcc	CODE_D8E8EA
	addq.b	#1, $04(a5)
CODE_D8E8EA:
	rts

CODE_D8E8ED:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bpl	CODE_D8E903
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	move.b	#$01, d0
	move.b	d0, (W+$0BE8).w
	jmp	CODE_D8E88D
CODE_D8E903:
	rts

CODE_D8E904:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8E909_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)				; JMP (DATA_D8E909,x)

DATA_D8E909_68k:
	dc.l	CODE_D8E90F
	dc.l	CODE_D8E91F
	dc.l	CODE_D8E93B

CODE_D8E90F:
	addq.b	#1, $03(a5)			; INC $03 : INC $03
	addq.b	#1, $03(a5)
	move.b	#$80, d0
	andi.b	#$7F, (W+$0BE8).w		; TRB.w $0BE8
	move.b	#$24, d0
	jsr	CODE_C03C3C
	rts

CODE_D8E91F:
	jsr	CODE_C03C17
	move.b	$17(a5), d0
	bpl	CODE_D8E93A
	addq.b	#1, $03(a5)			; INC $03 : INC $03
	addq.b	#1, $03(a5)
	move.w	#$0800, d0			; REP #$20
	STW	d0, $1A(a5)
	move.b	#$3C, d0			; SEP #$20
	jsr	CODE_C03205
CODE_D8E93A:
	rts

CODE_D8E93B:
	jsr	CODE_C10270
	move.b	$09(a5), d0
	bpl	CODE_D8E949
	addq.l	#4, sp				; PLA : PLA
	jsr	CODE_C108EF
CODE_D8E949:
	rts

; ---------------------------------------------------------------------------
CODE_D8E94A:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8E958_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8E958,x)
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

DATA_D8E958_68k:
	dc.l	CODE_D8E95C
	dc.l	CODE_D8E98F

CODE_D8E95C:
	addq.b	#1, $02(a5)			; INC $02 : INC $02
	addq.b	#1, $02(a5)
	move.b	#$74, d0
	move.b	d0, $12(a5)
	move.b	#$6A, d0
	move.b	d0, $14(a5)
	move.b	#$20, d0
	move.b	d0, $15(a5)
	move.b	#$02, d0
	move.b	d0, $0F(a5)
	move.w	#$D181, d0			; REP #$20 : LDA #DATA_81D181 : STA $2C
	STW	d0, $2C(a5)
	move.w	#$0060, d0
	STWB	d0, $05(a5), $06(a5)		; STA $05 (odd)
	move.w	#$0097, d0
	STW	d0, $08(a5)
	move.b	#$A5, d0			; SEP #$20
	moveq	#$50, d1			; LDX #$50
	jsr	CODE_C008F4
	move.b	#$FF, d0
	move.b	d0, $33(a5)
CODE_D8E98F:
	move.b	(W+$0BE9).w, d0
	addq.b	#1, d0				; INC A
	bne	CODE_D8E99C
	jsr	CODE_C108EF
	addq.l	#4, sp				; PLA : PLA
	rts
CODE_D8E99C:
	btst	#6, (W+$0BE9).w			; BIT.w $0BE9 : BVC
	beq	CODE_D8E9AC
	andi.b	#$BF, (W+$0BE9).w		; TRB.w $0BE9 (A=$40)
	move.b	$14(a5), d0
	eori.b	#$40, d0
	move.b	d0, $14(a5)
CODE_D8E9AC:
	move.b	(W+$0BE9).w, d0
	andi.b	#$3F, d0
	cmp.b	$33(a5), d0
	beq	CODE_D8E9BF
	move.b	d0, $33(a5)
	moveq	#0, d1				; TAX
	move.b	d0, d1
	lea	DATA_80C5C2, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
CODE_D8E9BF:
	jsr	CODE_C03C17
	rts

; ---------------------------------------------------------------------------
CODE_D8E9C4:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_D8E9D2_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)				; JSR (DATA_D8E9D2,x)
	jsr	CODE_C03A99
	jsr	CODE_C03C9E
	rts

DATA_D8E9D2_68k:
	dc.l	CODE_D8E9D6
	dc.l	CODE_D8EA09

CODE_D8E9D6:
	addq.b	#1, $02(a5)			; INC $02 : INC $02
	addq.b	#1, $02(a5)
	move.b	#$73, d0
	move.b	d0, $12(a5)
	move.b	#$66, d0
	move.b	d0, $14(a5)
	move.b	#$20, d0
	move.b	d0, $15(a5)
	move.b	#$02, d0
	move.b	d0, $0F(a5)
	move.w	#$D0B2, d0			; REP #$20 : LDA #DATA_81D0B2 : STA $2C
	STW	d0, $2C(a5)
	move.w	#$0060, d0
	STWB	d0, $05(a5), $06(a5)		; STA $05 (odd)
	move.w	#$0097, d0
	STW	d0, $08(a5)
	move.b	#$FD, d0			; SEP #$20
	moveq	#$30, d1			; LDX #$30
	jsr	CODE_C008F4
	move.b	#$FF, d0
	move.b	d0, $33(a5)
CODE_D8EA09:
	move.b	(W+$0BEA).w, d0
	addq.b	#1, d0				; INC A
	bne	CODE_D8EA16
	jsr	CODE_C108EF
	addq.l	#4, sp				; PLA : PLA
	rts
CODE_D8EA16:
	btst	#6, (W+$0BEA).w			; BIT.w $0BEA : BVC
	beq	CODE_D8EA26
	andi.b	#$BF, (W+$0BEA).w		; TRB.w $0BEA (A=$40)
	move.b	$14(a5), d0
	eori.b	#$40, d0
	move.b	d0, $14(a5)
CODE_D8EA26:
	move.b	(W+$0BEA).w, d0
	andi.b	#$3F, d0
	cmp.b	$33(a5), d0
	beq	CODE_D8EA44
	move.b	d0, $33(a5)
	moveq	#0, d1				; TAX
	move.b	d0, d1
	lea	DATA_80C5CC, a0
	moveq	#0, d2
	move.b	(a0,d1.w), d2			; LDY.w DATA_80C5CC,x
	move.b	(W+$0B77).w, d0
	andi.b	#$01, d0
	beq	CODE_D8EA3F
	lea	DATA_80C5D1, a0
	move.b	(a0,d1.w), d2			; LDY.w DATA_80C5D1,x
CODE_D8EA3F:
	move.b	d2, d0				; TYA
	jsr	CODE_C03C3C
CODE_D8EA44:
	jsr	CODE_C03C17
	rts

; ---------------------------------------------------------------------------
CODE_D8EA49:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02 : BNE
	bne	CODE_D8EA75
	addq.b	#1, $02(a5)
	move.b	#$75, d0
	move.b	d0, $12(a5)
	move.b	#$64, d0
	move.b	d0, $14(a5)
	move.b	#$40, d0
	move.b	d0, $15(a5)
	move.b	#$02, d0
	move.b	d0, $0F(a5)
	move.w	#$0060, d0			; REP #$20
	STWB	d0, $05(a5), $06(a5)		; STA $05 (odd)
	move.w	#$008E, d0
	STW	d0, $08(a5)
	move.b	#$A6, d0			; SEP #$20
	moveq	#$20, d1			; LDX #$20
	jsr	CODE_C008F4
CODE_D8EA75:
	move.b	(W+$0BEB).w, d0
	addq.b	#1, d0				; INC A
	bne	CODE_D8EA80
	jsr	CODE_C108EF
	rts
CODE_D8EA80:
	btst	#6, (W+$0BEB).w			; BIT.w $0BEB : BVC
	beq	CODE_D8EA90
	andi.b	#$BF, (W+$0BEB).w		; TRB.w $0BEB (A=$40)
	move.b	$14(a5), d0
	eori.b	#$40, d0
	move.b	d0, $14(a5)
CODE_D8EA90:
	move.b	(W+$0BEB).w, d0
	andi.b	#$3F, d0
	cmp.b	$33(a5), d0
	beq	CODE_D8EAA3
	move.b	d0, $33(a5)
	moveq	#0, d1				; TAX
	move.b	d0, d1
	lea	DATA_80C5D6, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
CODE_D8EAA3:
	jsr	CODE_C03C17
	jsr	CODE_C03C9E
	rts

; ---------------------------------------------------------------------------
CODE_D8EAAC:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02 : BNE
	bne	CODE_D8EAE1
	addq.b	#1, $02(a5)
	move.b	#$9A, d0
	move.b	d0, $12(a5)
	move.b	#$02, d0
	move.b	d0, $0F(a5)
	move.b	#$2D, d0
	move.b	d0, $14(a5)
	clr.b	$15(a5)
	move.b	#$E5, d0
	moveq	#$60, d1			; LDX #$60
	jsr	CODE_C008F4
	move.w	#$0048, d0			; REP #$20
	STWB	d0, $05(a5), $06(a5)		; STA $05 (odd)
	move.w	#$003E, d0
	STW	d0, $08(a5)
	move.b	#$FF, d0			; SEP #$20
	move.b	d0, $33(a5)
	move.b	(W+$0BED).w, d0
	jsr	CODE_C03C3C
CODE_D8EAE1:
	move.b	(W+$0BED).w, d0
	beq	CODE_D8EB0D
	cmp.b	$33(a5), d0			; CMP $33
	beq	CODE_D8EB01
	move.b	d0, $33(a5)
	moveq	#0, d1				; TAX
	move.b	d0, d1
	lea	DATA_80C5D9, a0
	move.b	(a0,d1.w), d0
	jsr	CODE_C03C3C
	move.b	#$2D, d0
	moveq	#0, d1
	move.b	(W+$0BED).w, d1			; LDX.w $0BED
	cmpi.b	#$04, d1
	bne	CODE_D8EAFF
	move.b	#$2F, d0
CODE_D8EAFF:
	move.b	d0, $14(a5)
CODE_D8EB01:
	jsr	CODE_C03C17
	btst	#6, $17(a5)			; BIT $17 : BVS
	bne	CODE_D8EB0D
	jsr	CODE_C03C9E
CODE_D8EB0D:
	rts
