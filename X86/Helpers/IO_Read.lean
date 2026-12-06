-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=IO_Read)
import X86.Runtime
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

class IO_Read.Binding (σ : Type) where
  call (port : Bits 32) (size : Int) :
    Runtime.SpecM Empty (State σ) (Bits size)

attribute [nospecialize] IO_Read.Binding

variable {σ : Type}

variable
  [X86.Helpers.IO_Read.Binding σ]

def IO_Read (port : Bits 32) (size : Int) : Runtime.SpecM Exception (State σ) (Bits size) := do
  Runtime.assert (0 ≤ size)

  Runtime.liftNoSourceException (IO_Read.Binding.call port size)

end X86.Helpers
