-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Check_New_TSS)
import X86.Runtime
import X86.Helpers.Segment
import X86.Helpers.Task_Switch_Initiator
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

class Check_New_TSS.Binding (σ : Type) where
  call (new_task : Segment) (initiator : Task_Switch_Initiator) :
    Runtime.SpecM Exception (State σ) (Unit)

attribute [nospecialize] Check_New_TSS.Binding

variable {σ : Type}

variable
  [X86.Helpers.Check_New_TSS.Binding σ]

def Check_New_TSS
    (new_task : Segment) (initiator : Task_Switch_Initiator) :
    Runtime.SpecM Exception (State σ) Unit := do
  try
    Check_New_TSS.Binding.call new_task initiator
  catch
    | .raised (.Exception_Info exception) =>
      Runtime.assert ((exception).vector in {0..255})
      throw (.raised (.Exception_Info exception))
    | error => throw error

end X86.Helpers
