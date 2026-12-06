-- Generated from data/instruction/PSLLDQ.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.PSLLDQ where
  | PSLLDQ_XMMdq_IMMb (reg0 : Registers.XMM) (imm0 : Immediate)
  deriving Repr, BEq, Inhabited

def Forms.PSLLDQ.xedForm : Forms.PSLLDQ → XedForm
  | .PSLLDQ_XMMdq_IMMb _ _ => .PSLLDQ_XMMdq_IMMb

def Forms.PSLLDQ.encodingFits : Forms.PSLLDQ → Bool
  | .PSLLDQ_XMMdq_IMMb _ imm0 => imm0.encodingFits

end X86.Syntax
