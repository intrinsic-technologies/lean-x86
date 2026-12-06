-- Generated from data/instruction/FYL2X.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.FYL2X where
  | FYL2X
  deriving Repr, BEq, Inhabited

def Forms.FYL2X.xedForm : Forms.FYL2X → XedForm
  | .FYL2X => .FYL2X

def Forms.FYL2X.encodingFits : Forms.FYL2X → Bool
  | .FYL2X  => true

end X86.Syntax
