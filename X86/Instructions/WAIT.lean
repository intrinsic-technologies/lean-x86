-- Generated from data/instruction/WAIT-FWAIT.xml; do not edit.
-- Description: data/sdm/WAIT-FWAIT.docbook
-- Causes the processor to check for and handle pending, unmasked, floating-point exceptions before
-- proceeding.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?instr=WAIT%2FFWAIT)
import X86.Runtime
import X86.Helpers.FP87.Check_For_Pending_Unmasked_Floating_Point_Exceptions
import X86.Helpers.Instruction_Context
import X86.Helpers.Report_Invalid_Opcode
import X86.Helpers.Report_Not_Available_Exception
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86

variable {σ : Type}

variable
  [X86.Helpers.Unimplemented_Feature.Binding σ]

def Instructions.Operations.FWAIT  : Runtime.SpecM Exception (State σ) Unit := do
  FP87.Check_For_Pending_Unmasked_Floating_Point_Exceptions

  FP87_Status.setC0 (← UNSPECIFIED (size := 1))
  FP87_Status.setC1 (← UNSPECIFIED (size := 1))
  FP87_Status.setC2 (← UNSPECIFIED (size := 1))
  FP87_Status.setC3 (← UNSPECIFIED (size := 1))

def Instructions.FWAIT
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  if ((← CR0.MP) == 0b1 and (← CR0.TS) == 0b1) then
    liftM (Report_Not_Available_Exception)

  FP87.Check_For_Pending_Unmasked_Floating_Point_Exceptions

  modify ({ · with Next_IP := ip })

  Instructions.Operations.FWAIT

end X86
