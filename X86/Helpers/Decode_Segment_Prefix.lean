-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Decode_Segment_Prefix)
import X86.Runtime
import X86.Helpers.Instruction_Context
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

variable {σ : Type}

def Decode_Segment_Prefix
    (byte : Bits 8) (context_in : Instruction_Context) :
    Runtime.SpecM Exception (State σ) (Bool × Instruction_Context) := do
  let mut context : Instruction_Context := context_in

  if (byte == 0b00100110) then
    if (not context.is_mode64) then
      context := { context with no_track_prefix := false }
      context := { context with segment := (← get).ES }
      context := { context with seg_prefix_present := true }
  else
    if (byte == 0b00101110) then
      if (not context.is_mode64) then
        context := { context with no_track_prefix := false }
        context := { context with segment := (← get).CS }
        context := { context with seg_prefix_present := true }
    else
      if (byte == 0b00110110) then
        if (not context.is_mode64) then
          context := { context with no_track_prefix := false }
          context := { context with segment := (← get).SS }
          context := { context with seg_prefix_present := true }
      else
        if (byte == 0b00111110) then
          if context.is_mode64 then
            if (not context.seg_prefix_present) then
              context := { context with no_track_prefix := true }
          else
            context := { context with no_track_prefix := true }
            context := { context with segment := (← get).DS }
            context := { context with seg_prefix_present := true }
        else
          if (byte == 0b01100100) then
            context := { context with no_track_prefix := false }
            context := { context with segment := (← get).FS }
            context := { context with seg_prefix_present := true }
          else
            if (byte == 0b01100101) then
              context := { context with no_track_prefix := false }
              context := { context with segment := (← get).GS }
              context := { context with seg_prefix_present := true }
            else
              return (false, context)

  return (true, context)

end X86.Helpers
