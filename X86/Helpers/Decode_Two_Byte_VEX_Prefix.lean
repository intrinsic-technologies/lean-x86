-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Decode_Two_Byte_VEX_Prefix)
import X86.Runtime
import X86.Helpers.Check_Extended_Prefix_Conflicts
import X86.Helpers.Instruction_Context
import X86.Helpers.Instruction_Map
import X86.Helpers.Operand_Size
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

variable {σ : Type}

variable
  [X86.Accelerate (X86.Helpers.Is_64Bit_Code_Segment.source (σ := σ))]

def Decode_Two_Byte_VEX_Prefix
    (context_in : Instruction_Context) (byte1 : Bits 8) :
    Runtime.SpecM Exception (State σ) (Instruction_Context × Instruction_Map) := do
  let mut context : Instruction_Context := context_in

  context := { context with rex_w := (0b0 : Runtime.Bit) }
  context := { context with rex_x3 := (0b0 : Runtime.Bit) }
  context := { context with rex_b3 := (0b0 : Runtime.Bit) }

  context := { context with vex_prefix_present := true }
  context := { context with rex_r3 := ~~~ byte1[7 +: 1] }
  context := { context with vvvv := ~~~ byte1[6:3] }
  context := { context with vex_LL := concatBits (leftSize := 1) (rightSize := 1) (0b0 : Runtime.Bit) byte1[2 +: 1] }
  context := { context with vex_pp := byte1[1:0] }

  Check_Extended_Prefix_Conflicts context

  context := { context with operand_size := (← Operand_Size context) }

  return (context, Instruction_Map.Map_VEX_1)

end X86.Helpers
