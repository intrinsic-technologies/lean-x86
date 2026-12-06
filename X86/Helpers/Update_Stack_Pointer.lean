-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Update_Stack_Pointer)
import X86.Runtime
import X86.Helpers.Registers
import X86.Helpers.Segment
import X86.Helpers.Stack_Address_Size
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

variable {σ : Type}

variable
  [X86.Accelerate (X86.Helpers.Is_64Bit_Code_Segment.source (σ := σ))]

def Update_Stack_Pointer
    (new_ss : Segment) (new_rsp : Bits 64) :
    Runtime.SpecM Exception (State σ) Unit := do
  Runtime.assert (← Runtime.readInitialized new_ss.is_stack)
  modify ({ · with SS := new_ss })
  if ((← Stack_Address_Size new_ss) == 16) then
    let mut RSP_target ← RSP
    RSP_target := (assignSlice RSP_target 0 16 new_rsp[0 +: 16])
    RSP_write RSP_target
  else
    RSP_write new_rsp

end X86.Helpers
