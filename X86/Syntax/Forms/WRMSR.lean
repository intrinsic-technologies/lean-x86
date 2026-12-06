-- Generated from data/instruction/WRMSR.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.WRMSR where
  | WRMSR
  deriving Repr, BEq, Inhabited

def Forms.WRMSR.xedForm : Forms.WRMSR → XedForm
  | .WRMSR => .WRMSR

def Forms.WRMSR.encodingFits : Forms.WRMSR → Bool
  | .WRMSR  => true

end X86.Syntax
