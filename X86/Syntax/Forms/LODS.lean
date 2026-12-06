-- Generated from data/instruction/LODS-LODSB-LODSW-LODSD-LODSQ.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.LODS where
  | LODSB
  | LODSD
  | LODSQ
  | LODSW
  | REP_LODSB
  | REP_LODSD
  | REP_LODSQ
  | REP_LODSW
  deriving Repr, BEq, Inhabited

def Forms.LODS.xedForm : Forms.LODS → XedForm
  | .LODSB => .LODSB
  | .LODSD => .LODSD
  | .LODSQ => .LODSQ
  | .LODSW => .LODSW
  | .REP_LODSB => .REP_LODSB
  | .REP_LODSD => .REP_LODSD
  | .REP_LODSQ => .REP_LODSQ
  | .REP_LODSW => .REP_LODSW

def Forms.LODS.encodingFits : Forms.LODS → Bool
  | .LODSB  => true
  | .LODSD  => true
  | .LODSQ  => true
  | .LODSW  => true
  | .REP_LODSB  => true
  | .REP_LODSD  => true
  | .REP_LODSQ  => true
  | .REP_LODSW  => true

end X86.Syntax
