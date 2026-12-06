-- Generated from data/instruction/FPTAN.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.FPTAN where
  | FPTAN
  deriving Repr, BEq, Inhabited

def Forms.FPTAN.xedForm : Forms.FPTAN → XedForm
  | .FPTAN => .FPTAN

def Forms.FPTAN.encodingFits : Forms.FPTAN → Bool
  | .FPTAN  => true

end X86.Syntax
