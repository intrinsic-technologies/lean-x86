-- Generated; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?instr=POPF)
import X86.Runtime
import X86.Helpers.In_64Bit_Mode
import X86.Helpers.Instruction_Context
import X86.Helpers.Pop_Stack
import X86.Helpers.Registers
import X86.Helpers.Report_Invalid_Opcode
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

-- The executable XML omits POPF. SDM Vol. 2, POPF/POPFD/POPFQ defines
-- field updates by privilege. This implementation supports 64-bit mode only.
def Instructions.Operations.POP_FLAGS
    (operand_size : Int) :
    Runtime.SpecM Exception (State σ) Unit := do
  Runtime.assert (operand_size == 16 || operand_size == 64)

  Runtime.assert (← In_64Bit_Mode)
  let (value, next_rsp) ← Pop_Stack (← get).SS (← RSP) operand_size operand_size
  let mut flags : RFLAGS_Type := (← get).RFLAGS
  flags := RFLAGS_Type.setCF flags value[0 +: 1]
  flags := RFLAGS_Type.setPF flags value[2 +: 1]
  flags := RFLAGS_Type.setAF flags value[4 +: 1]
  flags := RFLAGS_Type.setZF flags value[6 +: 1]
  flags := RFLAGS_Type.setSF flags value[7 +: 1]
  flags := RFLAGS_Type.setTF flags value[8 +: 1]
  flags := RFLAGS_Type.setDF flags value[10 +: 1]
  flags := RFLAGS_Type.setOF flags value[11 +: 1]
  flags := RFLAGS_Type.setNT flags value[14 +: 1]
  if (decide ((← get).CPL ≤ Unsigned (← RFLAGS.IOPL))) then
    flags := RFLAGS_Type.setIF flags value[9 +: 1]
  if ((← get).CPL == 0) then
    flags := RFLAGS_Type.setIOPL flags value[13:12]
  if (operand_size == 64) then
    flags := RFLAGS_Type.setAC flags (← (do Runtime.assert (18 < operand_size); pure value[18 +: 1]))
    flags := RFLAGS_Type.setID flags (← (do Runtime.assert (21 < operand_size); pure value[21 +: 1]))
  modify ({ · with RFLAGS := flags })
  Write_RSP (size := 64) next_rsp

def Instructions.POPF
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := ip })
  Instructions.Operations.POP_FLAGS 16

def Instructions.POPFQ
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := ip })
  Instructions.Operations.POP_FLAGS 64

end X86
