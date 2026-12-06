-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=FP87%3A%3APush)
import X86.Runtime
import X86.Helpers.FP87_Status_Type
import X86.Helpers.Std.Bits.Subtract_int
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

variable {σ : Type}

def FP87.Push  : Runtime.SpecM Exception (State σ) Unit := do
  FP87_Status.setTOP (← Std.Bits.Subtract_int (n := 3) (← FP87_Status.TOP) 1)

end X86.Helpers
