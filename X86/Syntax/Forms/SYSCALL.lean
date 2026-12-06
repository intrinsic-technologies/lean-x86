-- Generated from data/instruction/SYSCALL.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.SYSCALL where
  | SYSCALL
  deriving Repr, BEq, Inhabited

def Forms.SYSCALL.xedForm : Forms.SYSCALL → XedForm
  | .SYSCALL => .SYSCALL

def Forms.SYSCALL.encodingFits : Forms.SYSCALL → Bool
  | .SYSCALL  => true

end X86.Syntax
