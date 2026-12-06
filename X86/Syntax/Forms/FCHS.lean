-- Generated from data/instruction/FCHS.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.FCHS where
  | FCHS
  deriving Repr, BEq, Inhabited

def Forms.FCHS.xedForm : Forms.FCHS → XedForm
  | .FCHS => .FCHS

def Forms.FCHS.encodingFits : Forms.FCHS → Bool
  | .FCHS  => true

end X86.Syntax
