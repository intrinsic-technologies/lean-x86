-- Generated from data/instruction/FSINCOS.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.FSINCOS where
  | FSINCOS
  deriving Repr, BEq, Inhabited

def Forms.FSINCOS.xedForm : Forms.FSINCOS → XedForm
  | .FSINCOS => .FSINCOS

def Forms.FSINCOS.encodingFits : Forms.FSINCOS → Bool
  | .FSINCOS  => true

end X86.Syntax
