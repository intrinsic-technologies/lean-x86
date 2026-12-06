-- Generated from data/instruction/MOVS-MOVSB-MOVSW-MOVSD-MOVSQ.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.MOVS where
  | MOVSB
  | MOVSD
  | MOVSQ
  | MOVSW
  | REP_MOVSB
  | REP_MOVSD
  | REP_MOVSQ
  | REP_MOVSW
  deriving Repr, BEq, Inhabited

def Forms.MOVS.xedForm : Forms.MOVS → XedForm
  | .MOVSB => .MOVSB
  | .MOVSD => .MOVSD
  | .MOVSQ => .MOVSQ
  | .MOVSW => .MOVSW
  | .REP_MOVSB => .REP_MOVSB
  | .REP_MOVSD => .REP_MOVSD
  | .REP_MOVSQ => .REP_MOVSQ
  | .REP_MOVSW => .REP_MOVSW

def Forms.MOVS.encodingFits : Forms.MOVS → Bool
  | .MOVSB  => true
  | .MOVSD  => true
  | .MOVSQ  => true
  | .MOVSW  => true
  | .REP_MOVSB  => true
  | .REP_MOVSD  => true
  | .REP_MOVSQ  => true
  | .REP_MOVSW  => true

end X86.Syntax
