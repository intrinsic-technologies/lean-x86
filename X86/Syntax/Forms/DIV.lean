-- Generated from data/instruction/DIV.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.DIV where
  | DIV_GPR8 (reg0 : Registers.GPR8)
  | DIV_GPRv (reg0 : Registers.GPRv)
  | DIV_MEMb (mem0 : MemoryOperand)
  | DIV_MEMv (mem0 : MemoryOperand)
  deriving Repr, BEq, Inhabited

def Forms.DIV.xedForm : Forms.DIV → XedForm
  | .DIV_GPR8 _ => .DIV_GPR8
  | .DIV_GPRv _ => .DIV_GPRv
  | .DIV_MEMb _ => .DIV_MEMb
  | .DIV_MEMv _ => .DIV_MEMv

def Forms.DIV.encodingFits : Forms.DIV → Bool
  | .DIV_GPR8 _ => true
  | .DIV_GPRv _ => true
  | .DIV_MEMb mem0 => mem0.encodingFits
  | .DIV_MEMv mem0 => mem0.encodingFits

end X86.Syntax
