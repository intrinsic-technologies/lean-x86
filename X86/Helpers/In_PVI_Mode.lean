-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=In_PVI_Mode)
import X86.Runtime
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

variable {σ : Type}

def In_PVI_Mode  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← CR0.PE) == 0b1 and (← RFLAGS.VM) == 0b0 and (← get).CPL == 3 and (← CR4.PVI) == 0b1

end X86.Helpers
