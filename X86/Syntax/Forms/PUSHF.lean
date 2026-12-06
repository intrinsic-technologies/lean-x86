-- Generated from data/instruction/PUSHF-PUSHFD-PUSHFQ.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.PUSHF where
  | PUSHF
  | PUSHFQ
  deriving Repr, BEq, Inhabited

def Forms.PUSHF.xedForm : Forms.PUSHF → XedForm
  | .PUSHF => .PUSHF
  | .PUSHFQ => .PUSHFQ

def Forms.PUSHF.encodingFits : Forms.PUSHF → Bool
  | .PUSHF  => true
  | .PUSHFQ  => true

end X86.Syntax
