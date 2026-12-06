-- Generated from data/instruction/FABS.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.FABS where
  | FABS
  deriving Repr, BEq, Inhabited

def Forms.FABS.xedForm : Forms.FABS → XedForm
  | .FABS => .FABS

def Forms.FABS.encodingFits : Forms.FABS → Bool
  | .FABS  => true

end X86.Syntax
