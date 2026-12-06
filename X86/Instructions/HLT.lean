-- Generated from data/instruction/HLT.xml; do not edit.
-- Description: data/sdm/HLT.docbook
-- Stops instruction execution and places the processor in a HALT state.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?instr=HLT)
import X86.Runtime
import X86.Helpers.Instruction_Context
import X86.Helpers.Report_General_Protection_Exception
import X86.Helpers.Report_Invalid_Opcode
import X86.Helpers.Std.Bits.Zero
import X86.Helpers.Thread_Status_Type
import X86.Helpers.VMX_Basic_Exit_Reasons
import X86.Helpers.VMX_Operation_Type
import X86.Helpers.VM_Exit
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86

variable {σ : Type}

variable
  [X86.Helpers.VM_Exit.Binding σ]
  [X86.VM_Exec_Controls1.Binding σ]

def Instructions.Operations.HLT  : Runtime.SpecM Exception (State σ) Unit := do
  modify ({ · with Thread_Status := Thread_Status_Type.THREAD_HALTED })

def Instructions.HLT
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  if ((← get).VMX_Operation_Mode == VMX_Operation_Type.VMX_Non_Root) then
    if ((← VM_Exec_Controls1).HLT_Exiting == 0b1) then
      VM_Exit VMX_EXIT_HLT

  if ((← get).CPL != 0) then
    liftM (Report_General_Protection_Exception (← Std.Bits.Zero 32))

  modify ({ · with Next_IP := ip })

  Instructions.Operations.HLT

end X86
