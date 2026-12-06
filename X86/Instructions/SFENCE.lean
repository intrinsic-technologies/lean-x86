-- Generated from data/instruction/SFENCE.xml; do not edit.
-- Description: data/sdm/SFENCE.docbook
-- Orders processor execution relative to all memory stores prior to the SFENCE instruction.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?instr=SFENCE)
import X86.Runtime
import X86.Helpers.Instruction_Context
import X86.Helpers.Memory_Store_Fence
import X86.Helpers.Report_Invalid_Opcode
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86

variable {σ : Type}

variable
  [X86.Helpers.Memory_Store_Fence.Binding σ]

def Instructions.Operations.SFENCE  : Runtime.SpecM Exception (State σ) Unit := do
  Memory_Store_Fence

def Instructions.SFENCE
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  if context.osz_prefix_present then
    liftM (Report_Invalid_Opcode)

  if (context.rep_prefix != 0) then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  Instructions.Operations.SFENCE

end X86
