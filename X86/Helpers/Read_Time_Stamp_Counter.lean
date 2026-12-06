-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Read_Time_Stamp_Counter)
import X86.Runtime
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

class Read_Time_Stamp_Counter.Binding (σ : Type) where
  call  :
    Runtime.SpecM Empty (State σ) (Bits 64)

attribute [nospecialize] Read_Time_Stamp_Counter.Binding

variable {σ : Type}

variable
  [X86.Helpers.Read_Time_Stamp_Counter.Binding σ]

def Read_Time_Stamp_Counter  : Runtime.SpecM Exception (State σ) (Bits 64) := do
  Runtime.liftNoSourceException (Read_Time_Stamp_Counter.Binding.call)

end X86.Helpers
