; ---------------------------------------------------------------------------
; unit168: Sound/misc wrappers and intro/ending cutscene loop & states
; (CODE_C031B7..CODE_C051DF). DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C031B7: long wrapper for CODE_C031C7 preserving X, Y, P -----------
CODE_C031B7:
	move.w	d1, -(sp)			; PHX (X8 word push)
	move.w	d2, -(sp)			; PHY
	andi.w	#$00FF, d1			; PHP : SEP #$30
	andi.w	#$00FF, d2
	jsr	CODE_C031C7
	move.w	(sp)+, d2			; PLP : PLY
	move.w	(sp)+, d1			; PLX
	rts					; RTL

; -- CODE_C03A3A: long wrapper for CODE_C03A3E ------------------------------
CODE_C03A3A:
	jsr	CODE_C03A3E
	rts					; RTL

; -- CODE_C04F72: Cutscene main loop ----------------------------------------
; D = $1DC0, DB = $80, A8 X8.
CODE_C04F72:
	move.l	a5, -(sp)			; PHD
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	lea	(W+$1DC0).w, a5			; PEA $1DC0 : PLD
	clr.b	$01(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
	bsr	CODE_C04FEC
CODE_C04F82:
	clr.w	(W+$09CA).w			; REP #$20 : STZ $09CA
	clr.w	(W+$09CC).w			; STZ $09CC
	clr.w	(W+$09CE).w			; STZ $09CE
	move.b	$05(a5), $1F(a5)		; LDA $05 : STA $1F (16-bit LE)
	move.b	$06(a5), $20(a5)
	move.b	$08(a5), $21(a5)		; LDA $08 : STA $21 (16-bit LE)
	move.b	$09(a5), $22(a5)
	; SEP #$20
	jsr	CODE_C0671F
	jsr	CODE_C20000
	bsr	CODE_C04FEC
	jsr	CODE_C30740
	lea	(W+$1DC0).w, a5			; PEA $1DC0 : PLD
	bsr	CODE_C051C8
	; REP #$20
	LDWB	$05(a5), $06(a5), d0		; LDA $05 (odd)
	STW	d0, (W+$00AE).w			; STA $00AE
	STW	d0, (W+$00D8).w			; STA $00D8
	LDWB	$08(a5), $09(a5), d0		; LDA $08
	STW	d0, (W+$00B0).w			; STA $00B0
	STW	d0, (W+$00DA).w			; STA $00DA
	LDWB	$33(a5), $34(a5), d0		; LDA $33 (odd)
	LDW	(W+$00B0).w, d3
	add.w	d3, d0				; CLC : ADC $00B0
	STW	d0, (W+$00B0).w			; STA $00B0
	LDWB	$33(a5), $34(a5), d0		; LDA $33
	LDW	(W+$00B4).w, d3
	add.w	d3, d0				; CLC : ADC $00B4
CODE_C04FCD:
	STW	d0, (W+$00B4).w			; STA $00B4
	LDWB	$33(a5), $34(a5), d0		; LDA $33
	LDW	(W+$00DA).w, d3
	add.w	d3, d0				; CLC : ADC $00DA
	STW	d0, (W+$00DA).w			; STA $00DA
	; SEP #$20
	move.b	$32(a5), d0			; LDA $32
	bne	CODE_C04FE7
	jsr	CODE_C03D7B
	jsr	CODE_C00114
	bra	CODE_C04F82

CODE_C04FE7:
	jsr	CODE_C00170
	movea.l	(sp)+, a5			; PLD
	rts

; -- CODE_C04FEC: Cutscene state dispatch -----------------------------------
CODE_C04FEC:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	lea	(W+$1DC0).w, a5			; PEA $1DC0 : PLD
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C04FF7_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C04FF7_68k:
	dc.l	CODE_C04FFF
	dc.l	CODE_C05174
	dc.l	CODE_C050F4
	dc.l	CODE_C05199

; -- CODE_C04FFF: Cutscene state 0 (init part 1) ----------------------------
CODE_C04FFF:
	lea	(W).w, a5			; PEA $0000 : PLD
	moveq	#$01, d1			; LDX #$01
	moveq	#$01, d2			; LDY #$01
	jsr	CODE_C039A6
	bsr	CODE_C05080
	move.b	#$52, d0
	; STA $2107 (!REGISTER_BG1AddressAndSize) skipped (see unit168.notes.md)
	moveq	#$4E, d2			; LDY #$4E
	jsr	CODE_C016D4
	jsr	CODE_C00114
	moveq	#$50, d2			; LDY #$50
	jsr	CODE_C016D4
	jsr	CODE_C00114
	moveq	#$52, d2			; LDY #$52
	jsr	CODE_C016D4
	jsr	CODE_C00114
	move.b	#$8B, d0
	jsr	CODE_C050BD
	moveq	#$70, d1			; LDX #$70
	jsr	CODE_C050E2
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$E6, d0
	jsr	CODE_C008E8
	move.b	#$C7, d0
	moveq	#$10, d1
	jsr	CODE_C008F4
	move.b	#$D0, d0
	moveq	#$30, d1
	jsr	CODE_C008F4
	moveq	#$00, d1
	jsr	CODE_C05209
	moveq	#$00, d1
	jsr	CODE_C0523A
	jsr	CODE_C00114
	move.b	#$2C, d0
	jsr	CODE_C030B7
	move.w	#$7E40, d0			; REP #$20 : LDA #$7E40 : STA $0300
	STW	d0, (W+$0300).w
	; SEP #$20
	move.b	#$01, d0
	move.b	d0, (W+$00C9).w
	moveq	#$02, d1
	moveq	#$01, d2
	jsr	CODE_C0394E
	lea	(W+$1DC0).w, a5			; PEA $1DC0 : PLD
	move.b	#$02, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	rts

; -- CODE_C05080: Cutscene common reset helper ------------------------------
CODE_C05080:
	jsr	CODE_C039EB
	jsr	CODE_C03A25
	jsr	CODE_C03D68
	jsr	CODE_C0079D
	move.b	#$07, d0
	or.b	d0, (W+$00CA).w			; TSB $00CA
	lea	(W+$1DC0).w, a5			; PEA $1DC0 : PLD
	clr.w	(W+$00B2).w			; REP #$20 : STZ $00B2
	clr.w	(W+$00B4).w			; STZ $00B4
	clr.b	$33(a5)				; STZ $33 (16-bit, odd)
	clr.b	$34(a5)
	clr.w	(W+$0BE8).w			; STZ $0BE8
	clr.w	(W+$0BEA).w			; STZ $0BEA
	clr.w	(W+$0BEC).w			; STZ $0BEC
	clr.w	(W+$0BEE).w			; STZ $0BEE
	; SEP #$20
	clr.b	$35(a5)
	clr.b	$36(a5)
	clr.b	$32(a5)
	lea	(W).w, a5			; PEA $0000 : PLD
CODE_C050B8:
	rts

; -- CODE_C050F4: Cutscene state 4 (init part 2) ----------------------------
CODE_C050F4:
	move.b	(W+$00AD).w, d0
	cmpi.b	#$80, d0
	bne	CODE_C050B8
	bsr	CODE_C05080
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$50, d0
	; STA $2107 (!REGISTER_BG1AddressAndSize) skipped (see unit168.notes.md)
	moveq	#$4E, d2
	jsr	CODE_C016D4
	jsr	CODE_C00114
	moveq	#$54, d2
	jsr	CODE_C016D4
	jsr	CODE_C00114
	move.b	#$96, d0
	jsr	CODE_C050BD
	moveq	#$68, d1
	jsr	CODE_C050E2
	move.b	#$8C, d0
	jsr	CODE_C050BD
	moveq	#$70, d1
	jsr	CODE_C050E2
	move.b	#$5C, d0
	jsr	CODE_C050BD
	moveq	#$7E, d1
	jsr	CODE_C050E2
	jsr	CODE_C00114
	move.b	#$EF, d0
	jsr	CODE_C008E8
	move.b	#$11, d0
	moveq	#$60, d1
	jsr	CODE_C008F4
	move.b	#$E2, d0
	moveq	#$10, d1
	jsr	CODE_C008F4
	clr.w	(W+$0300).w			; REP #$20 : STZ $0300 : SEP #$20
	move.b	#$01, d0
	move.b	d0, (W+$00C9).w
	moveq	#$02, d1
	moveq	#$01, d2
	jsr	CODE_C0394E
	lea	(W+$1DC0).w, a5			; PEA $1DC0 : PLD
	move.b	#$06, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	moveq	#$01, d1
	jsr	CODE_C05209
	moveq	#$01, d1
	jsr	CODE_C0523A
	rts

; -- CODE_C05174: Cutscene state 2 (wait for fade-in & event/button) --------
CODE_C05174:
	move.b	(W+$00AD).w, d0
	andi.b	#$0F, d0
	cmpi.b	#$0F, d0
	bne	CODE_C05198
	move.b	(W+$0BE8).w, d0
	btst	#3, d0				; BIT #$08
	bne	CODE_C0518B
	move.b	(W+$00A6).w, d0
	move.b	d0, d3
	andi.b	#$50, d3			; BIT #$50
	beq	CODE_C05198
CODE_C0518B:
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	moveq	#$03, d1
	moveq	#$01, d2
	jsr	CODE_C03969
CODE_C05198:
	rts

; -- CODE_C05199: Cutscene state 6 (wait for completion flag) ---------------
CODE_C05199:
	move.b	(W+$0BEE).w, d0
	btst	#2, d0				; BIT #$04
	beq	CODE_C051C7
	move.b	#$01, d0
	move.b	d0, $32(a5)
	move.b	#$02, d0
	or.b	d0, (W+$0B77).w			; TSB $0B77
	moveq	#$08, d2
	jsr	CODE_C031AB
	moveq	#$02, d1
	moveq	#$01, d2
	jsr	CODE_C039A6
	move.b	#$FF, d0
	move.b	d0, (W+$00F2).w
	jsr	CODE_C00114
	move.b	#$51, d0
	; STA $2107 (!REGISTER_BG1AddressAndSize) skipped (see unit168.notes.md)
	move.b	#$59, d0
	; STA $2108 (!REGISTER_BG2AddressAndSize) skipped (see unit168.notes.md)
CODE_C051C7:
	rts

; -- CODE_C051C8: Cutscene screen-shake update ------------------------------
CODE_C051C8:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	$36(a5), d0
	bne	CODE_C051DF
	move.b	(W+$0BE9).w, d0
	beq	CODE_C051DE
	addq.b	#1, $36(a5)			; INC $36
	move.w	#$0001, d0			; REP #$20 : LDA #$0001 : STA $33 (odd)
	move.b	#$01, $33(a5)
	clr.b	$34(a5)
	; SEP #$20
CODE_C051DE:
	rts

CODE_C051DF:
	move.b	(W+$0BE9).w, d0
	bne	CODE_C051DF_nz
	jmp	CODE_C05208
CODE_C051DF_nz:
	subq.b	#1, (W+$0BE9).w			; DEC $0BE9
	beq	CODE_C051DF_done
	jmp	CODE_C051F2
CODE_C051DF_done:
	clr.b	$36(a5)
	clr.b	$35(a5)
	clr.b	$33(a5)
	clr.b	$34(a5)
	rts
