-- Generated from data/instruction/FPATAN.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.FPATAN where
  | FPATAN
  deriving Repr, BEq, Inhabited

def Forms.FPATAN.xedForm : Forms.FPATAN → XedForm
  | .FPATAN => .FPATAN

def Forms.FPATAN.encodingFits : Forms.FPATAN → Bool
  | .FPATAN  => true

end X86.Syntax
