-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=IO_Write)
import X86.Runtime
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

class IO_Write.Binding (σ : Type) where
  call (port : Bits 32) (size : Int) (value : Bits size) :
    Runtime.SpecM Empty (State σ) (Unit)

attribute [nospecialize] IO_Write.Binding

variable {σ : Type}

variable
  [X86.Helpers.IO_Write.Binding σ]

def IO_Write
    (port : Bits 32) (size : Int) (value : Bits size) :
    Runtime.SpecM Exception (State σ) Unit := do
  Runtime.assert (0 ≤ size)

  Runtime.liftNoSourceException (IO_Write.Binding.call port size value)

end X86.Helpers
