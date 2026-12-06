-- Generated from data/instruction/OUTS-OUTSB-OUTSW-OUTSD.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.OUTS where
  | OUTSB
  | OUTSD
  | OUTSW
  | REP_OUTSB
  | REP_OUTSD
  | REP_OUTSW
  deriving Repr, BEq, Inhabited

def Forms.OUTS.xedForm : Forms.OUTS → XedForm
  | .OUTSB => .OUTSB
  | .OUTSD => .OUTSD
  | .OUTSW => .OUTSW
  | .REP_OUTSB => .REP_OUTSB
  | .REP_OUTSD => .REP_OUTSD
  | .REP_OUTSW => .REP_OUTSW

def Forms.OUTS.encodingFits : Forms.OUTS → Bool
  | .OUTSB  => true
  | .OUTSD  => true
  | .OUTSW  => true
  | .REP_OUTSB  => true
  | .REP_OUTSD  => true
  | .REP_OUTSW  => true

end X86.Syntax
