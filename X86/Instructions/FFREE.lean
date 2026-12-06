-- Generated from data/instruction/FFREE.xml; do not edit.
-- Description: data/sdm/FFREE.docbook
-- Sets the tag in the FPU tag register associated with register ST(i) to empty (11B).
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?instr=FFREE)
import X86.Runtime
import X86.Helpers.FP87.Check_For_Pending_Unmasked_Floating_Point_Exceptions
import X86.Helpers.FP87.Free
import X86.Helpers.FP87.Is_Enabled
import X86.Helpers.FP87.Pop
import X86.Helpers.FP87.Update_Instruction_Info
import X86.Helpers.Instruction_Context
import X86.Helpers.Null_Segment
import X86.Helpers.Report_Invalid_Opcode
import X86.Helpers.Report_Not_Available_Exception
import X86.Helpers.Std.Bits.Zero
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86

variable {σ : Type}

variable
  [X86.Get_CPUID_Value.Binding σ]
  [X86.Helpers.Unimplemented_Feature.Binding σ]
  [X86.Config.Value.Feature_FIP_Use_Linear_Address]
  [X86.Accelerate (X86.Helpers.Is_64Bit_Code_Segment.source (σ := σ))]

def Instructions.Operations.FFREE (rm : Bits 3) : Runtime.SpecM Exception (State σ) Unit := do
  FP87.Free (Unsigned rm)
  FP87_Status.setC0 (← UNSPECIFIED (size := 1))
  FP87_Status.setC1 0b0
  FP87_Status.setC2 (← UNSPECIFIED (size := 1))
  FP87_Status.setC3 (← UNSPECIFIED (size := 1))

def Instructions.FFREE_X87
    (ip : Bits 64) (context : Instruction_Context) (mod : Bits 2) (reg rm : Bits 3) (opcode : Bits 8) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  if (not (← FP87.Is_Enabled)) then
    liftM (Report_Not_Available_Exception)

  FP87.Check_For_Pending_Unmasked_Floating_Point_Exceptions

  modify ({ · with Next_IP := ip })

  Instructions.Operations.FFREE rm

  FP87.Update_Instruction_Info opcode (concatBits (leftSize := 5) (rightSize := 3) (concatBits (leftSize := 2) (rightSize := 3) mod reg) rm) false (← Null_Segment (← get).DS) (← Std.Bits.Zero 64)

def Instructions.FFREEP_X87
    (ip : Bits 64) (context : Instruction_Context) (mod : Bits 2) (reg rm : Bits 3) (opcode : Bits 8) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  if (not (← FP87.Is_Enabled)) then
    liftM (Report_Not_Available_Exception)

  FP87.Check_For_Pending_Unmasked_Floating_Point_Exceptions

  modify ({ · with Next_IP := ip })

  Instructions.Operations.FFREE rm

  FP87.Pop
  FP87.Update_Instruction_Info opcode (concatBits (leftSize := 5) (rightSize := 3) (concatBits (leftSize := 2) (rightSize := 3) mod reg) rm) false (← Null_Segment (← get).DS) (← Std.Bits.Zero 64)

end X86
