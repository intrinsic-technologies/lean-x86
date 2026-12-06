-- Generated from data/instruction/CMC.xml; do not edit.
-- Description: data/sdm/CMC.docbook
-- Complements the CF flag in the EFLAGS register.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?instr=CMC)
import X86.Runtime
import X86.Helpers.Instruction_Context
import X86.Helpers.Report_Invalid_Opcode
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86

variable {σ : Type}

def Instructions.Operations.CMC  : Runtime.SpecM Exception (State σ) Unit := do
  RFLAGS.setCF (~~~ (← RFLAGS.CF))

def Instructions.CMC
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  Instructions.Operations.CMC

end X86
