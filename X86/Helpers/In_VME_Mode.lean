-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=In_VME_Mode)
import X86.Runtime
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

variable {σ : Type}

def In_VME_Mode  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← CR0.PE) == 0b1 and (← RFLAGS.VM) == 0b1 and (← CR4.VME) == 0b1

end X86.Helpers
