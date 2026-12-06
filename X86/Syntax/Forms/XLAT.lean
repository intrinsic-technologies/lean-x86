-- Generated from data/instruction/XLAT-XLATB.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.XLAT where
  | XLAT
  deriving Repr, BEq, Inhabited

def Forms.XLAT.xedForm : Forms.XLAT → XedForm
  | .XLAT => .XLAT

def Forms.XLAT.encodingFits : Forms.XLAT → Bool
  | .XLAT  => true

end X86.Syntax
