-- Generated from data/instruction/FSQRT.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.FSQRT where
  | FSQRT
  deriving Repr, BEq, Inhabited

def Forms.FSQRT.xedForm : Forms.FSQRT → XedForm
  | .FSQRT => .FSQRT

def Forms.FSQRT.encodingFits : Forms.FSQRT → Bool
  | .FSQRT  => true

end X86.Syntax
