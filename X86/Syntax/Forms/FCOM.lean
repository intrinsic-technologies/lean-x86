-- Generated from data/instruction/FCOM-FCOMP-FCOMPP.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.FCOM where
  | FCOMPP
  | FCOMP_ST0_MEMm64real (mem0 : MemoryOperand)
  | FCOMP_ST0_MEMmem32real (mem0 : MemoryOperand)
  | FCOMP_ST0_X87 (reg1 : Registers.X87)
  | FCOMP_ST0_X87_DCD1 (reg1 : Registers.X87)
  | FCOMP_ST0_X87_DED0 (reg1 : Registers.X87)
  | FCOM_ST0_MEMm64real (mem0 : MemoryOperand)
  | FCOM_ST0_MEMmem32real (mem0 : MemoryOperand)
  | FCOM_ST0_X87 (reg1 : Registers.X87)
  | FCOM_ST0_X87_DCD0 (reg1 : Registers.X87)
  deriving Repr, BEq, Inhabited

def Forms.FCOM.xedForm : Forms.FCOM → XedForm
  | .FCOMPP => .FCOMPP
  | .FCOMP_ST0_MEMm64real _ => .FCOMP_ST0_MEMm64real
  | .FCOMP_ST0_MEMmem32real _ => .FCOMP_ST0_MEMmem32real
  | .FCOMP_ST0_X87 _ => .FCOMP_ST0_X87
  | .FCOMP_ST0_X87_DCD1 _ => .FCOMP_ST0_X87_DCD1
  | .FCOMP_ST0_X87_DED0 _ => .FCOMP_ST0_X87_DED0
  | .FCOM_ST0_MEMm64real _ => .FCOM_ST0_MEMm64real
  | .FCOM_ST0_MEMmem32real _ => .FCOM_ST0_MEMmem32real
  | .FCOM_ST0_X87 _ => .FCOM_ST0_X87
  | .FCOM_ST0_X87_DCD0 _ => .FCOM_ST0_X87_DCD0

def Forms.FCOM.encodingFits : Forms.FCOM → Bool
  | .FCOMPP  => true
  | .FCOMP_ST0_MEMm64real mem0 => mem0.encodingFits
  | .FCOMP_ST0_MEMmem32real mem0 => mem0.encodingFits
  | .FCOMP_ST0_X87 _ => true
  | .FCOMP_ST0_X87_DCD1 _ => true
  | .FCOMP_ST0_X87_DED0 _ => true
  | .FCOM_ST0_MEMm64real mem0 => mem0.encodingFits
  | .FCOM_ST0_MEMmem32real mem0 => mem0.encodingFits
  | .FCOM_ST0_X87 _ => true
  | .FCOM_ST0_X87_DCD0 _ => true

end X86.Syntax
