#include <stdlib.h>
#include <stdio.h>
#include <string.h>
/* ======================================================================== */
/*                            MAIN 68K CORE                                 */
/* ======================================================================== */

extern int vdp_68k_irq_ack(int int_level);

#define m68ki_cpu m68k
#define MUL (7)

/* ======================================================================== */
/* ================================ INCLUDES ============================== */
/* ======================================================================== */

#ifndef BUILD_TABLES
#include "m68ki_cycles.h"
#endif

#include "m68kconf.h"
#include "m68kcpu.h"
#include "m68kops.h"

/* ======================================================================== */
/* ================================= DATA ================================= */
/* ======================================================================== */

#ifdef BUILD_TABLES
static unsigned char m68ki_cycles[0x10000];
#endif

static int irq_latency;

m68ki_cpu_core m68k;


/* ======================================================================== */
/* =============================== CALLBACKS ============================== */
/* ======================================================================== */

/* Default callbacks used if the callback hasn't been set yet, or if the
 * callback is set to NULL
 */

#if M68K_EMULATE_INT_ACK == OPT_ON
/* Interrupt acknowledge */
static int default_int_ack_callback(int int_level)
{
  CPU_INT_LEVEL = 0;
  return M68K_INT_ACK_AUTOVECTOR;
}
#endif

#if M68K_EMULATE_RESET == OPT_ON
/* Called when a reset instruction is executed */
static void default_reset_instr_callback(void)
{
}
#endif

#if M68K_TAS_HAS_CALLBACK == OPT_ON
/* Called when a tas instruction is executed */
static int default_tas_instr_callback(void)
{
  return 1; // allow writeback
}
#endif

#if M68K_EMULATE_FC == OPT_ON
/* Called every time there's bus activity (read/write to/from memory */
static void default_set_fc_callback(unsigned int new_fc)
{
}
#endif


/* ======================================================================== */
/* ================================= API ================================== */
/* ======================================================================== */

/* Access the internals of the CPU */
unsigned int m68k_get_reg(m68k_register_t regnum)
{
  switch(regnum)
  {
    case M68K_REG_D0:  return m68ki_cpu.dar[0];
    case M68K_REG_D1:  return m68ki_cpu.dar[1];
    case M68K_REG_D2:  return m68ki_cpu.dar[2];
    case M68K_REG_D3:  return m68ki_cpu.dar[3];
    case M68K_REG_D4:  return m68ki_cpu.dar[4];
    case M68K_REG_D5:  return m68ki_cpu.dar[5];
    case M68K_REG_D6:  return m68ki_cpu.dar[6];
    case M68K_REG_D7:  return m68ki_cpu.dar[7];
    case M68K_REG_A0:  return m68ki_cpu.dar[8];
    case M68K_REG_A1:  return m68ki_cpu.dar[9];
    case M68K_REG_A2:  return m68ki_cpu.dar[10];
    case M68K_REG_A3:  return m68ki_cpu.dar[11];
    case M68K_REG_A4:  return m68ki_cpu.dar[12];
    case M68K_REG_A5:  return m68ki_cpu.dar[13];
    case M68K_REG_A6:  return m68ki_cpu.dar[14];
    case M68K_REG_A7:  return m68ki_cpu.dar[15];
    case M68K_REG_PC:  return MASK_OUT_ABOVE_32(m68ki_cpu.pc);
    case M68K_REG_SR:  return  m68ki_cpu.t1_flag        |
                  (m68ki_cpu.s_flag << 11)              |
                   m68ki_cpu.int_mask                   |
                  ((m68ki_cpu.x_flag & XFLAG_SET) >> 4) |
                  ((m68ki_cpu.n_flag & NFLAG_SET) >> 4) |
                  ((!m68ki_cpu.not_z_flag) << 2)        |
                  ((m68ki_cpu.v_flag & VFLAG_SET) >> 6) |
                  ((m68ki_cpu.c_flag & CFLAG_SET) >> 8);
    case M68K_REG_SP:  return m68ki_cpu.dar[15];
    case M68K_REG_USP:  return m68ki_cpu.s_flag ? m68ki_cpu.sp[0] : m68ki_cpu.dar[15];
    case M68K_REG_ISP:  return m68ki_cpu.s_flag ? m68ki_cpu.dar[15] : m68ki_cpu.sp[4];
#if M68K_EMULATE_PREFETCH
    case M68K_REG_PREF_ADDR:  return m68ki_cpu.pref_addr;
    case M68K_REG_PREF_DATA:  return m68ki_cpu.pref_data;
#endif
    case M68K_REG_IR:  return m68ki_cpu.ir;
    default:      return 0;
  }
}

void m68k_set_reg(m68k_register_t regnum, unsigned int value)
{
  switch(regnum)
  {
    case M68K_REG_D0:  REG_D[0] = MASK_OUT_ABOVE_32(value); return;
    case M68K_REG_D1:  REG_D[1] = MASK_OUT_ABOVE_32(value); return;
    case M68K_REG_D2:  REG_D[2] = MASK_OUT_ABOVE_32(value); return;
    case M68K_REG_D3:  REG_D[3] = MASK_OUT_ABOVE_32(value); return;
    case M68K_REG_D4:  REG_D[4] = MASK_OUT_ABOVE_32(value); return;
    case M68K_REG_D5:  REG_D[5] = MASK_OUT_ABOVE_32(value); return;
    case M68K_REG_D6:  REG_D[6] = MASK_OUT_ABOVE_32(value); return;
    case M68K_REG_D7:  REG_D[7] = MASK_OUT_ABOVE_32(value); return;
    case M68K_REG_A0:  REG_A[0] = MASK_OUT_ABOVE_32(value); return;
    case M68K_REG_A1:  REG_A[1] = MASK_OUT_ABOVE_32(value); return;
    case M68K_REG_A2:  REG_A[2] = MASK_OUT_ABOVE_32(value); return;
    case M68K_REG_A3:  REG_A[3] = MASK_OUT_ABOVE_32(value); return;
    case M68K_REG_A4:  REG_A[4] = MASK_OUT_ABOVE_32(value); return;
    case M68K_REG_A5:  REG_A[5] = MASK_OUT_ABOVE_32(value); return;
    case M68K_REG_A6:  REG_A[6] = MASK_OUT_ABOVE_32(value); return;
    case M68K_REG_A7:  REG_A[7] = MASK_OUT_ABOVE_32(value); return;
    case M68K_REG_PC:  m68ki_jump(MASK_OUT_ABOVE_32(value)); return;
    case M68K_REG_SR:  m68ki_set_sr(value); return;
    case M68K_REG_SP:  REG_SP = MASK_OUT_ABOVE_32(value); return;
    case M68K_REG_USP:  if(FLAG_S)
                REG_USP = MASK_OUT_ABOVE_32(value);
              else
                REG_SP = MASK_OUT_ABOVE_32(value);
              return;
    case M68K_REG_ISP:  if(FLAG_S)
                REG_SP = MASK_OUT_ABOVE_32(value);
              else
                REG_ISP = MASK_OUT_ABOVE_32(value);
              return;
    case M68K_REG_IR:  REG_IR = MASK_OUT_ABOVE_16(value); return;
#if M68K_EMULATE_PREFETCH
    case M68K_REG_PREF_ADDR:  CPU_PREF_ADDR = MASK_OUT_ABOVE_32(value); return;
#endif
    default:      return;
  }
}

/* Set the callbacks */
#if M68K_EMULATE_INT_ACK == OPT_ON
void m68k_set_int_ack_callback(int  (*callback)(int int_level))
{
  CALLBACK_INT_ACK = callback ? callback : default_int_ack_callback;
}
#endif

#if M68K_EMULATE_RESET == OPT_ON
void m68k_set_reset_instr_callback(void  (*callback)(void))
{
  CALLBACK_RESET_INSTR = callback ? callback : default_reset_instr_callback;
}
#endif

#if M68K_TAS_HAS_CALLBACK == OPT_ON
void m68k_set_tas_instr_callback(int  (*callback)(void))
{
  CALLBACK_TAS_INSTR = callback ? callback : default_tas_instr_callback;
}
#endif

#if M68K_EMULATE_FC == OPT_ON
void m68k_set_fc_callback(void  (*callback)(unsigned int new_fc))
{
  CALLBACK_SET_FC = callback ? callback : default_set_fc_callback;
}
#endif

#ifdef LOGERROR

extern void error(char *format, ...);
extern uint16 v_counter;
#endif

/* ASG: rewrote so that the int_level is a mask of the IPL0/IPL1/IPL2 bits */
/* KS: Modified so that IPL* bits match with mask positions in the SR
 *     and cleaned out remenants of the interrupt controller.
 */
void m68k_update_irq(unsigned int mask)
{
  /* Update IRQ level */
  CPU_INT_LEVEL |= (mask << 8);
  
#ifdef LOGERROR
  error("[%d(%d)][%d(%d)] m68k IRQ Level = %d(0x%02x) (%x)\n", v_counter, m68k.cycles/3420, m68k.cycles, m68k.cycles%3420,CPU_INT_LEVEL>>8,FLAG_INT_MASK,m68k_get_reg(M68K_REG_PC));
#endif
}

void m68k_set_irq(unsigned int int_level)
{
  /* Set IRQ level */
  CPU_INT_LEVEL = int_level << 8;
  
#ifdef LOGERROR
  error("[%d(%d)][%d(%d)] m68k IRQ Level = %d(0x%02x) (%x)\n", v_counter, m68k.cycles/3420, m68k.cycles, m68k.cycles%3420,CPU_INT_LEVEL>>8,FLAG_INT_MASK,m68k_get_reg(M68K_REG_PC));
#endif
}

/* IRQ latency (Fatal Rewind, Sesame's Street Counting Cafe)*/
void m68k_set_irq_delay(unsigned int int_level)
{
  /* Prevent reentrance */
  if (!irq_latency)
  {
    /* This is always triggered from MOVE instructions (VDP CTRL port write) */
    /* We just make sure this is not a MOVE.L instruction as we could be in */
    /* the middle of its execution (first memory write).                   */
    if ((REG_IR & 0xF000) != 0x2000)
    {
      /* Finish executing current instruction */
      USE_CYCLES(CYC_INSTRUCTION[REG_IR]);

      /* One instruction delay before interrupt */
      irq_latency = 1;
      m68ki_trace_t1() /* auto-disable (see m68kcpu.h) */
      m68ki_use_data_space() /* auto-disable (see m68kcpu.h) */
      REG_IR = m68ki_read_imm_16();
      m68ki_instruction_jump_table[REG_IR]();
      m68ki_exception_if_trace() /* auto-disable (see m68kcpu.h) */
      irq_latency = 0;
    }

    /* Set IRQ level */
    CPU_INT_LEVEL = int_level << 8;
  }
  
#ifdef LOGERROR
  error("[%d(%d)][%d(%d)] m68k IRQ Level = %d(0x%02x) (%x)\n", v_counter, m68k.cycles/3420, m68k.cycles, m68k.cycles%3420,CPU_INT_LEVEL>>8,FLAG_INT_MASK,m68k_get_reg(M68K_REG_PC));
#endif

  /* Check interrupt mask to process IRQ  */
  m68ki_check_interrupts(); /* Level triggered (IRQ) */
}

void m68k_run(unsigned int cycles) 
{
  /* Make sure CPU is not already ahead */
  if (m68k.cycles >= cycles)
  {
    return;
  }

  /* Check interrupt mask to process IRQ if needed */
  m68ki_check_interrupts();

  /* Make sure we're not stopped */
  if (CPU_STOPPED)
  {
    m68k.cycles = cycles;
    return;
  }

  /* Set aimed cycle count for current CPU execution frame */
  m68k.cycle_end = cycles;

  /* Return point for when we have an address error (TODO: use goto) */
  m68ki_set_address_error_trap() /* auto-disable (see m68kcpu.h) */

#ifdef LOGERROR
  error("[%d][%d] m68k run to %d cycles (%x), irq mask = %x (%x)\n", v_counter, m68k.cycles, cycles, m68k.pc,FLAG_INT_MASK, CPU_INT_LEVEL);
#endif

  while (m68k.cycles < cycles)
  {
    /* Set tracing according to T1. */
    m68ki_trace_t1() /* auto-disable (see m68kcpu.h) */

    /* Set the address space for reads */
    m68ki_use_data_space() /* auto-disable (see m68kcpu.h) */

#ifdef HOOK_CPU
    /* Trigger execution hook */
    if (UNLIKELY(cpu_hook))
      cpu_hook(HOOK_M68K_E, 0, REG_PC, 0);
#endif

    /* MM7 port: PC history ring buffer */
    { extern unsigned int mm7_pchist[4096]; extern unsigned int mm7_pcpos;
      static unsigned int last; unsigned int pc = REG_PC & 0xFFFFFF;
      int bad = pc >= 0x400000 && pc < 0xFF0000, lastbad = last >= 0x400000 && last < 0xFF0000;
      { /* MM7 port: MM7_WATCH=hex work-RAM offset: log "PC value" of every change */
        extern uint8 work_ram[0x10000]; static int wa = -2, lv = -1; static FILE *wf;
        if (wa == -2) { char *e = getenv("MM7_WATCH"); wa = e ? (int)strtol(e, 0, 16) : -1;
          if (wa >= 0) wf = fopen(getenv("MM7_WATCHLOG") ? getenv("MM7_WATCHLOG") : "watch.txt", "w"); }
        if (wa >= 0 && wf) { int v = work_ram[(wa & 0xFFFF) ^ 1]; if (v != lv) { fprintf(wf, "%06X %02X\n", last, v); fflush(wf); lv = v; } } }
      { /* MM7 port: MM7_NOOAM=lo-hi (hex work-RAM offsets, e.g. 8700-891F): undo every CPU write
           to that range after each instruction (= writes discarded); MM7_NOOAMLOG lists writer PCs */
        extern uint8 work_ram[0x10000]; static int nlo = -2, nhi; static uint8 snap[0x10000]; static FILE *nf;
        static unsigned char seen[0x200000];
        if (nlo == -2) { char *e = getenv("MM7_NOOAM"); nlo = -1;
          if (e && sscanf(e, "%x-%x", &nlo, &nhi) == 2) { nlo &= 0xFFFE; nhi |= 1; memcpy(snap, work_ram, sizeof snap);
            if (getenv("MM7_NOOAMLOG")) nf = fopen(getenv("MM7_NOOAMLOG"), "w"); } else nlo = -1; }
        if (nlo >= 0 && memcmp(work_ram + nlo, snap + nlo, nhi - nlo + 1)) {
          if (nf && getenv("MM7_NOOAMADDR")) { int o; for (o = nlo; o <= nhi; o++) if (work_ram[o] != snap[o])
              fprintf(nf, "%06X %04X %02X\n", last, (o ^ 1) - 0x8000, work_ram[o]); }
          else if (nf && last < 0x400000 && !seen[last >> 1]) { seen[last >> 1] = 1; fprintf(nf, "%06X\n", last); fflush(nf); }
          memcpy(work_ram + nlo, snap + nlo, nhi - nlo + 1); } }
      { /* MM7 port: MM7_OAMREAD=lo-hi (hex work-RAM offsets): CPU reads of that range return a
           stale byte (MM7_OAMFILL, hex; default 00) unless the instruction's PC is in MM7_OAMALLOW
           ("a-b,c-d", hex); MM7_OAMLOG lists the PCs of the substituted reads. Writes are untouched. */
        extern unsigned int mm7_curpc, mm7_olo, mm7_ohi; extern int mm7_oinit;
        extern unsigned int mm7_r8(unsigned int), mm7_r16(unsigned int);
        mm7_curpc = pc;
        if (mm7_oinit == 0) { char *e = getenv("MM7_OAMREAD"); mm7_oinit = -1;
          if (e && sscanf(e, "%x-%x", &mm7_olo, &mm7_ohi) == 2) mm7_oinit = 1; }
        if (mm7_oinit == 1 && m68k.memory_map[0xff].read8 != mm7_r8) {
          m68k.memory_map[0xff].read8 = mm7_r8; m68k.memory_map[0xff].read16 = mm7_r16; } }
      { /* MM7 port: MM7_PCLOG=hex,hex,... (up to 8 PCs) MM7_PCLOGF=file: one line per execution of
           those PCs: "PC tick($D1) A0 D0 D1 D6 D5 D7" (hex) */
        extern uint8 work_ram[0x10000]; static int np = -1; static unsigned int pcs[8]; static FILE *pf;
        if (np < 0) { char *e = getenv("MM7_PCLOG"); np = 0;
          while (e && *e && np < 8 && sscanf(e, "%x", &pcs[np]) == 1) { np++; e = strchr(e, ','); if (!e) break; e++; }
          if (np) pf = fopen(getenv("MM7_PCLOGF") ? getenv("MM7_PCLOGF") : "pclog.txt", "w"); if (!pf) np = 0; }
        if (np) { int i; for (i = 0; i < np; i++) if (pc == pcs[i])
          fprintf(pf, "%06X %02X %08X %08X %08X %08X %08X %08X\n", pc, work_ram[0x80D1 ^ 1], REG_A[0], REG_D[0], REG_D[1], REG_D[6], REG_D[5], REG_D[7]); } }
      if (pc != last && !(bad && lastbad)) mm7_pchist[mm7_pcpos++ & 4095] = pc; last = pc;
      { extern unsigned int *mm7_prof; static unsigned int lpc, lcyc;   /* cycles (incl. DMA stalls) per address */
        if (mm7_prof) { int dc = (int)m68k.cycles - (int)lcyc; if (lpc < 0x400000 && dc > 0 && dc < 2000000) mm7_prof[lpc >> 1] += dc; lpc = pc; lcyc = m68k.cycles; } } }

    /* Decode next instruction */
    REG_IR = m68ki_read_imm_16();

    /* 68K bus access refresh delay (Mega Drive / Genesis specific) */
    if (m68k.cycles >= m68k.refresh_cycles)
    {
      m68k.refresh_cycles = m68k.cycles + (128*7);
      m68k.cycles += (2*7);
    }

    /* Execute instruction */
    m68ki_instruction_jump_table[REG_IR]();
    USE_CYCLES(CYC_INSTRUCTION[REG_IR]);

    /* Trace m68k_exception, if necessary */
    m68ki_exception_if_trace(); /* auto-disable (see m68kcpu.h) */
  }

  /* Reset aimed cycle count to indicate end of CPU execution frame */
  m68k.cycle_end = 0;
}

int m68k_cycles(void)
{
  return CYC_INSTRUCTION[REG_IR];
}

void m68k_init(void)
{
#ifdef BUILD_TABLES
  static uint emulation_initialized = 0;

  /* The first call to this function initializes the opcode handler jump table */
  if(!emulation_initialized)
  {
    m68ki_build_opcode_table();
    emulation_initialized = 1;
  }
#endif

#ifdef M68K_OVERCLOCK_SHIFT
  m68k.cycle_ratio = 1 << M68K_OVERCLOCK_SHIFT;
#endif

#if M68K_EMULATE_INT_ACK == OPT_ON
  m68k_set_int_ack_callback(NULL);
#endif
#if M68K_EMULATE_RESET == OPT_ON
  m68k_set_reset_instr_callback(NULL);
#endif
#if M68K_TAS_HAS_CALLBACK == OPT_ON
  m68k_set_tas_instr_callback(NULL);
#endif
#if M68K_EMULATE_FC == OPT_ON
  m68k_set_fc_callback(NULL);
#endif
}

/* Pulse the RESET line on the CPU */
void m68k_pulse_reset(void)
{
  /* Clear all stop levels */
  CPU_STOPPED = 0;
#if M68K_EMULATE_ADDRESS_ERROR
  CPU_RUN_MODE = RUN_MODE_BERR_AERR_RESET;
#endif

  /* Turn off tracing */
  FLAG_T1 = 0;
  m68ki_clear_trace()

  /* Interrupt mask to level 7 */
  FLAG_INT_MASK = 0x0700;
  CPU_INT_LEVEL = 0;
  irq_latency = 0;

  /* Go to supervisor mode */
  m68ki_set_s_flag(SFLAG_SET);

  /* Invalidate the prefetch queue */
#if M68K_EMULATE_PREFETCH
  /* Set to arbitrary number since our first fetch is from 0 */
  CPU_PREF_ADDR = 0x1000;
#endif /* M68K_EMULATE_PREFETCH */

  /* Read the initial stack pointer and program counter */
  m68ki_jump(0);
  REG_SP = m68ki_read_imm_32();
  REG_PC = m68ki_read_imm_32();
  m68ki_jump(REG_PC);

#if M68K_EMULATE_ADDRESS_ERROR
  CPU_RUN_MODE = RUN_MODE_NORMAL;
#endif

  USE_CYCLES(CYC_EXCEPTION[EXCEPTION_RESET]);

  /* Synchronize 68k bus refresh mechanism (Mega Drive / Genesis specific) */
  m68k.refresh_cycles = ((m68k.cycles / (128*7)) * (128*7)) + 128*7;
}

void m68k_pulse_halt(void)
{
  /* Pulse the HALT line on the CPU */
  CPU_STOPPED |= STOP_LEVEL_HALT;
}

void m68k_clear_halt(void)
{
  /* Clear the HALT line on the CPU */
  CPU_STOPPED &= ~STOP_LEVEL_HALT;
}

/* ======================================================================== */
/* ============================== END OF FILE ============================= */
/* ======================================================================== */

/* MM7 port: OAM read substitution (see MM7_OAMREAD in the instruction hook) */
unsigned int mm7_curpc, mm7_olo, mm7_ohi; int mm7_oinit;
static unsigned int mm7_al[32][2]; static int mm7_nal = -1, mm7_fill; static FILE *mm7_olf;
static unsigned char mm7_oseen[0x800000];
static int mm7_ostale(void)
{
  int i;
  if (mm7_nal < 0) { char *e = getenv("MM7_OAMALLOW"), *f = getenv("MM7_OAMFILL"); mm7_nal = 0;
    while (e && *e && mm7_nal < 32 && sscanf(e, "%x-%x", &mm7_al[mm7_nal][0], &mm7_al[mm7_nal][1]) == 2) {
      mm7_nal++; e = strchr(e, ','); if (!e) break; e++; }
    mm7_fill = f ? (int)strtol(f, 0, 16) : 0;
    if (getenv("MM7_OAMLOG")) mm7_olf = fopen(getenv("MM7_OAMLOG"), "w"); }
  for (i = 0; i < mm7_nal; i++) if (mm7_curpc >= mm7_al[i][0] && mm7_curpc <= mm7_al[i][1]) return 0;
  if (mm7_olf && !mm7_oseen[mm7_curpc >> 1]) { mm7_oseen[mm7_curpc >> 1] = 1; fprintf(mm7_olf, "%06X\n", mm7_curpc); fflush(mm7_olf); }
  return 1;
}
unsigned int mm7_r8(unsigned int a)
{
  extern uint8 work_ram[0x10000]; unsigned int o = a & 0xffff;
  if (o >= mm7_olo && o <= mm7_ohi && mm7_ostale()) return mm7_fill;
  return READ_BYTE(work_ram, o);
}
unsigned int mm7_r16(unsigned int a)
{
  extern uint8 work_ram[0x10000]; unsigned int o = a & 0xfffe;
  if (o + 1 >= mm7_olo && o <= mm7_ohi && mm7_ostale()) return mm7_fill * 0x101;
  return *(uint16 *)(work_ram + o);
}
