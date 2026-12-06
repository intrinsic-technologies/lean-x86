-- Generated from data/instruction/FPREM.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.FPREM where
  | FPREM
  deriving Repr, BEq, Inhabited

def Forms.FPREM.xedForm : Forms.FPREM → XedForm
  | .FPREM => .FPREM

def Forms.FPREM.encodingFits : Forms.FPREM → Bool
  | .FPREM  => true

end X86.Syntax
