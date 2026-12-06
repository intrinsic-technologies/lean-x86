-- Generated from data/instruction/FSCALE.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.FSCALE where
  | FSCALE
  deriving Repr, BEq, Inhabited

def Forms.FSCALE.xedForm : Forms.FSCALE → XedForm
  | .FSCALE => .FSCALE

def Forms.FSCALE.encodingFits : Forms.FSCALE → Bool
  | .FSCALE  => true

end X86.Syntax
