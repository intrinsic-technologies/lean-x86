-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=FP87_Class_Type)
import X86.Runtime

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

inductive FP87_Class_Type where
  | FP87_Class_Unsupported
  | FP87_Class_QNaN
  | FP87_Class_SNaN
  | FP87_Class_Normal
  | FP87_Class_Infinity
  | FP87_Class_Zero
  | FP87_Class_Denormal
  deriving Repr, DecidableEq, Inhabited

end X86.Helpers
