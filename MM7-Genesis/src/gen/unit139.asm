; ---------------------------------------------------------------------------
; unit139: bank C3 object helpers and per-class object update loops
; (CODE_C305AD .. CODE_C30A42). Translated from build/work/unit139.txt.
; Carry returns follow the project convention: 68k C = X = SNES carry.
; X-indexed absolute accesses use a4 = W (SNES $0000) with d1.w as the index.
; ---------------------------------------------------------------------------

; -- CODE_C305AD: return A = 0, carry clear --------------------------------------
CODE_C305AD:
	move.b	#$00, d0			; LDA #$00
	andi	#$EE, ccr			; CLC
CODE_C305B0:
	rts					; RTL

; -- CODE_C305B1: object at $0C80 vs. object at D (contact check) ---------------
; Returns A8 X8: A = 0 / carry clear (nothing), or A = 1 with carry set/clear.
CODE_C305B1:
	move.b	(W+$0C80).w, d0			; LDA $0C80
	beq	CODE_C305FC
	move.b	(W+$0C8A).w, d0			; LDA $0C8A : CMP #$00
	beq	CODE_C305FC
	move.b	(W+$0CAF).w, d0			; LDA $0CAF
	bne	CODE_C305FC
	move.w	a5, d0				; REP #$30 : TDC (A = D)
	subi.w	#$8000, d0
	LDW	(W+$0C8C).w, d3			; CMP $0C8C (16)
	cmp.w	d3, d0
	beq	CODE_C305FC
	move.w	#$0C80, d1			; SEP #$20 : LDX #$0C80 (X16)
	jsr	CODE_C30371
	bcc	CODE_C305FC			; carry returned as 68k C
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
	move.b	d0, (W+$0C8C).w			; STA $0C8C (A8: low byte only)
	andi.w	#$00FF, d1			; SEP #$10
	andi.w	#$00FF, d2
	addq.b	#1, (W+$0BE1).w			; INC $0BE1
	addq.b	#1, (W+$0CB0).w			; INC $0CB0
	move.b	(W+$0C8A).w, d0			; LDA $0C8A
	cmpi.b	#$01, d0			; CMP #$01
	bne	CODE_C305F2
	move.b	#$0C, d0			; LDA #$0C
	jsr	CODE_C031DA
	move.b	#$01, d0			; LDA #$01
	andi	#$EE, ccr			; CLC
	rts

CODE_C305F2:
	move.b	#$50, d0			; LDA #$50
	jsr	CODE_C03205
	move.b	#$01, d0			; LDA #$01
	ori	#$11, ccr			; SEC
	rts

CODE_C305FC:
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$00, d0			; LDA #$00
	andi	#$EE, ccr			; CLC (Z stays set)
	rts

; -- CODE_C30606: compute $32/$33,x and $34/$35,x (A8 X16 in, A8 X16 out) -----
CODE_C30606:
	lea	(W).w, a4
	clr.b	(W+$0025).w			; REP : LDA #$FF00 : TRB $0024
	clr.b	(W+$0027).w			; TRB $0026
	LDW	(W+$0024).w, d0			; LDA $0024
	add.w	d0, d0				; ASL
	neg.w	d0				; EOR #$FFFF : INC
	LDW	(W+$0000).w, d3
	add.w	d3, d0				; CLC : ADC $0000
	bpl.s	CODE_C30623
	neg.w	d0				; EOR #$FFFF : INC
CODE_C30623:
	LDW	(W+$0020).w, d3			; CMP $0020
	cmp.w	d3, d0
	bhs	CODE_C3064B			; BCS
	LDW	(W+$0000).w, d0			; LDA $0000
	LDW	(W+$0020).w, d3
	sub.w	d3, d0				; SEC : SBC $0020
	lsr.w	#1, d0				; LSR
	neg.w	d0				; EOR #$FFFF : INC
	LDW	(W+$0024).w, d3
	add.w	d3, d0				; CLC : ADC $0024
	move.w	d0, d2				; TAY
	LDWB	$05(a4,d1.w), $06(a4,d1.w), d4	; LDA $0005,x (16)
	LDWB	$05(a5), $06(a5), d3		; CMP $05
	move.w	d2, d0				; TYA (does not touch carry on SNES)
	cmp.w	d3, d4
	blo	CODE_C30645			; BCC (carry from CMP $05)
	neg.w	d0				; EOR #$FFFF : INC
CODE_C30645:
	LDW	(W+$000C).w, d3
	add.w	d3, d0				; CLC : ADC $000C
	bra	CODE_C3064E

CODE_C3064B:
	LDW	(W+$000C).w, d0			; LDA $000C
CODE_C3064E:
	STWB	d0, $32(a4,d1.w), $33(a4,d1.w)	; STA $0032,x (16)
	LDW	(W+$0026).w, d0			; LDA $0026
	add.w	d0, d0				; ASL
	neg.w	d0				; EOR #$FFFF : INC
	LDW	(W+$0002).w, d3
	add.w	d3, d0				; CLC : ADC $0002
	bpl.s	CODE_C30663
	neg.w	d0				; EOR #$FFFF : INC
CODE_C30663:
	LDW	(W+$0022).w, d3			; CMP $0022
	cmp.w	d3, d0
	bhs	CODE_C3068B			; BCS
	LDW	(W+$0002).w, d0			; LDA $0002
	LDW	(W+$0022).w, d3
	sub.w	d3, d0				; SEC : SBC $0022
	lsr.w	#1, d0				; LSR
	neg.w	d0				; EOR #$FFFF : INC
	LDW	(W+$0026).w, d3
	add.w	d3, d0				; CLC : ADC $0026
	move.w	d0, d2				; TAY
	LDWB	$08(a4,d1.w), $09(a4,d1.w), d4	; LDA $0008,x (16)
	LDWB	$08(a5), $09(a5), d3		; CMP $08
	move.w	d2, d0				; TYA
	cmp.w	d3, d4
	blo	CODE_C30685			; BCC
	neg.w	d0				; EOR #$FFFF : INC
CODE_C30685:
	LDW	(W+$000E).w, d3
	add.w	d3, d0				; CLC : ADC $000E
	bra	CODE_C3068E

CODE_C3068B:
	LDW	(W+$000E).w, d0			; LDA $000E
CODE_C3068E:
	STWB	d0, $34(a4,d1.w), $35(a4,d1.w)	; STA $0034,x (16)
	rts					; SEP #$20 : RTS

; -- CODE_C30694: run objects $0EC0-$1080 (step $40), class 4 -------------------
; Leaves D = $1080 like the original.
CODE_C30694:
	moveq	#$04, d1			; REP #$21 : LDX #$04
	move.b	d1, (W+$0BD7).w			; STX $0BD7
	move.w	#$0EC0, d0			; LDA #$0EC0
CODE_C3069E:
	moveq	#0, d3				; TCD
	move.w	d0, d3
	lea	(W).w, a5
	adda.l	d3, a5
	move.b	$00(a5), d1			; LDX $00 (X8)
	beq	CODE_C306CC
	LDWB	$05(a5), $06(a5), d0		; LDA $05
	STWB	d0, $1F(a5), $20(a5)		; STA $1F
	LDWB	$08(a5), $09(a5), d0		; LDA $08
	STWB	d0, $21(a5), $22(a5)		; STA $21
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$0BC1).w, d0			; LDA $0BC1
	beq	CODE_C306C0
	move.b	$00(a5), d0			; LDA $00
	bmi	CODE_C306C0
	move.b	$0E(a5), d0			; LDA $0E
	beq	CODE_C306C7
	jsr	CODE_C03C9E
	bra	CODE_C306C7

CODE_C306C0:
	move.b	$0A(a5), d0			; LDA $0A
	add.b	d0, d0				; ASL
	moveq	#0, d1				; TAX (X8)
	move.b	d0, d1
	move.w	d1, d3				; JSR (DATA_C306DA,x)
	add.w	d3, d3
	lea	DATA_C306DA_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
CODE_C306C7:
	andi.w	#$00FF, d1			; REP #$21 : SEP #$10
	andi.w	#$00FF, d2
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
CODE_C306CC:
	addi.w	#$0040, d0			; ADC #$0040 (carry is always clear here)
	cmpi.w	#$10C0, d0
	blo	CODE_C3069E			; BCC
	moveq	#$00, d1			; LDX #$00
	move.b	d1, (W+$0BD7).w			; STX $0BD7
	rts					; RTL

DATA_C306DA_68k:				; X = 2 * $0A (word index * 2)
	dc.l	CODE_C3596F, CODE_C35970, CODE_C35B0E, CODE_C35C49
	dc.l	CODE_C35F83, CODE_C36034, CODE_C36035, CODE_C362A5
	dc.l	CODE_C363EA, CODE_C36424, CODE_C36489, CODE_C365F3
	dc.l	CODE_C36867, CODE_C36961, CODE_C36A86, CODE_C36B7B
	dc.l	CODE_C36C2D, CODE_C36F06, CODE_C36FC3, CODE_C3706C
	dc.l	CODE_C3725E, CODE_C376C5, CODE_C37C45, CODE_C30718
	dc.l	CODE_C3071D, CODE_C30722, CODE_C3072C, CODE_C30731
	dc.l	CODE_C30727, CODE_C30736, CODE_C3073B

; -- CODE_C30740: run objects $10C0-$15A0 (step $20), class 6 -------------------
CODE_C30740:
	moveq	#$06, d1			; REP #$21 : LDX #$06
	move.b	d1, (W+$0BD7).w			; STX $0BD7
	lea	(W+$10C0).w, a5			; direct slot walk (avoids TCD/TDC on empty slots)
CODE_C3074A:
	move.b	(a5), d1			; LDX $00 (X8)
	beq.s	CODE_C30770
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$0BC3).w, d0			; LDA $0BC3
	beq.s	CODE_C30764
	move.b	(a5), d0			; LDA $00
	bmi.s	CODE_C30764
	move.b	$0E(a5), d0			; LDA $0E
	beq.s	CODE_C3076B
	jsr	CODE_C03C9E
	bra.s	CODE_C3076B

CODE_C30764:
	move.b	$0A(a5), d0			; LDA $0A
	add.b	d0, d0				; ASL
	moveq	#0, d1				; TAX (X8)
	move.b	d0, d1
	move.w	d1, d3				; JSR (DATA_C30779,x)
	add.w	d3, d3
	lea	DATA_C30779_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
CODE_C3076B:
	andi.w	#$00FF, d1			; REP #$21 : SEP #$10
	andi.w	#$00FF, d2
CODE_C30770:
	lea	$20(a5), a5
	cmpa.w	#W+$15C0, a5
	blo.s	CODE_C3074A			; BCC
	move.w	#$15C0, d0
	rts					; RTL

DATA_C30779_68k:				; X = 2 * $0A
	dc.l	CODE_C39060, CODE_C390B0, CODE_C390E4, CODE_C39153
	dc.l	CODE_C39213, CODE_C39290, CODE_C39339, CODE_C39450
	dc.l	CODE_C394DA, CODE_C39550, CODE_C39597, CODE_C3961B
	dc.l	CODE_C39703, CODE_C3978D, CODE_C398B3, CODE_C39923
	dc.l	CODE_C39A25, CODE_C39A89, CODE_C39BC9, CODE_C39D0A
	dc.l	CODE_C39D2E, CODE_C3A18B, CODE_C3A1D7, CODE_C3A744
	dc.l	CODE_C3A801, CODE_C3A94B, CODE_C3AD74, CODE_C3AEDF
	dc.l	CODE_C3AF7A, CODE_C3B0B6, CODE_C3B0ED, CODE_C3B124
	dc.l	CODE_C3B18B, CODE_C3B30B, CODE_C3B337, CODE_C3932E
	dc.l	CODE_C3B39E, CODE_C3B528, CODE_C392E9, CODE_C3B9A0
	dc.l	CODE_C3BAA6, CODE_C3BB53, CODE_C3BC2A, CODE_C3BC76
	dc.l	CODE_C3BD26, CODE_C3BDFD, CODE_C3C20F, CODE_C3BDAA
	dc.l	CODE_C3C277, CODE_C3C2CC, CODE_C3C2D1, CODE_C3C6D2
	dc.l	CODE_C3AD74, CODE_C3C838, CODE_C3C965, CODE_C3CD2C
	dc.l	CODE_C3CD79, CODE_C3CF7E, CODE_C3D0B5, CODE_C3AD74
	dc.l	CODE_C3D4F3

; -- CODE_C307F3: run objects $1E60-$1F50 (step $10), class 7 -------------------
CODE_C307F3:
	moveq	#$07, d1			; REP #$21 : LDX #$07
	move.b	d1, (W+$0BD7).w			; STX $0BD7
	move.w	#$1E60, d0			; LDA #$1E60
CODE_C307FD:
	moveq	#0, d3				; TCD
	move.w	d0, d3
	lea	(W).w, a5
	adda.l	d3, a5
	move.b	$00(a5), d1			; LDX $00 (X8)
	beq	CODE_C30819
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$0BC4).w, d0			; LDA $0BC4
	beq	CODE_C3080D
	move.b	$00(a5), d0			; LDA $00
	bpl	CODE_C30814
CODE_C3080D:
	move.b	$0A(a5), d0			; LDA $0A
	add.b	d0, d0				; ASL
	moveq	#0, d1				; TAX (X8)
	move.b	d0, d1
	move.w	d1, d3				; JSR (DATA_C30822,x)
	add.w	d3, d3
	lea	DATA_C30822_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
CODE_C30814:
	andi.w	#$00FF, d1			; REP #$21 : SEP #$10
	andi.w	#$00FF, d2
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
CODE_C30819:
	addi.w	#$0010, d0			; ADC #$0010 (carry is always clear here)
	cmpi.w	#$1F60, d0
	blo	CODE_C307FD			; BCC
	rts					; RTL

DATA_C30822_68k:				; X = 2 * $0A
	dc.l	CODE_C3D608, CODE_C3D642, CODE_C3D67C, CODE_C3D6AF
	dc.l	CODE_C3D6E2, CODE_C3D719, CODE_C3D750, CODE_C3D783
	dc.l	CODE_C3D7B6, CODE_C3D8D9, CODE_C3DB09, CODE_C3DB59
	dc.l	CODE_C30872, CODE_C3DBD0, CODE_C3DDC8, CODE_C3DE65
	dc.l	CODE_C3DEAF, CODE_C3DFB5, CODE_C3E05A, CODE_C3E307
	dc.l	CODE_C3E33F, CODE_C3E34A, CODE_C3E606, CODE_C3E66C
	dc.l	CODE_C3E8D5, CODE_C3E9D4, CODE_C3EC2F, CODE_C3ED47
	dc.l	CODE_C3F05B, CODE_C3F209, CODE_C3F436, CODE_C3F526
	dc.l	CODE_C3F60D, CODE_C3F8EB, CODE_C3F9F2, CODE_C3FB7B
	dc.l	CODE_C30877, CODE_C3FD6A, CODE_C3FDC0, CODE_C3FE6C

; -- CODE_C3087C: run objects $16C0-$1990 (step $30), class 5 -------------------
CODE_C3087C:
	moveq	#$05, d1			; REP #$21 : LDX #$05
	move.b	d1, (W+$0BD7).w			; STX $0BD7
	move.w	#$16C0, d0			; LDA #$16C0
CODE_C30886:
	moveq	#0, d3				; TCD
	move.w	d0, d3
	lea	(W).w, a5
	adda.l	d3, a5
	move.b	$00(a5), d1			; LDX $00 (X8)
	beq	CODE_C308B4
	LDWB	$05(a5), $06(a5), d0		; LDA $05
	STWB	d0, $1F(a5), $20(a5)		; STA $1F
	LDWB	$08(a5), $09(a5), d0		; LDA $08
	STWB	d0, $21(a5), $22(a5)		; STA $21
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	(W+$0BC2).w, d0			; LDA $0BC2
	beq	CODE_C308A8
	move.b	$00(a5), d0			; LDA $00
	bmi	CODE_C308A8
	move.b	$0E(a5), d0			; LDA $0E
	beq	CODE_C308AF
	jsr	CODE_C03C9E
	bra	CODE_C308AF

CODE_C308A8:
	move.b	$0A(a5), d0			; LDA $0A
	add.b	d0, d0				; ASL
	moveq	#0, d1				; TAX (X8)
	move.b	d0, d1
	move.w	d1, d3				; JSR (DATA_C308BD,x)
	add.w	d3, d3
	lea	DATA_C308BD_68k, a0
	movea.l	(a0,d3.w), a0
	jsr	(a0)
CODE_C308AF:
	andi.w	#$00FF, d1			; REP #$21 : SEP #$10
	andi.w	#$00FF, d2
	move.w	a5, d0				; TDC
	subi.w	#$8000, d0
CODE_C308B4:
	addi.w	#$0030, d0			; ADC #$0030 (carry is always clear here)
	cmpi.w	#$19C0, d0
	blo	CODE_C30886			; BCC
	rts					; RTL

DATA_C308BD_68k:				; X = 2 * $0A
	dc.l	CODE_C37D5C, CODE_C37E96, CODE_C37FEB, CODE_C380EC
	dc.l	CODE_C38214, CODE_C38522, CODE_C3860E, CODE_C387B0
	dc.l	CODE_C38919, CODE_C3897A, CODE_C389FD, CODE_C38B8D
	dc.l	CODE_C38D5B, CODE_C38E06, CODE_C38FD5

; -- CODE_C3096A / C30971: set $0C60 = 0 / 4 and clear $0C02/$0C03/$0C29 --------
CODE_C3096A:
	move	sr, d7				; PHP
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$00, d0			; LDA #$00
	bra	CODE_C30976

CODE_C30971:
	move	sr, d7				; PHP
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$04, d0			; LDA #$04
CODE_C30976:
	move.b	d0, (W+$0C60).w			; STA $0C60
	move.b	#$00, d0			; LDA #$00
	move.b	d0, (W+$0C02).w			; STA $0C02
	clr.b	(W+$0C03).w			; STZ $0C03
	clr.b	(W+$0C29).w			; STZ $0C29
	move	d7, ccr				; PLP
	rts					; RTL

; -- CODE_C30A2F: clear $0C02/$0C03/$0C29/$0C62 ---------------------------------
CODE_C30A2F:
	move	sr, d7				; PHP
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	#$00, d0			; LDA #$00
	move.b	d0, (W+$0C02).w			; STA $0C02
	clr.b	(W+$0C03).w			; STZ $0C03
	clr.b	(W+$0C29).w			; STZ $0C29
	clr.b	(W+$0C62).w			; STZ $0C62
	move	d7, ccr				; PLP
	rts					; RTL

; -- CODE_C30A42: $0C61 = A ------------------------------------------------------
CODE_C30A42:
	move	sr, d7				; PHP
	andi.w	#$00FF, d1			; SEP #$30
	andi.w	#$00FF, d2
	move.b	d0, (W+$0C61).w			; STA $0C61
	move	d7, ccr				; PLP
	rts					; RTL
