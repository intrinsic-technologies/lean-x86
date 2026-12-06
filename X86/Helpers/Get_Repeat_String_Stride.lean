-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Get_Repeat_String_Stride)
import X86.Runtime
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

class Get_Repeat_String_Stride.Binding (σ : Type) where
  call (operand_size count : Int) :
    ReaderT (State σ) (Except (Runtime.Error Empty)) (Int)

attribute [nospecialize] Get_Repeat_String_Stride.Binding

variable {σ : Type}

variable
  [X86.Helpers.Get_Repeat_String_Stride.Binding σ]

def Get_Repeat_String_Stride
    (operand_size count : Int) :
    Runtime.SpecM Exception (State σ) (Int) := do
  Runtime.liftNoSourceException (liftM (Get_Repeat_String_Stride.Binding.call operand_size count (← get)))

end X86.Helpers
