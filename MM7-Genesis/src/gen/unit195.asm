; ---------------------------------------------------------------------------
; unit195: Boss helper & state machine routines in bank $C2
; (CODE_C28623..CODE_C28915). D = current object (a5), DB = $80, A8 X8 unless noted.
; ---------------------------------------------------------------------------

; -- CODE_C28623 ------------------------------------------------------------
CODE_C28623:
	jsr	CODE_C1023D
	andi.b	#$1F, d0
	move.b	d0, (W+$0000).w
	jsr	CODE_C1023D
	andi.b	#$40, d0
	move.b	d0, (W+$0002).w
	jsr	CODE_C1023D
	andi.b	#$03, d0
	ori.b	#$04, d0
	move.b	d0, (W+$0004).w
	jsr	CODE_C1083B			; returns X16 in d1.w, Z=0 if found
	bne	CODE_C2868A
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$14, d0
	move.b	d0, $000A(a0,d1.w)
	move.b	#$08, d0
	move.b	d0, $000B(a0,d1.w)
	move.b	(W+$0004).w, d0
	move.b	d0, $0014(a0,d1.w)
	move.b	d0, $000C(a0,d1.w)
	move.b	#$20, d0
	move.b	d0, $001C(a0,d1.w)
	move.b	d0, $000D(a0,d1.w)
	LDW	(W+$0000).w, d0			; REP #$21 : LDA $0000
	andi.w	#$00FF, d0
	addi.w	#$FFF0, d0			; ADC #$FFF0 (C=0 from REP #$21)
	LDWB	$05(a5), $06(a5), d3		; CLC : ADC $05
	add.w	d3, d0
	move.b	d0, $0005(a0,d1.w)		; STA.w $0005,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $0006(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0			; LDA $08
	move.b	d0, $0008(a0,d1.w)		; STA.w $0008,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $0009(a0,d1.w)
	ror.w	#8, d0
	clr.b	$0018(a0,d1.w)			; STZ.w $0018,x (A16)
	clr.b	$0019(a0,d1.w)
	clr.b	$001A(a0,d1.w)			; STZ.w $001A,x (A16)
	clr.b	$001B(a0,d1.w)
	clr.b	$001D(a0,d1.w)			; STZ.w $001D,x (A16)
	clr.b	$001E(a0,d1.w)
CODE_C2868A:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C2868D ------------------------------------------------------------
CODE_C2868D:
	jsr	CODE_C1083B			; returns X16 in d1.w, Z=0 if found
	bne	CODE_C286B8
	lea	(W).w, a0
	move.b	#$01, d0
	move.b	d0, (a0,d1.w)
	move.b	#$14, d0
	move.b	d0, $000A(a0,d1.w)
	move.b	(W+$0000).w, d0
	move.b	d0, $000B(a0,d1.w)
	move.b	$14(a5), d0
	move.b	d0, $0014(a0,d1.w)
	LDWB	$05(a5), $06(a5), d0		; REP #$20 : LDA $05
	move.b	d0, $0005(a0,d1.w)		; STA.w $0005,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $0006(a0,d1.w)
	ror.w	#8, d0
	LDW	$08(a5), d0			; LDA $08
	move.b	d0, $0008(a0,d1.w)		; STA.w $0008,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $0009(a0,d1.w)
	ror.w	#8, d0
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, $000C(a0,d1.w)		; STA.w $000C,x (16-bit LE)
	ror.w	#8, d0
	move.b	d0, $000D(a0,d1.w)
	ror.w	#8, d0
CODE_C286B8:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	rts

; -- CODE_C286E0 ------------------------------------------------------------
CODE_C286E0:
	jsr	CODE_C30C39
	move.b	$34(a5), d0
	or.b	d0, $14(a5)			; TSB $14
	moveq	#0, d1
	move.b	$01(a5), d1			; LDX $01
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C287B9_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	(W+$0B73).w, d0
	cmpi.b	#$09, d0
	bhs	CODE_C286FC			; BCS
	lsl.b	#1, d0				; ASL
	moveq	#0, d1
	move.b	d0, d1				; TAX (X8)
	lea	(W+$0B83).w, a0
	move.b	(a0,d1.w), d0			; LDA.w $0B83,x
	bpl	CODE_C286FC
	rts

CODE_C286FC:
	move.b	$01(a5), d0
	cmpi.b	#$06, d0
	bne	CODE_C28703
	rts

CODE_C28703:
	move.b	$01(a5), d0
	cmpi.b	#$04, d0
	beq	CODE_C2870F
	jsr	CODE_C03C9E
	bra	CODE_C28711

CODE_C2870F:
	clr.b	$0E(a5)
CODE_C28711:
	moveq	#0, d1
	move.b	$35(a5), d1			; LDX $35
	lea	(DATA_80B1A0).l, a0
	move.b	(a0,d1.w), d0
	move.b	d0, $30(a5)
	move.b	$2E(a5), d0
	move.b	d0, $37(a5)
	move.b	(W+$0C2E).w, d0
	beq	CODE_C2879E
	jsr	CODE_C30450
	beq	CODE_C2879E
	bcs	CODE_C2874A
	bpl	CODE_C28779
	move.b	$36(a5), d0
	bne	CODE_C287A2
	move.b	#$04, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	move.b	$14(a5), d0
	andi.b	#$0E, d0
	move.b	d0, (W+$0000).w
	jsr	CODE_C21090
	move.b	#$0E, d0
	jsr	CODE_C03C3C
	jsr	CODE_C03A99
	rts

CODE_C2874A:
	move.b	(W+$0BDE).w, d0
	cmpi.b	#$03, d0
	beq	CODE_C28755
	cmpi.b	#$0C, d0
	bne	CODE_C2879E
CODE_C28755:
	move.b	#$06, d0
	move.b	d0, $01(a5)
	clr.b	$02(a5)
	clr.b	$03(a5)
	move.b	$37(a5), d0
	move.b	d0, $2E(a5)
	move.b	#$80, d0
	or.b	d0, (a5)			; TSB $00
	addq.b	#1, (W+$0BCA).w
	addq.b	#1, (W+$0BBF).w
	addq.b	#1, (W+$0BC1).w
	addq.b	#1, (W+$0BC3).w
	clr.b	$36(a5)
	jsr	CODE_C30F12
	bra	CODE_C2879E

CODE_C28779:
	move.b	$36(a5), d0
	bne	CODE_C287A2
	move.b	#$19, d0
	jsr	CODE_C031DA
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
	move.b	#$40, d0
	move.b	d0, $36(a5)
	move.b	(W+$0BDE).w, d0
	cmpi.b	#$05, d0
	beq	CODE_C28796
	cmpi.b	#$0E, d0
	bne	CODE_C287B2
CODE_C28796:
	move.b	#$14, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
	bra	CODE_C287B2

CODE_C2879E:
	move.b	$36(a5), d0
	beq	CODE_C287B2
CODE_C287A2:
	move.b	$37(a5), d0
	move.b	d0, $2E(a5)
	subq.b	#1, $36(a5)			; DEC $36
	move.b	$36(a5), d0
	andi.b	#$01, d0
	beq	CODE_C287B2
	move.b	#$0E, d0
	andi.b	#$F1, $14(a5)			; TRB $14
CODE_C287B2:
	jsr	CODE_C3054F
	beq	CODE_C287B8
CODE_C287B8:
	rts

DATA_C287B9_68k:
	dc.l	CODE_C287C1
	dc.l	CODE_C2881E
	dc.l	CODE_C28EE5
	dc.l	CODE_C28EE6

; -- CODE_C2881E ------------------------------------------------------------
CODE_C2881E:
	moveq	#0, d1
	move.b	$02(a5), d1			; LDX $02
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2882C_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	jsr	CODE_C03C17
	jsr	CODE_C03A99
	rts

DATA_C2882C_68k:
	dc.l	CODE_C28842
	dc.l	CODE_C28897
	dc.l	CODE_C28915
	dc.l	CODE_C28963
	dc.l	CODE_C28ABD
	dc.l	CODE_C28ACE
	dc.l	CODE_C28BE6
	dc.l	CODE_C28D4F
	dc.l	CODE_C28D7D
	dc.l	CODE_C28E1F
	dc.l	CODE_C28E55

; -- CODE_C28842 ------------------------------------------------------------
CODE_C28842:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C28847_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C28847_68k:
	dc.l	CODE_C2884F
	dc.l	CODE_C2885B
	dc.l	CODE_C28881
	dc.l	CODE_C2888A

; -- CODE_C2884F ------------------------------------------------------------
CODE_C2884F:
	move.b	$06(a5), d0
	cmp.b	(W+$1DC6).w, d0
	bne	CODE_C2885A
	move.b	#$02, d0
	move.b	d0, $03(a5)
CODE_C2885A:
	rts

; -- CODE_C2885B ------------------------------------------------------------
CODE_C2885B:
	move.b	(W+$0BBF).w, d0
	bne	CODE_C28880
	move.b	#$F6, d0
	moveq	#3, d2				; LDY #$03
	jsr	CODE_C031B7
	jsr	CODE_C30353
	bcs	CODE_C28880
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$80, d0
	andi.b	#$7F, (a5)			; TRB $00
	move.b	#$40, d0
	move.b	d0, $32(a5)
	move.b	#$F0, d0
	jsr	CODE_C30EB0
CODE_C28880:
	rts

; -- CODE_C28881 ------------------------------------------------------------
CODE_C28881:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C28889
	move.b	#$06, d0
	move.b	d0, $03(a5)
CODE_C28889:
	rts

; -- CODE_C2888A ------------------------------------------------------------
CODE_C2888A:
	jsr	CODE_C302EB
	bcs	CODE_C28896
	move.b	#$02, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C28896:
	rts

; -- CODE_C28897 ------------------------------------------------------------
CODE_C28897:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C2889C_68k, a0
	movea.l	(a0,d3.w), a0
	jmp	(a0)

DATA_C2889C_68k:
	dc.l	CODE_C288A8
	dc.l	CODE_C288B0
	dc.l	CODE_C288C3
	dc.l	CODE_C288E8
	dc.l	CODE_C288FF
	dc.l	CODE_C28908

; -- CODE_C288A8 ------------------------------------------------------------
CODE_C288A8:
	move.b	#$02, d0
	move.b	d0, $03(a5)
	move.b	#$60, d0
	move.b	d0, $32(a5)
CODE_C288B0:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C288C2
	move.b	#$04, d0
	move.b	d0, $03(a5)
	move.b	#$0A, d0
	jsr	CODE_C03C3C
	move.b	#$04, d0
	move.b	d0, $32(a5)
CODE_C288C2:
	rts

; -- CODE_C288C3 ------------------------------------------------------------
CODE_C288C3:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C288E7
	move.b	#$06, d0
	move.b	d0, $03(a5)
	move.b	#$0B, d0
	jsr	CODE_C03C3C
	move.b	#$10, d0
	move.b	d0, $32(a5)
CODE_C288D5:
	jsr	CODE_C3760E
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C288D5
	move.b	#$6B, d0
	jsr	CODE_C031DA
	move.b	#$30, d0
	move.b	d0, $32(a5)
CODE_C288E7:
	rts

; -- CODE_C288E8 ------------------------------------------------------------
CODE_C288E8:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C288FE
	move.b	#$08, d0
	move.b	d0, $03(a5)
	move.b	#$02, d0
	jsr	CODE_C03C3C
	move.b	#$C0, d0
	move.b	d0, $32(a5)
	jsr	CODE_C302C0
CODE_C288FE:
	rts

; -- CODE_C288FF ------------------------------------------------------------
CODE_C288FF:
	subq.b	#1, $32(a5)			; DEC $32
	bne	CODE_C28907
	move.b	#$0A, d0
	move.b	d0, $03(a5)
CODE_C28907:
	rts

; -- CODE_C28908 ------------------------------------------------------------
CODE_C28908:
	jsr	CODE_C302D0
	bcc	CODE_C28914
	move.b	#$04, d0
	move.b	d0, $02(a5)
	clr.b	$03(a5)
CODE_C28914:
	rts

; -- CODE_C28915 ------------------------------------------------------------
CODE_C28915:
	moveq	#0, d1
	move.b	$03(a5), d1			; LDX $03
	move.w	d1, d3
	add.w	d3, d3
	lea	DATA_C28937_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
	move.b	(W+$0C63).w, d0
	andi.b	#$80, d0
	bne	CODE_C28915_nz
	jmp	CODE_C28925
CODE_C28915_nz:
	move.b	#$06, d0
	jmp	CODE_C28932

DATA_C28937_68k:
	dc.l	CODE_C2893D
	dc.l	CODE_C2894B
	dc.l	CODE_C2895E
