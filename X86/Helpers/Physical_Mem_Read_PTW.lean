-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Physical_Mem_Read_PTW)
import X86.Runtime
import X86.Helpers.Paging_Level_Type
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

class Physical_Mem_Read_PTW.Binding (σ : Type) where
  call (la pa : Bits 64) (size : Int) (pat : Bits 3) (level : Paging_Level_Type) :
    Runtime.SpecM Exception (State σ) (Bits size)

attribute [nospecialize] Physical_Mem_Read_PTW.Binding

variable {σ : Type}

variable
  [X86.Helpers.Physical_Mem_Read_PTW.Binding σ]

def Physical_Mem_Read_PTW
    (la pa : Bits 64) (size : Int) (pat : Bits 3) (level : Paging_Level_Type) :
    Runtime.SpecM Exception (State σ) (Bits size) := do
  Runtime.assert (0 ≤ size)

  try
    Physical_Mem_Read_PTW.Binding.call la pa size pat level
  catch
    | .raised (.Exception_Info exception) =>
      Runtime.assert ((exception).vector in {0..255})
      throw (.raised (.Exception_Info exception))
    | error => throw error

end X86.Helpers
