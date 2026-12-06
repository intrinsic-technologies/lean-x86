-- Generated from data/instruction/FINIT-FNINIT.xml; do not edit.
-- Description: data/sdm/FINIT-FNINIT.docbook
-- Sets the FPU control, status, tag, instruction pointer, and data pointer registers to their
-- default states.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?instr=FINIT%2FFNINIT)
import X86.Runtime
import X86.Helpers.FP87.Is_Enabled
import X86.Helpers.Instruction_Context
import X86.Helpers.Report_Invalid_Opcode
import X86.Helpers.Report_Not_Available_Exception
import X86.Helpers.Std.Bits.All_Ones
import X86.Helpers.Std.Bits.Zero
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86

variable {σ : Type}

def Instructions.Operations.FNINIT  : Runtime.SpecM Exception (State σ) Unit := do

  FP87_Control.setIM 0b1
  FP87_Control.setDM 0b1
  FP87_Control.setZM 0b1
  FP87_Control.setOM 0b1
  FP87_Control.setUM 0b1
  FP87_Control.setPM 0b1
  let original := (← get).FP87_Control
  let updated := assignSlice original 6 2 (0b01 : Bits 2)
  modify ({ · with FP87_Control := updated })
  FP87_Control.setPC 0b11
  FP87_Control.setRC 0b00
  FP87_Control.setX 0b0
  let original_1 := (← get).FP87_Control
  let updated_1 := assignSlice original_1 13 3 (0b000 : Bits 3)
  modify ({ · with FP87_Control := updated_1 })

  FP87_Status.assign (← Std.Bits.Zero 16)
  FP87_Tag_Word.assign (← Std.Bits.All_Ones 16)
  FP87_FDP.assign (← Std.Bits.Zero 64)
  FP87_FIP.assign (← Std.Bits.Zero 64)
  FP87_FCS.assign (← Std.Bits.Zero 16)
  FP87_FDS.assign (← Std.Bits.Zero 16)
  FP87_FOP.assign (← Std.Bits.Zero 11)

def Instructions.FNINIT
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  if (not (← FP87.Is_Enabled)) then
    liftM (Report_Not_Available_Exception)

  modify ({ · with Next_IP := ip })

  Instructions.Operations.FNINIT

end X86
