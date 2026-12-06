-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Cache%3A%3AWriteback)
import X86.Runtime
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

class Cache.Writeback.Binding (σ : Type) where
  call (invalidate : Bool) :
    Runtime.SpecM Empty (State σ) (Unit)

attribute [nospecialize] Cache.Writeback.Binding

variable {σ : Type}

variable
  [X86.Helpers.Cache.Writeback.Binding σ]

def Cache.Writeback (invalidate : Bool) : Runtime.SpecM Exception (State σ) Unit := do
  Runtime.liftNoSourceException (Cache.Writeback.Binding.call invalidate)

end X86.Helpers
