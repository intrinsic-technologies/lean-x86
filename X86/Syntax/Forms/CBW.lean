-- Generated from data/instruction/CBW-CWDE-CDQE.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.CBW where
  | CBW
  | CDQE
  | CWDE
  deriving Repr, BEq, Inhabited

def Forms.CBW.xedForm : Forms.CBW → XedForm
  | .CBW => .CBW
  | .CDQE => .CDQE
  | .CWDE => .CWDE

def Forms.CBW.encodingFits : Forms.CBW → Bool
  | .CBW  => true
  | .CDQE  => true
  | .CWDE  => true

end X86.Syntax
