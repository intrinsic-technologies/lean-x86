-- Generated from data/instruction/FUCOM-FUCOMP-FUCOMPP.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.FUCOM where
  | FUCOMPP
  | FUCOMP_ST0_X87 (reg1 : Registers.X87)
  | FUCOM_ST0_X87 (reg1 : Registers.X87)
  deriving Repr, BEq, Inhabited

def Forms.FUCOM.xedForm : Forms.FUCOM → XedForm
  | .FUCOMPP => .FUCOMPP
  | .FUCOMP_ST0_X87 _ => .FUCOMP_ST0_X87
  | .FUCOM_ST0_X87 _ => .FUCOM_ST0_X87

def Forms.FUCOM.encodingFits : Forms.FUCOM → Bool
  | .FUCOMPP  => true
  | .FUCOMP_ST0_X87 _ => true
  | .FUCOM_ST0_X87 _ => true

end X86.Syntax
