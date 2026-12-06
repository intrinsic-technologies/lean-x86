-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Read_Mask)
import X86.Runtime
import X86.Helpers.Std.Bits.All_Ones
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

variable {σ : Type}

def Read_Mask (rrr : Bits 3) : Runtime.SpecM Exception (State σ) (Bits 64) := do
  if (rrr == 0b000) then
    return (← Std.Bits.All_Ones 64)
  else
    return (← K.get (Unsigned rrr))

end X86.Helpers
