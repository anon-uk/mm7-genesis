; ---------------------------------------------------------------------------
; unit427: bank C0 - Dr. Light lab cutscene states, object spawn helper,
; palette backup (CODE_C05F5E .. CODE_C061EA).
; Hand-translated from MM7-Disasm/MM7/Routine_Macros_MM7.asm (lines 12769-13191).
; Entered with D=$1DC0 (a5 = W+$1DC0), A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C05F5E (A8 X8, D=$1DC0) -------------------------------------------
CODE_C05F5E:
	move.b	(W+$00F2).w, d0			; LDA $00F2
	subq.b	#1, d0				; DEC
	bne	CODE_C05F6A
	move.b	#$01, d0			; LDA #$01
	move.b	d0, (W+$0BE9).w			; STA $0BE9
	rts

CODE_C05F6A:
	subq.b	#1, d0				; DEC
	bne	CODE_C05F72
	move.b	#$20, d0			; LDA #$20
	bra	CODE_C061BA

CODE_C05F72:
	rts

; -- CODE_C05F73 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C05F73:
	move.b	$03(a5), d1			; LDX $03
	bne	CODE_C05F85
	addq.b	#1, $03(a5)			; INC $03
	move.b	#$55, d0			; LDA #$55
	jsr	CODE_C2CE03
	move.b	#$02, d0			; LDA #$02
	move.b	d0, (W+$0BE8).w			; STA $0BE8
	rts

CODE_C05F85:
	move.b	(W+$00F2).w, d0			; LDA $00F2
	subq.b	#1, d0				; DEC
	bne	CODE_C05F91
	move.b	#$01, d0			; LDA #$01
	move.b	d0, (W+$0BE8).w			; STA $0BE8
	rts

CODE_C05F91:
	subq.b	#1, d0				; DEC
	bne	CODE_C05F99
	move.b	#$20, d0			; LDA #$20
	bra	CODE_C061BA

CODE_C05F99:
	rts

; -- CODE_C05F9A (A8 X8, D=$1DC0) -------------------------------------------
CODE_C05F9A:
	move.b	$03(a5), d1			; LDX $03
	bne	CODE_C05FAC
	addq.b	#1, $03(a5)			; INC $03
	move.b	#$56, d0			; LDA #$56
	jsr	CODE_C2CE0B
	move.b	#$02, d0			; LDA #$02
	move.b	d0, (W+$0BE9).w			; STA $0BE9
	rts

CODE_C05FAC:
	move.b	(W+$00F2).w, d0			; LDA $00F2
	subq.b	#1, d0				; DEC
	bne	CODE_C05FB8
	move.b	#$01, d0			; LDA #$01
	move.b	d0, (W+$0BE9).w			; STA $0BE9
	rts

CODE_C05FB8:
	subq.b	#1, d0				; DEC
	bne	CODE_C05FC0
	move.b	#$20, d0			; LDA #$20
	bra	CODE_C061BA

CODE_C05FC0:
	rts

; -- CODE_C05FC1 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C05FC1:
	move.b	#$75, d0			; LDA #$75
	jsr	CODE_C03205
	move.b	#$04, d0			; LDA #$04
	move.b	d0, (W+$0BED).w			; STA $0BED
	move.b	#$20, d0			; LDA #$20
	bra	CODE_C061BA

; -- CODE_C05FD1 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C05FD1:
	move.b	#$40, d0			; LDA #$40 : TSB $0BE9
	or.b	d0, (W+$0BE9).w
	move.b	#$70, d0			; LDA #$70
	bra	CODE_C061BA

; -- CODE_C05FDB (A8 X8, D=$1DC0) -------------------------------------------
CODE_C05FDB:
	move.b	$03(a5), d1			; LDX $03
	bne	CODE_C05FED
	addq.b	#1, $03(a5)			; INC $03
	move.b	#$99, d0			; LDA #$99
	jsr	CODE_C2CE0B
	move.b	#$02, d0			; LDA #$02
	move.b	d0, (W+$0BE9).w			; STA $0BE9
	rts

CODE_C05FED:
	move.b	#$22, d0			; LDA #$22
	move.b	d0, (W+$00C5).w			; STA $00C5
	move.b	#$17, d0			; LDA #$17
	move.b	d0, (W+$00C2).w			; STA $00C2
	move.b	(W+$00F2).w, d0			; LDA $00F2
	subq.b	#1, d0				; DEC
	bne	CODE_C06003
	move.b	#$01, d0			; LDA #$01
	move.b	d0, (W+$0BE9).w			; STA $0BE9
	rts

CODE_C06003:
	subq.b	#1, d0				; DEC
	bne	CODE_C0600B
	move.b	#$20, d0			; LDA #$20
	bra	CODE_C061BA

CODE_C0600B:
	rts

; -- CODE_C0600C (A8 X8, D=$1DC0) -------------------------------------------
CODE_C0600C:
	move.b	#$80, d0			; LDA #$80
	move.b	d0, (W+$0BE8).w			; STA $0BE8
	move.b	#$40, d0			; LDA #$40
	bra	CODE_C061BA

; -- CODE_C06016 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C06016:
	moveq	#$08, d2			; LDY #$08
	jsr	CODE_C031AB
	moveq	#$02, d1			; LDX #$02
	moveq	#$01, d2			; LDY #$01
	jsr	CODE_C039A6
	move.b	#$01, d0			; LDA #$01
	move.b	d0, $32(a5)			; STA $32
	rts

; -- CODE_C06027 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C06027:
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JMP (DATA_C0602C,x)
	add.w	d3, d3
	lea	DATA_C0602C_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C0602C_68k:
	dc.l	CODE_C06036
	dc.l	CODE_C05F40
	dc.l	CODE_C0604F
	dc.l	CODE_C0600C
	dc.l	CODE_C06016

; -- CODE_C06036 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C06036:
	move.b	#$80, d0			; LDA #$80
	move.b	d0, (W+$0BE8).w			; STA $0BE8
	move.b	#$06, d0			; LDA #$06
	move.b	d0, (W+$0BEC).w			; STA $0BEC
	move.b	#$02, d0			; LDA #$02
	bsr	CODE_C061C3
	move.b	#$04, d0			; LDA #$04
	bsr	CODE_C061C3
	move.b	#$50, d0			; LDA #$50
	bra	CODE_C061BA

; -- CODE_C0604F (A8 X8, D=$1DC0) -------------------------------------------
CODE_C0604F:
	move.b	$03(a5), d1			; LDX $03
	bne	CODE_C06061
	addq.b	#1, $03(a5)			; INC $03
	move.b	#$57, d0			; LDA #$57
	jsr	CODE_C2CE0B
	move.b	#$02, d0			; LDA #$02
	move.b	d0, (W+$0BE9).w			; STA $0BE9
	rts

CODE_C06061:
	move.b	(W+$00F2).w, d0			; LDA $00F2
	subq.b	#1, d0				; DEC
	bne	CODE_C0606D
	move.b	#$01, d0			; LDA #$01
	move.b	d0, (W+$0BE9).w			; STA $0BE9
	rts

CODE_C0606D:
	subq.b	#1, d0				; DEC
	bne	CODE_C06075
	move.b	#$20, d0			; LDA #$20
	bra	CODE_C061BA

CODE_C06075:
	rts

; -- CODE_C06076 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C06076:
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3				; JMP (DATA_C0607B,x)
	add.w	d3, d3
	lea	DATA_C0607B_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C0607B_68k:
	dc.l	CODE_C06097
	dc.l	CODE_C05F40
	dc.l	CODE_C060BF
	dc.l	CODE_C060E6
	dc.l	CODE_C060F0
	dc.l	CODE_C06117
	dc.l	CODE_C0613E
	dc.l	CODE_C0614E
	dc.l	CODE_C06158
	dc.l	CODE_C06162
	dc.l	CODE_C06189
	dc.l	CODE_C06193
	dc.l	CODE_C0600C
	dc.l	CODE_C06016

; -- CODE_C06097 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C06097:
	move.b	#$80, d0			; LDA #$80
	move.b	d0, (W+$0BE8).w			; STA $0BE8
	move.b	#$06, d0			; LDA #$06
	move.b	d0, (W+$0BEC).w			; STA $0BEC
	move.b	#$03, d0			; LDA #$03
	move.b	d0, (W+$0BE9).w			; STA $0BE9
	move.b	#$00, d0			; LDA #$00
	move.b	d0, (W+$0BED).w			; STA $0BED
	move.b	#$02, d0			; LDA #$02
	bsr	CODE_C061C3
	move.b	#$04, d0			; LDA #$04
	bsr	CODE_C061C3
	move.b	#$0A, d0			; LDA #$0A
	bsr	CODE_C061C3
	move.b	#$50, d0			; LDA #$50
	bra	CODE_C061BA

; -- CODE_C060BF (A8 X8, D=$1DC0) -------------------------------------------
CODE_C060BF:
	move.b	$03(a5), d1			; LDX $03
	bne	CODE_C060D1
	addq.b	#1, $03(a5)			; INC $03
	move.b	#$58, d0			; LDA #$58
	jsr	CODE_C2CE03
	move.b	#$02, d0			; LDA #$02
	move.b	d0, (W+$0BE8).w			; STA $0BE8
	rts

CODE_C060D1:
	move.b	(W+$00F2).w, d0			; LDA $00F2
	subq.b	#1, d0				; DEC
	bne	CODE_C060DD
	move.b	#$01, d0			; LDA #$01
	move.b	d0, (W+$0BE8).w			; STA $0BE8
	rts

CODE_C060DD:
	subq.b	#1, d0				; DEC
	bne	CODE_C060E5
	move.b	#$20, d0			; LDA #$20
	bra	CODE_C061BA

CODE_C060E5:
	rts

; -- CODE_C060E6 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C060E6:
	move.b	#$04, d0			; LDA #$04
	move.b	d0, (W+$0BE9).w			; STA $0BE9
	move.b	#$38, d0			; LDA #$38
	bra	CODE_C061BA

; -- CODE_C060F0 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C060F0:
	move.b	$03(a5), d1			; LDX $03
	bne	CODE_C06102
	addq.b	#1, $03(a5)			; INC $03
	move.b	#$59, d0			; LDA #$59
	jsr	CODE_C2CE03
	move.b	#$05, d0			; LDA #$05
	move.b	d0, (W+$0BE9).w			; STA $0BE9
	rts

CODE_C06102:
	move.b	(W+$00F2).w, d0			; LDA $00F2
	subq.b	#1, d0				; DEC
	bne	CODE_C0610E
	move.b	#$03, d0			; LDA #$03
	move.b	d0, (W+$0BE9).w			; STA $0BE9
	rts

CODE_C0610E:
	subq.b	#1, d0				; DEC
	bne	CODE_C06116
	move.b	#$20, d0			; LDA #$20
	bra	CODE_C061BA

CODE_C06116:
	rts

; -- CODE_C06117 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C06117:
	move.b	$03(a5), d1			; LDX $03
	bne	CODE_C06129
	addq.b	#1, $03(a5)			; INC $03
	move.b	#$5A, d0			; LDA #$5A
	jsr	CODE_C2CE03
	move.b	#$02, d0			; LDA #$02
	move.b	d0, (W+$0BE8).w			; STA $0BE8
	rts

CODE_C06129:
	move.b	(W+$00F2).w, d0			; LDA $00F2
	subq.b	#1, d0				; DEC
	bne	CODE_C06135
	move.b	#$01, d0			; LDA #$01
	move.b	d0, (W+$0BE8).w			; STA $0BE8
	rts

CODE_C06135:
	subq.b	#1, d0				; DEC
	bne	CODE_C0613D
	move.b	#$20, d0			; LDA #$20
	bra	CODE_C061BA

CODE_C0613D:
	rts

; -- CODE_C0613E (A8 X8, D=$1DC0) -------------------------------------------
CODE_C0613E:
	move.b	#$75, d0			; LDA #$75
	jsr	CODE_C03205
	move.b	#$01, d0			; LDA #$01
	move.b	d0, (W+$0BED).w			; STA $0BED
	move.b	#$50, d0			; LDA #$50
	bra	CODE_C061BA

; -- CODE_C0614E (A8 X8, D=$1DC0) -------------------------------------------
CODE_C0614E:
	move.b	#$06, d0			; LDA #$06
	move.b	d0, (W+$0BE9).w			; STA $0BE9
	move.b	#$40, d0			; LDA #$40
	bra	CODE_C061BA

; -- CODE_C06158 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C06158:
	move.b	#$46, d0			; LDA #$46
	move.b	d0, (W+$0BE9).w			; STA $0BE9
	move.b	#$60, d0			; LDA #$60
	bra	CODE_C061BA

; -- CODE_C06162 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C06162:
	move.b	$03(a5), d1			; LDX $03
	bne	CODE_C06174
	addq.b	#1, $03(a5)			; INC $03
	move.b	#$5B, d0			; LDA #$5B
	jsr	CODE_C2CE0B
	move.b	#$03, d0			; LDA #$03
	move.b	d0, (W+$0BED).w			; STA $0BED
	rts

CODE_C06174:
	move.b	(W+$00F2).w, d0			; LDA $00F2
	subq.b	#1, d0				; DEC
	bne	CODE_C06180
	move.b	#$05, d0			; LDA #$05
	move.b	d0, (W+$0BED).w			; STA $0BED
	rts

CODE_C06180:
	subq.b	#1, d0				; DEC
	bne	CODE_C06188
	move.b	#$20, d0			; LDA #$20
	bra	CODE_C061BA

CODE_C06188:
	rts

; -- CODE_C06189 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C06189:
	move.b	#$02, d0			; LDA #$02
	move.b	d0, (W+$0BED).w			; STA $0BED
	move.b	#$10, d0			; LDA #$10
	bra	CODE_C061BA

; -- CODE_C06193 (A8 X8, D=$1DC0) -------------------------------------------
CODE_C06193:
	move.b	$03(a5), d1			; LDX $03
	bne	CODE_C061A5
	addq.b	#1, $03(a5)			; INC $03
	move.b	#$5C, d0			; LDA #$5C
	jsr	CODE_C2CE0B
	move.b	#$02, d0			; LDA #$02
	move.b	d0, (W+$0BE8).w			; STA $0BE8
	rts

CODE_C061A5:
	move.b	(W+$00F2).w, d0			; LDA $00F2
	subq.b	#1, d0				; DEC
	bne	CODE_C061B1
	move.b	#$01, d0			; LDA #$01
	move.b	d0, (W+$0BE8).w			; STA $0BE8
	rts

CODE_C061B1:
	subq.b	#1, d0				; DEC
	bne	CODE_C061B9
	move.b	#$20, d0			; LDA #$20
	bra	CODE_C061BA

CODE_C061B9:
	rts

; -- CODE_C061BA (A8 X8, D=$1DC0) -------------------------------------------
CODE_C061BA:
	move.b	d0, $38(a5)			; STA $38
	addq.b	#2, $02(a5)			; INC $02 : INC $02
	clr.b	$03(a5)				; STZ $03
	rts

; -- CODE_C061C3 (A8 X8): spawn cutscene object type $5E with subtype A -----
CODE_C061C3:
	andi.w	#$00FF, d1			; PHP : SEP #$30
	andi.w	#$00FF, d2
	move.b	d0, (W+$0000).w			; STA $0000
	jsr	CODE_C10893			; returns d1.w = slot ($19C0..), Z=1 if ok
	bne	CODE_C061E3
	lea	(W).w, a0
	addq.b	#1, (a0,d1.w)			; INC $0000,x
	move.b	#$5E, d0			; LDA #$5E
	move.b	d0, $0A(a0,d1.w)		; STA $000A,x
	move.b	(W+$0000).w, d0			; LDA $0000
	move.b	d0, $01(a0,d1.w)		; STA $0001,x
	clr.b	$02(a0,d1.w)			; STZ $0002,x
	clr.b	$03(a0,d1.w)			; STZ $0003,x
CODE_C061E3:
	andi.w	#$00FF, d1			; PLP (restores X8)
	andi.w	#$00FF, d2
	rts

; -- CODE_C061E5: backup CGRAM shadow ($0300..$04FF -> $7FC100..$7FC2FF) ----
CODE_C061E5:
	move.w	#$01FE, d1			; REP #$30 : LDX #$01FE
	lea	(W+$0300).w, a0
	lea	(SRAM7F+$C100).l, a1
CODE_C061EA:
	move.w	(a0,d1.w), (a1,d1.w)		; LDA $0300,x : STA $7FC100,x
	subq.w	#2, d1				; DEX : DEX
	bpl	CODE_C061EA
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts
