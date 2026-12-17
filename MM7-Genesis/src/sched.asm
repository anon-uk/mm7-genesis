; ---------------------------------------------------------------------------
; Bank C0: boot, main loop and the cooperative task scheduler.
; Port of CODE_C00000-CODE_C00198.
;
; Task slot at $30+x (x = 0,$10,...,$60): +0 state (0 free, 1 start,
; 2 sleep, 3 running), +1 sleep frames, +2 entry (SNES addr), +4 saved SP,
; +6 initial SP. The SNES SP fields keep their SNES values for RAM parity;
; the real 68k stack pointers live in TASK_SP68 / TaskStackTops.
; ---------------------------------------------------------------------------

; Reset (CODE_80FF98 -> CODE_C00000)
CODE_C00000:
	move.b	(VERSION_PORT).l, d0		; Genesis: TMSS
	andi.b	#$0F, d0
	beq.s	CODE_C00000_notmss
	move.l	#"SEGA", ($A14000).l
CODE_C00000_notmss:
	move.b	#$01, ($A130F1).l		; Genesis: map SRAM (bank $7F) at $200000
	move.b	#$00, (WRAM7E+$7FFF).l		; STA $7EFFFF
CODE_C00006:
	move.w	#$8104, (VDP_CTRL).l		; forced blank ($2100 = $80)
	; DATA_808000 is the SNES PPU register init list; the Genesis VDP
	; equivalent is VdpInit.
	bsr	VdpInit
	if DEBUG
	jsr	DebugMenu			; debug build: stage select before boot
	endif
CODE_C00043:
	lea	(W).w, a0			; clear SNES $0000-$1FFF
	move.w	#$2000/4-1, d0
.clr:	clr.l	(a0)+
	dbf	d0, .clr
	bsr	GenRamInit			; Genesis-only state
	jsr	SoundInit			; Genesis: Z80 sound-effect driver
	; slots $30..$90: initial SP ($06,x) = DATA_808067[0..6]
	lea	(DATA_808067).l, a0
	lea	(W).w, a1
	moveq	#$0C, d2
	move.w	#$0090, d1
CODE_C00054:
	move.b	(a0,d2.w), 6(a1,d1.w)		; little-endian word copy
	move.b	1(a0,d2.w), 7(a1,d1.w)
	subq.w	#2, d2
CODE_C0005B:
	subi.w	#$10, d1
	cmpi.w	#$0030, d1
	bhs.s	CODE_C00054
	lea	(MAIN_STACK_TOP).l, sp		; TXS $02FF
	move.b	#$B5, (W+$2C).w			; LDA #$04B5 : STA $2C
	move.b	#$04, (W+$2D).w
	moveq	#0, d1
	bsr	CODE_C0015B			; slot 0 runs CODE_C004B5
	move.b	#$37, (W+$FA).w			; $00FA = $0D37
	move.b	#$0D, (W+$FB).w
	bsr	CODE_C039C7
	bsr	CODE_C039EB
	clr.b	(W+$D6).w
	clr.b	(W+$D7).w
	; H/V IRQ timers ($90,$DF): line 223 end-of-display IRQ, emulated in VInt
	move.b	#$80, (W+$AD).w
	move.w	#$8174, (VDP_CTRL).l		; NMI on (display stays blanked via $AD)
	move.w	#$2300, sr			; CLI (level 4 = H-int for sprite multiplexing)
	bra	CODE_C000A0

; Main loop: wait for the NMI, run the APU queue, then each task once.
CODE_C000A0:
	lea	(MAIN_STACK_TOP).l, sp
CODE_C000A8:
	tst.b	(W+$D4).w
	beq.s	CODE_C000A8
	bsr	CODE_C0315A
	addq.b	#1, (W+$D1).w
	moveq	#0, d1
CODE_C000B7:
	lea	(W+$30).w, a0
	move.b	(a0,d1.w), d0
	cmpi.b	#$01, d0
	beq.s	CODE_C000E7
	cmpi.b	#$02, d0
	bne.s	CODE_C000C5
	subq.b	#1, 1(a0,d1.w)
	beq.s	CODE_C000F9
CODE_C000C5:
	addi.b	#$10, d1
	cmpi.b	#$60, d1
	beq.s	CODE_C000D3
	blo.s	CODE_C000B7
	bra.s	CODE_C000A0
CODE_C000D3:
	jsr	GenSprTick			; Genesis: OAM mirror -> sprite table (frame complete)
	jsr	GenVblPrepare			; Genesis: convert VRAM/inline queues to DMA list
	clr.b	(W+$D4).w
	move.b	(W+$90).w, d0
	cmpi.b	#$01, d0
	beq.s	CODE_C000E7
	cmpi.b	#$02, d0
	bne.s	CODE_C000E4
	subq.b	#1, (W+$91).w
	beq.s	CODE_C000F9
CODE_C000E4:
	bra.s	CODE_C000A0

; start a task: SP = its initial stack, jump to its entry
CODE_C000E7:
	lea	(W+$30).w, a0
	move.b	#$03, (a0,d1.w)
	move.b	d1, (W+$A0).w
	move.w	d1, d0
	lsr.w	#2, d0
	lea	TaskStackTops(pc), a1
	movea.l	(a1,d0.w), sp
	moveq	#0, d0				; entry = $32,x (little-endian)
	move.b	3(a0,d1.w), d0
	lsl.w	#8, d0
	move.b	2(a0,d1.w), d0
	bsr	TaskEntry			; a1 = 68k routine for SNES entry d0
	lea	(W).w, a5			; D = 0
	moveq	#0, d0
	moveq	#0, d2
	jmp	(a1)

; resume a sleeping task where it yielded
CODE_C000F9:
	lea	(W+$30).w, a0
	move.b	#$03, (a0,d1.w)
	move.b	d1, (W+$A0).w
	move.w	d1, d0
	lsr.w	#2, d0
	lea	(TASK_SP68).l, a1
	movea.l	(a1,d0.w), sp
	movem.l	(sp)+, d1-d2/a5			; PLD PLP PLY PLX
	rts

; yield if the frame is already over
CODE_C00109:
	tst.b	(W+$D4).w
	bne.s	CODE_C00114
	rts

; sleep one frame (state 2, counter 1)
CODE_C00114:
	movem.l	d1-d2/a5, -(sp)
	move.w	#$0102, d0
	bra.s	CODE_C0012C

; sleep A frames
CODE_C00121:
	movem.l	d1-d2/a5, -(sp)
	andi.w	#$00FF, d0
	lsl.w	#8, d0
	move.b	#$02, d0
CODE_C0012C:
	moveq	#0, d1
	move.b	(W+$A0).w, d1
	lea	(W+$30).w, a0
	move.b	d0, (a0,d1.w)			; STA $30,x (16-bit, little-endian)
	lsr.w	#8, d0
	move.b	d0, 1(a0,d1.w)
	move.w	sp, d0				; TSC : STA $34,x (68k SP low word)
	move.b	d0, 4(a0,d1.w)
	lsr.w	#8, d0
	move.b	d0, 5(a0,d1.w)
	move.w	d1, d0
	lsr.w	#2, d0
	lea	(TASK_SP68).l, a1
	move.l	sp, (a1,d0.w)
	lea	(MAIN_STACK_TOP).l, sp
	bra	CODE_C000C5

; restart the current task at entry $2C
CODE_C00140:
	lea	(W).w, a5
	lea	(MAIN_STACK_TOP).l, sp
	moveq	#0, d1
	move.b	(W+$A0).w, d1
	lea	(W+$30).w, a0
	move.b	(W+$2C).w, 2(a0,d1.w)
	move.b	(W+$2D).w, 3(a0,d1.w)
	move.b	#$01, (a0,d1.w)
	bra	CODE_C000C5

; create a task in slot X with entry $2C
CODE_C0015B:
	lea	(W+$30).w, a0
	move.b	(W+$2C).w, 2(a0,d1.w)
	move.b	(W+$2D).w, 3(a0,d1.w)
	move.b	#$01, (a0,d1.w)
	rts

; stop tasks in slots $40-$90
CODE_C00170:
	clr.b	(W+$40).w
	clr.b	(W+$50).w
	clr.b	(W+$60).w
	clr.b	(W+$70).w
	clr.b	(W+$80).w
	clr.b	(W+$90).w
	rts

; stop the task in slot X
CODE_C00189:
	lea	(W+$30).w, a0
	clr.b	(a0,d1.w)
	rts

; end the current task
CODE_C00198:
	lea	(MAIN_STACK_TOP).l, sp
	lea	(W).w, a5
	moveq	#0, d1
	move.b	(W+$A0).w, d1
	lea	(W+$30).w, a0
	clr.b	(a0,d1.w)
	bra	CODE_C000C5


TaskStackTops:					; 68k stack top per slot (x/16)
	dc.l	TASK_STACKS+TASK_STACK_SIZE*1, TASK_STACKS+TASK_STACK_SIZE*2
	dc.l	TASK_STACKS+TASK_STACK_SIZE*3, TASK_STACKS+TASK_STACK_SIZE*4
	dc.l	TASK_STACKS+TASK_STACK_SIZE*5, TASK_STACKS+TASK_STACK_SIZE*6
	dc.l	TASK_STACKS+TASK_STACK_SIZE*7

; d0.w = SNES entry address (bank C0) -> a1 = 68k routine (unknown -> trap)
TaskEntry:
	andi.l	#$FFFF, d0
	ori.l	#$00C00000, d0
	jsr	GenCodePtr
	movea.l	a0, a1
	rts

; CODE_C039C7: level PPU mode (mode 1, BG3 priority, map/tile bases).
; On the Genesis only the $C6 shadow matters; the plane layout is fixed.
CODE_C039C7:
	move.b	#$09, (W+$C6).w
	rts

; CODE_C039EB: reset scroll and screen-effect shadows
CODE_C039EB:
	clr.w	(W+$AE).w
	clr.w	(W+$B0).w
	clr.w	(W+$B2).w
	clr.w	(W+$B4).w
	clr.w	(W+$B6).w
	clr.w	(W+$B8).w
	move.b	#$09, (W+$C6).w
	clr.b	(W+$C3).w
	clr.b	(W+$C4).w
	clr.b	(W+$C5).w
	clr.b	(W+$C1).w
	clr.b	(W+$C2).w
	clr.b	(W+$BC).w
	clr.b	(W+$BD).w
	clr.b	(W+$BE).w
	clr.b	(W+$BF).w
	clr.b	(W+$C0).w
	move.b	#$17, (W+$BA).w
	clr.b	(W+$BB).w
	clr.b	(W+$C8).w
	rts
