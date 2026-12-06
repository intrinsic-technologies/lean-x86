-- Generated from data/instruction/RDMSR.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.RDMSR where
  | RDMSR
  deriving Repr, BEq, Inhabited

def Forms.RDMSR.xedForm : Forms.RDMSR → XedForm
  | .RDMSR => .RDMSR

def Forms.RDMSR.encodingFits : Forms.RDMSR → Bool
  | .RDMSR  => true

end X86.Syntax
