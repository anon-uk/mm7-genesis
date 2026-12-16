; ---------------------------------------------------------------------------
; Debug build only (MM7_DEBUG=1): stage select shown at power-on, before the game
; boots. Left/Right picks NORMAL GAME or stage $00-$0D, Up/Down the checkpoint
; (START, CHECKPOINT n, BOSS = the stage's last checkpoint, its boss room), Start
; begins. The choice is kept in DBG_STAGE / DBG_CP; GenDebugStage (called where a
; new game sets stage 0, CODE_C00C49) replaces the stage number, GenDebugCp (end of
; CODE_C00C81, which clears $0B74) sets the checkpoint once. $FF = normal game.
; ---------------------------------------------------------------------------
DBG_STAGE	equ	SRAM7F+$FBBE		; byte (unused SRAM, see HANDOFF)
DBG_WDCNT	equ	SRAM7F+$FBB4		; word: v-blanks without a game tick
DBG_WDTICK	equ	SRAM7F+$FBB6		; byte: last tick ($D1) seen
DBG_GAVE	equ	SRAM7F+$FBBC		; word: weapon slots given by GenDebugCheat (bit n = slot n)
DBG_CP		equ	SRAM7F+$FBBF		; byte: checkpoint, bit 7 = not yet applied
DBG_NSTAGE	equ	14			; stages $00-$0D ($0E/$0F start nothing on the SNES)

GenDebugStage:
	move.b	d0, -(sp)
	move.b	(DBG_STAGE).l, d0
	bmi.s	GenDebugStage_x
	move.b	d0, (W+$0B73).w
	beq.s	GenDebugStage_x
	clr.b	(W+$0B79).w			; not the intro: no intro-stage flag
GenDebugStage_x:
	move.b	(sp)+, d0
	rts

GenDebugCp:					; after CODE_C00C81 clears $0B74
	tst.b	(DBG_CP).l
	bpl.s	GenDebugCp_x			; nothing pending (or already used)
	btst	#6, (DBG_CP).l			; LIGHT LAB: stage state 4 = CODE_C00D8F,
	beq.s	GenDebugCp_cp			; the stage-clear path (CODE_C00DB2 ->
	clr.b	(DBG_CP).l			; CODE_C05B30 A=0: lab + weapon get)
	move.b	#$04, (W+$E0).w
	rts
GenDebugCp_cp:
	andi.b	#$7F, (DBG_CP).l
	move.b	(DBG_CP).l, (W+$0B74).w
GenDebugCp_x:	rts

; Last checkpoint (boss room) per stage $00-$0D
DbgCpMax:	dc.b	1, 2, 2, 2, 2, 2, 2, 2, 2, 0, 3, 3, 2, 3
	even
DebugMenu:					; after VdpInit; interrupts off, display off
	movem.l	d0-d7/a0-a6, -(sp)
	lea	(VDP_CTRL).l, a5
	lea	(VDP_DATA).l, a6
	VRAM_W	$0020				; font at tile 1
	lea	DebugFont, a0
	move.w	#(DebugFont_end-DebugFont)/4-1, d0
DebugMenu_f:	move.l	(a0)+, (a6)
	dbf	d0, DebugMenu_f
	CRAM_W	$0000
	move.w	#$0000, (a6)
	move.w	#$0EEE, (a6)
	lea	DbgTxtTitle, a0
	move.w	#6*64+12, d1
	bsr	DbgPrint
	lea	DbgTxtHelp, a0
	move.w	#20*64+4, d1
	bsr	DbgPrint
	lea	DbgTxtHelp3, a0
	move.w	#21*64+4, d1
	bsr	DbgPrint
	lea	DbgTxtHelp2, a0
	move.w	#22*64+4, d1
	bsr	DbgPrint
	move.w	#$8144, (a5)			; display on, no interrupts
	moveq	#-1, d6				; choice: -1 = normal game
	moveq	#0, d5				; checkpoint
	moveq	#-1, d7				; previous pad (all held: wait for a release)
DebugMenu_l:
	lea	DbgTxtBlank, a0
	move.w	#13*64+4, d1
	bsr	DbgPrint
	move.w	d6, d0
	addq.w	#1, d0
	add.w	d0, d0
	add.w	d0, d0
	lea	DbgTxtTab, a0
	movea.l	(a0,d0.w), a0
	move.w	#13*64+4, d1
	bsr	DbgPrint
	lea	DbgTxtBlank, a0			; checkpoint line
	move.w	#15*64+4, d1
	bsr	DbgPrint
	tst.w	d6
	bmi.s	DebugMenu_nocp
	lea	DbgCpStart, a0
	tst.w	d5
	beq.s	DebugMenu_cp
	lea	DbgCpBoss, a0
	lea	DbgCpMax, a1
	cmp.b	(a1,d6.w), d5
	beq.s	DebugMenu_cp
	lea	DbgCpLab, a0
	bhi.s	DebugMenu_cp			; past the boss room: the lab
	lea	DbgCpN, a0			; patch the digit in a RAM copy
	lea	(GEN_OBJBUF).l, a1		; (unused before the game starts)
	movea.l	a1, a2
DebugMenu_cpc:	move.b	(a0)+, (a1)+
	bne.s	DebugMenu_cpc
	move.b	d5, d0
	addi.b	#'0', d0
	move.b	d0, 13(a2)
	movea.l	a2, a0
DebugMenu_cp:	move.w	#15*64+4, d1
	bsr	DbgPrint
DebugMenu_nocp:
	bsr	DbgVbl
	bsr	DbgPad				; d0 = held (active high)
	move.b	d0, d1
	not.b	d7
	and.b	d7, d1				; d1 = newly pressed
	move.b	d0, d7
	btst	#7, d1
	bne.s	DebugMenu_go
	btst	#0, d1				; Up: checkpoint - 1
	beq.s	DebugMenu_u
	subq.w	#1, d5
	bpl.s	DebugMenu_u
	moveq	#0, d5
DebugMenu_u:
	btst	#1, d1				; Down: checkpoint + 1 (up to the boss room)
	beq.s	DebugMenu_d
	tst.w	d6
	bmi.s	DebugMenu_d
	lea	DbgCpMax, a1
	moveq	#0, d0
	move.b	(a1,d6.w), d0
	cmpi.w	#1, d6				; stages 1-8 (Robot Masters): + the lab
	blo.s	DebugMenu_dm
	cmpi.w	#8, d6
	bhi.s	DebugMenu_dm
	addq.w	#1, d0
DebugMenu_dm:
	cmp.w	d0, d5
	bhs.s	DebugMenu_d
	addq.w	#1, d5
DebugMenu_d:
	btst	#2, d1				; Left: stage - 1
	beq.s	DebugMenu_n
	moveq	#0, d5
	subq.w	#1, d6
	cmpi.w	#-1, d6
	bge.s	DebugMenu_n
	moveq	#DBG_NSTAGE-1, d6
DebugMenu_n:
	btst	#3, d1				; Right: stage + 1
	beq	DebugMenu_l
	moveq	#0, d5
	addq.w	#1, d6
	cmpi.w	#DBG_NSTAGE, d6
	blt	DebugMenu_l
	moveq	#-1, d6
	bra	DebugMenu_l
DebugMenu_go:
	move.b	d6, (DBG_STAGE).l
	tst.w	d6
	bmi.s	DebugMenu_go2
	lea	DbgCpMax, a1
	cmp.b	(a1,d6.w), d5
	bls.s	DebugMenu_go2
	moveq	#$40, d5			; the lab (bit 6)
DebugMenu_go2:
	ori.b	#$80, d5			; pending until GenDebugCp
	move.b	d5, (DBG_CP).l
	clr.w	(DBG_GAVE).l			; no weapons given by the cheat yet
DebugMenu_rel:	bsr	DbgVbl			; wait for Start to be released
	bsr	DbgPad
	tst.b	d0
	bmi.s	DebugMenu_rel
	move.w	#$8104, (a5)
	jsr	VdpInit				; back to the state the game expects
	movem.l	(sp)+, d0-d7/a0-a6
	rts

DbgVbl:	move.w	(a5), d0			; wait for the start of v-blank
	btst	#3, d0
	bne.s	DbgVbl
DbgVbl_w:	move.w	(a5), d0
	btst	#3, d0
	beq.s	DbgVbl_w
	rts

; d0.b = pad 1 held, active high: bit 0 Up, 1 Down, 2 Left, 3 Right, 4 B, 5 C, 6 A, 7 Start
DbgPad:
	move.b	#$40, ($A10009).l
	move.b	#$40, ($A10003).l
	nop
	nop
	nop
	nop
	move.b	($A10003).l, d0
	move.b	#$00, ($A10003).l
	nop
	nop
	nop
	nop
	move.b	($A10003).l, d1
	move.b	#$40, ($A10003).l
	andi.b	#$3F, d0
	andi.b	#$30, d1
	lsl.b	#2, d1
	or.b	d1, d0
	not.b	d0
	rts

; a0 = text (ASCII 32-95, 0-terminated), d1 = cell (row*64+col) on plane A ($C000)
DbgPrint:
	moveq	#0, d3
	move.w	d1, d3
	add.w	d3, d3
	swap	d3
	ori.l	#$40000003, d3			; VRAM write at $C000 + cell*2
	move.l	d3, (a5)
	lea	DebugAscii, a1
DbgPrint_c:	moveq	#0, d0
	move.b	(a0)+, d0
	beq.s	DbgPrint_x
	subi.b	#32, d0
	move.b	(a1,d0.w), d0
	move.w	d0, (a6)
	bra.s	DbgPrint_c
DbgPrint_x:	rts

; ---- Crash report (debug build): Trap jumps here. Also reached from the v-blank
; watchdog when the game tick ($D1) has not changed for 10 s (TRAP_ADDR = $00FFFF80,
; frame = interrupted SR/PC).
DebugCrash:
	move.w	#$2700, sr
	lea	(MAIN_STACK_TOP).l, sp
	jsr	VdpInit
	lea	(VDP_CTRL).l, a5
	lea	(VDP_DATA).l, a6
	VRAM_W	$0020
	lea	DebugFont, a0
	move.w	#(DebugFont_end-DebugFont)/4-1, d0
DebugCrash_f:	move.l	(a0)+, (a6)
	dbf	d0, DebugCrash_f
	CRAM_W	$0000
	move.w	#$0008, (a6)			; dark red
	move.w	#$0EEE, (a6)
	lea	DbgTxtCrash, a0
	move.w	#3*64+4, d1
	bsr	DbgPrint
	lea	DbgTxtCode, a0
	move.w	#6*64+4, d1
	bsr	DbgPrint
	move.l	(TRAP_ADDR).l, d0
	move.w	#6*64+12, d1
	bsr	DbgHex8
	lea	DbgTxtFrame, a0
	move.w	#8*64+4, d1
	bsr	DbgPrint
	lea	(TRAP_FRAME).l, a2
	moveq	#4-1, d4
	move.w	#10*64+4, d1
DebugCrash_fr:	move.l	(a2)+, d0
	bsr	DbgHex8
	addi.w	#9, d1
	dbf	d4, DebugCrash_fr
	lea	DbgTxtStage, a0
	move.w	#13*64+4, d1
	bsr	DbgPrint
	moveq	#0, d0
	move.b	(W+$0B73).w, d0
	move.w	#13*64+12, d1
	bsr	DbgHex2
	lea	DbgTxtX, a0
	move.w	#15*64+4, d1
	bsr	DbgPrint
	move.b	(W+$0C06).w, d0			; Mega Man X (16-bit, little-endian)
	lsl.w	#8, d0
	move.b	(W+$0C05).w, d0
	move.w	#15*64+12, d1
	bsr	DbgHex4
	lea	DbgTxtY, a0
	move.w	#16*64+4, d1
	bsr	DbgPrint
	move.b	(W+$0C09).w, d0
	lsl.w	#8, d0
	move.b	(W+$0C08).w, d0
	move.w	#16*64+12, d1
	bsr	DbgHex4
	lea	DbgTxtRegs, a0
	move.w	#18*64+4, d1
	bsr	DbgPrint
	lea	(TRAP_REGS).l, a2		; d0-d7 a0-a6, 4 per row
	moveq	#15-1, d4
	move.w	#19*64+4, d1
	moveq	#0, d5
DebugCrash_rg:	move.l	(a2)+, d0
	bsr	DbgHex8
	addi.w	#9, d1
	addq.w	#1, d5
	cmpi.w	#4, d5
	bne.s	DebugCrash_rn
	moveq	#0, d5
	addi.w	#64-36, d1
DebugCrash_rn:	dbf	d4, DebugCrash_rg
	move.w	#$8144, (a5)
DebugCrash_h:	bra.s	DebugCrash_h

; v-blank watchdog (debug build), called from VInt with registers saved
DbgWatch:
	bsr	DbgWrench
	move.b	(W+$D1).w, d0
	cmp.b	(DBG_WDTICK).l, d0
	beq.s	DbgWatch_same
	move.b	d0, (DBG_WDTICK).l
	clr.w	(DBG_WDCNT).l
	rts
DbgWatch_same:
	addq.w	#1, (DBG_WDCNT).l
	cmpi.w	#600, (DBG_WDCNT).l
	bhs.s	DbgWatch_hang
	rts
DbgWatch_hang:
	movea.l	(GEN_VSP).l, a0			; interrupted SR (word) + PC (long)
	lea	(TRAP_FRAME).l, a1
	move.l	(a0), (a1)+
	move.l	4(a0), (a1)+
	move.l	8(a0), (a1)+
	move.l	12(a0), (a1)+
	move.l	#$00FFFF80, (TRAP_ADDR).l
	jmp	DebugCrash

; d0 printed as hex at cell d1 (DbgHex8: 8 digits, DbgHex4: 4, DbgHex2: 2). Keeps d1.
DbgHex8:	moveq	#8-1, d2
	bra.s	DbgHex
DbgHex4:	swap	d0
	moveq	#4-1, d2
	bra.s	DbgHex
DbgHex2:	ror.l	#8, d0
	moveq	#2-1, d2
DbgHex:
	moveq	#0, d3
	move.w	d1, d3
	add.w	d3, d3
	swap	d3
	ori.l	#$40000003, d3
	move.l	d3, (a5)
DbgHex_d:	rol.l	#4, d0
	moveq	#$0F, d3
	and.w	d0, d3
	addq.w	#2, d3				; tile 2 = '0', tiles 12.. = 'A'..
	move.w	d3, (a6)
	dbf	d2, DbgHex_d
	rts

DbgTxtCrash:	dc.b	"CRASH - PLEASE REPORT THIS SCREEN",0
DbgTxtCode:	dc.b	"CODE",0
DbgTxtFrame:	dc.b	"FRAME - SR PC OR FAULT INFO",0
DbgTxtStage:	dc.b	"STAGE",0
DbgTxtX:	dc.b	"X",0
DbgTxtY:	dc.b	"Y",0
DbgTxtRegs:	dc.b	"D0-D7 A0-A6",0
	even
DbgTxtTab:
	dc.l	DbgS_N, DbgS_0, DbgS_1, DbgS_2, DbgS_3, DbgS_4, DbgS_5, DbgS_6
	dc.l	DbgS_7, DbgS_8, DbgS_9, DbgS_A, DbgS_B, DbgS_C, DbgS_D
DbgTxtTitle:	dc.b	"DEBUG - STAGE SELECT",0
DbgTxtHelp:	dc.b	"LEFT-RIGHT: STAGE   START: PLAY",0
DbgTxtHelp3:	dc.b	"UP-DOWN: CHECKPOINT BOSS LAB",0
DbgCpStart:	dc.b	"< START >",0
DbgCpBoss:	dc.b	"< BOSS >",0
DbgCpLab:	dc.b	"< LIGHT LAB - WEAPON GET >",0
DbgCpN:		dc.b	"< CHECKPOINT 0 >",0
DbgTxtHelp2:	dc.b	"FULL HP - NO HITS - 9 LIVES",0
DbgTxtBlank:	dc.b	"                                ",0
DbgS_N:	dc.b	"< NORMAL GAME >",0
DbgS_0:	dc.b	"< STAGE 00 INTRO >",0
DbgS_1:	dc.b	"< STAGE 01 FREEZE MAN >",0
DbgS_2:	dc.b	"< STAGE 02 CLOUD MAN >",0
DbgS_3:	dc.b	"< STAGE 03 JUNK MAN >",0
DbgS_4:	dc.b	"< STAGE 04 TURBO MAN >",0
DbgS_5:	dc.b	"< STAGE 05 SLASH MAN >",0
DbgS_6:	dc.b	"< STAGE 06 SHADE MAN >",0
DbgS_7:	dc.b	"< STAGE 07 BURST MAN >",0
DbgS_8:	dc.b	"< STAGE 08 SPRING MAN >",0
DbgS_9:	dc.b	"< STAGE 09 ROBOT MUSEUM >",0
DbgS_A:	dc.b	"< STAGE 0A WILY 1 >",0
DbgS_B:	dc.b	"< STAGE 0B WILY 2 >",0
DbgS_C:	dc.b	"< STAGE 0C WILY 3 >",0
DbgS_D:	dc.b	"< STAGE 0D WILY 4 >",0
	even
	include	"debugfont.asm"
	even

; DbgWrench (v-blank): the debug-mode wrench icon (sprite in GenMarginSat,
; bottom-left margin). Its tile is drawn in the brightest colour of sprite
; line 3, so no game colour has to be reserved. Rewritten every frame (VdpInit
; clears VRAM).
DbgWrench:
	movem.l	d0-d6/a0, -(sp)
	lea	(GEN_CRAMBUF+48*2+2).l, a0	; line 3, colours 1..14
	moveq	#1, d1				; d1 = index of the brightest
	moveq	#-1, d2				; d2 = its brightness
	moveq	#1, d3
DbgWrench_s:	move.w	(a0)+, d4			; Genesis colour ----BBB-GGG-RRR-
	moveq	#0, d0
	moveq	#3-1, d5
DbgWrench_c:	lsr.w	#1, d4
	move.w	d4, d6
	andi.w	#7, d6
	add.w	d6, d0				; d0 = R + G + B
	lsr.w	#3, d4
	dbf	d5, DbgWrench_c
	cmp.w	d2, d0
	ble.s	DbgWrench_n
	move.w	d0, d2
	move.w	d3, d1
DbgWrench_n:	addq.w	#1, d3
	cmpi.w	#15, d3
	blo.s	DbgWrench_s
	move.l	#$5A600003, (VDP_CTRL).l	; VRAM write $DA60 (WRENCH_TILE)
	lea	DbgWrenchBits(pc), a0
	moveq	#8-1, d3
DbgWrench_r:	move.b	(a0)+, d2			; 8 pixels, bit 7 = left
	moveq	#0, d0
	moveq	#8-1, d4
DbgWrench_p:	lsl.l	#4, d0
	add.b	d2, d2
	bcc.s	DbgWrench_0
	or.b	d1, d0
DbgWrench_0:	dbf	d4, DbgWrench_p
	move.l	d0, (VDP_DATA).l
	dbf	d3, DbgWrench_r
	movem.l	(sp)+, d0-d6/a0
	rts
DbgWrenchBits:					; wrench, head top right
	dc.b	%00000101
	dc.b	%00000111
	dc.b	%00001110
	dc.b	%00011100
	dc.b	%00111000
	dc.b	%01110000
	dc.b	%11100000
	dc.b	%01000000
	even
