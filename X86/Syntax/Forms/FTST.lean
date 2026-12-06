-- Generated from data/instruction/FTST.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.FTST where
  | FTST
  deriving Repr, BEq, Inhabited

def Forms.FTST.xedForm : Forms.FTST → XedForm
  | .FTST => .FTST

def Forms.FTST.encodingFits : Forms.FTST → Bool
  | .FTST  => true

end X86.Syntax
