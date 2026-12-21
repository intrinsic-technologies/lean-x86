-- Generated; do not edit.
import X86.Runtime
import X86.Helpers.Instruction_Context
import X86.Helpers.Report_General_Protection_Exception
import X86.Helpers.Report_Invalid_Opcode
import X86.Helpers.Std.Bits.Zero
import X86.Helpers.VMX_Operation_Type
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

variable {σ : Type}

def RDPMC_Faults (context : Instruction_Context) : Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  if ((← get).CPL != 0 and (← CR4.PCE) == 0b0 and (← get).VMX_Operation_Mode != VMX_Operation_Type.VMX_Non_Root) then
    liftM (Report_General_Protection_Exception (← Std.Bits.Zero 32))

end X86.Helpers
