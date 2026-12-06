-- Generated from data/instruction/FXTRACT.xml; do not edit.
-- Description: data/sdm/FXTRACT.docbook
-- Extract Exponent and Significand
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?instr=FXTRACT)
import X86.Runtime
import X86.Helpers.F80_Type
import X86.Helpers.FP87.Check_For_Pending_Unmasked_Floating_Point_Exceptions
import X86.Helpers.FP87.Extract
import X86.Helpers.FP87.Is_Enabled
import X86.Helpers.FP87.Is_STi_Empty
import X86.Helpers.FP87.Is_Unmasked_Pre_Computation_Exception
import X86.Helpers.FP87.Process_Exceptions
import X86.Helpers.FP87.Push
import X86.Helpers.FP87.QNaN_Indefinite
import X86.Helpers.FP87.Read_STi
import X86.Helpers.FP87.Update_Instruction_Info
import X86.Helpers.FP87_Status_Type
import X86.Helpers.Instruction_Context
import X86.Helpers.Null_Segment
import X86.Helpers.Report_Invalid_Opcode
import X86.Helpers.Report_Not_Available_Exception
import X86.Helpers.ST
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

def Instructions.Operations.FXTRACT
    (src : F80_Type) :
    Runtime.SpecM Exception (State σ) (F80_Type × F80_Type × FP87_Status_Type) := do
  let mut result1 : Runtime.InitializedBits 80 := Runtime.InitializedBits.empty 80
  let mut result2 : Runtime.InitializedBits 80 := Runtime.InitializedBits.empty 80
  let mut status : FP87_Status_Type := (← get).FP87_Status

  status := FP87_Status_Type.setC0 status (← UNSPECIFIED (size := 1))
  status := FP87_Status_Type.setC1 status (0b0 : Runtime.Bit)
  status := FP87_Status_Type.setC2 status (← UNSPECIFIED (size := 1))
  status := FP87_Status_Type.setC3 status (← UNSPECIFIED (size := 1))

  if (← FP87.Is_STi_Empty 0) then
    status := FP87_Status_Type.setIE status (0b1 : Runtime.Bit)
    status := FP87_Status_Type.setSF status (0b1 : Runtime.Bit)
    result1 := Runtime.InitializedBits.ofValue (← FP87.QNaN_Indefinite)
    result2 := Runtime.InitializedBits.ofValue (← FP87.QNaN_Indefinite)
  else
    if (not (← FP87.Is_STi_Empty 7)) then
      status := FP87_Status_Type.setIE status (0b1 : Runtime.Bit)
      status := FP87_Status_Type.setSF status (0b1 : Runtime.Bit)
      status := FP87_Status_Type.setC1 status (0b1 : Runtime.Bit)
      result1 := Runtime.InitializedBits.ofValue (← FP87.QNaN_Indefinite)
      result2 := Runtime.InitializedBits.ofValue (← FP87.QNaN_Indefinite)
    else
      let (result1_1, result2_1, status_part) ← FP87.Extract src
      result1 := Runtime.InitializedBits.ofValue result1_1
      result2 := Runtime.InitializedBits.ofValue result2_1
      status := FP87_Status_Type.setException_Flags status status_part
  return ((← Runtime.InitializedBits.read result1), (← Runtime.InitializedBits.read result2), status)

def Instructions.FXTRACT
    (ip : Bits 64) (context : Instruction_Context) (mod : Bits 2) (reg rm : Bits 3) (opcode : Bits 8) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  if (not (← FP87.Is_Enabled)) then
    liftM (Report_Not_Available_Exception)

  FP87.Check_For_Pending_Unmasked_Floating_Point_Exceptions

  let src : F80_Type ← FP87.Read_STi 0
  modify ({ · with Next_IP := ip })

  let (result1, result2, status) ← Instructions.Operations.FXTRACT src

  let write_result : Bool := not (← FP87.Is_Unmasked_Pre_Computation_Exception (FP87_Status_Type.Exception_Flags status))
  if write_result then
    FP87.Push
    ST_write 1 result2
    ST_write 0 result1
  FP87_Status.setSF (FP87_Status_Type.SF status)
  FP87.Process_Exceptions (FP87_Status_Type.Exception_Flags status)
  FP87_Status.setC0 (← UNSPECIFIED (size := 1))
  FP87_Status.setC1 (FP87_Status_Type.C1 status)
  FP87_Status.setC2 (← UNSPECIFIED (size := 1))
  FP87_Status.setC3 (← UNSPECIFIED (size := 1))
  FP87.Update_Instruction_Info opcode (concatBits (leftSize := 5) (rightSize := 3) (concatBits (leftSize := 2) (rightSize := 3) mod reg) rm) false (← Null_Segment (← get).DS) (← Std.Bits.Zero 64)

end X86
