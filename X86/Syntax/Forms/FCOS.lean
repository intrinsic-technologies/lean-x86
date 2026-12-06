-- Generated from data/instruction/FCOS.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.FCOS where
  | FCOS
  deriving Repr, BEq, Inhabited

def Forms.FCOS.xedForm : Forms.FCOS → XedForm
  | .FCOS => .FCOS

def Forms.FCOS.encodingFits : Forms.FCOS → Bool
  | .FCOS  => true

end X86.Syntax
