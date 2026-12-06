-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=IA32_CET)
import X86.Runtime
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

variable {σ : Type}

def IA32_CET (cpl : Int) : Runtime.SpecM Exception (State σ) (IA32_U_CET_Type) := do
  Runtime.assert (cpl in {0..3})

  return (← (do if cpl == 3 then pure (← get).IA32_U_CET else pure (← get).IA32_S_CET))

def IA32_CET_write
    (cpl : Int) (value : IA32_U_CET_Type) :
    Runtime.SpecM Exception (State σ) Unit := do
  Runtime.assert (cpl in {0..3})

  if (cpl == 3) then
    modify ({ · with IA32_U_CET := value })
  else
    modify ({ · with IA32_S_CET := value })

end X86.Helpers
