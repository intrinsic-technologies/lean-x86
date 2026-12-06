-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=VM_Exit)
import X86.Runtime
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

class VM_Exit.Binding (σ : Type) where
  call (basic_exit_reason : Bits 16) :
    Runtime.SpecM Exception (State σ) Empty

attribute [nospecialize] VM_Exit.Binding

variable {σ : Type}

variable
  [X86.Helpers.VM_Exit.Binding σ]

def VM_Exit (basic_exit_reason : Bits 16) : Runtime.SpecM Exception (State σ) Unit := do
  try
    nomatch (← VM_Exit.Binding.call basic_exit_reason)
  catch
    | .raised (.Exception_Info exception) =>
      Runtime.assert ((exception).vector in {0..255})
      throw (.raised (.Exception_Info exception))
    | error => throw error

end X86.Helpers
