-- Generated from data/instruction/PMINSB-PMINSW.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.PMINSB where
  | PMINSW_MMXq_MEMq (reg0 : Registers.MMX) (mem0 : MemoryOperand)
  | PMINSW_MMXq_MMXq (reg0 : Registers.MMX) (reg1 : Registers.MMX)
  | PMINSW_XMMdq_MEMdq (reg0 : Registers.XMM) (mem0 : MemoryOperand)
  | PMINSW_XMMdq_XMMdq (reg0 : Registers.XMM) (reg1 : Registers.XMM)
  deriving Repr, BEq, Inhabited

def Forms.PMINSB.xedForm : Forms.PMINSB → XedForm
  | .PMINSW_MMXq_MEMq _ _ => .PMINSW_MMXq_MEMq
  | .PMINSW_MMXq_MMXq _ _ => .PMINSW_MMXq_MMXq
  | .PMINSW_XMMdq_MEMdq _ _ => .PMINSW_XMMdq_MEMdq
  | .PMINSW_XMMdq_XMMdq _ _ => .PMINSW_XMMdq_XMMdq

def Forms.PMINSB.encodingFits : Forms.PMINSB → Bool
  | .PMINSW_MMXq_MEMq _ mem0 => mem0.encodingFits
  | .PMINSW_MMXq_MMXq _ _ => true
  | .PMINSW_XMMdq_MEMdq _ mem0 => mem0.encodingFits
  | .PMINSW_XMMdq_XMMdq _ _ => true

end X86.Syntax
