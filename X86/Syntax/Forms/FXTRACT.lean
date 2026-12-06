-- Generated from data/instruction/FXTRACT.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.FXTRACT where
  | FXTRACT
  deriving Repr, BEq, Inhabited

def Forms.FXTRACT.xedForm : Forms.FXTRACT → XedForm
  | .FXTRACT => .FXTRACT

def Forms.FXTRACT.encodingFits : Forms.FXTRACT → Bool
  | .FXTRACT  => true

end X86.Syntax
