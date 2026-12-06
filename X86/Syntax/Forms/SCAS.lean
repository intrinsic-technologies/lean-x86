-- Generated from data/instruction/SCAS-SCASB-SCASW-SCASD.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.SCAS where
  | REPE_SCASB
  | REPE_SCASD
  | REPE_SCASQ
  | REPE_SCASW
  | REPNE_SCASB
  | REPNE_SCASD
  | REPNE_SCASQ
  | REPNE_SCASW
  | SCASB
  | SCASD
  | SCASQ
  | SCASW
  deriving Repr, BEq, Inhabited

def Forms.SCAS.xedForm : Forms.SCAS → XedForm
  | .REPE_SCASB => .REPE_SCASB
  | .REPE_SCASD => .REPE_SCASD
  | .REPE_SCASQ => .REPE_SCASQ
  | .REPE_SCASW => .REPE_SCASW
  | .REPNE_SCASB => .REPNE_SCASB
  | .REPNE_SCASD => .REPNE_SCASD
  | .REPNE_SCASQ => .REPNE_SCASQ
  | .REPNE_SCASW => .REPNE_SCASW
  | .SCASB => .SCASB
  | .SCASD => .SCASD
  | .SCASQ => .SCASQ
  | .SCASW => .SCASW

def Forms.SCAS.encodingFits : Forms.SCAS → Bool
  | .REPE_SCASB  => true
  | .REPE_SCASD  => true
  | .REPE_SCASQ  => true
  | .REPE_SCASW  => true
  | .REPNE_SCASB  => true
  | .REPNE_SCASD  => true
  | .REPNE_SCASQ  => true
  | .REPNE_SCASW  => true
  | .SCASB  => true
  | .SCASD  => true
  | .SCASQ  => true
  | .SCASW  => true

end X86.Syntax
