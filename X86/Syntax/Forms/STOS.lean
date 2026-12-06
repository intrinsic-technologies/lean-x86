-- Generated from data/instruction/STOS-STOSB-STOSW-STOSD-STOSQ.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.STOS where
  | REP_STOSB
  | REP_STOSD
  | REP_STOSQ
  | REP_STOSW
  | STOSB
  | STOSD
  | STOSQ
  | STOSW
  deriving Repr, BEq, Inhabited

def Forms.STOS.xedForm : Forms.STOS → XedForm
  | .REP_STOSB => .REP_STOSB
  | .REP_STOSD => .REP_STOSD
  | .REP_STOSQ => .REP_STOSQ
  | .REP_STOSW => .REP_STOSW
  | .STOSB => .STOSB
  | .STOSD => .STOSD
  | .STOSQ => .STOSQ
  | .STOSW => .STOSW

def Forms.STOS.encodingFits : Forms.STOS → Bool
  | .REP_STOSB  => true
  | .REP_STOSD  => true
  | .REP_STOSQ  => true
  | .REP_STOSW  => true
  | .STOSB  => true
  | .STOSD  => true
  | .STOSQ  => true
  | .STOSW  => true

end X86.Syntax
