-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Cache%3A%3APrefetch_By_Address)
import X86.Runtime
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

class Cache.Prefetch_By_Address.Binding (σ : Type) where
  call (linear_address : Bits 64) (level : Int) (is_code is_vector exclusive : Bool) :
    Runtime.SpecM Empty (State σ) (Unit)

attribute [nospecialize] Cache.Prefetch_By_Address.Binding

variable {σ : Type}

variable
  [X86.Helpers.Cache.Prefetch_By_Address.Binding σ]

def Cache.Prefetch_By_Address
    (linear_address : Bits 64) (level : Int) (is_code is_vector exclusive : Bool) :
    Runtime.SpecM Exception (State σ) Unit := do
  Runtime.assert (level in {0..3})

  Runtime.liftNoSourceException (Cache.Prefetch_By_Address.Binding.call linear_address level is_code is_vector exclusive)

end X86.Helpers
