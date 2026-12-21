-- Generated from data/instruction/LEAVE.xml; do not edit.
-- Description: data/sdm/LEAVE.docbook
-- Releases the stack frame set up by an earlier ENTER instruction.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?instr=LEAVE)
import X86.Runtime
import X86.Helpers.Instruction_Context
import X86.Helpers.Pop_Stack
import X86.Helpers.Registers
import X86.Helpers.Report_Invalid_Opcode
import X86.Helpers.Stack_Address_Size
import X86.Helpers.Std.Bits.Add_int
import X86.Helpers.Std.Integer.Positive_Divide
import X86.Helpers.Std.Unreachable
import X86.Helpers.Write_RBP
import X86.Helpers.Write_RSP
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86

variable {σ : Type}

variable
  [X86.Get_CPUID_Value.Binding σ]
  [X86.Helpers.Physical_Mem_Read.Binding σ]
  [X86.Helpers.Translate_Linear_To_Physical.Semantics σ]
  [X86.Helpers.Unimplemented_Feature.Binding σ]
  [X86.Config.Value.Cache_Line_Size]
  [X86.Config.Value.Feature_4G_Limit_Treated_As_Flat_Segment]
  [X86.Accelerate (X86.Helpers.Is_64Bit_Code_Segment.source (σ := σ))]
  [X86.Accelerate (X86.Helpers.Logical_Mem_Read.source (σ := σ))]

def Instructions.Operations.LEAVE
    (operand_size : Int) :
    Runtime.SpecM Exception (State σ) Unit := do
  Runtime.assert (operand_size == 16 || operand_size == 32 || operand_size == 64)

  let (new_rbp, _) ← Pop_Stack (← get).SS (← RBP) operand_size operand_size

  let stack_address_size : Int ← Stack_Address_Size (← get).SS
  match stack_address_size with
  | 64 => do
    Write_RSP (size := 64) (← Std.Bits.Add_int (n := 64) (← RBP) (← Std.Integer.Positive_Divide operand_size 8))
  | 32 => do
    Write_RSP (size := 32) (← Std.Bits.Add_int (n := 32) (Runtime.BitSlice.get (← RBP) 0 32) (← Std.Integer.Positive_Divide operand_size 8))
  | 16 => do
    Write_RSP (size := 16) (← Std.Bits.Add_int (n := 16) (Runtime.BitSlice.get (← RBP) 0 16) (← Std.Integer.Positive_Divide operand_size 8))
  | _ => do
    Std.Unreachable

  Write_RBP (size := operand_size) new_rbp

def Instructions.LEAVE
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  let operand_size : Int := if not context.is_mode64 then context.operand_size else if context.rex_w == 0b1 then 64 else if context.osz_prefix_present then 16 else 64

  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  Instructions.Operations.LEAVE operand_size

end X86
