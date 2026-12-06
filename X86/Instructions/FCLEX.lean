-- Generated from data/instruction/FCLEX-FNCLEX.xml; do not edit.
-- Description: data/sdm/FCLEX-FNCLEX.docbook
-- Clears the floating-point exception flags (PE, UE, OE, ZE, DE, and IE), the exception summary
-- status flag (ES), the stack fault flag (SF), and the busy flag (B) in the FPU status word.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?instr=FCLEX%2FFNCLEX)
import X86.Runtime
import X86.Helpers.FP87.Is_Enabled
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

def Instructions.Operations.FNCLEX  : Runtime.SpecM Exception (State σ) Unit := do

  FP87_Status.setIE 0b0
  FP87_Status.setDE 0b0
  FP87_Status.setZE 0b0
  FP87_Status.setOE 0b0
  FP87_Status.setUE 0b0
  FP87_Status.setPE 0b0
  FP87_Status.setSF 0b0
  FP87_Status.setES 0b0
  FP87_Status.setC0 (← UNSPECIFIED (size := 1))
  FP87_Status.setC1 (← UNSPECIFIED (size := 1))
  FP87_Status.setC2 (← UNSPECIFIED (size := 1))
  FP87_Status.setC3 (← UNSPECIFIED (size := 1))
  FP87_Status.setB 0b0

def Instructions.FNCLEX
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  if (not (← FP87.Is_Enabled)) then
    liftM (Report_Not_Available_Exception)

  modify ({ · with Next_IP := ip })

  Instructions.Operations.FNCLEX

end X86
