-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Write_Mask)
import X86.Runtime
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

variable {σ : Type}

def Write_Mask (rrr : Bits 3) (value : Bits 64) : Runtime.SpecM Exception (State σ) Unit := do
  K.set (Unsigned rrr) value

end X86.Helpers
