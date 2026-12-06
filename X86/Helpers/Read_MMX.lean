-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Read_MMX)
import X86.Runtime
import X86.Helpers.F80_Type
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

variable {σ : Type}

def Read_MMX (rrr : Bits 3) : Runtime.SpecM Exception (State σ) (Bits 64) := do
  return F80_Type.Mantissa (← FP87.get (Unsigned rrr))

end X86.Helpers
