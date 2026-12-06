-- Generated from data/instruction/INS-INSB-INSW-INSD.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.INS where
  | INSB
  | INSD
  | INSW
  | REP_INSB
  | REP_INSD
  | REP_INSW
  deriving Repr, BEq, Inhabited

def Forms.INS.xedForm : Forms.INS → XedForm
  | .INSB => .INSB
  | .INSD => .INSD
  | .INSW => .INSW
  | .REP_INSB => .REP_INSB
  | .REP_INSD => .REP_INSD
  | .REP_INSW => .REP_INSW

def Forms.INS.encodingFits : Forms.INS → Bool
  | .INSB  => true
  | .INSD  => true
  | .INSW  => true
  | .REP_INSB  => true
  | .REP_INSD  => true
  | .REP_INSW  => true

end X86.Syntax
