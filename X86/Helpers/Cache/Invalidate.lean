-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Cache%3A%3AInvalidate)
import X86.Runtime
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

class Cache.Invalidate.Binding (σ : Type) where
  call  :
    Runtime.SpecM Empty (State σ) (Unit)

attribute [nospecialize] Cache.Invalidate.Binding

variable {σ : Type}

variable
  [X86.Helpers.Cache.Invalidate.Binding σ]

def Cache.Invalidate  : Runtime.SpecM Exception (State σ) Unit := do
  Runtime.liftNoSourceException (Cache.Invalidate.Binding.call)

end X86.Helpers
