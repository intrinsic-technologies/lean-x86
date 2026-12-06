-- Generated from data/instruction/MOVDQ2Q.xml; do not edit.
-- Description: data/sdm/MOVDQ2Q.docbook
-- Moves the low quadword from the source operand (second operand) to the destination operand
-- (first operand).
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?instr=MOVDQ2Q)
import X86.Runtime
import X86.Helpers.Calculate_RM
import X86.Helpers.FP87.Check_For_Pending_Unmasked_Floating_Point_Exceptions
import X86.Helpers.Instruction_Context
import X86.Helpers.Read_XMM
import X86.Helpers.Report_Invalid_Opcode
import X86.Helpers.Report_Not_Available_Exception
import X86.Helpers.Std.Bits.Zero
import X86.Helpers.Write_MMX
import X86.Instructions.MOV
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86

variable {σ : Type}

variable
  [X86.Helpers.Unimplemented_Feature.Binding σ]
  [X86.Accelerate (X86.Helpers.Is_64Bit_Code_Segment.source (σ := σ))]

def Instructions.MOVDQ2Q_MMXq_XMMq
    (ip : Bits 64) (context : Instruction_Context) (mod : Bits 2) (reg rm : Bits 3) :
    Runtime.SpecM Exception (State σ) Unit := do
  let operand_size : Int := 64

  let src : Bits 64 ← Read_XMM (← Calculate_RM mod rm context) 64

  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  if ((← CR4.OSFXSR) == 0b0) then
    liftM (Report_Invalid_Opcode)

  if ((← CR0.EM) == 0b1) then
    liftM (Report_Invalid_Opcode)

  if ((← CR0.TS) == 0b1) then
    liftM (Report_Not_Available_Exception)

  FP87.Check_For_Pending_Unmasked_Floating_Point_Exceptions

  FP87_Status.setTOP 0b000
  modify ({ · with Next_IP := ip })

  let result : Bits operand_size ← Instructions.Operations.MOV operand_size src

  Write_MMX reg result
  FP87_Tag_Word.assign (← Std.Bits.Zero 16)

end X86
