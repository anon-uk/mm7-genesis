# unit525 notes

- All routines assume D = current object (a5) for direct-page operands; the shard has no D annotation.
- Widths: from shard annotations, corrected by immediate-operand sizes (LDA.b/#.w etc.); the annotation of not-run code assumes JSL/JSR preserve widths, which is false for some callees, so states after a call are only exact where an immediate pins them.
- Entry widths: blocks with no annotation use the width at their callers/branch sources (shards c0..d8 scanned); stub entry points with no caller in the shards default to A8 X8: CODE_C27369, CODE_C273AB, CODE_C27489
- Flags: callee flag results (JSL/JSR then BEQ/BCS/BMI/BVS) are taken straight from the 68k flags the ported callee leaves (carry/zero convention); CODE_C15DB5 is followed by BVS in CODE_C22C31 (V as a return flag, unported callee).
- BIT mem: value copied to d6 (A-width) and N/V/Z consumers use btst/and on d6; CMP/SBC carry sense inverted via bcc/bcs; flags that must survive intervening stores/INC are saved with move sr,d7 / move d7,ccr (or re-tested with tst when the setter was a register load).
- PHP/PLP produce no code (width tracking only); PHA/PLA at current width.
- $C273EA: flag N setter INC@C273E9 crossed label
- Jump table DATA_C27399_68k: entries copied from the disassembly dw list (offset X*2 into dc.l).
- Jump table DATA_C273CC_68k: entries copied from the disassembly dw list (offset X*2 into dc.l).
- Jump table DATA_C2748E_68k: entries copied from the disassembly dw list (offset X*2 into dc.l).
- Jump table DATA_C2749F_68k: entries copied from the disassembly dw list (offset X*2 into dc.l).
- Jump table DATA_C274C6_68k: entries copied from the disassembly dw list (offset X*2 into dc.l).
- Jump table DATA_C27543_68k: entries copied from the disassembly dw list (offset X*2 into dc.l).
- Jump table DATA_C2759B_68k: entries copied from the disassembly dw list (offset X*2 into dc.l).
