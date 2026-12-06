-- Generated from data/instruction/LEAVE.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.LEAVE where
  | LEAVE
  deriving Repr, BEq, Inhabited

def Forms.LEAVE.xedForm : Forms.LEAVE → XedForm
  | .LEAVE => .LEAVE

def Forms.LEAVE.encodingFits : Forms.LEAVE → Bool
  | .LEAVE  => true

end X86.Syntax
