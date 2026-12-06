-- Generated from data/instruction/FXAM.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.FXAM where
  | FXAM
  deriving Repr, BEq, Inhabited

def Forms.FXAM.xedForm : Forms.FXAM → XedForm
  | .FXAM => .FXAM

def Forms.FXAM.encodingFits : Forms.FXAM → Bool
  | .FXAM  => true

end X86.Syntax
