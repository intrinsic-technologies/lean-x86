-- Generated from data/instruction/FINIT-FNINIT.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.FINIT where
  | FNINIT
  deriving Repr, BEq, Inhabited

def Forms.FINIT.xedForm : Forms.FINIT → XedForm
  | .FNINIT => .FNINIT

def Forms.FINIT.encodingFits : Forms.FINIT → Bool
  | .FNINIT  => true

end X86.Syntax
