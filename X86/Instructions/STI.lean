-- Generated from data/instruction/STI.xml; do not edit.
-- Description: data/sdm/STI.docbook
-- In most cases, STI sets the interrupt flag (IF) in the EFLAGS register.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?instr=STI)
import X86.Runtime
import X86.Helpers.Current_Mode
import X86.Helpers.Execution_Mode
import X86.Helpers.In_PVI_Mode
import X86.Helpers.In_VME_Mode
import X86.Helpers.Instruction_Context
import X86.Helpers.Report_General_Protection_Exception
import X86.Helpers.Report_Invalid_Opcode
import X86.Helpers.Std.Bits.Zero
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86

variable {σ : Type}

def Instructions.Operations.STI  : Runtime.SpecM Exception (State σ) Unit := do
  Event_Blocked.setSTI_BLOCKING ((← RFLAGS.IF) == 0b0)

  match (← Current_Mode) with
  | Execution_Mode.Real_Address_Mode => do
    RFLAGS.setIF 0b1

  | Execution_Mode.Virtual_8086_Mode => do
    if ((← RFLAGS.IOPL) == 0b11) then
      RFLAGS.setIF 0b1
    else
      if ((← In_VME_Mode) and (← RFLAGS.VIP) == 0b0) then
        RFLAGS.setVIF 0b1
      else
        liftM (Report_General_Protection_Exception (← Std.Bits.Zero 32))

  | _ => do
    if (decide (Unsigned (← RFLAGS.IOPL) ≥ (← get).CPL)) then
      RFLAGS.setIF 0b1
    else
      if ((← In_PVI_Mode) and (← RFLAGS.VIP) == 0b0) then
        RFLAGS.setVIF 0b1
      else
        liftM (Report_General_Protection_Exception (← Std.Bits.Zero 32))

def Instructions.STI
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  Instructions.Operations.STI

end X86
