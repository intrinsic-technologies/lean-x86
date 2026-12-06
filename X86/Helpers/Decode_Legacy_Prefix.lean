-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Decode_Legacy_Prefix)
import X86.Runtime
import X86.Helpers.Decode_Segment_Prefix
import X86.Helpers.Instruction_Context
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

variable {σ : Type}

def Decode_Legacy_Prefix
    (byte : Bits 8) (context_in : Instruction_Context) :
    Runtime.SpecM Exception (State σ) (Bool × Instruction_Context) := do
  let mut context : Instruction_Context := context_in

  let (is_segment_prefix, segment_context) ← Decode_Segment_Prefix byte context
  if is_segment_prefix then
    return (true, segment_context)

  if (byte == 0b01100110) then
    context := { context with osz_prefix_present := true }
  else
    if (byte == 0b01100111) then
      context := { context with asz_prefix_present := true }
    else
      if (byte == 0b11110000) then
        context := { context with lock_prefix_present := true }
      else
        if (byte == 0b11110010) then
          context := { context with rep_prefix := Unsigned (0b11110010 : Bits 8) }
        else
          if (byte == 0b11110011) then
            context := { context with rep_prefix := Unsigned (0b11110011 : Bits 8) }
          else
            return (false, context)

  return (true, context)

end X86.Helpers
