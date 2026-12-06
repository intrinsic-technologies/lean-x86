-- Generated; do not edit.
import X86.Runtime
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

class Emulate_RCPSS.Binding (σ : Type) where
  call (x : Bits 32) :
    ReaderT (State σ) (Except (Runtime.Error Empty)) (Bits 32)

attribute [nospecialize] Emulate_RCPSS.Binding

class Emulate_RSQRTSS.Binding (σ : Type) where
  call (x : Bits 32) :
    ReaderT (State σ) (Except (Runtime.Error Empty)) (Bits 32)

attribute [nospecialize] Emulate_RSQRTSS.Binding

variable {σ : Type}

variable
  [X86.Helpers.Emulate_RCPSS.Binding σ]
  [X86.Helpers.Emulate_RSQRTSS.Binding σ]

def Emulate_RCPSS (x : Bits 32) : Runtime.SpecM Exception (State σ) (Bits 32) := do
  Runtime.liftNoSourceException (liftM (Emulate_RCPSS.Binding.call x (← get)))

def Emulate_RSQRTSS (x : Bits 32) : Runtime.SpecM Exception (State σ) (Bits 32) := do
  Runtime.liftNoSourceException (liftM (Emulate_RSQRTSS.Binding.call x (← get)))

end X86.Helpers
