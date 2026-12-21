-- Generated; do not edit.
import X86.Runtime
import X86.Helpers.Instruction_Context
import X86.Helpers.Report_Invalid_Opcode
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

variable {σ : Type}

def RSM_Faults (context : Instruction_Context) : Runtime.SpecM Exception (State σ) Unit := do
  if (context.lock_prefix_present or not (← get).«SMM::In_SMM») then
    liftM (Report_Invalid_Opcode)

end X86.Helpers
