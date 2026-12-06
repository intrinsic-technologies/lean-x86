-- Generated from data/instruction/PMOVMSKB.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.PMOVMSKB where
  | PMOVMSKB_GPR32_MMXq (reg0 : Registers.GPR32) (reg1 : Registers.MMX)
  | PMOVMSKB_GPR32_XMMdq (reg0 : Registers.GPR32) (reg1 : Registers.XMM)
  deriving Repr, BEq, Inhabited

def Forms.PMOVMSKB.xedForm : Forms.PMOVMSKB → XedForm
  | .PMOVMSKB_GPR32_MMXq _ _ => .PMOVMSKB_GPR32_MMXq
  | .PMOVMSKB_GPR32_XMMdq _ _ => .PMOVMSKB_GPR32_XMMdq

def Forms.PMOVMSKB.encodingFits : Forms.PMOVMSKB → Bool
  | .PMOVMSKB_GPR32_MMXq _ _ => true
  | .PMOVMSKB_GPR32_XMMdq _ _ => true

end X86.Syntax
