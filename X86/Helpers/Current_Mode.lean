-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Current_Mode)
import X86.Runtime
import X86.Helpers.Execution_Mode
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

variable {σ : Type}

def Current_Mode  : Runtime.SpecM Exception (State σ) (Execution_Mode) := do
  if ((← CR0.PE) == 0b0) then
    return Execution_Mode.Real_Address_Mode
  else
    if ((← get).IA32_EFER.LMA == 0b1) then
      return Execution_Mode.IA32e_Mode
    else
      if ((← RFLAGS.VM) == 0b1) then
        return Execution_Mode.Virtual_8086_Mode
      else
        return Execution_Mode.Protected_Mode

end X86.Helpers
