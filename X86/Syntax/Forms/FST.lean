-- Generated from data/instruction/FST-FSTP.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.FST where
  | FSTPNCE_X87_ST0 (reg0 : Registers.X87)
  | FSTP_MEMm64real_ST0 (mem0 : MemoryOperand)
  | FSTP_MEMmem32real_ST0 (mem0 : MemoryOperand)
  | FSTP_MEMmem80real_ST0 (mem0 : MemoryOperand)
  | FSTP_X87_ST0 (reg0 : Registers.X87)
  | FSTP_X87_ST0_DFD0 (reg0 : Registers.X87)
  | FSTP_X87_ST0_DFD1 (reg0 : Registers.X87)
  | FST_MEMm64real_ST0 (mem0 : MemoryOperand)
  | FST_MEMmem32real_ST0 (mem0 : MemoryOperand)
  | FST_X87_ST0 (reg0 : Registers.X87)
  deriving Repr, BEq, Inhabited

def Forms.FST.xedForm : Forms.FST → XedForm
  | .FSTPNCE_X87_ST0 _ => .FSTPNCE_X87_ST0
  | .FSTP_MEMm64real_ST0 _ => .FSTP_MEMm64real_ST0
  | .FSTP_MEMmem32real_ST0 _ => .FSTP_MEMmem32real_ST0
  | .FSTP_MEMmem80real_ST0 _ => .FSTP_MEMmem80real_ST0
  | .FSTP_X87_ST0 _ => .FSTP_X87_ST0
  | .FSTP_X87_ST0_DFD0 _ => .FSTP_X87_ST0_DFD0
  | .FSTP_X87_ST0_DFD1 _ => .FSTP_X87_ST0_DFD1
  | .FST_MEMm64real_ST0 _ => .FST_MEMm64real_ST0
  | .FST_MEMmem32real_ST0 _ => .FST_MEMmem32real_ST0
  | .FST_X87_ST0 _ => .FST_X87_ST0

def Forms.FST.encodingFits : Forms.FST → Bool
  | .FSTPNCE_X87_ST0 _ => true
  | .FSTP_MEMm64real_ST0 mem0 => mem0.encodingFits
  | .FSTP_MEMmem32real_ST0 mem0 => mem0.encodingFits
  | .FSTP_MEMmem80real_ST0 mem0 => mem0.encodingFits
  | .FSTP_X87_ST0 _ => true
  | .FSTP_X87_ST0_DFD0 _ => true
  | .FSTP_X87_ST0_DFD1 _ => true
  | .FST_MEMm64real_ST0 mem0 => mem0.encodingFits
  | .FST_MEMmem32real_ST0 mem0 => mem0.encodingFits
  | .FST_X87_ST0 _ => true

end X86.Syntax
