-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Memory_Load_Fence)
import X86.Runtime
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

class Memory_Load_Fence.Binding (σ : Type) where
  call  :
    Runtime.SpecM Empty (State σ) (Unit)

attribute [nospecialize] Memory_Load_Fence.Binding

variable {σ : Type}

variable
  [X86.Helpers.Memory_Load_Fence.Binding σ]

def Memory_Load_Fence  : Runtime.SpecM Exception (State σ) Unit := do
  Runtime.liftNoSourceException (Memory_Load_Fence.Binding.call)

end X86.Helpers
