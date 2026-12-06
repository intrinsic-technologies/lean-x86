-- Generated from data/instruction/FLD1-FLDL2T-FLDL2E-FLDPI-FLDLG2-FLDLN2-FLDZ.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.FLD1 where
  | FLD1
  | FLDL2E
  | FLDL2T
  | FLDLG2
  | FLDLN2
  | FLDPI
  | FLDZ
  deriving Repr, BEq, Inhabited

def Forms.FLD1.xedForm : Forms.FLD1 → XedForm
  | .FLD1 => .FLD1
  | .FLDL2E => .FLDL2E
  | .FLDL2T => .FLDL2T
  | .FLDLG2 => .FLDLG2
  | .FLDLN2 => .FLDLN2
  | .FLDPI => .FLDPI
  | .FLDZ => .FLDZ

def Forms.FLD1.encodingFits : Forms.FLD1 → Bool
  | .FLD1  => true
  | .FLDL2E  => true
  | .FLDL2T  => true
  | .FLDLG2  => true
  | .FLDLN2  => true
  | .FLDPI  => true
  | .FLDZ  => true

end X86.Syntax
